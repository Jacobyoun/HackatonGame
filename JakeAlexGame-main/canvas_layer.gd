extends CanvasLayer

@onready var camera = $"../Camera2D"  # Adjust the path to your Camera2D

func _process(delta):
	if camera:
		self.position = camera.position  # Sync with camera position
