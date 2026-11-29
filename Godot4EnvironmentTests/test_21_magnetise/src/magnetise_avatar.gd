extends CharacterBody3D

@export var rotationSpeed: float = 10.0
@onready var _ray:RayCast3D = $RayCast3D

func _physics_process(_delta) -> void:
	var surfaceN := Vector3.UP
	if _ray.is_colliding():
		surfaceN = _ray.get_collision_normal()
	elif is_on_floor():
		surfaceN = get_floor_normal()
	
	up_direction = surfaceN
	align_with_surface(surfaceN, _delta)
	
	# input, must be oriented to basis

func align_with_surface(n:Vector3, _delta:float) -> void:
	# target basis rotated via quaternion
	var curUp := global_transform.basis.y
	var rotQuat := Quaternion(curUp, n)
	
	# apply to existing basis and ortho normalise
	var tarBasis := Basis(rotQuat) * global_transform.basis
	tarBasis = tarBasis.orthonormalized()
	
	# slerp to avoid character snapping
	global_transform.basis = global_transform.basis.slerp(tarBasis, rotationSpeed * _delta)
