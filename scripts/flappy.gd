extends CharacterBody2D
const GRAVITY = 600 #pushes bird down
const MAX_VEL = 50 #pushes bird down
const FLAP_SPEED = 30 #jump height
var flying : bool = false # checks if bird is flying
var falling: bool = false #checks if bird hit obstacle
const START_POS = Vector2(67,76) # bird start position
const JUMP_VELOCITY = -200.0
const SPEED = 300.0

func _ready() -> void:
	reset()

func reset():#resets all when game starts
	flying = false 
	falling = false
	position = START_POS
	set_rotation(0)


func _physics_process(delta: float) -> void: #handles speed and gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept"):
		velocity.y = JUMP_VELOCITY
		set_rotation(deg_to_rad(velocity.y * 0.05))
		$AnimatedSprite2D.play()
	rotation = deg_to_rad(clamp(velocity.y * 0.11, -25, 70))
	
	
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED

	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
