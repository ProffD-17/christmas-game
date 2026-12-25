extends Area2D


func _on_body_entered(_body) -> void:
	var player = get_tree().root.get_node("Game/Player")
	player.damage_player( self)
