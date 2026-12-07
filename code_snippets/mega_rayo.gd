extends Node2D
# ============================================================
#  MEGA RAYO (habilidad 2: E / botón Y) - estilo "kamehameha"
#  El robot carga un instante y suelta un rayo enorme en línea
#  recta que daña a todos los virus que toca durante ~1 segundo.
# ============================================================

var robot: Node2D = null
var direccion := Vector2.RIGHT
var largo := 780.0
var ancho := 46.0
var dano_por_toque := 9.0
var carga := 0.35          # segundos de carga antes de disparar
var duracion := 1.1

var _t := 0.0
var _tick := 0.0


func _ready() -> void:
	z_index = 15
	Audio.sfx("escudo", 0.55)


func _process(delta: float) -> void:
	_t += delta
	if robot and is_instance_valid(robot):
		global_position = robot.global_position + Vector2(0, -8)
	if _t >= carga:
		_tick -= delta
		if _tick <= 0.0:
			_tick = 0.1
			_danar()
		if _t - delta < carga:
			Audio.sfx("jefe", 2.2)
			var isla := get_tree().get_first_node_in_group("isla")
			if isla:
				isla.sacudir(7.0)
	if _t >= carga + duracion:
		queue_free()
	queue_redraw()


func _danar() -> void:
	var a := global_position
	var b := a + direccion * largo
	for v in get_tree().get_nodes_in_group("virus"):
		if v.get("muerto"):
			continue
		var p: Vector2 = v.global_position
		var cerca := Geometry2D.get_closest_point_to_segment(p, a, b)
		if p.distance_to(cerca) <= ancho * 0.5 + 30.0:
			v.recibir_dano(dano_por_toque, direccion * 0.3)


func _draw() -> void:
	var fin := direccion * largo
	if _t < carga:
		# carga: una bola de energía que crece
		var k := _t / carga
		draw_circle(direccion * 30, 10 + 22 * k, Color(0.37, 0.88, 1.0, 0.35 + 0.4 * k))
		draw_circle(direccion * 30, 6 + 12 * k, Color(1, 1, 1, 0.9))
		return
	var vida := 1.0 - clampf((_t - carga - duracion + 0.25) / 0.25, 0.0, 1.0)
	var w := ancho * vida * (1.0 + 0.12 * sin(_t * 40.0))
	draw_line(Vector2.ZERO, fin, Color(0.37, 0.88, 1.0, 0.25), w * 2.0)
	draw_line(Vector2.ZERO, fin, Color(0.37, 0.88, 1.0, 0.85), w)
	draw_line(Vector2.ZERO, fin, Color(1, 1, 1, 0.95), w * 0.4)
	draw_circle(direccion * 30, w * 0.9, Color(0.75, 0.97, 1.0, 0.95))
	draw_circle(fin, w * 0.6, Color(0.37, 0.88, 1.0, 0.7))
