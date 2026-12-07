extends Node
# ============================================================
#  BANCO - lee datos/*.json y arma las preguntas de cada isla.
#  Para agregar preguntas, editá los JSON (no hace falta tocar código).
# ============================================================

var comandos: Array = []
var balance: Dictionary = {}
var _pron: Dictionary = {}
var _pres: Dictionary = {}
var _demo: Dictionary = {}


func _ready() -> void:
	comandos = _leer("res://datos/comandos.json", [])
	balance = _leer("res://datos/balance.json", {})
	_pron = _leer("res://datos/preguntas_pronouns.json", {})
	_pres = _leer("res://datos/preguntas_present_simple.json", {})
	_demo = _leer("res://datos/preguntas_demonstratives.json", {})


func _leer(ruta: String, defecto):
	if not FileAccess.file_exists(ruta):
		push_warning("Banco: falta " + ruta)
		return defecto
	var d = JSON.parse_string(FileAccess.get_file_as_string(ruta))
	return d if typeof(d) == typeof(defecto) else defecto


func pista_general(tipo: String) -> String:
	match tipo:
		"pron": return str(_pron.get("pista_general", ""))
		"pres": return str(_pres.get("pista_general", ""))
		_: return str(_demo.get("pista_general", ""))


func tres_comandos() -> Array:
	var c := comandos.duplicate()
	c.shuffle()
	return c.slice(0, 3)


static func _con_s(verbo: String) -> String:
	for fin in ["SH", "CH", "S", "X", "O"]:
		if verbo.ends_with(fin):
			return verbo + "ES"
	return verbo + "S"


# Devuelve: {ayuda, antes, despues, quien, respuesta, opciones[], pista, demo{cerca, varios}}
# comando = uno de comandos.json, o {} para la pregunta del escudo del jefe
func pregunta(tipo: String, comando: Dictionary) -> Dictionary:
	var verbo: String = comando.get("verbo", "BREAK")
	var cola: String = comando.get("palabra", "THE SHIELD")
	match tipo:
		"pron":
			var items: Array = _pron.get("items", [])
			var it: Dictionary = items.pick_random() if not items.is_empty() else {"nombre": "MARIA", "pronombre": "SHE", "pista": ""}
			var pr: String = it["pronombre"]
			var v := verbo if pr in ["I", "YOU", "WE", "THEY"] else _con_s(verbo)
			var ops: Array = ["HE", "SHE", "IT", "THEY", "WE"]
			ops.shuffle()
			ops = ops.filter(func(o): return o != pr).slice(0, 3)
			ops.append(pr)
			ops.shuffle()
			return {"quien": it["nombre"], "ayuda": "¿Qué pronombre reemplaza a %s?" % it["nombre"], "antes": "", "despues": "%s %s" % [v, cola],
				"respuesta": pr, "opciones": ops, "pista": str(it.get("pista", "")), "demo": {}}
		"pres":
			var sujetos: Array = _pres.get("sujetos", ["I", "YOU", "HE", "SHE", "IT", "WE", "THEY"])
			var con_s: Array = _pres.get("con_s", ["HE", "SHE", "IT"])
			var s: String = sujetos.pick_random()
			var f := _con_s(verbo)
			var tercera := s in con_s
			return {"quien": "", "ayuda": pista_general("pres"), "antes": s, "despues": cola, "respuesta": f if tercera else verbo,
				"opciones": [verbo, f],
				"pista": ("Con %s el verbo lleva -s: %s %s." % [s, s, f]) if tercera else ("Con %s el verbo va sin -s: %s %s." % [s, s, verbo]),
				"demo": {}}
		_:
			var cerca := randf() < 0.5
			var varios := randf() < 0.5
			var tabla: Dictionary = _demo.get("tabla", {})
			var clave := ("cerca_" if cerca else "lejos_") + ("varios" if varios else "uno")
			var resp: String = tabla.get(clave, "THIS")
			return {"quien": "", "ayuda": "Mirá el dibujo: ¿cerca o lejos? ¿uno o varios?", "antes": "",
				"despues": "%s %s" % ["VIRUSES ARE" if varios else "VIRUS IS", "NEAR" if cerca else "FAR"],
				"respuesta": resp, "opciones": ["THIS", "THAT", "THESE", "THOSE"],
				"pista": "%s y %s: se usa %s." % ["Cerca" if cerca else "Lejos", "varios" if varios else "uno", resp],
				"demo": {"cerca": cerca, "varios": varios}}
