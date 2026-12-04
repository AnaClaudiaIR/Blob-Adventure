extends Sprite2D


func _ready() -> void:
	movimiento()

func movimiento() -> void:
	#await get_tree().create_timer(15.0).timeout
	
	var tween = create_tween()
	
	var posDestino1 = position + Vector2(1500,0)
	tween.tween_property(self, "position", posDestino1, 6)
	await tween.finished
	get_tree().change_scene_to_file("res://scenes/parte2/parte_2.tscn")
