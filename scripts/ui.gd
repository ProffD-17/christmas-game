extends Control

# player health bar
func _ready() -> void:
	GameManager.health_changed.connect(update_health_bar)
	update_health_bar(GameManager.player_health)


# update the players health bar ui
func update_health_bar(health):
	var health_bar = $CanvasLayer/HealthBar
	health_bar.value = health
	
