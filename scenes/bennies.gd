extends Node2D

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("PlayerHitbox"):
		var audio = preload("res://scenes/audio_stream_player_2d.tscn").instantiate()
		audio.global_position = global_position
		add_sibling(audio)
		queue_free()
