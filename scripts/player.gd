extends CharacterBody2D

# constants
const SPEED = 90
const JUMP_VELOCITY = -300.0

# get animated sprite
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# get player jump sound
@onready var jump_sound: AudioStreamPlayer = $Jump

const KNOCKBACK_SRENGTH_X = 75
const KNOCKBACK_STRENGTH_Y = -100 # -ive to go up

# deal one damage to the player
func damage_player(damaging_object):
	# take health point from player
	GameManager.player_health -= 1
	# play hit animation
	animated_sprite.play("hit")
	# make player take knockback
	take_knockback(damaging_object)


# make the player take knockback away from what hit them
func take_knockback(damaging_object):
	# get knockback direction
	var player_position = self.global_position
	var damaging_object_position = damaging_object.global_position
	if player_position.x > damaging_object_position.x:
		# move to right
		velocity.x += KNOCKBACK_SRENGTH_X
	else: # this means if you hit the top you will be hit left MAYBE: change to move back in the direction of the players movement direction
		# move to left
		velocity.x -= KNOCKBACK_SRENGTH_X
	# apply vertical knockback
	velocity.y = KNOCKBACK_STRENGTH_Y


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
		# let punch finnish before other animations begin
		if animated_sprite.animation == "punch" and animated_sprite.is_playing():
			pass
		elif is_on_floor():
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


# handle player input that isnt movement
func _input(event):
	# punching
	if event.is_action_pressed("punch"):
		# dont let user punch wile they are punching
		if animated_sprite.animation == "punch" and animated_sprite.is_playing():
			print("already punching")
			return
		# play punch animation
		animated_sprite.play("punch")
		# check for enemies in damage zone
		var attack_area = $AttackArea
		var enemies = get_tree().root.get_node("Game/Enemies").get_children()
		for enemy in enemies:
			if enemy.get_node("Hitbox") in attack_area.get_overlapping_areas():
				# damage eneny
				print("enemy in attack area")
				pass
