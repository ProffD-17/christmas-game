extends Area2D

# 
func kill_player() -> void:
	# set players health to 0
	GameManager.player_health = 0


func _on_body_entered(body: Node2D) -> void:
	kill_player()


# listen for player restarting game
func _input(event):
	if event.is_action("reset") and not GameManager.game_running:
		GameManager.reset_game()
