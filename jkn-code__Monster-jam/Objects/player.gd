extends CharacterBody3D

class_name cPlayer

const SPEED = 5.0
const JUMP_VELOCITY = 2.5
var mouse_speed := 1.0
var jump_vel_on := false
var jump_vel := 0.0
var jump_vel_dir := Vector3.ZERO

var keys: Array[String]



func _ready() -> void:
	#%Infa.text = ""
	pass



func _process(delta: float) -> void:
	if jump_vel_on: 
		jump_vel += delta * 0.3
		jump_vel = clamp(jump_vel, 0, 1.0)
		%"Jump vel val".size.x = jump_vel * 80
		%"Jump vel val".show()
	else: 
		%"Jump vel val".hide()
		jump_vel = 0.0



func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	var input_dir := Input.get_vector("a", "d", "w", "s")
	if input_dir != Vector2.ZERO:
		if is_on_floor():
			velocity.y = JUMP_VELOCITY * (1.0 + jump_vel * 2.5)
			jump_vel = 0.0
	
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()




func _unhandled_input(event):
	if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		if event is InputEventMouseMotion:
			var kf = float(DisplayServer.window_get_size().y) / float(DisplayServer.screen_get_size().y)
			rotation.y -= event.relative.x * 0.01 * kf * mouse_speed
			%Camera3D.rotation.x -= event.relative.y * 0.005 * kf * mouse_speed
			
		if event is InputEventMouseButton:			
			jump_vel_on = event.pressed and event.button_index == MOUSE_BUTTON_RIGHT
			#if not jump_vel_on: jump_vel = 0.0
			#if is_on_floor() and not event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
				#velocity.y += JUMP_VELOCITY * (jump_vel + 1.0)
				#jump_vel = 0.0
				
			
	if event is InputEventMouseButton:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	elif event.is_action_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)


func _on_area_3d_area_entered(area: Area3D) -> void:
	if "infa_text" in area: %Infa.text = area.infa_text
	if "infa_text" in area.get_parent(): %Infa.text = area.get_parent().infa_text
	if area.is_in_group("lava"): death()

func _on_area_3d_area_exited(area: Area3D) -> void:
	if "infa_text" in area: %Infa.text = ""
	if "infa_text" in area.get_parent(): %Infa.text = ""


func death():
	print('death')
	%"Death cover".modulate = Color(1,1,1,0)
	%"Death cover".show()
	get_tree().create_tween().tween_property(%"Death cover", "modulate", Color(1,1,1,1), 1.0)
