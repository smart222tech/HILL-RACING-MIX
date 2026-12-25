class_name WildRideSpec
extends VehicleSpec
## New rides use the existing tested suspension and collision system.
## Animal feet are drawn on the rotating contact bodies; no changes to car physics.

var kind := ""
var animal := false
var tint := Color("bd8051")

func _init(id: String = "") -> void:
	kind = id
	animal = id in ["horse", "cow", "goat", "ostrich", "triceratops", "raptor"]
	var colors := {"horse":"ad6940", "cow":"e5d7b8", "goat":"b5a590", "ostrich":"515365", "triceratops":"629557", "raptor":"69a88a"}
	tint = Color(colors.get(id, "e66a48"))
	mass = 10.0
	gyration = 55.0
	center_of_mass = Vector2(0, 10)
	wheel_radius = 28.0
	wheel_xs = PackedFloat32Array([-62.0, 62.0])
	mount_y = 10.0
	rest_offset = 30.0
	travel = 56.0
	spring_k = 620.0
	spring_c = 30.0
	drive_torque = 220000.0
	drive_share = PackedFloat32Array([1.0, 0.3])
	brake_torque = 120000.0
	max_spin = 60.0
	reaction = 0.12
	air_accel = 6.0
	dummy_pos = Vector2(-8, -25)
	head_center = Vector2(-5, -52)
	head_radius = 13.0
	hull = PackedVector2Array([Vector2(-94,20),Vector2(-90,-12),Vector2(-55,-32),Vector2(45,-32),Vector2(95,-12),Vector2(94,20),Vector2(45,28),Vector2(-45,28)])
	if not animal:
		tint = Color("e66a48").lerp(Color("58a9bf"), float(absi(id.hash()) % 100) / 100.0)

func draw_body(body: Node2D, _overlay: Node2D) -> Node2D:
	var outline := PackedVector2Array([Vector2(-94,20),Vector2(-94,-12),Vector2(-60,-32),Vector2(40,-32),Vector2(85,-20),Vector2(94,20),Vector2(50,28),Vector2(-60,28)])
	VehicleArt.stroke(body, outline, VehicleArt.INK, 5, true)
	VehicleArt.shaded(body, Shapes.rounded(outline, 8), tint.lightened(0.25), tint)
	if animal:
		VehicleArt.stroke(body, PackedVector2Array([Vector2(-88,-5),Vector2(-110,5),Vector2(-118,20)]), VehicleArt.INK, 6)
		var neck := PackedVector2Array([Vector2(45,-20),Vector2(58,-65),Vector2(85,-72),Vector2(108,-56),Vector2(112,-40),Vector2(87,-33),Vector2(72,-8)])
		VehicleArt.soft(body, neck, VehicleArt.INK, 5)
		VehicleArt.soft(body, neck, tint, 3)
		Shapes.poly(body, Shapes.circle(5, Vector2(89,-57), 12), VehicleArt.INK)
		if kind == "goat" or kind == "cow" or kind == "triceratops":
			VehicleArt.stroke(body, PackedVector2Array([Vector2(72,-68),Vector2(65,-86),Vector2(78,-78)]), VehicleArt.CREAM, 5)
		if kind == "horse" or kind == "raptor":
			VehicleArt.stroke(body, PackedVector2Array([Vector2(47,-26),Vector2(56,-48),Vector2(65,-65)]), VehicleArt.INK, 8)
		if kind == "cow":
			Shapes.poly(body, Shapes.circle(15, Vector2(-49,-7), 12), VehicleArt.INK)
	else:
		VehicleArt.stroke(body, PackedVector2Array([Vector2(-90,0),Vector2(-115,-12)]), VehicleArt.INK, 7)
		VehicleArt.soft(body, VehicleArt.rect(-62,-20,60,8), tint.darkened(0.2))
		VehicleArt.stroke(body, PackedVector2Array([Vector2(65,-10),Vector2(95,-10)]), VehicleArt.CREAM, 6)
	return VehicleArt.add_dummy(body, dummy_pos)

func draw_wheel(wheel: Node2D, _index: int) -> void:
	if animal:
		# A foot-shaped contact marker rotates with the physics wheel.
		VehicleArt.stroke(wheel, PackedVector2Array([Vector2(0,-20),Vector2(0,18),Vector2(13,20)]), tint.darkened(0.25), 10)
		VehicleArt.stroke(wheel, PackedVector2Array([Vector2(-8,22),Vector2(13,22)]), VehicleArt.INK, 7)
	else:
		VehicleArt.draw_wheel(wheel, wheel_radius, {})
