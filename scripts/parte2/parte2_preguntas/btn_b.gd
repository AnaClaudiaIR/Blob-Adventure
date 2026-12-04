extends Button


func _ready() -> void:
	visible = false
	aparecer()

func aparecer() -> void:
	await get_tree().create_timer(7.0).timeout
	
	visible = true
	
	#await get_tree().create_timer(3.0).timeout
	#
	#visible = false
