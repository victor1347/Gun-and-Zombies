extends Node2D

var enemy = preload("res://scene/enemy.tscn")
var enemies_per_spawn = 1
const MAX_PER_SPAWN = 2


func _ready() : 
	add_enemy()
	
func add_enemy():
			var new_enemy = enemy.instantiate()
			new_enemy.position.x = randi() % 1700 + 1280
			new_enemy.position.y = randi() % 430 + 110
			add_child(new_enemy)
			
func _on_timer_timeout():
		for i in range(enemies_per_spawn):
					add_enemy()
					enemies_per_spawn = min(enemies_per_spawn + 1, MAX_PER_SPAWN)
	
		if $Timer.wait_time > 0.3:
					$Timer.wait_time *= 0.90
