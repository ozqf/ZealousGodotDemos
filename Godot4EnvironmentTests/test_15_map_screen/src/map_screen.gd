extends Node

@onready var _anims:AnimationPlayer = $rig/AnimationPlayer

func _ready() -> void:
	_anims.stop()

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_select"):
		_anims.stop()
		_anims.play("zoom")
	pass
