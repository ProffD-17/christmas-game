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
	 
	# move
	position.x += SPEED * direction * delta


func take_damage():
	# play hurt animation
	# take knockback
	pass


func slime_death():
	# play death animation
	# delete slime from game
	pass
