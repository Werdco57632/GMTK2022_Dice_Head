if (inv_frames <= 0 && other.d_pow < 5) {
	hp--
	inv_frames = 120
	audio_play_sound(Snd_dmg,50,false)
}