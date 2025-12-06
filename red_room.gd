extends Node2D

var player_nearby : bool = false

@onready var audio := ($AudioStreamPlayer2D as AudioStreamPlayer2D)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept")  and player_nearby:
		if get_parent().get_child_count() == 1:
			get_tree().change_scene_to_file("res://scenes/win.tscn")
		else:
			audio.play()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("PlayerInteract"):
		player_nearby = true
	
func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.is_in_group("PlayerInteract"):
		player_nearby = false
