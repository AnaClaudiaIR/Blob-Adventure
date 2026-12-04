extends Sprite2D

func _ready() -> void:
	visible = false
	aparecer()

func aparecer() -> void:
	await get_tree().create_timer(4.5).timeout
	
	visible = true
	
	await get_tree().create_timer(5.0).timeout
	
	#visible = false
