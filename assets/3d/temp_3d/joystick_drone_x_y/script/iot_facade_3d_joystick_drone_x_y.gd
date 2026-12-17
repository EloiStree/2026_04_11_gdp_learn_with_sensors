class_name IotFacade3DJoystickDroneXY
extends Node3D

signal on_joystick_x_y_updated(x: float, y: float)

func set_joystick_x_y(x: float, y: float) -> void:
	on_joystick_x_y_updated.emit(x, y)
