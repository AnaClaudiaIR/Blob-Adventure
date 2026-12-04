extends ColorRect

func _ready() -> void:
	#empezar tiempo para que se quite
	await get_tree().create_timer(1.5).timeout
	
	#crear efecto transicion fade out
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 2)
	
	#se quita el cuadrito al acabar
	await tween.finished
	queue_free()
