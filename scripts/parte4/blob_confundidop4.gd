extends Sprite2D


func _ready() -> void:
	mover()

func _process(delta: float) -> void:
	pass

func mover() -> void:
	visible = false
	
	var tween = create_tween()
	var pos_destino_1 = position + Vector2(670, 0)
	
	tween.tween_property(self, "position", pos_destino_1, 3.0)
	await tween.finished

	visible = true
	await get_tree().create_timer(2).timeout
	
	visible = false
