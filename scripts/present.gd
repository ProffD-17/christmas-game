extends Area2D

@onready var game_manager: Node = %GameManager


func _on_body_entered(body: Node2D) -> void:
	print("Get present")
	game_manager.increment_score()
	queue_free()
