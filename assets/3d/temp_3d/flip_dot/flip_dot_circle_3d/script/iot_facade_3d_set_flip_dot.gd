class_name IotFacade3dSetFlipDot
extends Node3D

signal on_rotate_requested_as_boolean(value: bool)
signal on_set_state_requested_as_boolean(value: bool)
signal on_set_timer_between_rotation_in_seconds(seconds: float)


func rotate_as_on():
	rotate_as_on_or_off(true)
	
func rotate_as_off():
	rotate_as_on_or_off(false)
	
func rotate_as_on_or_off(value:bool):
	on_rotate_requested_as_boolean.emit(value)
	

func set_as_on():
	set_as_on_or_off(true)
	
func set_as_off():
	set_as_on_or_off(false)

func set_as_on_or_off(value:bool):
	on_set_state_requested_as_boolean.emit(value)


func set_rotation_timing_in_seconds(seconds_to_rotate:float):
	on_set_timer_between_rotation_in_seconds.emit(seconds_to_rotate)


	
	
