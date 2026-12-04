extends Sprite2D

func _ready() -> void:
	visible = true
	mover()

func _process(delta: float) -> void:
	pass

func mover() -> void:
	var tween = create_tween()
	
	var posDestino1 = position + Vector2(550,0)
	tween.tween_property(self, "position", posDestino1, 4)

func desaparecer() -> void:
	visible = false
