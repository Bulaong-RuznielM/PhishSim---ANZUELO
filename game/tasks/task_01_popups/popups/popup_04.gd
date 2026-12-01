extends Node2D

func _on_button_pressed() -> void:
	GameState.ads -=1
	queue_free()
