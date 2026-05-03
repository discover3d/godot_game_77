@tool
extends Node3D

@export var color_body: Node3D
@export var color: Color:
	set(val):
		if color != val and color_body:
			color = val
			var new_material = StandardMaterial3D.new()
			new_material.albedo_color = color
			new_material.emission = color
			new_material.emission_enabled = true        
			new_material.emission_energy = 1.5            
			color_body.material_override = new_material
@export var key_name := ""
var tm := 0.0

func _process(delta: float) -> void:
	rotate_y(delta)
	tm += delta
	position.y -= sin(tm * 3) * 0.01


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is cPlayer:
		body.keys.append(key_name)
		queue_free()
