extends CharacterBody2D

@export var speed_margin: float = 40.0        # How close chaser stays to your max speed
@export var min_chaser_speed: float = 380.0   # Minimum speed (higher than player's min speed)
@export var capture_distance: float = 65.0    # Physical crash distance -> Game Over

var target_player: Node2D = null
var current_speed: float = 0.0
var distance_to_player: float = 0.0

func _physics_process(delta: float) -> void:
	if not target_player:
		return
	
	distance_to_player = global_position.distance_to(target_player.global_position)
	
	# 1. Physical Collision Check (Busted)
	if distance_to_player <= capture_distance:
		print("🚨 GAME OVER - BUSTED! The chaser rammed you!")
		get_tree().reload_current_scene()
		return
	
	# 2. Adaptive Chaser Speed
	var player_speed: float = target_player.current_speed
	var target_speed: float = max(player_speed - speed_margin, min_chaser_speed)
	
	current_speed = move_toward(current_speed, target_speed, 500.0 * delta)
	
	# 3. Steering towards player
	var direction_to_player := (target_player.global_position - global_position).normalized()
	var target_angle := direction_to_player.angle() + PI / 2
	rotation = rotate_toward(rotation, target_angle, 3.2 * delta)
	
	velocity = Vector2.UP.rotated(rotation) * current_speed
	move_and_slide()
