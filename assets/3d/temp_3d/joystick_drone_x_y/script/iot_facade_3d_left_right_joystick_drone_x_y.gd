class_name IotFacade3DLeftRightJoystickDroneXY
extends Node3D

signal on_joystick_left_x_y_updated(x: float, y: float)
signal on_joystick_right_x_y_updated(x: float, y: float)


func set_joystick_left_x_y(x: float, y: float) -> void:
	on_joystick_left_x_y_updated.emit(x, y)

func set_joystick_right_x_y(x: float, y: float) -> void:
	on_joystick_right_x_y_updated.emit(x, y)

func set_joystick_left_right_x_y(left_x:float,left_y:float,right_x:float,right_y:float) -> void:
	set_joystick_left_x_y(left_x, left_y)
	set_joystick_right_x_y(right_x, right_y)
