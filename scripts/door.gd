extends StaticBody2D

var opening : bool = false

# -1 = closed, 1 = open
var is_open : int = -1
var player_nearby : bool = false
var angular_speed : float = PI / 60
@export var target_rotations : int = 50
var rotations_applied : int = 0

var hp : int = 3

@onready var autoclose := ($AutoClose as Timer)

@onready var collider := ($CollisionShape2D as CollisionShape2D)

@onready var audioplay := ($DoorOpen as AudioStreamPlayer2D)
@onready var beatingplay := ($DoorBeating as AudioStreamPlayer2D)

@onready var beating_timer := ($BeatingTimer as Timer)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and not opening and player_nearby:
		opening = true
		is_open *= -1 
		if is_open == 1: autoclose.start()
		collider.disabled = true
		rotations_applied = 0
		audioplay.play(2)

func _physics_process(delta: float) -> void:
	if opening:
		rotation += angular_speed * is_open
		rotations_applied += 1
		if rotations_applied == target_rotations:
			opening = false
			collider.disabled = false



func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("PlayerInteract"):
		player_nearby = true
	if area.is_in_group("MyHorror"):
		beating_timer.start()
		
		if not opening and is_open == -1:
			opening = true
			is_open *= -1 
			if is_open == 1: autoclose.start()
			collider.disabled = true
			audioplay.play(2)
			rotations_applied = 0
		

func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.is_in_group("PlayerInteract"):
		player_nearby = false
	if area.is_in_group("MyHorror"):
		beating_timer.stop()


func _on_timer_timeout() -> void:
	hp -= 1
	beatingplay.play()
	if hp == 0: 
		add_sibling(preload("res://scenes/door_shatter_audio.tscn").instantiate())
		queue_free()
	opening = true
	is_open *= -1 
	if is_open == 1: autoclose.start()
	collider.disabled = true
	rotations_applied = 0
	audioplay.play(2)


func _on_auto_close_timeout() -> void:
	opening = true
	is_open *= -1 
	collider.disabled = true
	rotations_applied = 0
