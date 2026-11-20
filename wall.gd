@tool
extends StaticBody3D

@export_range(0,3,1) var editor_rotate: int:
	get: return editor_rotate
	set(val):
		rotation_degrees.y = val*45
		editor_rotate = val
