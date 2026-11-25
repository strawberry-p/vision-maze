extends Node3D
@export var cam_offset: float = 1
@onready var camera: Camera3D = $SubViewport/Camera3D
var last_tsf: Transform3D = Transform3D.IDENTITY
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	basis_debug()
	print("timer time")
	var timer = get_tree().create_timer(0.1)
	timer.timeout.connect(basis_debug)

func look_mod(at: Vector3) -> void:
	print("prev vis "+str(-global_basis.z)+" cam "+str(-camera.global_basis.z))
	look_at(at)
	print("now  vis "+str(-global_basis.z)+" cam "+str(-camera.global_basis.z))
	var timer = get_tree().create_timer(0.1)
	timer.timeout.connect(basis_debug)

func basis_debug() -> void:
	print("normal world "+str(get_viewport().world_3d)+" cam world "+str(camera.get_world_3d()))
	print("dbg  vis "+str(-global_basis.z)+" cam "+str(-camera.global_basis.z)+" vpos "+str(global_position)+" cpos "+str(camera.global_position)+" delta "+str(camera.global_position-global_position)+" cam_off "+str(cam_offset))
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if global_transform != last_tsf:
		camera.global_transform = global_transform
		camera.global_position -= camera.global_basis.z*cam_offset
		last_tsf = global_transform
