extends ProgressBar

var fill := StyleBoxFlat.new()

func _ready() -> void:
	max_value = 100.0
	show_percentage = false

	var bg := StyleBoxFlat.new()
	bg.bg_color = Color("#2a2a40")
	add_theme_stylebox_override("background", bg)

	fill.bg_color = Color("#2ecc71")
	add_theme_stylebox_override("fill", fill)

func _process(_delta: float) -> void:
	value = Game.heat 
	if Game.heat < 50.0:
		fill.bg_color = Color("#2ecc71")
	elif Game.heat < 80.0:
		fill.bg_color = Color("#ffb300")
	else:
		fill.bg_color = Color("#ff2d2d")
