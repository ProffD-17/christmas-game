extends Node

var score = 0

@onready var score_label: Label = $UI/CanvasLayer/ScoreLabel
@onready var game_manager: Node = %GameManager


func increment_score():
	score += 1
	print(score)
	# update players score gui
	score_label.text = "Score: " + str(game_manager.score)
