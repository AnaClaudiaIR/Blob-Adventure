extends Sprite2D

func _ready() -> void:
	movimiento()

func movimiento() -> void:
	await get_tree().create_timer(15.0).timeout
	
	var tween = create_tween()
	
	var posDestino1 = position + Vector2(0, 150)
	tween.tween_property(self, "position", posDestino1, 0.75)
	
	var posDestino2 = position + Vector2(450, 100)
	tween.tween_property(self, "position", posDestino2, 5)
	
	await tween.finished
	get_tree().change_scene_to_file("res://scenes/parte1.2/parte_1.2.tscn")
	
