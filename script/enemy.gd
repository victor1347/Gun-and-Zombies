extends CharacterBody2D

var speed = 75
var helth = 100 


func _physics_process(delta: float) -> void:
	position.x -= speed*delta
	if helth <= 0:
		play_die_sfx()
		queue_free()
		Global.score = Global.score + 1


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("bullets"):
		helth = helth -25
pass # Replace with function body.
func play_die_sfx():
		var new_audio = AudioStreamPlayer.new()
		new_audio.stream = load("res://game assets/sounds/game assets_Sounds_juicy.ogg")
		get_tree().root.add_child(new_audio)
		new_audio.pitch_scale = randf_range(0.8,1.2)
		new_audio.play()
