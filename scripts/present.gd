extends Area2D


func _on_body_entered(_body) -> void:
	GameManager.increment_score()
	queue_free()
