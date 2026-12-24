extends Area2D

@onready var timer: Timer = $Timer


func _on_body_entered(body: Node2D) -> void:
	print("You died")
	# slow down game
	Engine.time_scale = 0.5
	# make player fall off map
	body.get_node("CollisionShape2D").queue_free()
	# play death sound
	body.get_node("GameOver").play()
	# respawn after delay
	timer.start()



func _on_timer_timeout() -> void:
	# set game back to normal speed
	Engine.time_scale = 1
	# restart game
	get_tree().reload_current_scene()
