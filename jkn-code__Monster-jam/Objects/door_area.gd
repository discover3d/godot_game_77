extends Node3D


@export var door_obj: Node3D
@export var open_pos: Vector3
var is_open := false
@export var need_key := ""
@export_multiline var infa_text := ""


func _ready() -> void:
	$CSGBox3D.hide()

func _on_area_3d_body_entered(body: Node3D) -> void:
	print(body)
	if is_open: return
	if body is cPlayer and body.keys.has(need_key):
		is_open = true
		infa_text = ""
		get_tree().create_tween().tween_property(door_obj, "position", open_pos, 3.0)
