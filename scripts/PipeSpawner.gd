extends Node2D
@export var pipe: PackedScene = preload("res://Scenes/pipe.tscn")


func _on_timer_timeout() -> void:
	
	var Pipe_Spawner = pipe.instantiate()
	Pipe_Spawner.position = Vector2(160, randf_range(-30.0, 50.0))
	add_child(Pipe_Spawner)#needs to be in func
