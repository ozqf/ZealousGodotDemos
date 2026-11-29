extends Node3D

@export var degreesPerSecond:Vector3 = Vector3(90, 90, 90)

@export var randomise:bool = false

var _driftTick:float = 0.0
var _driftMax:float = 3.0
var _origin:Vector3
var _a:Vector3 = Vector3()
var _b:Vector3 = Vector3()

func _ready() -> void:
	_origin = self.global_position
	_a = _origin
	_b = _origin
	# force drift calc on first frame
	_driftTick = _driftMax
	if randomise:
		var s:Vector3 = degreesPerSecond
		degreesPerSecond.x = randf_range(-s.x, s.x)
		degreesPerSecond.y = randf_range(-s.y, s.y)
		degreesPerSecond.z = randf_range(-s.z, s.z)

func _physics_process(delta: float) -> void:
	var rot:Vector3 = self.rotation_degrees
	rot += degreesPerSecond * delta
	self.rotation_degrees = rot
	
	_driftTick += delta
	if _driftTick >= _driftMax:
		_driftTick = 0.0
		_driftMax = randf_range(0.5, 3.0)
		_a = self.global_position
		var offset:Vector3 = Vector3()
		offset.x = randf_range(-1, 1)
		offset.y = randf_range(-1, 1)
		offset.z = randf_range(-1, 1)
		_b = _a + offset
	var p:Vector3 = _a.lerp(_b, _driftTick)
	self.global_position = p
