class_name VehicleSpecs
extends RefCounted
## Looks up the spec for a Catalog vehicle id.


static func make(vehicle_id: String) -> VehicleSpec:
	if vehicle_id in ["horse", "cow", "goat", "ostrich", "triceratops", "raptor", "rocket_board", "rocket", "junk_cart", "bathtub", "shopping_cart", "unicycle", "moon_buggy", "hover_sled", "spring_car", "drill_car"]:
		return WildRideSpec.new(vehicle_id)
	match vehicle_id:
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
