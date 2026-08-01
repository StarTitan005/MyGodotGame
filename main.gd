extends Node2D

@onready var player_car = $PlayerCar
@onready var chaser_car = $ChaserCar
@onready var hud = $HUD

func _ready() -> void:
	if chaser_car and player_car:
		chaser_car.target_player = player_car
	
	if hud:
		hud.player = player_car
		hud.chaser = chaser_car
