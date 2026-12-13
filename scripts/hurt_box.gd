extends Area2D

signal received(message: String)

func send(message: String):
	received.emit(message)
