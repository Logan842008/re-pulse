class_name EdgeGlow
extends ColorRect

# screen edges light up for a sec when you grab something
const HEAL := Color("4be07a")
const GUN := Color("ffcc33")
const TIME := 0.8

var _t := 0.0


func _ready() -> void:
	set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	mouse_filter = MOUSE_FILTER_IGNORE
	material = ShaderMaterial.new()
	material.shader = preload("res://script/edge_glow.gdshader")
	hide()


func flash(col: Color) -> void:
	_t = TIME
	material.set_shader_parameter("tint", col)
	material.set_shader_parameter("amount", 1.0)
	show()


func _process(delta: float) -> void:
	if _t <= 0.0:
		return
	_t = maxf(_t - delta, 0.0)
	material.set_shader_parameter("amount", _t / TIME)
	visible = _t > 0.0
