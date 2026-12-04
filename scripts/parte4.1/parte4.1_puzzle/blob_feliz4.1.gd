extends Sprite2D

func mover() -> void:
	visible = true
	await get_tree().create_timer(2).timeout
	
	var tween = create_tween()
	var posDestino1 = position + Vector2(1200,0)
	tween.tween_property(self, "position", posDestino1, 4)
	await tween.finished
	
	get_tree().change_scene_to_file("res://scenes/parte5/parte5.tscn")
