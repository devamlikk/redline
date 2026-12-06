extends Label

func _process(delta: float) -> void:
	text = "Score %d\nx%.1f\nBest: %d" % [Game.score, Game.multiplier, Game.best]
