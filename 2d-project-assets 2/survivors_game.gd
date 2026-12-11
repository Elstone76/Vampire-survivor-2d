extends Node2D

var kills = 0
var kills_to_win = 30

func _ready() -> void:
	%KillLabel.text = "Kills: 0 / 30"

func spam_mob():
	var new_mob = preload("uid://y38gte5o0xf8").instantiate()
	%PathFollow2D.progress_ratio = randf()
	new_mob.global_position = %PathFollow2D.global_position
	new_mob.died.connect(_on_mob_died)
	add_child(new_mob)

func _on_mob_died() -> void:
	kills += 1
	%KillLabel.text = "Kills: " + str(kills) + " / " + str(kills_to_win)

	if kills >= kills_to_win:
		%WinScreen.visible = true
		get_tree().paused = true

func _on_timer_timeout() -> void:
	spam_mob()

func _on_player_health_depleted() -> void:
	%GameOver.visible = true
	get_tree().paused = true

func _on_play_again_button_pressed() -> void:
	_on_play_again_pressed()

func _on_play_again_pressed() -> void:
	print("CLICKED")
	get_tree().paused = false
	get_tree().reload_current_scene()
