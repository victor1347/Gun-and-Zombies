extends CharacterBody2D

@onready var bullet = preload("res://scene/bullet.tscn")
@onready var shots_sfx = $shots_sfx

func _physics_process(delta: float) -> void:
	look_at(get_global_mouse_position())
	if Input.is_action_just_pressed("fire"):
		shots_sfx.pitch_scale = randf_range(0.8,1.2)
		shots_sfx.play()
		var now_bullet =bullet.instantiate()
		now_bullet.position = $gun_tip.get_global_position()
		now_bullet.apply_impulse(Vector2(2500,0).rotated(rotation), Vector2.ZERO )
		get_tree() .get_root() .add_child(now_bullet)
