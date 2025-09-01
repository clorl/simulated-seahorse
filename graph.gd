extends Node2D

@export_group("Preview Settings")
@export_range(.001, 10, 0.001) var time_step_seconds = 1.0

@export_group("Simulation Parameters")
@export var _seed = -1:
	set(value):
		_seed = value
		debug_text.seed = str(value)
@export var max_iter = 1000

@onready var label = $CanvasLayer/Label

var debug_text = {}

# Key: Point coordinate
# Value: List of connected points coordinates
var _points = {}

var _cur_step = 0

func _ready():
	if _seed <= -1:
		randomize()
		_seed = randi()
	seed(_seed)


func _process(dt):
	var time_step_ms = time_step_seconds * 1000
	debug_text.time = Time.get_ticks_msec()
	if Time.get_ticks_msec() >= _cur_step * time_step_ms:
		_cur_step += 1
		_step_end(_cur_step)
	else:
		var step_time = fmod(Time.get_ticks_msec(), time_step_ms) / time_step_ms
		_step_process(step_time, dt, _cur_step)

	# Draw debug info
	label.text = ""
	for k in debug_text.keys():
		label.text += str(k) + ": " + str(debug_text[k]) + "\n"

# step_time is the time in the current step from 0 to 1
func _step_process(step_time, dt, step):
	debug_text.step_time = _round_to_decimal(step_time, 2)
	queue_redraw()

func _step_end(step_idx: int):
	debug_text.step = step_idx

func _draw():
	pass

func _round_to_decimal(num: float, places: int) -> float:
	return roundf(num * pow(10.0, places)) / pow(10.0, places)
