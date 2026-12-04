extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mover()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func mover() -> void:
	var tween = create_tween()
	
	var posDestino1 = position + Vector2(0,160)
	tween.tween_property(self, "position", posDestino1, 3.5) #moverse hacia abajo
	
	var acercar = scale *2.3
	
	tween.parallel().tween_property(self, "scale", acercar, 3.5) #ir agrandandose para parecer que se va acercando
