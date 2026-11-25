extends Node3D
@export var cam_offset: Vector3 = Vector3(0,0,-1)
@onready var camera: Camera3D = $SubViewport/Camera3D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func look_mod(at: Vector3) -> void:
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	camera.global_transform = global_transform*Transform3D(Basis.IDENTITY,cam_offset)
