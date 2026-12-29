class_name NovelRideSpec
extends VehicleSpec
## Twenty-two playful rides built on the established two-wheel suspension solver.
## Their visual silhouettes differ; the common solver keeps terrain contact predictable.

var kind := ""

const INK := Color("171b2b")
const PALETTE := {
	"fox": Color("e77c35"), "rocket": Color("e74b52"), "scooter": Color("35a6c8"),
	"skate": Color("d7a43c"), "bed": Color("a66ac4"), "runner": Color("e6b24d"),
	"tractor": Color("4f9b52"), "snowmobile": Color("74c6df"),
	"tank": Color("6f8060"), "cart": Color("d98b42"), "bathtub": Color("70c7d8"), "ufo": Color("8b77dc"),
	"sofa": Color("c85f83"), "dino": Color("58a65d"), "sneaker": Color("f0a94c"),
	"rollers": Color("4d9edb"), "duck": Color("f2ce45"), "office_chair": Color("566b9c"), "pogo": Color("ed7048"), "wheelbarrow": Color("719e53"), "fridge": Color("a8c9d8"), "cow": Color("eee5d2"),
}

func _init(id: String = "") -> void:
	kind = id
	var tint: Color = PALETTE.get(kind, Color("8a8fa0"))
	mass = 7.0
	gyration = 49.0
	center_of_mass = Vector2(0, 10)
	wheel_radius = 22.0
	wheel_mass = 1.25
	wheel_xs = PackedFloat32Array([-58.0, 58.0])
	mount_y = 9.0
	rest_offset = 28.0
	travel = 52.0
	spring_k = 590.0
	spring_c = 29.0
	drive_torque = 175000.0
	drive_share = PackedFloat32Array([1.0, 1.0])
	brake_torque = 118000.0
	max_spin = 66.0
	base_grip = 0.12
	air_accel = 6.4
	dust_color = Color(tint, 0.4)
	dummy_pos = Vector2(-7, -27)
	head_center = Vector2(-4, -54)
	head_radius = 13.0
	var half := 78.0
	var bottom := 22.0
	match kind:
		"fox":
			mass = 8.0
			wheel_radius = 24.0
			drive_torque = 205000.0
			hull = PackedVector2Array([Vector2(-78,15),Vector2(-66,-20),Vector2(-30,-32),Vector2(35,-25),Vector2(78,5),Vector2(64,24),Vector2(-62,25)])
		"rocket":
			mass = 9.5
			gyration = 56.0
			wheel_radius = 27.0
			drive_torque = 245000.0
			max_spin = 78.0
			hull = PackedVector2Array([Vector2(-86,14),Vector2(-76,-16),Vector2(42,-16),Vector2(82,0),Vector2(95,14),Vector2(82,24),Vector2(-76,24)])
		"scooter":
			mass = 5.8
			gyration = 43.0
			wheel_radius = 17.0
			wheel_xs = PackedFloat32Array([-54.0, 54.0])
			drive_torque = 132000.0
			max_spin = 62.0
			hull = PackedVector2Array([Vector2(-66,8),Vector2(63,8),Vector2(68,17),Vector2(-66,17)])
			dummy_pos = Vector2(-4,-26)
			head_center = Vector2(0,-53)
		"skate":
			mass = 4.8
			gyration = 40.0
			wheel_radius = 12.0
			wheel_xs = PackedFloat32Array([-51.0, 51.0])
			mount_y = 6.0
			rest_offset = 18.0
			drive_torque = 108000.0
			max_spin = 72.0
			hull = PackedVector2Array([Vector2(-72,5),Vector2(72,5),Vector2(72,13),Vector2(-72,13)])
			dummy_pos = Vector2(-5,-28)
			head_center = Vector2(-2,-55)
		"bed":
			mass = 11.0
			gyration = 62.0
			wheel_radius = 26.0
			drive_torque = 168000.0
			hull = PackedVector2Array([Vector2(-92,10),Vector2(-82,-22),Vector2(80,-22),Vector2(92,10),Vector2(82,24),Vector2(-82,24)])
			dummy_pos = Vector2(-4,-50)
			head_center = Vector2(-1,-77)
		"runner":
			# Wheelman: rider's hands hold the front wheel and feet brace the rear wheel.
			# Keep the centre of mass low and the wheelbase wide for stable coin collection.
			mass = 8.0
			gyration = 64.0
			wheel_radius = 29.0
			wheel_xs = PackedFloat32Array([-86.0, 86.0])
			mount_y = 7.0
			rest_offset = 24.0
			travel = 46.0
			spring_k = 690.0
			spring_c = 34.0
			drive_torque = 175000.0
			max_spin = 62.0
			center_of_mass = Vector2(-4, 4)
			hull = PackedVector2Array([Vector2(-68,16),Vector2(-66,-72),Vector2(-38,-86),Vector2(38,-86),Vector2(66,-72),Vector2(68,16),Vector2(58,24),Vector2(-58,24)])
			dummy_pos = Vector2(-8,-44)
			head_center = Vector2(-5,-70)
		"tractor":
			mass = 12.0
			gyration = 64.0
			wheel_radius = 30.0
			wheel_xs = PackedFloat32Array([-64.0, 68.0])
			drive_torque = 205000.0
			base_grip = 0.32
			hull = PackedVector2Array([Vector2(-86,18),Vector2(-78,-10),Vector2(-35,-18),Vector2(40,-18),Vector2(76,-5),Vector2(88,18),Vector2(68,28),Vector2(-70,28)])
		"snowmobile":
			mass = 8.5
			gyration = 53.0
			wheel_radius = 23.0
			drive_torque = 215000.0
			base_grip = 0.4
			hull = PackedVector2Array([Vector2(-88,15),Vector2(-72,-18),Vector2(52,-18),Vector2(90,3),Vector2(72,23),Vector2(-78,23)])
		"tank":
			mass = 15.0
			gyration = 70.0
			wheel_radius = 29.0
			drive_torque = 255000.0
			max_spin = 48.0
			base_grip = 0.55
			hull = PackedVector2Array([Vector2(-92,12),Vector2(-78,-17),Vector2(65,-17),Vector2(92,12),Vector2(80,29),Vector2(-80,29)])
		"cart":
			mass = 6.0
			gyration = 44.0
			wheel_radius = 20.0
			drive_torque = 150000.0
			hull = PackedVector2Array([Vector2(-70,8),Vector2(-62,-18),Vector2(62,-18),Vector2(70,8),Vector2(60,22),Vector2(-60,22)])
		"bathtub":
			mass = 10.0
			gyration = 60.0
			wheel_radius = 26.0
			drive_torque = 175000.0
			hull = PackedVector2Array([Vector2(-92,10),Vector2(-82,-22),Vector2(82,-22),Vector2(92,10),Vector2(78,26),Vector2(-78,26)])
			dummy_pos = Vector2(-5,-48)
			head_center = Vector2(-2,-75)
		"ufo":
			mass = 8.0
			gyration = 58.0
			wheel_radius = 23.0
			drive_torque = 225000.0
			hull = PackedVector2Array([Vector2(-96,12),Vector2(-82,-12),Vector2(-35,-28),Vector2(35,-28),Vector2(82,-12),Vector2(96,12),Vector2(80,23),Vector2(-80,23)])
			dummy_pos = Vector2(-4,-37)
			head_center = Vector2(-1,-64)
		"sofa":
			mass = 12.0
			gyration = 68.0
			wheel_radius = 28.0
			drive_torque = 165000.0
			hull = PackedVector2Array([Vector2(-94,14),Vector2(-90,-28),Vector2(-54,-44),Vector2(54,-44),Vector2(90,-28),Vector2(94,14),Vector2(80,28),Vector2(-80,28)])
			dummy_pos = Vector2(-4,-67)
			head_center = Vector2(-1,-94)
		"dino":
			mass = 11.0
			gyration = 64.0
			wheel_radius = 27.0
			drive_torque = 205000.0
			base_grip = 0.25
			hull = PackedVector2Array([Vector2(-88,16),Vector2(-80,-18),Vector2(-36,-32),Vector2(42,-28),Vector2(88,8),Vector2(74,26),Vector2(-74,26)])
			dummy_pos = Vector2(-6,-38)
			head_center = Vector2(-3,-65)
		"cow":
			mass = 12.0
			gyration = 66.0
			wheel_radius = 27.0
			drive_torque = 190000.0
			max_spin = 54.0
			base_grip = 0.18
			hull = PackedVector2Array([Vector2(-98,20),Vector2(-90,-12),Vector2(-56,-36),Vector2(36,-36),Vector2(82,-12),Vector2(98,18),Vector2(72,30),Vector2(-72,30)])
			dummy_pos = Vector2(-8,-28)
			head_center = Vector2(-5,-55)
		"rollers":
			mass = 5.2
			gyration = 42.0
			wheel_radius = 14.0
			wheel_xs = PackedFloat32Array([-50.0, 50.0])
			mount_y = 6.0
			rest_offset = 18.0
			drive_torque = 118000.0
			max_spin = 74.0
			hull = PackedVector2Array([Vector2(-68,5),Vector2(68,5),Vector2(68,14),Vector2(-68,14)])
			dummy_pos = Vector2(-4,-31)
			head_center = Vector2(-1,-58)
		"duck":
			mass = 8.0
			wheel_radius = 22.0
			drive_torque = 165000.0
			hull = PackedVector2Array([Vector2(-82,16),Vector2(-78,-10),Vector2(-48,-34),Vector2(18,-38),Vector2(60,-20),Vector2(86,5),Vector2(76,24),Vector2(-68,25)])
			dummy_pos = Vector2(-4,-36)
			head_center = Vector2(-1,-63)
		"office_chair":
			mass = 7.5
			gyration = 52.0
			wheel_radius = 19.0
			drive_torque = 155000.0
			hull = PackedVector2Array([Vector2(-62,12),Vector2(-58,-20),Vector2(-35,-28),Vector2(42,-28),Vector2(64,12),Vector2(54,22),Vector2(-54,22)])
			dummy_pos = Vector2(-5,-44)
			head_center = Vector2(-2,-71)
		"pogo":
			mass = 6.2
			gyration = 48.0
			wheel_radius = 18.0
			wheel_xs = PackedFloat32Array([-42.0, 42.0])
			drive_torque = 180000.0
			max_spin = 70.0
			hull = PackedVector2Array([Vector2(-25,20),Vector2(-25,8),Vector2(25,8),Vector2(25,20)])
			dummy_pos = Vector2(0,-65)
			head_center = Vector2(3,-92)
		"wheelbarrow":
			mass = 8.8
			gyration = 58.0
			wheel_radius = 22.0
			wheel_xs = PackedFloat32Array([-58.0, 70.0])
			drive_torque = 145000.0
			hull = PackedVector2Array([Vector2(-78,15),Vector2(-55,-20),Vector2(50,-28),Vector2(86,15),Vector2(72,25),Vector2(-70,25)])
			dummy_pos = Vector2(-5,-42)
			head_center = Vector2(-2,-69)
		"fridge":
			mass = 13.0
			gyration = 66.0
			wheel_radius = 25.0
			drive_torque = 170000.0
			base_grip = 0.18
			hull = PackedVector2Array([Vector2(-66,22),Vector2(-66,-72),Vector2(66,-72),Vector2(66,22),Vector2(54,30),Vector2(-54,30)])
			dummy_pos = Vector2(-5,-79)
			head_center = Vector2(-2,-106)
		"sneaker":
			mass = 7.0
			gyration = 54.0
			wheel_radius = 22.0
			drive_torque = 185000.0
			hull = PackedVector2Array([Vector2(-94,12),Vector2(-86,-16),Vector2(-35,-28),Vector2(48,-22),Vector2(92,4),Vector2(88,22),Vector2(-84,24)])
			dummy_pos = Vector2(-5,-43)
			head_center = Vector2(-2,-70)
	if hull.is_empty():
		hull = PackedVector2Array([Vector2(-half,bottom),Vector2(-half,-12),Vector2(half,-12),Vector2(half,bottom)])


func draw_body(body: Node2D, _overlay: Node2D) -> Node2D:
	var tint: Color = PALETTE.get(kind, Color("8a8fa0"))
	match kind:
		"fox":
			_draw_fox(body, tint)
		"rocket":
			_draw_rocket(body, tint)
		"scooter":
			_draw_scooter(body, tint)
		"skate":
			_draw_skate(body, tint)
		"bed":
			_draw_bed(body, tint)
		"runner":
			_draw_runner(body, tint)
		"tractor":
			_draw_tractor(body, tint)
		"snowmobile":
			_draw_snowmobile(body, tint)
		"tank":
			_draw_tank(body, tint)
		"cart":
			_draw_cart(body, tint)
		"bathtub":
			_draw_bathtub(body, tint)
		"ufo":
			_draw_ufo(body, tint)
		"sofa":
			_draw_sofa(body, tint)
		"dino":
			_draw_dino(body, tint)
		"sneaker":
			_draw_sneaker(body, tint)
		"cow":
			_draw_cow(body, tint)
		"rollers":
			_draw_rollers(body, tint)
		"duck":
			_draw_duck(body, tint)
		"office_chair":
			_draw_office_chair(body, tint)
		"pogo":
			_draw_pogo(body, tint)
		"wheelbarrow":
			_draw_wheelbarrow(body, tint)
		"fridge":
			_draw_fridge(body, tint)
	return VehicleArt.add_dummy(body, dummy_pos)


func _outline(body: Node2D, points: PackedVector2Array, tint: Color) -> void:
	VehicleArt.shaded(body, points, tint.lightened(0.24), tint.darkened(0.16))
	VehicleArt.stroke(body, points, INK, 4.0, true)


func _draw_fox(body: Node2D, tint: Color) -> void:
	_outline(body, PackedVector2Array([Vector2(-76,5),Vector2(-64,-22),Vector2(-28,-31),Vector2(30,-23),Vector2(65,-5),Vector2(83,4),Vector2(68,21),Vector2(-60,24)]), tint)
	VehicleArt.soft(body,PackedVector2Array([Vector2(43,-17),Vector2(55,-45),Vector2(70,-24),Vector2(82,-39),Vector2(83,-8)]),tint.darkened(0.1),4)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-62,-4),Vector2(-91,-22),Vector2(-104,-7),Vector2(-88,5)]),Color("fff0d6"),9)
	Shapes.poly(body,Shapes.circle(3.0,Vector2(69,-25),10),INK)
	# Four visible running legs; the proven hidden wheel solver keeps the fox grounded.
	for x in [-42.0, -18.0, 28.0, 48.0]:
		VehicleArt.stroke(body,PackedVector2Array([Vector2(x,10),Vector2(x + 7,-3),Vector2(x + 13,24)]),Color("fff0d6"),8)
		VehicleArt.stroke(body,PackedVector2Array([Vector2(x + 9,24),Vector2(x + 22,24)]),INK,5)


func _draw_rocket(body: Node2D, tint: Color) -> void:
	_outline(body,PackedVector2Array([Vector2(-82,-12),Vector2(48,-12),Vector2(91,0),Vector2(48,12),Vector2(-82,12)]),tint)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-48,-12),Vector2(-63,-35),Vector2(-25,-12)]),Color("f5d35d"),6)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(47,-10),Vector2(63,-31),Vector2(66,-8)]),Color("f5d35d"),6)
	VehicleArt.soft(body,PackedVector2Array([Vector2(-80,-5),Vector2(-116,-19),Vector2(-108,0),Vector2(-116,18),Vector2(-80,5)]),Color("ff9c36"),4)
	Shapes.poly(body,Shapes.circle(6,Vector2(12,-5),12),Color("bcecff"))


func _draw_scooter(body: Node2D, tint: Color) -> void:
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-54,8),Vector2(53,8)]),INK,8)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(43,8),Vector2(37,-42),Vector2(49,-53)]),tint.darkened(0.2),7)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(31,-53),Vector2(57,-53)]),INK,5)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-8,-4),Vector2(8,-31),Vector2(25,-39)]),Color("e7a46d"),12)
	Shapes.poly(body,Shapes.circle(12,Vector2(25,-44),12),Color("e7a46d"))


func _draw_skate(body: Node2D, tint: Color) -> void:
	VehicleArt.soft(body,PackedVector2Array([Vector2(-72,0),Vector2(68,0),Vector2(76,8),Vector2(68,15),Vector2(-70,15),Vector2(-78,8)]),tint,5)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-30,-7),Vector2(-22,-29),Vector2(0,-38),Vector2(25,-31),Vector2(33,-9)]),Color("e6a56a"),10)
	Shapes.poly(body,Shapes.circle(12,Vector2(0,-48),11),Color("e6a56a"))
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-12,-38),Vector2(21,-26)]),Color("345fba"),8)


func _draw_bed(body: Node2D, tint: Color) -> void:
	_outline(body,PackedVector2Array([Vector2(-90,-18),Vector2(90,-18),Vector2(90,12),Vector2(-90,12)]),tint)
	VehicleArt.soft(body,PackedVector2Array([Vector2(-82,-42),Vector2(-20,-42),Vector2(-20,-20),Vector2(-82,-20)]),Color("f4e8d4"),7)
	VehicleArt.soft(body,PackedVector2Array([Vector2(-12,-35),Vector2(86,-35),Vector2(86,-19),Vector2(-12,-19)]),Color("fff5df"),6)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-85,12),Vector2(85,12)]),INK,5)


func _draw_runner(body: Node2D, tint: Color) -> void:
	# Rider's hands reach the front wheel; bent legs brace the rear wheel.
	VehicleArt.stroke(body,PackedVector2Array([Vector2(5,-48),Vector2(38,-30),Vector2(86,31)]),Color("e8b17a"),9)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(12,-43),Vector2(48,-20),Vector2(86,31)]),Color("e8b17a"),8)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-9,-32),Vector2(-42,-9),Vector2(-86,31)]),tint.darkened(0.12),12)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-3,-25),Vector2(-48,3),Vector2(-86,31)]),tint.darkened(0.12),10)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(86,31),Vector2(98,28)]),INK,7)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-86,31),Vector2(-98,28)]),INK,7)


func _draw_tractor(body: Node2D, tint: Color) -> void:
	_outline(body,PackedVector2Array([Vector2(-84,14),Vector2(-75,-17),Vector2(45,-17),Vector2(82,0),Vector2(85,17),Vector2(-76,24)]),tint)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-4,-16),Vector2(0,-58),Vector2(42,-58),Vector2(49,-15)]),INK,7)
	VehicleArt.soft(body,PackedVector2Array([Vector2(4,-51),Vector2(36,-51),Vector2(41,-22),Vector2(3,-22)]),Color("a9d8e8"),3)


func _draw_snowmobile(body: Node2D, tint: Color) -> void:
	_outline(body,PackedVector2Array([Vector2(-82,8),Vector2(-62,-24),Vector2(38,-24),Vector2(85,0),Vector2(55,18),Vector2(-72,18)]),tint)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-58,23),Vector2(62,23)]),Color("27364a"),8)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(38,5),Vector2(65,30),Vector2(90,30)]),Color("d9eff5"),6)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-25,-22),Vector2(-10,-52),Vector2(17,-52)]),Color("e7a46d"),8)


func _draw_tank(body: Node2D, tint: Color) -> void:
	_outline(body,PackedVector2Array([Vector2(-90,10),Vector2(-80,-18),Vector2(80,-18),Vector2(90,10),Vector2(78,27),Vector2(-78,27)]),tint)
	VehicleArt.soft(body,PackedVector2Array([Vector2(-34,-20),Vector2(24,-20),Vector2(38,-43),Vector2(-20,-43)]),tint.lightened(0.2),5)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(16,-38),Vector2(77,-48)]),INK,8)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-72,22),Vector2(72,22)]),Color("313b31"),9)


func _draw_cart(body: Node2D, tint: Color) -> void:
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-67,-30),Vector2(-56,15),Vector2(57,15),Vector2(67,-30)]),INK,7)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-55,-20),Vector2(55,-20)]),tint,8)
	for x in [-35.0,0.0,35.0]:
		VehicleArt.stroke(body,PackedVector2Array([Vector2(x,-17),Vector2(x,11)]),Color("e8d6a9"),4)


func draw_wheel(wheel: Node2D, index: int) -> void:
	if kind == "fox":
		return # The fox is drawn running on paws; hidden wheels retain stable collision physics.
	if kind == "tank":
		VehicleArt.draw_wheel(wheel,wheel_radius,{"tread":18,"depth":7.0,"rim":0.0,"spokes":0,"tyre":Color("59664d"),"side":Color("59664d")})
	elif kind == "skate" or kind == "scooter" or kind == "rollers":
		VehicleArt.draw_wheel(wheel,wheel_radius,{"tread":12,"depth":3.0,"rim":0.65,"spokes":5,"tyre":Color("252a35"),"side":Color("444b5a"),"rim_color":Color("e8e4d8"),"hub_color":Color("e0a84d")})
	else:
		VehicleArt.draw_wheel(wheel,wheel_radius,{"tread":18,"depth":4.0,"rim":0.55,"spokes":6,"tyre":Color("25232a"),"side":Color("48434a"),"rim_color":Color("e8e4d8"),"hub_color":PALETTE.get(kind,Color("d7a43c"))})

func _draw_bathtub(body: Node2D, tint: Color) -> void:
	_outline(body,PackedVector2Array([Vector2(-90,-12),Vector2(-78,-36),Vector2(78,-36),Vector2(90,-12),Vector2(72,20),Vector2(-72,20)]),tint)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-70,-12),Vector2(70,-12)]),Color("f2f4ee"),6)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-32,-38),Vector2(-28,-58),Vector2(10,-58),Vector2(18,-38)]),Color("e8b17a"),9)


func _draw_ufo(body: Node2D, tint: Color) -> void:
	_outline(body,PackedVector2Array([Vector2(-96,8),Vector2(-70,-10),Vector2(-34,-18),Vector2(34,-18),Vector2(70,-10),Vector2(96,8),Vector2(72,20),Vector2(-72,20)]),tint)
	VehicleArt.soft(body,PackedVector2Array([Vector2(-35,-16),Vector2(-24,-48),Vector2(24,-48),Vector2(35,-16)]),Color("b8e9f2"),6)
	for x in [-48.0,-16.0,16.0,48.0]:
		Shapes.poly(body,Shapes.circle(4,Vector2(x,10),6),Color("fff18a"))


func _draw_sofa(body: Node2D, tint: Color) -> void:
	_outline(body,PackedVector2Array([Vector2(-92,-12),Vector2(-84,-48),Vector2(-56,-58),Vector2(56,-58),Vector2(84,-48),Vector2(92,-12),Vector2(82,20),Vector2(-82,20)]),tint)
	VehicleArt.soft(body,PackedVector2Array([Vector2(-54,-51),Vector2(54,-51),Vector2(65,-20),Vector2(-65,-20)]),tint.lightened(0.3),7)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-80,-5),Vector2(-80,18),Vector2(80,18),Vector2(80,-5)]),INK,6)


func _draw_dino(body: Node2D, tint: Color) -> void:
	_outline(body,PackedVector2Array([Vector2(-82,10),Vector2(-72,-24),Vector2(-34,-34),Vector2(30,-28),Vector2(62,-8),Vector2(88,0),Vector2(70,22),Vector2(-70,24)]),tint)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(42,-20),Vector2(52,-48),Vector2(78,-57),Vector2(91,-42)]),tint.darkened(0.2),13)
	Shapes.poly(body,Shapes.circle(4,Vector2(78,-49),7),INK)
	for x in [-45.0,-15.0,20.0]:
		VehicleArt.stroke(body,PackedVector2Array([Vector2(x,-28),Vector2(x+8,-40),Vector2(x+16,-27)]),Color("f4e8bd"),5)


func _draw_sneaker(body: Node2D, tint: Color) -> void:
	_outline(body,PackedVector2Array([Vector2(-92,12),Vector2(-86,-14),Vector2(-42,-30),Vector2(16,-30),Vector2(46,-15),Vector2(91,4),Vector2(88,20),Vector2(-84,24)]),tint)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-50,-18),Vector2(-10,-18),Vector2(4,-6),Vector2(46,-6)]),Color("fff3dc"),7)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-84,14),Vector2(84,14)]),Color("fff3dc"),8)


func _draw_rollers(body: Node2D, tint: Color) -> void:
	# Two bright roller boots, four visible small wheels and a balanced rider.
	_outline(body, PackedVector2Array([Vector2(-70,0),Vector2(-58,-17),Vector2(-12,-17),Vector2(-2,0),Vector2(-8,12),Vector2(-66,12)]), tint)
	_outline(body, PackedVector2Array([Vector2(8,0),Vector2(20,-17),Vector2(62,-17),Vector2(72,0),Vector2(66,12),Vector2(12,12)]), tint.lightened(0.08))
	for x in [-52.0,-32.0,26.0,48.0]:
		Shapes.poly(body, Shapes.circle(4, Vector2(x,18), 7), Color("252a35"))
		Shapes.poly(body, Shapes.circle(2, Vector2(x,18), 3), Color("f4e8bd"))
	VehicleArt.stroke(body, PackedVector2Array([Vector2(-3,-18),Vector2(3,-42),Vector2(20,-50)]), Color("e8b17a"), 11)
	Shapes.poly(body, Shapes.circle(12, Vector2(24,-55), 12), Color("e8b17a"))


func _draw_duck(body: Node2D, tint: Color) -> void:
	_outline(body, PackedVector2Array([Vector2(-80,12),Vector2(-72,-14),Vector2(-42,-30),Vector2(4,-32),Vector2(34,-16),Vector2(62,-8),Vector2(88,1),Vector2(68,14),Vector2(42,25),Vector2(-64,25)]), tint)
	VehicleArt.soft(body, PackedVector2Array([Vector2(40,-17),Vector2(55,-46),Vector2(77,-42),Vector2(88,-20),Vector2(69,-6)]), tint.lightened(0.12), 8)
	VehicleArt.soft(body, PackedVector2Array([Vector2(76,-26),Vector2(104,-19),Vector2(78,-12)]), Color("ef8736"), 3)
	Shapes.poly(body, Shapes.circle(3, Vector2(76,-34), 5), INK)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(-8,-20),Vector2(15,-7),Vector2(33,-18)]), Color("fff0a8"), 6)


func _draw_office_chair(body: Node2D, tint: Color) -> void:
	_outline(body, PackedVector2Array([Vector2(-50,-6),Vector2(-45,-43),Vector2(-28,-53),Vector2(26,-53),Vector2(45,-38),Vector2(52,-6)]), tint)
	VehicleArt.soft(body, PackedVector2Array([Vector2(-44,-6),Vector2(42,-6),Vector2(50,10),Vector2(-50,10)]), tint.lightened(0.18), 5)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(0,10),Vector2(0,42)]), VehicleArt.CHROME, 8)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(-40,43),Vector2(40,43)]), INK, 7)
	for x in [-34.0,-17.0,17.0,34.0]:
		VehicleArt.stroke(body, PackedVector2Array([Vector2(0,39),Vector2(x,52)]), VehicleArt.CHROME, 5)
		Shapes.poly(body, Shapes.circle(3, Vector2(x,54), 6), INK)


func _draw_pogo(body: Node2D, tint: Color) -> void:
	VehicleArt.stroke(body, PackedVector2Array([Vector2(0,-92),Vector2(0,13)]), VehicleArt.CHROME, 11)
	for y in [-50.0,-34.0,-18.0]:
		VehicleArt.stroke(body, PackedVector2Array([Vector2(-11,y),Vector2(11,y+8)]), tint.darkened(0.18), 5)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(-28,-91),Vector2(28,-91)]), INK, 9)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(-34,16),Vector2(34,16)]), INK, 10)
	_outline(body, PackedVector2Array([Vector2(-23,12),Vector2(23,12),Vector2(18,27),Vector2(-18,27)]), tint)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(-2,-60),Vector2(-20,-42),Vector2(-20,-22)]), Color("e8b17a"), 9)


func _draw_wheelbarrow(body: Node2D, tint: Color) -> void:
	_outline(body, PackedVector2Array([Vector2(-68,-18),Vector2(50,-35),Vector2(82,-12),Vector2(58,12),Vector2(-60,12)]), tint)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(52,-7),Vector2(100,20)]), INK, 7)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(42,0),Vector2(92,30)]), INK, 7)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(-48,12),Vector2(-54,32),Vector2(-34,32)]), INK, 6)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(-10,-25),Vector2(0,-53),Vector2(25,-58)]), Color("e8b17a"), 9)
	Shapes.poly(body, Shapes.circle(10, Vector2(31,-63), 11), Color("e8b17a"))


func _draw_fridge(body: Node2D, tint: Color) -> void:
	_outline(body, PackedVector2Array([Vector2(-58,23),Vector2(-58,-68),Vector2(-50,-78),Vector2(50,-78),Vector2(58,-68),Vector2(58,23)]), tint)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(-54,-24),Vector2(54,-24)]), INK, 4)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(38,-59),Vector2(38,-38)]), VehicleArt.CHROME, 5)
	VehicleArt.soft(body, PackedVector2Array([Vector2(-34,-63),Vector2(-13,-63),Vector2(-13,-43),Vector2(-34,-43)]), Color("f6d16a"), 3)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(-52,22),Vector2(52,22)]), INK, 5)


func _draw_cow(body: Node2D, tint: Color) -> void:
	var torso := PackedVector2Array([Vector2(-88,10),Vector2(-80,-23),Vector2(-50,-37),Vector2(28,-37),Vector2(62,-20),Vector2(82,9),Vector2(68,28),Vector2(-66,28)])
	_outline(body, torso, tint)
	VehicleArt.soft(body, PackedVector2Array([Vector2(-60,-18),Vector2(-39,-34),Vector2(-13,-30),Vector2(-20,-8),Vector2(-48,-4)]), Color("30303b"), 6)
	VehicleArt.soft(body, PackedVector2Array([Vector2(17,-30),Vector2(43,-24),Vector2(54,-5),Vector2(28,-7)]), Color("30303b"), 6)
	VehicleArt.soft(body, PackedVector2Array([Vector2(48,-29),Vector2(61,-58),Vector2(83,-66),Vector2(94,-45),Vector2(80,-23),Vector2(61,-8)]), tint.lightened(0.1), 5)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(63,-51),Vector2(58,-69),Vector2(71,-59)]), Color("d5bd85"), 6)
	VehicleArt.stroke(body, PackedVector2Array([Vector2(79,-51),Vector2(91,-67),Vector2(91,-49)]), Color("d5bd85"), 6)
	VehicleArt.soft(body, PackedVector2Array([Vector2(81,-27),Vector2(108,-21),Vector2(100,-5),Vector2(77,-8)]), Color("e99a9c"), 5)
	Shapes.poly(body, Shapes.circle(3.0, Vector2(82,-38), 5), INK)
	for x in [-57.0,-29.0,35.0,58.0]:
		VehicleArt.stroke(body, PackedVector2Array([Vector2(x,18),Vector2(x-2,31),Vector2(x+2,43)]), tint.lightened(0.1), 9)
		VehicleArt.stroke(body, PackedVector2Array([Vector2(x-4,43),Vector2(x+6,43)]), INK, 7)
