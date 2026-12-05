extends AudioStreamPlayer
#SfxMgr handles playing one sound effect at a time with a single function call.
#Originally intended for multiple purposes, it's currently only used by Items.

##Plays the given sound at the given linear volume.[br]
##This will overwrite any currently playing sound from this SfxMgr.
func play_sound(s: AudioStream, v: float) -> void:
	stop()
	stream = s
	volume_linear = v
	play()
