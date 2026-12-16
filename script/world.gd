extends Node2D


func _physics_process(delta: float) -> void:
	$ui/Label.text = str(Global.score)




func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group('Enemy'):
		get_tree().change_scene_to_file('res://scene/lose_menu.tscn')
