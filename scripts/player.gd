extends CharacterBody2D


var speed : int = 300

var running : bool = false

@onready var whatt := ($Whatt as Sprite2D)

var stamina : float = 100
@onready var stamina_bar := ($ProgressBar as ProgressBar)

@onready var vars = get_node("/root/global")
@onready var spawn_pos = position

@onready var  death_audio := ($DeathAudio as AudioStreamPlayer2D)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("run"):
		running = true
	if event.is_action_released("run"):
		running = false


func _physics_process(delta: float) -> void:
	stamina_bar.value = stamina
	if running:
		stamina -= 0.1
		speed = 450
	else:
		stamina += 0.05
		speed = 300
	stamina = clamp(stamina, 0, 100)
	if stamina == 0:
		running = false
	vars.player_position = global_position
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direction:
		velocity.x = direction.x * speed
		velocity.y = direction.y * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.y = move_toward(velocity.y, 0, speed)
	
	move_and_slide()
	


func _on_death_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("MyHorror"): 
		position = spawn_pos
		whatt.show()
		death_audio.play(0.7)


func _on_death_audio_finished() -> void:
	whatt.hide()
