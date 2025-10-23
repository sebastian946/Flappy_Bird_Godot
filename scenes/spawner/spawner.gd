extends Node
class_name Spawner

signal on_obstacle_crashed
signal on_player_score
const OBSTACLE_SCENE = preload("uid://b8dso5ckhe82b")

@onready var timer: Timer = $Timer

func spawn_obstacle() -> void:
	var obs_instant: Obstacle = OBSTACLE_SCENE.instantiate()
	obs_instant.on_player_crash.connect(_on_player_crashed)
	obs_instant.on_player_score.connect(_on_player_scored)
	var viewport: Viewport = get_viewport()
	obs_instant.position.x = viewport.get_visible_rect().end.x + 150
	var half_height = viewport.size.y / 2
	obs_instant.position.y = randf_range(half_height + 290,viewport.size.y - 200)
	add_child(obs_instant)
	
func stop_obstacles() -> void:
	timer.stop()
	for obs:Obstacle in get_children().filter(func(x): return x is Obstacle):
		obs.set_speed(0)

func _on_timer_timeout() -> void:
	spawn_obstacle()

func _on_player_crashed() -> void:
	on_obstacle_crashed.emit()
	stop_obstacles()
	
func _on_player_scored() -> void:
	on_player_score.emit()
