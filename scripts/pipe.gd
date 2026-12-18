extends Area2D
signal hit
var speed = 60
signal scored


func _process(delta: float) -> void:
	position.x -= speed * delta


func _on_body_entered(body: Node2D) -> void:
	hit.emit()
	
	
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()




func _on_score_body_entered(body: Node2D) -> void:
	scored.emit()
