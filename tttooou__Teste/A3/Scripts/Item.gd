extends Area2D

export var Moedas = 1

func _on_Item_body_entered(body):
	Global.Moedas += Moedas


func _on_Item_body_exited(body):
	queue_free()
