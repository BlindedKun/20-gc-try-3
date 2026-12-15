extends Area2D
signal hit
var speed = 60

func _process(delta: float) -> void:
	position.x -= speed * delta


func _on_body_entered(body: Node2D) -> void:
	hit.emit()
