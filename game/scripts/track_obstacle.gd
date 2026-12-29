class_name TrackObstacle
extends Node2D
## A solid, colourful launch ramp embedded in the endless track chunk.

func configure(width: float = 170.0, height: float = 86.0) -> void:
	var points := PackedVector2Array([
		Vector2(-width, 0), Vector2(width * 0.72, -height),
		Vector2(width, -height), Vector2(width, 0)
	])
	var body := StaticBody2D.new()
	body.collision_layer = 1
	body.collision_mask = 0
	var collider := CollisionPolygon2D.new()
	collider.polygon = points
	body.add_child(collider)
	add_child(body)
	var fill := Polygon2D.new()
	fill.polygon = points
	fill.color = Color("e6a33d")
	add_child(fill)
	var edge := Line2D.new()
	edge.points = PackedVector2Array([Vector2(-width, 0), Vector2(width * 0.72, -height), Vector2(width, -height)])
	edge.width = 10.0
	edge.default_color = Color("fff0a6")
	add_child(edge)
	var stripe := Line2D.new()
	stripe.points = PackedVector2Array([Vector2(-width * 0.45, -height * 0.2), Vector2(width * 0.5, -height * 0.75)])
	stripe.width = 5.0
	stripe.default_color = Color("c45b2d")
	add_child(stripe)
