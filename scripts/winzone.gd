extends Area2D


@onready var timer: Timer = $Timer
@onready var win_label: Label = $WinLabel


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		timer.start()
		win_label.visible = true


func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()
