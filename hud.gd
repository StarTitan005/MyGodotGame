extends Control

@onready var proximity_bar: ProgressBar = $CanvasLayer/ProximityBar
@onready var speed_label: Label = $CanvasLayer/SpeedLabel

var player: Node2D = null
var chaser: Node2D = null

func _process(_delta: float) -> void:
	if player:
		# Display current speed in KM/H equivalent
		var kmh: int = int(player.current_speed * 0.15)
		speed_label.text = "SPEED: " + str(kmh) + " KM/H"
	
	if player and chaser:
		# Update distance progress bar dynamically
		var dist: float = chaser.distance_to_player
		proximity_bar.value = dist
		
		# Change bar color or text based on physical gap
		if dist < 150:
			proximity_bar.modulate = Color.RED # Critical Danger
		elif dist < 300:
			proximity_bar.modulate = Color.YELLOW # Warning Zone
		else:
			proximity_bar.modulate = Color.GREEN # Safe Zone
