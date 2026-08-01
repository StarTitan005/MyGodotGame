extends Node2D

func _draw() -> void:
	# 1. Fill background with dark asphalt grey
	var dark_asphalt := Color(0.12, 0.12, 0.14, 1.0)
	draw_rect(Rect2(-10000, -10000, 20000, 20000), dark_asphalt)
	
	# 2. Draw thick, high-contrast white/grey grid lines
	var grid_size := 150
	var line_color := Color(0.6, 0.6, 0.65, 0.8) # Bright grid lines
	
	for x in range(-5000, 5000, grid_size):
		draw_line(Vector2(x, -5000), Vector2(x, 5000), line_color, 4.0)
	for y in range(-5000, 5000, grid_size):
		draw_line(Vector2(-5000, y), Vector2(5000, y), line_color, 4.0)

func _process(_delta: float) -> void:
	# Forces Godot to redraw the grid frame-by-frame
	queue_redraw()
