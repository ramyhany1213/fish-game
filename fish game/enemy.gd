extends Sprite


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
onready var player = get_parent().get_node("player")

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if player.position.x>position.x:
		translate(Vector2(3,0))
		set_scale(Vector2(-1,1.4))
	if player.position.x<position.x:
		translate(Vector2(-3,0))
		set_scale(Vector2(1,1.4))
	if player.position.y > position.y:
		translate(Vector2(0,3))
	if player.position.y < position.y:
		translate(Vector2(0,-3))
	if position.distance_to(player.position) <=50:
		get_tree().change_scene("res://Node2D.tscn")
