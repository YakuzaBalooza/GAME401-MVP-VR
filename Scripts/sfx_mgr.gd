extends AudioStreamPlayer

func play_sound(s: AudioStream, v: float) -> void:
	stop()
	stream = s
	volume_linear = v
	play()
