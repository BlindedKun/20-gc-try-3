extends Node

func _ready() -> void:
	$Gameover.hide()

func _on_pipe_spawner_hit() -> void:
	
	game_over()
	
func _on_ground_hit() -> void:
	game_over()
	
func game_over() -> void:
	$Gameover.show()
	get_tree().paused = true
	
	
	
	
func _on_gameover_restart() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
