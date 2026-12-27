extends CharacterBody2D

const CombatUtilities = preload("res://scripts/combat_utilities.gd")

var direction = 1
const SPEED = 60
const STARTER_HEALTH = 3
var gingerbread_man_health: int = STARTER_HEALTH
@export var just_hit: bool = false

@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


# handle gingerbread man movement
func _physics_process(delta: float) -> void:
	# gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# gingerbread man should not do normal movement in air only movement applied by knockback
	# handle smime bouncing off walls
	if ray_cast_left.is_colliding():
		direction = 1
		animated_sprite.flip_h = false
	elif ray_cast_right.is_colliding():
		direction = -1
		animated_sprite.flip_h = true
	
	# dont reset velocity if just hit or in air or dying
	if is_on_floor() and not just_hit and not (animated_sprite.animation == "death" and animated_sprite.is_playing()):
		# move
		velocity.x = SPEED * direction
	
	# stop gingerbread_man from sliding when dying
	if is_on_floor() and not just_hit and animated_sprite.animation == "death" and animated_sprite.is_playing():
		velocity.x = 0
	
	move_and_slide()
	
	# reset just hit after moved
	just_hit = false


func _process(_delta: float) -> void:
	# handle animations
	# play idle if not being hit
	if not ((animated_sprite.animation == "hit" or animated_sprite.animation == "death") and animated_sprite.is_playing()):
		animated_sprite.play("run")


func take_damage(attacker):
	# dissable combos by making gingerbread man only take damage when it isnt currently taking knockback( in the air)
	if not is_on_floor():
		return
	# play hurt animation
	animated_sprite.play("hit")
	# take knockback
	CombatUtilities.apply_knockback(self, attacker)
	# take away health point
	var damage = 1
	if attacker.get("attack_damage") != null:
		damage = attacker.attack_damage
	gingerbread_man_health -= damage
	# check for death
	if gingerbread_man_health <= 0:
		death()


func death():
	# play death animation
	animated_sprite.play("death")
	await animated_sprite.animation_finished
	# delete gingerbread man from game
	queue_free()
