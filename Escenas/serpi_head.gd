extends CharacterBody2D

@export var tam_celda: int = 64
@export var intervalo_movimiento: float = 0.15 

var tiempo_transcurrido: float = 0.0
var direccion: Vector2 = Vector2.RIGHT
var siguiente_direccion: Vector2 = Vector2.RIGHT
var esta_viva: bool = true

var historial_posiciones: Array = []
var segmentos: Array = []
@export var segmento_escena: PackedScene

func _ready():
	historial_posiciones.append(position)

func _process(delta):
	if not esta_viva: return

	# Captura de inputs según tu project.godot [cite: 6]
	if Input.is_action_just_pressed("up") and direccion != Vector2.DOWN:
		siguiente_direccion = Vector2.UP
	elif Input.is_action_just_pressed("down") and direccion != Vector2.UP:
		siguiente_direccion = Vector2.DOWN
	elif Input.is_action_just_pressed("left") and direccion != Vector2.RIGHT:
		siguiente_direccion = Vector2.LEFT
	elif Input.is_action_just_pressed("right") and direccion != Vector2.LEFT:
		siguiente_direccion = Vector2.RIGHT

	tiempo_transcurrido += delta

	if tiempo_transcurrido >= intervalo_movimiento:
		direccion = siguiente_direccion
		ejecutar_paso()
		tiempo_transcurrido = 0.0

func ejecutar_paso():
	# 1. ACTUALIZAR ROTACIÓN
	# direccion.angle() devuelve el ángulo en radianes de la dirección actual.
	# Godot considera que 0 radianes es hacia la DERECHA.
	rotation = direccion.angle()

	# 2. LÓGICA DE POSICIÓN
	historial_posiciones.insert(1, position)
	
	var colision = move_and_collide(direccion * tam_celda)
	if colision:
		mortis()

	if historial_posiciones.size() > segmentos.size() + 1:
		historial_posiciones.pop_back()
	
	for i in range(segmentos.size()):
		segmentos[i].position = historial_posiciones[i + 1]

# Esta es la señal conectada desde el Area2D hijo de la cabeza
func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("fruta"):
		ganar_segmento()
		if area.has_method("aparecer_en_otro_lado"):
			area.aparecer_en_otro_lado()
	elif area.is_in_group("cuerpo"):
		mortis()

func ganar_segmento():
	var nuevo_seg = segmento_escena.instantiate()
	get_parent().add_child(nuevo_seg)
	# Lo colocamos en la última posición conocida
	nuevo_seg.position = historial_posiciones.back()
	segmentos.append(nuevo_seg)
	


func mortis():
	var error = get_tree().change_scene_to_file("res://Escenas/GameOver.tscn")
