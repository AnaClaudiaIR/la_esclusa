extends Node2D

var activaciones: int = 0
var baterias: int = 0
var dron: int = 0
var terminado: bool = false
var activo: bool = false
var tiempo: float = 30.0
@onready var lbl_tiempo = $Tiempo

func _ready() -> void:
	for bateria: Area2D in [$BateriaA, $BateriaB, $BateriaC,$BateriaD, $BateriaE]:
		bateria.body_entered.connect(_recoger_bateria.bind(bateria))
	
	var dronObj = $Dron
	$Salida.body_entered.connect(_dron_toca_salida)
	_actualizar_marcador()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("reiniciar"):
		get_tree().reload_current_scene()

func _on_sensor_body_entered(cuerpo: Node2D) -> void:
	if terminado or activaciones > 0:
		return
	if cuerpo != $Jugador:
		return
	if baterias < 3:
		$Estado.text = "Necesitas al menos 3 baterías para abrir la puerta. Te faltan %d baterías." %[3-baterias]
		return
	activaciones += 1
	activo = true
	$Puerta/Forma.set_deferred("disabled", true)
	$Puerta.hide()
	$Estado.text = "%s ha activado el sensor." % cuerpo.name
	_actualizar_marcador()

func _recoger_bateria(_cuerpo: Node2D, bateria: Area2D) -> void:
	if terminado:
		return
	bateria.queue_free()
	baterias += 1
	$Estado.text = "Batería recogida."
	_actualizar_marcador()

func _dron_toca_salida(cuerpo: Node2D) -> void:
	if cuerpo == $Dron and dron < 1:
		dron += 1
		_actualizar_marcador()

func _process(delta: float) -> void:
	if activo and not terminado:
		tiempo -= delta
		_actualizar_marcador()
		if tiempo <= 0:
			tiempo = 0
			_fin_de_partida()

func _fin_de_partida() -> void:
	terminado = true
	activo = false
	$Estado.text = "Fin de la partida. PUlsa R para repetir."
	$Jugador.set_physics_process(false)
	$Dron.set_physics_process(false)
	$Dron2.set_physics_process(false)
	
func _on_salida_body_entered(_cuerpo: Node2D) -> void:
	if terminado:
		return
	if baterias < 5:
		$Estado.text = "Te faltan %d baterías. Recógelas y vuelve a entrar." %[5-baterias]
		return
	if dron < 1:
		$Estado.text = "Te falta llevar a Nano a la salida."
		return	
	terminado = true
	$Estado.text = "Entrega completada. Pulsa R para repetir."

func _actualizar_marcador() -> void:
	$Marcador.text = "Baterías %d/5     ·     Activaciones %d      ·      Nano %d" % [baterias, activaciones, dron]
	lbl_tiempo.text = "TIEMPO RESTANTE: %d" %ceil(tiempo)
