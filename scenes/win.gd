extends Node2D

@onready var audio := ($AudioStreamPlayer2D as AudioStreamPlayer2D)


	
func _on_audio_stream_player_2d_finished() -> void:
	audio.play(0.9)
