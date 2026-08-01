extends CharacterBody2D

# Engine parameters (Pixels per second)
@export var min_speed: float = 200.0    # Floor speed (Chaser catches you if you stay here)
@export var max_speed: float = 1200.0   # Top speed ceiling
@export var acceleration: float = 500.0
@export var brake_decel: float = 800.0
@export var turn_speed: float = 3.2     # How fast the car rotates

var current_speed: float = 200.0

func _physics_process(delta: float) -> void:
	# 1. Throttle & Braking
	if Input.is_action_pressed("accelerate"):
		current_speed += acceleration * delta
	elif Input.is_action_pressed("brake"):
		current_speed -= brake_decel * delta * 1.5
	else:
		# Gradually return to the minimum floor speed
		current_speed -= brake_decel * delta * 0.5
	
	# Keep speed locked between minimum floor and top ceiling
	current_speed = clamp(current_speed, min_speed, max_speed)
	
	# 2. Steering (A/D or Left/Right arrows)
	var steer_dir: float = 0.0
	if Input.is_action_pressed("steer_right"):
		steer_dir += 1.0
	if Input.is_action_pressed("steer_left"):
		steer_dir -= 1.0
	
	# Rotate the car body in radians
	rotation += steer_dir * turn_speed * delta
	
	# 3. Drive in the exact direction the car is facing
	# Vector2.UP points towards the top of the sprite
	velocity = Vector2.UP.rotated(rotation) * current_speed
	
	move_and_slide()
