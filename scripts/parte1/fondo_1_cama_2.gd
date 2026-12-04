extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#empezar tiempo para que se quite
	await get_tree().create_timer(7).timeout
	
	#crear efecto transicion fade out
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0)
	
	#se quita el cuadrito al acabar
	await tween.finished
	queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
