extends Node2D
# ============================================================
#  ZONA - el anillo rojo que se va cerrando por FASES.
#  Cada fase: ESPERA (la zona quieta, cuenta regresiva en el HUD)
#  y después CIERRA (se achica). Fuera del anillo el robot pierde vida.
#  Las fases se editan en datos/balance.json -> "zona_fases".
# ============================================================

signal fase_cambiada(estado: String, fase: int)   # estado: "espera" / "cierra" / "minima"

const RADIO_INICIAL := 744.0

var fases: Array = [
	{"espera": 20, "cierra": 10, "hasta": 0.78},
	{"espera": 15, "cierra": 10, "hasta": 0.58},
	{"espera": 15, "cierra": 10, "hasta": 0.38},
]
var dano := 14.0                  # vida por segundo fuera de la zona

var radio := RADIO_INICIAL        # radio actual
var radio_siguiente := RADIO_INICIAL
var fase := 0
var estado := "espera"
var restante := 0.0               # segundos que faltan para el próximo cambio
var activa := true

var _desde := RADIO_INICIAL
var _t := 0.0


func _ready() -> void:
	var b: Dictionary = Banco.balance
	if b.has("zona_fases"):
		fases = b["zona_fases"]
	dano = float(b.get("dano_fuera_zona", dano))
	_empezar_espera()


func _empezar_espera() -> void:
	if fase >= fases.size():
		estado = "minima"
		restante = 0.0
		radio_siguiente = radio
		fase_cambiada.emit(estado, fase)
		return
	estado = "espera"
	restante = float(fases[fase]["espera"])
	_desde = radio
	radio_siguiente = RADIO_INICIAL * float(fases[fase]["hasta"])
	fase_cambiada.emit(estado, fase)


func _empezar_cierre() -> void:
	estado = "cierra"
	restante = float(fases[fase]["cierra"])
	fase_cambiada.emit(estado, fase)


func _process(delta: float) -> void:
	_t += delta
	if activa and estado != "minima":
		restante -= delta
		if estado == "cierra":
			var total := float(fases[fase]["cierra"])
			var k := clampf(1.0 - restante / total, 0.0, 1.0)
			radio = lerpf(_desde, radio_siguiente, k)
		if restante <= 0.0:
			if estado == "espera":
				_empezar_cierre()
			else:
				radio = radio_siguiente
				fase += 1
				_empezar_espera()
	queue_redraw()


func esta_fuera(p: Vector2) -> bool:
	return p.length() > radio


## Texto para el HUD: "ZONA SE CIERRA EN 0:12" / "¡ZONA CERRÁNDOSE!" / "ZONA MÍNIMA"
func texto_hud() -> String:
	match estado:
		"espera":
			var s := int(ceil(restante))
			return "ZONA SE CIERRA EN %d:%02d" % [int(s / 60.0), s % 60]
		"cierra":
			return "¡ZONA CERRÁNDOSE!"
		_:
			return "ZONA MÍNIMA"


func _draw() -> void:
	# Zona peligrosa: un anillo rojo muy grueso desde el borde hacia afuera
	var rojo := Color(0.85, 0.02, 0.2, 0.24)
	var n := 96
	for i in n:
		var a0 := TAU * i / n
		var a1 := TAU * (i + 1) / n
		var d0 := Vector2.RIGHT.rotated(a0)
		var d1 := Vector2.RIGHT.rotated(a1)
		draw_colored_polygon(PackedVector2Array([d0 * radio, d1 * radio, d1 * (radio + 2000.0), d0 * (radio + 2000.0)]), rojo)
	# Borde con brillo y parpadeo
	var brillo := 0.65 + 0.35 * sin(_t * (14.0 if estado == "cierra" else 5.0))
	draw_arc(Vector2.ZERO, radio, 0.0, TAU, 160, Color(1, 0.25, 0.4, brillo), 6.0)
	# "Glitch": trocitos del borde que tiemblan
	for i in 28:
		var a := TAU * i / 28.0 + _t * 0.25
		var r := radio + sin(_t * 9.0 + i * 1.7) * 7.0
		draw_arc(Vector2.ZERO, r, a, a + 0.07, 4, Color(1, 0.55, 0.65, 0.85), 3.0)
	# Durante la espera: aviso punteado de dónde va a quedar la zona
	if estado == "espera" and radio_siguiente < radio - 1.0:
		var segs := 72
		for i in segs:
			if i % 2 == 0:
				var a0 := TAU * i / segs
				draw_arc(Vector2.ZERO, radio_siguiente, a0, a0 + TAU / segs, 3, Color(1, 1, 1, 0.45), 2.0)
