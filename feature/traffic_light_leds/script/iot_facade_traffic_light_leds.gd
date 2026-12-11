class_name IotFacadeTrafficLightLeds
extends Node

signal on_turn_on_off_led_red( turn_on:bool )
signal on_turn_on_off_led_yellow( turn_on:bool )
signal on_turn_on_off_led_green( turn_on:bool )

func turn_on_all():
	turn_on_red()
	turn_on_yellow()
	turn_on_green()

func turn_off_all():
	turn_off_red()
	turn_off_yellow()
	turn_off_green()

func turn_on_off_all(turn_on:bool):
	turn_on_off_red(turn_on)
	turn_on_off_yellow(turn_on)
	turn_on_off_green(turn_on)
	
func turn_on_red():
	turn_on_off_red(true)

func turn_on_yellow():
	turn_on_off_yellow(true)

func turn_on_green():
	turn_on_off_green(true)

func turn_off_red():
	turn_on_off_red(false)

func turn_off_yellow():
	turn_on_off_yellow(false)

func turn_off_green():
	turn_on_off_green(false)

func turn_on_off_red(turn_on:bool):
	on_turn_on_off_led_red.emit(turn_on)

func turn_on_off_yellow(turn_on:bool):
	on_turn_on_off_led_yellow.emit(turn_on)

func turn_on_off_green(turn_on:bool):
	on_turn_on_off_led_green.emit(turn_on)
