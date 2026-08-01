extends Area2D

@export var speed_penalty: float = 400.0 # Speed dropped on contact

func _ready() -> void:
	# Connect collision signal
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	print("Something touched the oil slick: ", body.name)
	
	# Check if the colliding node is the PlayerCar or has current_speed
	if body.name == "PlayerCar" or "current_speed" in body:
		print("💥 HIT OIL SLICK! Speed penalty applied!")
		body.current_speed = max(body.min_speed, body.current_speed - speed_penalty)
		queue_free() # Remove the slick from the world
