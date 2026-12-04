extends Sprite2D


func _ready() -> void:
	mover()

func _process(delta: float) -> void:
	pass

func mover() -> void:
	var tween = create_tween()
	
	var posDestino1 = position + Vector2(670,0)
	tween.tween_property(self, "position", posDestino1, 3)
	
	await get_tree().create_timer(7).timeout
	
	get_tree().change_scene_to_file("res://scenes/parte4.1/parte4.1.tscn")
