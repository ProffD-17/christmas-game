extends Area2D

# deal one damage to the player
func damage_player():
	GameManager.player_health -= 1
	print("Health: " + str(GameManager.player_health))


func _on_body_entered(body: Node2D) -> void:
	damage_player()
