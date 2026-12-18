extends Node
var score = 0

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


func _on_hud_start_game() -> void:
	pass # Replace with function body.

func _on_pipe_spawner_scored() -> void:
	score += 1
	$ScoreLabel.text = "SCORE: " + str(score)
