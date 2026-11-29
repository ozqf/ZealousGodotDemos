extends Node3D

func _process(delta: float) -> void:
	if Input.is_action_pressed("attack_1"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	else:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		return
	var input:Vector3 = Vector3()
	input.z = Input.get_axis("move_forward", "move_backward")
	input.x = Input.get_axis("move_left", "move_right")
	input.y = Input.get_axis("move_down", "move_up")
	
	var t:Transform3D = self.global_transform
	t.origin += (t.basis.z * input.z) * 10.0 * delta
	t.origin += (t.basis.y * input.y) * 10.0 * delta
	t.origin += (t.basis.x * input.x) * 10.0 * delta
	self.global_transform = t

func _input(event: InputEvent) -> void:
	var m:InputEventMouseMotion = event as InputEventMouseMotion
	if m == null:
		return
	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		return
	var rot:Vector3 = self.rotation_degrees
	var yaw = m.relative.x
	var pitch = m.relative.y
	rot.y += -yaw * 0.5
	rot.x += pitch * 0.5
	rot.x = clampf(rot.x, -88, 88)
	self.rotation_degrees = rot
