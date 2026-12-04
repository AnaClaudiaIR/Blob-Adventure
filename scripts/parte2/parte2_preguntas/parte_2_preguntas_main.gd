extends Node2D

#Objetos para mostrar la pregunta y las opciones
@onready var pregunta: Label = $Pregunta
@onready var opciones: GridContainer = $Opciones

#Array que guarda los botones --> Cuando se carguen los mete aqui
var botones: Array[Button] = []
#constantes para mostrar las opciones
const letras = ["A: ", "B: ", "C: ", "D: "]

#Diccionario o mapa para guardar la pregunta, opciones y la respuesta correcta 
#según la posición en la que este en la lista de opciones
var preguntas: Array[Dictionary] = [
	{
		"pregunta": "1. ¿De qué serie es el sol de arriba?",
		"opciones": ["Teletubbies", "Doraemon", "Mickey Mouse", "Peppa Pig"],
		"correcta": 0
	},
	{
		"pregunta": "2. ¿Cuál es el álbum musical 
		de estudio más vendido de todos los tiempos en el mundo?",
		"opciones": ["Black in Black", "Thriller", "The Bodyguard", "The Dark Side of the Moon"],
		"correcta": 1
	},
	{
		"pregunta": "3. ¿Qué organulo celular se encarga de la 
		modificación postraduccional y clasificación de proteínas 
		destinadas a secreción?",
		"opciones": ["Proteasoma", "Mitocondria", "Retículo endoplásmico liso", "Aparato de Golgi"],
		"correcta": 3
	}
]

var preguntaActual: int = 0 #indice pregunta actual

func _ready() -> void:
	var i = 0
	#obtener las opciones del grid
	for opcion in opciones.get_children():
		if opcion is Button:
			botones.append(opcion) #añadirlo a la lusta
			opcion.pressed.connect(_on_boton_presionado.bind(i)) #opción que pulsó el juagdor
			i += 1
	
	#mostrar la pregunta según vaya recorriendo la lista
	mostrarPregunta(preguntaActual)

#Mostrar la pregunta según posición en la lista
func mostrarPregunta(indice: int) -> bool:
	#cuando haya acabado de mostrar todas las preguntas pasa a la siguiente escena
	if indice >= preguntas.size():
		pregunta.visible = false
		opciones.visible = false
		await get_tree().create_timer(3.0).timeout
		get_tree().change_scene_to_file("res://scenes/parte3/parte3.tscn")
		return true

	#mostrar preguntas y respuestas
	var datos = preguntas[indice] #datos según la posición en el diccionario
	pregunta.text = datos["pregunta"]

#mostrar las cuatro opciones
	for i in range(botones.size()):
		botones[i].text = letras[i] + datos["opciones"][i]
	return false

func _on_boton_presionado(elegido: int) -> void:
	var datos = preguntas[preguntaActual]
	
	#si es correcta pasa a la siguiente pregunta
	if elegido == datos["correcta"]:
		print("Bien")
		preguntaActual += 1
		mostrarPregunta(preguntaActual)
	else:
		#si es incorrecta sigue preguntando hasta acertar
		print("Mal")
