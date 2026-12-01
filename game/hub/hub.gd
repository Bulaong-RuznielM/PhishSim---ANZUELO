extends Node2D

@onready var coin_label: Label = %CoinLabel

func _ready() -> void:
	AudioPlayer.play_music_gamee()
	GameState.coins_changed.connect(_on_coins_changed)
	_update_coins(GameState.coins)

func _on_coins_changed(total: int) -> void:
	_update_coins(total)

func _update_coins(total: int) -> void:
	coin_label.text = "CREDITS %d" % total
