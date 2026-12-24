extends Area2D


func _on_body_entered(body: Node2D) -> void:
	print("Get present")
	GameManager.increment_score()
	queue_free()
