class_name VehicleSpecs
extends RefCounted
## Looks up the spec for a Catalog vehicle id.


static func make(vehicle_id: String) -> VehicleSpec:
	if vehicle_id in ["horse", "ostrich", "cow"]:
		return WildRideSpec.new(vehicle_id)
	if vehicle_id in ["fox", "rocket", "scooter", "skate", "bed", "runner", "tractor", "snowmobile", "tank", "cart", "bathtub", "ufo", "sofa", "dino", "sneaker", "rollers", "duck", "office_chair", "pogo", "wheelbarrow", "fridge"]:
		return NovelRideSpec.new(vehicle_id)
	match vehicle_id:
		"buggy":
			return BuggySpec.new()
		"pickup":
			return PickupSpec.new()
		"monster":
			return MonsterSpec.new()
		"supercar":
			return SupercarSpec.new()
		"hatchback":
			return HatchbackSpec.new()
	push_error("Unknown vehicle id '%s', using the hatchback" % vehicle_id)
	return HatchbackSpec.new()
