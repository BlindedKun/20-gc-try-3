extends CharacterBody2D
const GRAVITY = 600 #pushes bird down
const MAX_VEL = 50 #pushes bird down
const FLAP_SPEED = 30 #jump height
var flying : bool = false # checks if bird is flying
var falling: bool = false #checks if bird hit obstacle
const START_POS = Vector2(100,400) # bird start position

func _ready() -> void:
	reset()

func reset():#resets all when game starts
	flying = false 
	falling = false
	position = START_POS
	set_rotation(0)


func _physics_process(delta: float) -> void: #handles speed and gravity
	if falling or flying:
		velocity.y += GRAVITY * delta
	
	if velocity.y > MAX_VEL:
		velocity.y = MAX_VEL
		if falling:
			set_rotation(deg_to_rad(velocity.y * 0.05))
			$AnimatedSprite2D.play()
		elif falling:
			$AnimatedSprite2D.stop()
		move_and_collide(velocity * delta)
	else:
		$AnimatedSprite2D.stop
		
func flap():
	velocity.y = FLAP_SPEED
