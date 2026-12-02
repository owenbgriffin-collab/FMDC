extends Node

@onready var music_player: AudioStreamPlayer = %MusicPlayer
@onready var sound_player: AudioStreamPlayer = %SoundPlayer
@onready var sound_player_playback: AudioStreamPlaybackPolyphonic \
= %SoundPlayer.get_stream_playback()


## Plays a song. If the requested song is already playing, the request is skipped.
func play_song(stream: AudioStream, force_play = false) -> void:
	if not force_play:
		# If the requested song is already playing, do nothing
		if music_player.stream == stream:
			return
	music_player.stop()
	music_player.stream = stream
	music_player.play()


## Plays a sound effect. Useful if you want to play a sound before switching scenes,
## the sound effects will play through the scene switch.
func play_sound(stream: AudioStream, volume_db := 0.0) -> void:
	sound_player_playback.play_stream(stream, 0, volume_db)
