extends Sprite2D


func _ready() -> void:
	movimiento()

func movimiento() -> void:
	#await get_tree().create_timer(15.0).timeout
	
	var tween = create_tween()
	
	var posDestino1 = position + Vector2(0, -420)
	tween.tween_property(self, "position", posDestino1, 2.5)

	await tween.finished
	
	await get_tree().create_timer(13).timeout
	get_tree().change_scene_to_file("res://scenes/parte1.3/parte_1.3.tscn")
	

	
