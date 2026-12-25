extends CharacterBody2D

# constants
const SPEED = 90
const JUMP_VELOCITY = -300.0

# get animated sprite
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# get player jump sound
@onready var jump_sound: AudioStreamPlayer = $Jump

const KNOCKBACK_SRENGTH_X = 75
const KNOCKBACK_STRENGTH_Y = 100

# deal one damage to the player
func damage_player():
	# take health point from player
	GameManager.player_health -= 1
	# play hit animation
	animated_sprite.play("hit")
	# make player take knockback
	# get knockback direction
	if animated_sprite.flip_h: # facing left THIS MIGHT WORK BECAUSE IDLE ANIMATION FACES RIGHT AND PLAYER COULD BE HIT FROM BEHIND
		# move right
		velocity.x += KNOCKBACK_SRENGTH_X
	else: # facing right
		# move left
		velocity.x -= KNOCKBACK_SRENGTH_X
	# slight upwards hit
	velocity.y -= KNOCKBACK_STRENGTH_Y


# player movement and animations
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	
	# player movement
	# dont let player move or change animation when being hit
	if not (animated_sprite.animation == "hit" and  animated_sprite.is_playing()): 
		# Handle jump.
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY
			jump_sound.play()
		
		# Get the input direction and handle the movement/direction
		var direction := Input.get_axis("move_left", "move_right")
		if direction:
			# change sprite to face movement direction
			if direction > 0:
				animated_sprite.flip_h = false
			else:
				animated_sprite.flip_h = true
			# set speed
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			
		# change animatiomn
		if is_on_floor():
			if direction == 0:
				# not moving so play idle
				animated_sprite.play("idle")
				print("playing idle")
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
	
