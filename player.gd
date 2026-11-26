extends CharacterBody3D

const CAM_DIV = 200
@export var SPEED = 5
@export var JUMP_VELOCITY = 4
var target_v = Vector3.ZERO
var cam_ray: RayCast3D
var vision: Node3D
func _ready() -> void:
	await get_tree().create_timer(0.1).timeout #best solution to timing violations. verilator certified.
	add_to_group("player")
	SIG.next.connect(next_level)
	vision = get_parent().get_node("level/Vision3D")
	cam_ray = $Camera3D/RayCast3D
	cam_ray.add_exception(self)
	cam_ray.enabled = true
	spawn()

func place_vision() -> void:
	vision.visible = false
	if not cam_ray.is_colliding(): return
	var pos: Vector3 = cam_ray.get_collision_point()
	var norm: Vector3 = cam_ray.get_collision_normal()
	vision.global_position = pos+norm/100.0
	vision.look_mod(vision.global_position-norm)
	vision.visible = true
func s() -> Node3D: return get_parent().get_node_or_null("Spawn")

func spawn() -> void:
	var sp = s()
	if sp: global_position = sp.global_position
	else:
		global_position = Vector3(0,10,0)
		print("missing Spawn node")
	
func next_level() -> void:
	get_tree().change_scene_to_file("res://final.tscn")


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "forward", "back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	if global_position.y < -50: global_position = Vector3(0,20,0)
	var cam_dir := 0
	if Input.is_action_just_released("cam_down"): cam_dir = -1
	elif Input.is_action_just_released("cam_up"): cam_dir = 1
	var cam_kb_dir := Input.get_axis("cam_button_down","cam_button_up")
	if cam_dir or cam_kb_dir:
		print(cam_dir)
		$Camera3D.rotation.x += cam_dir/20.0+cam_kb_dir/CAM_DIV
	var cam_side_dir := Input.get_axis("cam_button_right","cam_button_left")
	if cam_side_dir:
		rotation.y += cam_side_dir/CAM_DIV*3
	if Input.is_action_just_released("place_vision"): place_vision()
	var test_vision_dir := Input.get_axis("test_forward","test_back")
	var test_vision_node: Node3D = get_parent().get_node_or_null("level/TestVision")
	if test_vision_dir and test_vision_node: test_vision_node.global_position.x += test_vision_dir/CAM_DIV
	move_and_slide()
