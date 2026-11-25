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
		if enable_editor_align:
			global_position.x = val*4.5/2
			editor_x = val

@export var editor_z: int = 0:
	get: return editor_z
	set(val):
		if enable_editor_align:
			global_position.z = val*4.5/2
			editor_z = val
@export var enable_editor_align: bool = true
@export var editor_align: bool = false:
	get: return editor_align
	set(val):
		if enable_editor_align:
			global_position = Vector3(editor_x*4.5/2,0.5,editor_z*4.5/2)
			rotation_degrees.y = editor_rotate*45
			editor_align = val
