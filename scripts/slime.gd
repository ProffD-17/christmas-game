extends Node2D

var direction = 1
const SPEED = 60
const SLIME_STARTER_HEALTH = 1
var slime_health = SLIME_STARTER_HEALTH

@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# handle smime bouncing off walls
	if ray_cast_left.is_colliding():
		direction = 1
		animated_sprite.flip_h = false
	elif ray_cast_right.is_colliding():
		direction = -1
		animated_sprite.flip_h = true
	
	# handle animations
	# play idle if not being hit
	if not (animated_sprite.animation == "hit" and animated_sprite.is_playing()):
		animated_sprite.play("idle")
	 
	# move
	position.x += SPEED * direction * delta


func take_damage(attacker):
	# play hurt animation
	animated_sprite.play("hit")
	# take knockback
	pass


func slime_death():
	# play death animation
	# delete slime from game
	pass
