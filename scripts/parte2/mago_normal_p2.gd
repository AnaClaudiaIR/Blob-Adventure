extends Sprite2D

@onready var pregunta: Label = $Pregunta
@onready var opciones: GridContainer = $Opciones


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mover()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func mover() -> void:
	var tween = create_tween()
	
	tween.tween_callback(func(): flip_h = true)
	tween.tween_interval(3.5)
	tween.tween_callback(func(): flip_h = false)
	
	await tween.finished
