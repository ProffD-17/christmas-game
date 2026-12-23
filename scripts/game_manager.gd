extends Node

var score = 0

@onready var score_label: Label = get_tree().current_scene.get_node("UI/CanvasLayer/ScoreLabel")


func increment_score():
	score += 1
	print(score)
	# update players score gui
	score_label.text = "Score: " + str(score)
