class_name MovingPlatform extends Path2D
@onready var path_follow_2d: PathFollow2D = $PathFollow2D
@export var progress_time: float = 5.0

func _ready() -> void:
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(path_follow_2d, "progress_ratio", 1, progress_time)
	tween.tween_property(path_follow_2d, "progress_ratio", 0.0, progress_time)
