extends Area2D

func aparecer_en_otro_lado():
	# Calcula una posición aleatoria ajustada a tu tam_celda (64)
	var columnas = int(get_viewport_rect().size.x / 64)
	var filas = int(get_viewport_rect().size.y / 64)
	
	global_position = Vector2(
		randi() % columnas * 64 + 32, # +32 para centrar en la celda
		randi() % filas * 64 + 32
	)
