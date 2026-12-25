class_name WildRideSpec
extends VehicleSpec
## Two deliberately different animal silhouettes, sharing the existing suspension solver.

var kind := ""
var tint := Color("bd8051")


func _init(id: String = "") -> void:
	kind = id
	tint = Color("ad6940") if kind == "horse" else Color("e6a52f")
	mass = 10.0 if kind == "horse" else 8.0
	gyration = 55.0 if kind == "horse" else 62.0
	center_of_mass = Vector2(0, 10)
	wheel_radius = 25.0 if kind == "horse" else 21.0
	wheel_xs = PackedFloat32Array([-62.0, 62.0])
	mount_y = 10.0
	rest_offset = 30.0
	travel = 56.0
	spring_k = 620.0
	spring_c = 30.0
	drive_torque = 220000.0 if kind == "horse" else 245000.0
	drive_share = PackedFloat32Array([1.0, 0.3])
	brake_torque = 120000.0
	max_spin = 60.0 if kind == "horse" else 68.0
	reaction = 0.12
	air_accel = 6.0
	dummy_pos = Vector2(-8, -25)
	head_center = Vector2(-5, -52)
	head_radius = 13.0
	if kind == "horse":
		hull = PackedVector2Array([Vector2(-94,20),Vector2(-90,-12),Vector2(-55,-32),Vector2(45,-32),Vector2(95,-12),Vector2(94,20),Vector2(45,28),Vector2(-45,28)])
	else:
		hull = PackedVector2Array([Vector2(-82,22),Vector2(-78,-10),Vector2(-45,-28),Vector2(42,-28),Vector2(78,-10),Vector2(82,22),Vector2(42,30),Vector2(-42,30)])


func draw_body(body: Node2D, _overlay: Node2D) -> Node2D:
	if kind == "horse":
		_draw_horse(body)
	else:
		_draw_ostrich(body)
	return VehicleArt.add_dummy(body, dummy_pos)


func _draw_horse(body: Node2D) -> void:
	var torso := PackedVector2Array([Vector2(-84,8),Vector2(-78,-20),Vector2(-48,-34),Vector2(30,-34),Vector2(62,-18),Vector2(72,10),Vector2(48,27),Vector2(-58,27)])
	VehicleArt.shaded(body, Shapes.rounded(torso, 13), Color("e6a36a"), Color("8c3f28"))
	VehicleArt.stroke(body, torso, VehicleArt.INK, 5, true)
	VehicleArt.soft(body, PackedVector2Array([Vector2(36,-24),Vector2(48,-57),Vector2(77,-73),Vector2(105,-61),Vector2(112,-42),Vector2(91,-30),Vector2(66,-9)]), VehicleArt.INK, 7)
	VehicleArt.soft(body, PackedVector2Array([Vector2(42,-25),Vector2(54,-55),Vector2(79,-68),Vector2(101,-57),Vector2(104,-43),Vector2(87,-34),Vector2(65,-10)]), Color("c8793f"), 6)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(49,-53),Vector2(44,-77),Vector2(58,-65),Vector2(67,-83),Vector2(72,-65)]), Color("4a2630"), 7)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(-76,-7),Vector2(-101,-23),Vector2(-119,-13)]), Color("4a2630"), 8)
	Shapes.poly(body, Shapes.circle(3.8, Vector2(96,-53), 12), VehicleArt.INK)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(89,-36),Vector2(105,-34)]), Color("4a2630"), 3)
	# Four long, separate legs and dark hooves.
	for x in [-52.0, -25.0, 34.0, 53.0]:
		var swing := 5.0 if x < 0.0 else -4.0
		VehicleArt.stroke(body, PackedVector2Array([Vector2(x,12),Vector2(x + swing,-2),Vector2(x + swing * 1.3,25)]), Color("693629"), 9)
		VehicleArt.stroke(body, PackedVector2Array([Vector2(x + swing * 1.3 - 4,25),Vector2(x + swing * 1.3 + 5,25)]), VehicleArt.INK, 7)


func _draw_ostrich(body: Node2D) -> void:
	var torso := PackedVector2Array([Vector2(-72,12),Vector2(-65,-22),Vector2(-35,-34),Vector2(37,-30),Vector2(68,-5),Vector2(58,23),Vector2(-42,29)])
	VehicleArt.shaded(body, Shapes.rounded(torso, 18), Color("f6d16a"), Color("b76b26"))
	VehicleArt.stroke(body, torso, VehicleArt.INK, 5, true)
	# Tall S-shaped neck, small head, bright beak and eye.
	VehicleArt.soft(body, PackedVector2Array([Vector2(40,-24),Vector2(51,-61),Vector2(40,-91),Vector2(55,-124),Vector2(74,-125),Vector2(64,-89),Vector2(72,-57),Vector2(63,-18)]), VehicleArt.INK, 8)
	VehicleArt.soft(body, PackedVector2Array([Vector2(47,-24),Vector2(57,-62),Vector2(47,-91),Vector2(61,-119),Vector2(71,-120),Vector2(59,-88),Vector2(69,-56),Vector2(57,-18)]), Color("df8c37"), 7)
	VehicleArt.soft(body, PackedVector2Array([Vector2(58,-123),Vector2(73,-139),Vector2(96,-132),Vector2(105,-116),Vector2(86,-108),Vector2(69,-111)]), Color("25243a"), 5)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(95,-121),Vector2(122,-115),Vector2(99,-108)]), Color("ef713c"), 6)
	Shapes.poly(body, Shapes.circle(3.8, Vector2(84,-125), 12), VehicleArt.CREAM)
	Shapes.poly(body, Shapes.circle(1.9, Vector2(85,-125), 10), VehicleArt.INK)
	# Feathery rear plume and very long runner legs.
	for i in 4:
		VehicleArt.stroke(body, PackedVector2Array([Vector2(-57 + i * 7,-12),Vector2(-88 + i * 8,-32 - i * 3)]), Color("594052"), 7)
	for x in [-34.0, 32.0]:
		VehicleArt.stroke(body, PackedVector2Array([Vector2(x,15),Vector2(x + 5,42),Vector2(x + 14,68)]), Color("d98b42"), 7)
		VehicleArt.stroke(body, PackedVector2Array([Vector2(x + 14,68),Vector2(x + 27,68),Vector2(x + 34,64)]), VehicleArt.INK, 5)


func draw_wheel(wheel: Node2D, _index: int) -> void:
	if kind == "horse":
		Shapes.poly(wheel, Shapes.rounded(PackedVector2Array([Vector2(-14,-18),Vector2(14,-18),Vector2(12,18),Vector2(-12,18)]), 5), Color("693629"))
		Shapes.poly(wheel, Shapes.rounded(PackedVector2Array([Vector2(-10,-13),Vector2(10,-13),Vector2(9,12),Vector2(-9,12)]), 4), Color("b56b3c"))
	else:
		Shapes.poly(wheel, Shapes.circle(12, Vector2.ZERO, 20), Color("df8c37"))
		VehicleArt.stroke(wheel, PackedVector2Array([Vector2(-5,-9),Vector2(0,8),Vector2(7,11)]), Color("593b30"), 5)
