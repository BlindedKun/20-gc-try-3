extends Node

func _ready() -> void:
	$Gameover.hide()

func _on_pipe_spawner_hit() -> void:
	print("main got hit")
	game_over()
	
func game_over() -> void:
	$Gameover.show()
	$Flappy.set_physics_process(false)
	
	
	
	
	
	
	
	
