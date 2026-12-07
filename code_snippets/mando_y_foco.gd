# ============================================================
#  Extracto de global.gd (autoload): mando configurable y
#  recuperación de foco para que el mando nunca quede "muerto".
# ============================================================

# ---------- Botones del mando configurados por el jugador ----------
## Para mandos genéricos que Godot no reconoce: el jugador aprieta en
## OPCIONES > MANDO qué botón es ACEPTAR, VOLVER y PAUSA. Se guarda en user://mando.cfg.
const ARCHIVO_MANDO := "user://mando.cfg"
const ACCIONES_MANDO := ["ui_accept", "ui_cancel", "pausa", "habilidad_1", "habilidad_2"]
var mapeo_mando := {}      # acción -> índice de botón


func guardar_mapeo_mando(mapeo: Dictionary) -> void:
	mapeo_mando = mapeo
	var cfg := ConfigFile.new()
	for a in mapeo:
		cfg.set_value("botones", a, mapeo[a])
	cfg.save(ARCHIVO_MANDO)
	aplicar_mapeo_mando()


func cargar_mapeo_mando() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(ARCHIVO_MANDO) != OK:
		return
	for a in ACCIONES_MANDO:
		if cfg.has_section_key("botones", a):
			mapeo_mando[a] = int(cfg.get_value("botones", a))
	aplicar_mapeo_mando()


func borrar_mapeo_mando() -> void:
	mapeo_mando = {}
	if FileAccess.file_exists(ARCHIVO_MANDO):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(ARCHIVO_MANDO))
	# vuelve a los botones originales del proyecto
	InputMap.load_from_project_settings()


func aplicar_mapeo_mando() -> void:
	for a in mapeo_mando:
		var boton: int = mapeo_mando[a]
		# saca ese botón de las otras acciones para que no se pisen
		for otra in ACCIONES_MANDO:
			for ev in InputMap.action_get_events(otra):
				if ev is InputEventJoypadButton and ev.button_index == boton:
					InputMap.action_erase_event(otra, ev)
		var nuevo := InputEventJoypadButton.new()
		nuevo.device = -1
		nuevo.button_index = boton as JoyButton
		InputMap.action_add_event(a, nuevo)


func _mostrar_aviso(texto: String, color: Color, dur := 3.0) -> void:
	_aviso.text = texto
	_aviso.add_theme_color_override("font_color", color)
	var tw := create_tween()
	tw.tween_property(_aviso, "modulate:a", 1.0, 0.2)
	tw.tween_interval(dur)
	tw.tween_property(_aviso, "modulate:a", 0.0, 0.5)


# ---------- Mando / teclado: que nunca se pierda el foco ----------
## Si se aprieta una flecha, la cruceta o A y ningún botón tiene el foco
## (por ejemplo después de cerrar una ventana), le da el foco al primer
## botón de la ventana que está arriba de todo. Así el mando nunca queda "muerto".
const _ACC_NAV := ["ui_up", "ui_down", "ui_left", "ui_right", "ui_accept"]

func _input(event: InputEvent) -> void:
	if not event.is_pressed() or event is InputEventMouse:
		return
	var es_nav := false
	for a in _ACC_NAV:
		if event.is_action_pressed(a):
			es_nav = true
			break
	if not es_nav:
		return
	var vp := get_viewport()
	var f := vp.gui_get_focus_owner()
	if f and f.is_visible_in_tree():
		return
	var b := buscar_boton_arriba()
	if b:
		b.grab_focus()
		vp.set_input_as_handled()


func buscar_boton_arriba() -> Control:
	var escena := get_tree().current_scene
	if escena == null:
		return null
	var lista: Array[Control] = []
	_juntar_enfocables(escena, lista)
	if lista.is_empty():
		return null
	# la ventana de arriba es la del último botón; devuelve el primero de esa ventana
	var ventana := _ventana_de(lista[-1], escena)
	for c in lista:
		if ventana.is_ancestor_of(c) or c == ventana:
			return c
	return lista[-1]


func _juntar_enfocables(n: Node, lista: Array[Control]) -> void:
	if n is CanvasItem and not n.visible:
		return
	if n is Control and n.focus_mode == Control.FOCUS_ALL and n is BaseButton and not n.disabled:
		lista.append(n)
	for h in n.get_children():
		_juntar_enfocables(h, lista)


func _ventana_de(c: Node, escena: Node) -> Node:
	var n := c
	while n.get_parent() and n.get_parent() != escena and not (n.get_parent() is CanvasLayer):
		n = n.get_parent()
	return n

