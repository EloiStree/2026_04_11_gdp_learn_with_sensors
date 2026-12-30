class_name IotFlipDotTimedRotationOfOneDot

extends Node


signal on_rotation_requested()
signal on_rotating_updated(current_percent: float)
signal on_rotation_end()
signal on_rotation_start()
signal on_left_0_reached()
signal on_right_1_reached()

@export var _current_percent_0_1: float = 0
@export var _wanted_percent_0_1: float = 0

@export var _lerp_curve: Curve = Curve.new()


@export var _time_to_flip_in_seconds :float = 0.17
@export var _time_left_to_flip_in_seconds :float = 0
@export var _target_flip_dot: IotFlipDotSetRotationOfOneDot

var _is_rotating: bool = false


func _ready() -> void:
	set_without_waiting_to_value(_current_percent_0_1)


func _process(delta: float) -> void:
	if _time_left_to_flip_in_seconds > 0:
		if not _is_rotating:
			_is_rotating = true
			on_rotation_start.emit()
		_time_left_to_flip_in_seconds -= delta
		if _time_left_to_flip_in_seconds < 0:
			_time_left_to_flip_in_seconds = 0
			_current_percent_0_1 = _wanted_percent_0_1
			_is_rotating = false
			on_rotation_end.emit()
			if _current_percent_0_1 == 0:
				on_left_0_reached.emit()
			elif _current_percent_0_1 == 1:
				on_right_1_reached.emit()
		else:
			var percent_left_to_flip = _time_left_to_flip_in_seconds / _time_to_flip_in_seconds
			_current_percent_0_1 = lerp(
				_current_percent_0_1,
				_wanted_percent_0_1,
				_lerp_curve.sample_baked(1.0 - percent_left_to_flip)
			)
			on_rotating_updated.emit(_current_percent_0_1)
			if _target_flip_dot:
				_target_flip_dot.set_rotation_with_percent(_current_percent_0_1)
				
func set_without_waiting_to_value(value: float) -> void:
	if value < 0:
		value = 0
	elif value > 1:
		value = 1
	if _current_percent_0_1 == value:
		return

	_current_percent_0_1 = value
	on_rotating_updated.emit(_current_percent_0_1)
	on_rotation_requested.emit()
	on_rotation_start.emit()
	on_rotation_end.emit()
	if _target_flip_dot:
		_target_flip_dot.set_rotation_with_percent(_current_percent_0_1)


func set_as_left_with_boolean(value: bool) -> void:
	if value:
		set_as_left()
	else:
		set_as_right()

func set_as_right_with_boolean(value: bool) -> void:
	if value:
		set_as_right()
	else:
		set_as_left()


func set_as_left() -> void:
	if _wanted_percent_0_1 == 0:
		return
	_wanted_percent_0_1 = 0
	_time_left_to_flip_in_seconds = _time_to_flip_in_seconds
	on_rotation_requested.emit()

func set_as_right() -> void:
	if _wanted_percent_0_1 == 1:
		return
	_wanted_percent_0_1 = 1
	_time_left_to_flip_in_seconds = _time_to_flip_in_seconds
	on_rotation_requested.emit()

func set_time_to_flip_in_seconds(seconds:float):
	_time_to_flip_in_seconds = seconds
