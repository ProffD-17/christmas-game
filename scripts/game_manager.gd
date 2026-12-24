extends Node

var score = 0

@onready var score_label: Label = get_tree().current_scene.get_node("UI/CanvasLayer/ScoreLabel")

@export var game_running: bool = true

const GAME_OVER_UI = preload("res://scenes/game_over_screen.tscn")

func increment_score():
	score += 1
	print(score)
	# update players score gui
	score_label.text = "Score: " + str(score)



# show game over ui
func game_over():
	# get the ui canvas node
	var game_node: Node2D = get_tree().root.get_node("Game")
	var ui_canvas: CanvasLayer = game_node.get_node("UI/CanvasLayer")
	# make a new screen
	var game_over_screen = GAME_OVER_UI.instantiate()
	ui_canvas.add_child(game_over_screen)
	# play sound
	var game_over_sound: AudioStreamPlayer = game_over_screen.get_node("GameOverSound")
	game_over_sound.play()
	
