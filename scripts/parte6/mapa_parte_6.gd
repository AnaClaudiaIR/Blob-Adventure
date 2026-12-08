extends Node2D

var objetos: int = 0
@onready var ganar = $CanvasLayer/hasGanado

func _ready() -> void:
	for objeto: Area2D in [$Objeto1, $Objeto2, $Objeto3, $Objeto4, $Objeto5]:
		objeto.body_entered.connect(_recoger_objeto.bind(objeto))
	ganar.visible = false

func _recoger_objeto(_cuerpo: Node2D, objeto: Area2D) -> void:
	objeto.queue_free()
	objetos += 1
	_actualizar_marcador()

func _actualizar_marcador() -> void:
	$CanvasLayer/Marcador.text = "Objetos %d/5" % objetos

	if objetos >= 5:
		ganar.visible = true
