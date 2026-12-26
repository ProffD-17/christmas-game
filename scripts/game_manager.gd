extends Node

var score: int = 0

const KNOCKBACK_SRENGTH_X = 75
const KNOCKBACK_STRENGTH_Y = -100 # -ive to go up

@export var game_running: bool = true

# keep track of players health
const PLAYER_STARTER_HEALTH = 3
# make a signal for when the players health is changed
signal health_changed(new_health)
@export var player_health: int = PLAYER_STARTER_HEALTH:
	set(value):
		player_health = value
		health_changed.emit(player_health)
		check_for_death()
		
@export var player_alive: bool = true

const GAME_OVER_UI = preload("res://scenes/game_over_screen.tscn")

# update players score by 1
func increment_score():
	score += 1
	# update players score gui
	var score_label: Label = get_tree().current_scene.get_node("UI/CanvasLayer/ScoreLabel")
	score_label.text = "Score: " + str(score)


# check the players health when it is updated
func check_for_death():
	if player_health <= 0:
		player_death()


# execute logic for players death
func player_death():
	# slow down game
	Engine.time_scale = 0.5
	# make player fall off map
	var player = get_tree().root.get_node("Game/Player")
	var player_collision_shape = player.get_node("CollisionShape2D")
	player_collision_shape.queue_free()
	# set games status to not running
	game_running = false
	game_over()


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


# take a health from the player and play the hit animation
func damage_player():
	player_health -= 1


func reset_game():
	# set game back to normal speed
	Engine.time_scale = 1
	# restart game
	get_tree().reload_current_scene()
	# set games status to running
	GameManager.game_running = true
	GameManager.player_alive = true
	GameManager.player_health = PLAYER_STARTER_HEALTH
