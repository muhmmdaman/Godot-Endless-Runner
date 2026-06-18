extends Area3D
@onready var coin: MeshInstance3D = $"../Coin"
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


func _on_body_entered(body: Node3D) -> void:
	audio_stream_player.play()
	GameManager.add_coin(1)
	coin.visible = false
