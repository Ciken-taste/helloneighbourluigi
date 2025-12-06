extends Node2D

func _process(delta: float) -> void:
	rotation += randf_range(0.1, 0.2)
	const SHAKYNESS = 5
	position += Vector2(randf_range(-SHAKYNESS, SHAKYNESS), randf_range(-SHAKYNESS, SHAKYNESS))
