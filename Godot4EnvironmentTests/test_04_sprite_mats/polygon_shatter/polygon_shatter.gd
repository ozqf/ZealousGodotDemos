extends Node3D

@onready var _multi:MultiMeshInstance3D = $MultiMeshInstance3D
@export var intialSize:Vector3 = Vector3(2, 2, 2)
@export var startOnSpawn:bool = false
@export var loop:bool = false
@export var initialCount:int = 50

var _origins:PackedVector3Array = []
var _velocities:PackedVector3Array = []
var _scales:PackedFloat32Array = []
var _tick:float = 0.0

var _spinAxes:PackedVector3Array = []
var _spinRates:PackedFloat32Array = []
var _colours:PackedColorArray = []
var _coloursEnd:PackedColorArray = []

func _ready() -> void:
	init()
	set_process(false)
	self.visible = false
	if startOnSpawn:
		start()

func start() -> void:
	_tick = 0.0
	set_process(true)
	self.visible = true

func end() -> void:
	_tick = 0.0
	set_process(false)
	self.visible = false

func init() -> void:
	_multi.multimesh.instance_count = initialCount
	_origins = []
	_velocities = []
	_spinAxes = []
	_spinRates = []
	_colours = []
	
	for i in range(0, 10):
		var v:Vector3 = Vector3()
		v.x = randf_range(-intialSize.x, intialSize.x)
		v.y = randf_range(-intialSize.y, intialSize.y)
		v.z = randf_range(-intialSize.z, intialSize.z)
		_spinAxes.push_back(v.normalized())
		_spinRates.push_back(randf_range(1, 5))
	#
	_colours.push_back(Color(0.8, 0.8, 0.8))
	_colours.push_back(Color(0.6, 0.6, 0.6))
	_colours.push_back(Color(1.0, 1.0, 1.0))
	_colours.push_back(Color(0.4, 0.4, 0.4))
	
	_coloursEnd.push_back(Color(0.0, 0.0, 0.0))
	_coloursEnd.push_back(Color(0.1, 0.1, 0.1))
	
	var mesh:MultiMesh = _multi.multimesh
	var centre:Vector3 = Vector3.ZERO# self.global_position
	for i in range(0, mesh.instance_count):
		var t:Transform3D = Transform3D.IDENTITY
		t.origin = centre
		t.origin.x = randf_range(-intialSize.x, intialSize.x)
		t.origin.y = randf_range(-intialSize.y, intialSize.y)
		t.origin.z = randf_range(-intialSize.z, intialSize.z)
		mesh.set_instance_transform(i, t)
		
		var c:Color = _colours[i % _colours.size()]
		mesh.set_instance_color(i, c)
		
		var dir:Vector3 = centre.direction_to(t.origin)
		_origins.push_back(t.origin)
		_velocities.push_back(dir)
		var txt:String = "Origin " + str(_origins[i])
		txt += " dir " + str(dir)
		txt += " vel " + str(_velocities[i])
		print(txt)

func _process(delta: float) -> void:
	_tick += delta
	var totalTime:float = 0.8
	if _tick > totalTime:
		if loop:
			_tick = 0.0
		else:
			end()
			return
	var weight = _tick / totalTime
	#var weight:float = (sin(_time) + 1) * 0.5;
	
	var mesh:MultiMesh = _multi.multimesh
	var s:float = 1.0 - weight
	#print(str(weight) + " " + str(s))
	for i in range(0, mesh.instance_count):
		var t:Transform3D = mesh.get_instance_transform(i)
		var o:Vector3 = _origins[i]
		var v:Vector3 = _velocities[i]
		var spinAxis:Vector3 = _spinAxes[i % _spinAxes.size()]
		var spinRate:float = _spinRates[i % _spinRates.size()]
		var newO:Vector3 = o + (v * 4.0 * weight)
		var startColour:Color = _colours[i % _colours.size()]
		var endColour:Color = _coloursEnd[i % _coloursEnd.size()]
		var c:Color = startColour.lerp(endColour, weight)
		
		t.basis = Basis.IDENTITY
		t.basis = t.basis.rotated(spinAxis, PI * spinRate * weight)
		t = t.scaled(Vector3(s, s, s))
		t.origin = newO
		
		mesh.set_instance_transform(i, t)
		mesh.set_instance_color(i, c)
