extends CharacterBody2D

@export var rapidez: float = 240.0

func _physics_process(_delta: float) -> void:
	var direccion := Input.get_vector("MOVE_LEFT", "MOVE_RIGHT", "MOVE_UP", "MOVE_DOWN")
	velocity = direccion * rapidez
	move_and_slide()
