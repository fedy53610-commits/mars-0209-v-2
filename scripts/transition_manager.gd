extends Node

## Singleton to manage scene transitions throughout the game
## Handles fade effects and scene loading

var is_transitioning: bool = false
var fade_overlay: ColorRect = null


func _ready() -> void:
	# Create persistent fade overlay
	_create_fade_overlay()


func _create_fade_overlay() -> void:
	# Create a CanvasLayer for the fade overlay
	var canvas_layer := CanvasLayer.new()
	canvas_layer.name = "TransitionCanvas"
	canvas_layer.layer = 100  # High layer to be on top of everything
	add_child(canvas_layer)
	
	# Create the fade overlay rect
	fade_overlay = ColorRect.new()
	fade_overlay.name = "FadeOverlay"
	fade_overlay.color = Color.BLACK
	fade_overlay.modulate.a = 0.0
	fade_overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	canvas_layer.add_child(fade_overlay)


func load_scene(scene_path: String, fade_duration: float = 1.0) -> void:
	if is_transitioning:
		return
	
	is_transitioning = true
	
	# Fade out
	await fade_to_black(fade_duration)
	
	# Change scene
	get_tree().change_scene_to_file(scene_path)
	
	# Wait a frame for scene to load
	await get_tree().process_frame
	
	# Fade in
	await fade_from_black(fade_duration)
	
	is_transitioning = false


func fade_to_black(duration: float = 1.0) -> void:
	if not fade_overlay:
		return
	
	var tween := create_tween()
	tween.tween_property(fade_overlay, "modulate:a", 1.0, duration)
	await tween.finished


func fade_from_black(duration: float = 1.0) -> void:
	if not fade_overlay:
		return
	
	var tween := create_tween()
	tween.tween_property(fade_overlay, "modulate:a", 0.0, duration)
	await tween.finished


func quick_fade_to_black(duration: float = 0.3) -> void:
	await fade_to_black(duration)


func quick_fade_from_black(duration: float = 0.3) -> void:
	await fade_from_black(duration)


func flash_white(duration: float = 0.5) -> void:
	if not fade_overlay:
		return
	
	fade_overlay.color = Color.WHITE
	fade_overlay.modulate.a = 1.0
	
	var tween := create_tween()
	tween.tween_property(fade_overlay, "modulate:a", 0.0, duration)
	await tween.finished
	
	fade_overlay.color = Color.BLACK

