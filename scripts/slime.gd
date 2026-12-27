extends CharacterBody2D

const CombatUtilities = preload("res://scripts/combat_utilities.gd")

var direction = 1
const SPEED = 60
const SLIME_STARTER_HEALTH = 1
var slime_health = SLIME_STARTER_HEALTH
@export var just_hit: bool = false

@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


# handle slime movement
func _physics_process(delta: float) -> void:
	# gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# slime should not do normal movement in air only movement applied by knockback
	# handle smime bouncing off walls
	if ray_cast_left.is_colliding():
		direction = 1
		animated_sprite.flip_h = false
	elif ray_cast_right.is_colliding():
		direction = -1
		animated_sprite.flip_h = true
	
	if is_on_floor() and not just_hit:
		print("on floor")
		# move
		velocity.x = SPEED * direction
	
	move_and_slide()
	
	just_hit = false


func _process(_delta: float) -> void:
	# handle animations
	# play idle if not being hit
	if not (animated_sprite.animation == "hit" and animated_sprite.is_playing()):
		animated_sprite.play("idle")


func take_damage(attacker):
	# dissable combos by making slime only take damage when it isnt currently taking knockback( in the air)
	if not is_on_floor():
		return
	# play hurt animation
	animated_sprite.play("hit")
	# take knockback
	CombatUtilities.apply_knockback(self, attacker)


func slime_death():
	# play death animation
	# delete slime from game
	pass
