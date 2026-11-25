@tool
extends StaticBody3D

@export_range(0,3,1) var editor_rotate: int:
	get: return editor_rotate
	set(val):
		rotation_degrees.y = val*45
		editor_rotate = val
		
@export var editor_x: int = 0:
	get: return editor_x
	set(val):
		global_position.x = val*4.5/2
		editor_x = val

@export var editor_z: int = 0:
	get: return editor_z
	set(val):
		global_position.z = val*4.5/2
		editor_z = val
