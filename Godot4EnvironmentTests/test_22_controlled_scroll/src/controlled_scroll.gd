extends Node3D

var _chunkPrefab:PackedScene = preload("res://test_22_controlled_scroll/prefabs/chunk.tscn")

@export var chunkCount:int = 3
var _chunks:Array[Node3D] = []
const chunkLength:float = 32

func _ready_old() -> void:
	var pos:Vector3 = Vector3()
	pos.z -= chunkLength
	for i in range(0, chunkCount):
		var chunk:Node3D = _chunkPrefab.instantiate() as Node3D
		self.add_child(chunk)
		chunk.global_position = pos
		_chunks.push_back(chunk)
		pos.z -= chunkLength

func _ready() -> void:
	for i in range(0, chunkCount):
		_add_chunk()

func _add_chunk() -> void:
	var pos:Vector3 = Vector3()
	var num:int = _chunks.size()
	if num > 0:
		pos = _chunks[num - 1].global_position
	pos.z -= chunkLength
	print("Add chunk at " + str(pos))
	var chunk:Node3D = _chunkPrefab.instantiate() as Node3D
	self.add_child(chunk)
	_chunks.push_back(chunk)
	chunk.global_position = pos

func _process(delta: float) -> void:
	var scrollSpeed:float = 32.0
	if Input.is_action_pressed("move_forward"):
		scrollSpeed += 16.0
	if Input.is_action_pressed("move_backward"):
		scrollSpeed -= 16.0
	for i in range(0, _chunks.size()):
		var chunk:Node3D = _chunks[i]
		chunk.global_position.z += scrollSpeed * delta
	if _chunks[0].position.z > 0.0:
		self.remove_child(_chunks.pop_front())
		_add_chunk()
		
