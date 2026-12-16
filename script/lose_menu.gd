extends Control



func _ready() -> void:
		$score.text = str(Global.score)
		
		
func _on_play_pressed() -> void:
	play_switch_sfx()
	Global.score = 0
	get_tree().change_scene_to_file("res://scene/world.tscn")
						
						
func _on_exit_pressed() -> void:
								get_tree()
func play_switch_sfx():
			var new_audio = AudioStreamPlayer.new()
			new_audio.stream = load("res://game assets/sounds/game assets_Sounds_switch21.ogg")
			get_tree().root.add_child(new_audio)
			new_audio.pitch_scale = randf_range(0.8,1.2)
			new_audio.play()
