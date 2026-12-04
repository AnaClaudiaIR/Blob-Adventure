extends GridContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	aparecer()

func aparecer() -> void:
	await get_tree().create_timer(7.0).timeout
	
	visible = true
