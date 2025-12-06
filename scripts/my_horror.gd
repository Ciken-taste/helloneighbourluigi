extends CharacterBody2D

var is_aggro : bool = false
@onready var audioplayer := ($MyHorrorAudio as AudioStreamPlayer2D)
@onready var musicplayer := ($ChaseMusic as AudioStreamPlayer)


@onready var nav := ($NavigationAgent2D as NavigationAgent2D)



var is_player_nearby : bool = false
@onready var ray := ($RayCast2D as RayCast2D)

@onready var ticks_no_sighting : int = 0

@onready var vars = get_node("/root/global")
var aggro : bool = false
var investigating : bool = false

const SPEED = 300

func _ready() -> void:
	nav.target_position = get_parent().get_children()[randi_range(1, get_parent().get_child_count() - 1)].position


func _physics_process(delta: float) -> void:
	if aggro: 
		ticks_no_sighting += 1
		if not ray.is_colliding() and is_player_nearby:
			nav.target_position = vars.player_position
			ticks_no_sighting = 0
		if ticks_no_sighting > 300:
			nav.target_position = get_parent().get_children()[randi_range(1, get_parent().get_child_count() - 1)].position
			aggro = false
			musicplayer.stop()
			audioplayer.stream = preload("res://audio/myhorrorcalm.mp3")
			audioplayer.play()
		
		
	var next_path_pos : Vector2 = nav.get_next_path_position()
	var new_vel : Vector2 = (global_position.direction_to(next_path_pos) * SPEED)
	position += new_vel * delta
	ray.target_position = vars.player_position - global_position
	if is_player_nearby and not aggro:
		if not ray.is_colliding():
			aggro = true
			musicplayer.play()
			audioplayer.stream = preload("res://audio/myhorroraggro.mp3")
			audioplayer.play()
	move_and_slide()
	
func _on_my_horror_audio_finished() -> void:
	audioplayer.play()

func _on_timer_timeout() -> void:
	nav.target_position = get_parent().get_children()[randi_range(1, get_parent().get_child_count() - 1)].position


func _on_sight_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("PlayerHitbox"):
		is_player_nearby = true

func _on_sight_area_area_exited(area: Area2D) -> void:
	if area.is_in_group("PlayerHitbox"):
		is_player_nearby = false


func _on_chase_music_finished() -> void:
	musicplayer.play()
