extends Node

const LEVELS := [
	"res://scenes/levels/level_1.tscn",
]

var current_level: int = 0
var level_start_score: float = 0.0

var dial: float = 5.0
var heat: float = 0.0
var score: float = 0.0
var best: float = 0.0
var multiplier: float = 1.0

const DIAL_MIN := 1.0
const DIAL_MAX := 11.0
const COOLDOWN := 0.12
const MAX_HEAT := 100.0
const HEAT_RATE := 25.0
const COOL_RATE := 15.0
const MULT_RATE := 1.0
const MAX_MULT := 10.0

var last_change: float = 0.0

func _process(delta: float) -> void:
	if dial >= DIAL_MAX:
		heat += HEAT_RATE * delta
		multiplier = min(multiplier + MULT_RATE * delta, MAX_MULT)
	else:
		heat -= COOL_RATE * delta
		multiplier = 1.0
	heat = clamp(heat, 0.0, MAX_HEAT)

	score += dial * 10.0 * multiplier * delta

	if heat >= MAX_HEAT:
		restart()

func reset_dial() -> void:
	dial = 5.0
	heat = 0.0
	multiplier = 1.0

func restart() -> void:
	best = max(best, score)
	score = level_start_score
	reset_dial()
	get_tree().reload_current_scene.call_deferred()

func finish() -> void:
	current_level += 1
	if current_level >= LEVELS.size():
		best = max(best, score)
		score = 0.0
		current_level = 0
	level_start_score = score
	reset_dial()
	get_tree().change_scene_to_file.call_deferred(LEVELS[current_level])

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		var now := Time.get_ticks_msec() / 1000.0
		if now - last_change < COOLDOWN:
			return
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			dial = clamp(dial + 1.0, DIAL_MIN, DIAL_MAX)
			last_change = now
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			dial = clamp(dial - 1.0, DIAL_MIN, DIAL_MAX)
			last_change = now
