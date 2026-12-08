extends CharacterBody2D

var direccion: float = 1.0

func _ready() -> void:
	$Area2D.body_entered.connect(_on_area_body_entered)

func _physics_process(_delta: float) -> void:
	if position.y >= 470.0:
		direccion = -1.0
	elif position.y <= 250.0:
		direccion = 1.0
	velocity = Vector2(0, direccion * 115.0)
	move_and_slide()

func _on_area_body_entered(cuerpo: Node2D) -> void:
	if cuerpo.name == "Jugador" and not get_parent().terminado:
		get_parent()._fin_de_partida()
