extends Sprite


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_pressed("moveright") && position.x <= 4846:
		translate(Vector2(4,0))
		set_scale(Vector2(-0.4,0.4))
	if Input.is_action_pressed("moveleft") && position.x >= 173:
		translate(Vector2(-4,0))
		set_scale(Vector2(0.4,0.4))
	if Input.is_action_pressed("moveup") && position.y >= 114:
		translate(Vector2(0,-4))
	if Input.is_action_pressed("movedown") && position.y <= 2895:
		translate(Vector2(0,4))

