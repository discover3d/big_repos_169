extends Area2D

export(String, FILE, "*.tscn") var target_level_path = ""



func _on_Bandeira_body_entered(body):
	get_tree().change_scene(target_level_path)
