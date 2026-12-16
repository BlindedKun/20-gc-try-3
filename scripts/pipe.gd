extends Area2D
signal hit
var speed = 60
@onready var timer: Timer = $Timer


func _process(delta: float) -> void:
	position.x -= speed * delta


func _on_body_entered(body: Node2D) -> void:
	timer.start()
	body.get_node("CollisionShape2D").queue_free()
func _on_timer_timeout() -> void:
	
	get_tree().reload_current_scene()
	
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
