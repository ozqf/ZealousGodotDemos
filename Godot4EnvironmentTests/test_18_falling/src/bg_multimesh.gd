extends MultiMeshInstance3D

@export var size:Vector2 = Vector2(4000, 4000)
@export var initialCount:int = 10000

func _ready() -> void:
	_build2()

func _build() -> void:
	assert(self.multimesh != null)
	var baseT:Transform3D = Transform3D.IDENTITY
	self.multimesh.instance_count = initialCount
	var radius:Vector2 = size / 2.0
	for i in range(0, initialCount):
		var t:Transform3D = baseT
		t.origin.x = randf_range(-radius.x, radius.x)
		t.origin.z = randf_range(-radius.y, radius.y)
		t = t.scaled(Vector3(50, 500, 50))
		self.multimesh.set_instance_transform(i, t)


func _build2() -> void:
	assert(self.multimesh != null)
	var baseT:Transform3D = Transform3D.IDENTITY
	self.multimesh.instance_count = initialCount
	var radius:Vector2 = size / 2.0
	var printed:int = 0
	for i in range(0, initialCount):
		var t:Transform3D = baseT
		var meshSize:Vector3 = Vector3()
		var pos:Vector3 = Vector3()
		pos.x = randf_range(-radius.x, radius.x)
		pos.z = randf_range(-radius.y, radius.y)
		
		var distToEdgeWeight:float = clampf(pos.length() / maxf(radius.x, radius.y), 0.0, 1.0)
		var edgeHeightOffset:float = abs(self.position.y) * 0.6
		var maxSizeX:Vector2 = Vector2(30, 70)
		var maxSizeY:Vector2 = Vector2(300, 600)
		var maxSizeZ:Vector2 = Vector2(30, 70)
		var scaleWeight:float = 1.0 - (distToEdgeWeight * 0.6) 
		
		meshSize.x = randf_range(maxSizeX.x * scaleWeight, maxSizeX.y * scaleWeight)
		meshSize.y = randf_range(maxSizeY.x * scaleWeight, maxSizeY.y * scaleWeight)
		meshSize.z = randf_range(maxSizeZ.x * scaleWeight, maxSizeZ.y * scaleWeight)
		
		meshSize.x = randf_range(30, 70)
		meshSize.y = randf_range(300, 600)
		meshSize.z = randf_range(30, 70)
		#t = t.scaled(Vector3(50, 500, 50))
		t.origin.x = pos.x
		t.origin.z = pos.z
		
		t.origin.y = (meshSize.y * 0.5) + (edgeHeightOffset * distToEdgeWeight)
		
		t.basis.x = Vector3(meshSize.x, 0, 0)
		t.basis.y = Vector3(0, meshSize.y, 0)
		t.basis.z = Vector3(0, 0, meshSize.z)
		
		self.multimesh.set_instance_transform(i, t)
		if printed < 10:
			printed += 1
			print(str(t) + " edge weight " + str(distToEdgeWeight))
