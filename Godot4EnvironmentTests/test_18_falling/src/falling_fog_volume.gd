extends FogVolume

enum State
{
	Off,
	TransitionToOn,
	On,
	TransitionToOff
}

var _minDensity:float = 0.01
var _maxDensity:float = 1.0
var _minY:float = -30.0
var _maxY:float = 30
var _transitionTick:float = 0.0
var _transitionTime:float = 0.0

var _state:State = State.Off

func _ready() -> void:
	_set_weight(0.0, _minY, 0.0)

func _set_weight(weight:float, fromY:float, toY:float) -> void:
	var density:float = lerp(_minDensity, _maxDensity, weight)
	var y:float = lerp(fromY, toY, weight)
	var mat:FogMaterial = material as FogMaterial
	if mat == null:
		return
	#print(str(mat.density))
	mat.density = weight
	self.position.y = y
	pass

func _process(_delta:float) -> void:
	_transitionTick += _delta
	var weight:float = clampf(_transitionTick / _transitionTime, 0.0, 1.0)
	match _state:
		State.Off:
			if Input.is_action_just_pressed("slot_1"):
				_transitionTick = 0.0
				_transitionTime = 6.0
				_state = State.TransitionToOn
				_set_weight(_transitionTick / _transitionTime, _minY, 0.0)
		State.TransitionToOn:
			_set_weight(weight, _minY, 0.0)
			if weight >= 1.0:
				_transitionTick = 0.0
				_state = State.On
		State.On:
			if Input.is_action_just_pressed("slot_1"):
				_transitionTick = 0.0
				_transitionTime = 6.0
				_state = State.TransitionToOff
				_set_weight(_transitionTick / _transitionTime, 0.0, _maxY)
		State.TransitionToOff:
			_set_weight(1.0 - weight, _maxY, 0.0)
			if weight >= 1.0:
				_transitionTick = 0.0
				_state = State.Off
