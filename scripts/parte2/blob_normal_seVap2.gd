extends Sprite2D

@onready var pasar = $".."

var siPuede: bool = false

func _ready() -> void:
	mover()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func mover() -> void:
	visible = false
	
	var tween = create_tween()
	var posDestino1 = position + Vector2(0,160)
	tween.tween_property(self, "position", posDestino1, 2)
