extends Area2D


func _on_body_entered(body: Node2D) -> void:
	# slow down game
	Engine.time_scale = 0.5
	# make player fall off map
	body.get_node("CollisionShape2D").queue_free()
	# show game over screen
	GameManager.game_over()
	# set games status to not running
	GameManager.game_running = false


# listen for player restarting game
func _input(event):
	if event.is_action("reset") and not GameManager.game_running:
		# set game back to normal speed
		Engine.time_scale = 1
		# restart game
		get_tree().reload_current_scene()
		# set games status to running
		GameManager.game_running = true
