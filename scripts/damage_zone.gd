extends Area2D

# deal one damage to the player
func damage_player():
	# take health point from player
	GameManager.player_health -= 1
	# play hit animation
	GameManager.taking_damage = true
	# TODO: make player take knockback


func _on_body_entered(_body) -> void:
	damage_player()
