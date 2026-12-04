extends Sprite2D

func _ready() -> void:
	visible = true
	aparecer()

func aparecer() -> void:
	await get_tree().create_timer(4.5).timeout
	
	visible = false
	
	await get_tree().create_timer(3.0).timeout
	
	#visible = true
