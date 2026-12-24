extends CharacterBody2D

# constants
const SPEED = 90
const JUMP_VELOCITY = -300.0

# get animated sprite
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# get player jump sound
@onready var jump_sound: AudioStreamPlayer = $Jump

# player health
func _process(delta: float) -> void:
	# end game if player has no health
	if GameManager.player_health <= 0 and GameManager.player_alive:
		print("called player death")
		GameManager.player_alive = false
		GameManager.player_death()
	else:
		# update players health bar
		pass


# player movement and animations
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sound.play()

	# Get the input direction and handle the movement/deceleration
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		# change sprite to face movement direction
		if direction > 0:
			animated_sprite.flip_h = false
		else:
			animated_sprite.flip_h = true
			
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	# change animations
	if is_on_floor():
		if direction == 0:
			# not moving so play idle
			animated_sprite.play("idle")
		else:
			# moving but on ground so play run
			animated_sprite.play("run")
	else:
		# handle in air animation
		if velocity.y >= 0:
			animated_sprite.play("rise")
		else:
			animated_sprite.play("fall")

	move_and_slide()
	
