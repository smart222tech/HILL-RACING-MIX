class_name BuggySpec
extends VehicleSpec
## Lightweight open-frame desert buggy with long-travel suspension and exposed roll cage.

const BODY := Color("f28a28")
const BODY_LIGHT := Color("ffc46a")
const FRAME := Color("252a35")
const ACCENT := Color("20c6b7")

func _init() -> void:
	mass = 8.5
	gyration = 50.0
	center_of_mass = Vector2(-3.0, 12.0)
	angular_damp = 1.0
	hull = PackedVector2Array([Vector2(-86,12),Vector2(-78,-10),Vector2(-48,-24),Vector2(35,-20),Vector2(76,-6),Vector2(91,12),Vector2(68,24),Vector2(-65,24)])
	dummy_pos = Vector2(-8,-20)
	head_center = Vector2(-5,-48)
	head_radius = 14.0
	wheel_radius = 31.0
	wheel_mass = 1.6
	wheel_xs = PackedFloat32Array([-70.0,70.0])
	mount_y = 8.0
	rest_offset = 35.0
	travel = 70.0
	spring_k = 560.0
	spring_c = 28.0
	drive_torque = 190000.0
	drive_share = PackedFloat32Array([1.0,1.0])
	brake_torque = 125000.0
	max_spin = 76.0
	base_grip = 0.45
	reaction = 0.1
	air_accel = 7.0
	bot_ground_pitch = -0.55
	bot_brake_pitch = -0.9
	add_strut(0,Vector2(-42,10),8.0,FRAME)
	add_strut(1,Vector2(42,10),8.0,FRAME)

func draw_body(body: Node2D, _overlay: Node2D) -> Node2D:
	var shell := PackedVector2Array([Vector2(-86,10),Vector2(-72,-8),Vector2(-48,-20),Vector2(36,-18),Vector2(76,-4),Vector2(90,10),Vector2(70,20),Vector2(-66,20)])
	VehicleArt.shaded(body,shell,BODY_LIGHT,BODY)
	VehicleArt.stroke(body,shell,VehicleArt.INK,5.0,true)
	# Exposed tubular roll cage: visually open cockpit, unlike enclosed road cars.
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-58,-12),Vector2(-38,-67),Vector2(28,-67),Vector2(62,-10)]),FRAME,8.0)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-42,-60),Vector2(23,-60)]),ACCENT,5.0)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-48,-18),Vector2(-28,-54),Vector2(18,-54),Vector2(46,-15)]),Color("8fd9df"),3.0)
	VehicleArt.soft(body,PackedVector2Array([Vector2(-85,8),Vector2(-101,-4),Vector2(-94,-12),Vector2(-78,-6)]),FRAME,3.0)
	VehicleArt.headlight(body,Vector2(82,-2),Vector2(15,9))
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-74,15),Vector2(72,15)]),FRAME,8.0)
	VehicleArt.stroke(body,PackedVector2Array([Vector2(-68,21),Vector2(-48,21)]),ACCENT,4.0)
	return VehicleArt.add_dummy(body,dummy_pos)

func draw_wheel(wheel: Node2D, _index: int) -> void:
	VehicleArt.draw_wheel(wheel,wheel_radius,{
		"tread":24,"depth":5.0,"rim":0.55,"spokes":6,"spoke_width":3.0,
		"tyre":Color("17151f"),"side":Color("35313a"),"rim_color":Color("e7e5df"),
		"dish_color":FRAME,"hub_color":ACCENT,"bolts":6,"bolt_at":0.72,
	})
