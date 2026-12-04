extends Sprite2D


func _ready() -> void:
	mover()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func mover() -> void:
	var tween = create_tween()
	
	var posDestino1 = position + Vector2(1500,0)
	tween.tween_property(self, "position", posDestino1, 6)
	get_tree().change_scene_to_file("res://scenes/parte4/parte4.tscn")
