class_name Catalog
extends RefCounted
## Shared game data: vehicles, stages, upgrades and economy numbers.

const COIN_VALUE := 8
const MAX_UPGRADE_LEVEL := 10
const UPGRADE_GROWTH := 1.32
const UPGRADE_KEYS: Array[String] = ["engine", "suspension", "tyres", "fuel"]
const UPGRADE_NAMES := {
	"engine": "Engine",
	"suspension": "Suspension",
	"tyres": "Tyres",
	"fuel": "Fuel tank",
}

## Prices are tuned for shorter progression: a few runs should unlock the first new ride.
const VEHICLES := {
	"hatchback": {
		"name": "Hatchback", "price": 0, "upgrade_base": 120,
		"blurb": "Light, cheap and cheerful. Flips easily.",
		"stats": {"speed": 2, "grip": 2, "stability": 2},
	},
	"buggy": {
		"name": "Buggy", "price": 1220, "upgrade_base": 210,
		"blurb": "Open-frame desert racer with long-travel suspension and lightweight chassis.",
		"stats": {"speed": 4, "grip": 4, "stability": 3},
	},
	"pickup": {
		"name": "4x4 Pickup", "price": 770, "upgrade_base": 180,
		"blurb": "All-wheel drive and a long wheelbase. Climbs anything.",
		"stats": {"speed": 3, "grip": 4, "stability": 4},
	},
	"monster": {
		"name": "Monster Truck", "price": 1540, "upgrade_base": 260,
		"blurb": "Huge wheels, soft springs, rolls over everything.",
		"stats": {"speed": 3, "grip": 4, "stability": 3},
	},
	"supercar": {
		"name": "Supercar", "price": 2450, "upgrade_base": 340,
		"blurb": "Blistering on smooth ground. Terrible on bumps.",
		"stats": {"speed": 5, "grip": 3, "stability": 2},
	},
	"horse": {
		"name": "Horse", "price": 450, "upgrade_base": 150,
		"blurb": "A sturdy chestnut jumper with a flowing mane.",
		"stats": {"speed": 3, "grip": 3, "stability": 3},
	},
	"ostrich": {
		"name": "Ostrich", "price": 590, "upgrade_base": 150,
		"blurb": "Tall, fast and wonderfully top-heavy.",
		"stats": {"speed": 4, "grip": 2, "stability": 2},
	},
	"fox": {"name": "Fox Runner", "price": 840, "upgrade_base": 170, "blurb": "A clever orange forest sprinter.", "stats": {"speed": 4, "grip": 3, "stability": 3}},
	"rocket": {"name": "Rocket Buggy", "price": 2940, "upgrade_base": 360, "blurb": "A tiny rocket-powered hill climber.", "stats": {"speed": 5, "grip": 3, "stability": 2}},
	"scooter": {"name": "Kick Scooter", "price": 660, "upgrade_base": 145, "blurb": "A nimble scooter with a standing rider.", "stats": {"speed": 3, "grip": 2, "stability": 2}},
	"skate": {"name": "Skateboard", "price": 490, "upgrade_base": 130, "blurb": "Small wheels, big jumps. Keep your balance.", "stats": {"speed": 4, "grip": 2, "stability": 1}},
	"bed": {"name": "Big Wheel Bed", "price": 1260, "upgrade_base": 190, "blurb": "A comfy bed on oversized wheels.", "stats": {"speed": 2, "grip": 3, "stability": 4}},
	"runner": {"name": "Wheelman", "price": 350, "upgrade_base": 120, "blurb": "A human-powered wheel rider with a wide, stable wheelbase.", "stats": {"speed": 3, "grip": 3, "stability": 2}},
	"tractor": {"name": "Tractor", "price": 1820, "upgrade_base": 250, "blurb": "Slow, heavy and stubborn on steep hills.", "stats": {"speed": 2, "grip": 5, "stability": 4}},
	"snowmobile": {"name": "Snowmobile", "price": 1610, "upgrade_base": 230, "blurb": "A fast winter ride with extra grip.", "stats": {"speed": 4, "grip": 4, "stability": 3}},
	"tank": {"name": "Mini Tank", "price": 3640, "upgrade_base": 390, "blurb": "Heavy armour and a very steady ride.", "stats": {"speed": 2, "grip": 5, "stability": 5}},
	"cart": {"name": "Shopping Cart", "price": 280, "upgrade_base": 110, "blurb": "A shopping cart turned into a racer.", "stats": {"speed": 3, "grip": 2, "stability": 1}},
	"bathtub": {"name": "Turbo Bathtub", "price": 770, "upgrade_base": 155, "blurb": "A bubble bath with racing wheels.", "stats": {"speed": 3, "grip": 3, "stability": 3}},
	"ufo": {"name": "UFO", "price": 2380, "upgrade_base": 290, "blurb": "An alien saucer that forgot how to hover.", "stats": {"speed": 5, "grip": 3, "stability": 3}},
	"sofa": {"name": "Sofa Racer", "price": 1190, "upgrade_base": 190, "blurb": "Your living room has left the house.", "stats": {"speed": 2, "grip": 3, "stability": 4}},
	"dino": {"name": "Dino Trike", "price": 2030, "upgrade_base": 260, "blurb": "A tiny dinosaur with a very big attitude.", "stats": {"speed": 4, "grip": 4, "stability": 3}},
	"sneaker": {"name": "Giant Sneaker", "price": 630, "upgrade_base": 145, "blurb": "One enormous shoe. Two enormous wheels.", "stats": {"speed": 4, "grip": 2, "stability": 2}},
	"cow": {"name": "Cow", "price": 630, "upgrade_base": 150, "blurb": "A stubborn dairy-powered hill climber.", "stats": {"speed": 2, "grip": 4, "stability": 4}},
	"rollers": {"name": "Roller Skates", "price": 560, "upgrade_base": 135, "blurb": "Four tiny wheels and absolutely no brakes.", "stats": {"speed": 4, "grip": 2, "stability": 1}},
	"duck": {"name": "Rubber Duck", "price": 490, "upgrade_base": 130, "blurb": "A bath toy that escaped into motorsport.", "stats": {"speed": 3, "grip": 3, "stability": 3}},
	"office_chair": {"name": "Office Chair", "price": 770, "upgrade_base": 155, "blurb": "The fastest way to leave your desk.", "stats": {"speed": 3, "grip": 2, "stability": 2}},
	"pogo": {"name": "Pogo Stick", "price": 700, "upgrade_base": 145, "blurb": "Bounce first. Ask questions after landing.", "stats": {"speed": 4, "grip": 2, "stability": 1}},
	"wheelbarrow": {"name": "Wheelbarrow Racer", "price": 630, "upgrade_base": 145, "blurb": "One wheel, one tray, questionable engineering.", "stats": {"speed": 2, "grip": 3, "stability": 2}},
	"fridge": {"name": "Fridge on Wheels", "price": 840, "upgrade_base": 165, "blurb": "A refrigerator with a serious need for speed.", "stats": {"speed": 2, "grip": 3, "stability": 4}},
}
const VEHICLE_ORDER: Array[String] = ["hatchback", "pickup", "buggy", "monster", "supercar", "horse", "ostrich", "fox", "rocket", "scooter", "skate", "bed", "runner", "tractor", "snowmobile", "tank", "cart", "bathtub", "ufo", "sofa", "dino", "sneaker", "cow", "rollers", "duck", "office_chair", "pogo", "wheelbarrow", "fridge"]

const STAGES := {
	"meadow": {
		"name": "Meadow", "price": 0, "gravity": 820.0, "friction": 1.0,
		"blurb": "Rolling hills. Gentle to start, steep later.",
	},
	"canyon": {
		"name": "Canyon", "price": 3500, "gravity": 820.0, "friction": 0.82,
		"blurb": "Red-rock canyons, sharp ridges and rolling natural hills.",
	},
	"desert": {
		"name": "Desert", "price": 1500, "gravity": 820.0, "friction": 0.85,
		"blurb": "Long dunes and big jumps. Fuel is scarce.",
	},
	"arctic": {
		"name": "Arctic", "price": 5000, "gravity": 820.0, "friction": 0.45,
		"blurb": "Icy slopes under the northern lights. Grip is everything.",
	},
	"moon": {
		"name": "Moon", "price": 12000, "gravity": 300.0, "friction": 0.9,
		"blurb": "Low gravity. Enormous air time, easy to over-rotate.",
	},
}
const STAGE_ORDER: Array[String] = ["meadow", "desert", "canyon", "arctic", "moon"]


static func upgrade_cost(vehicle_id: String, level: int) -> int:
	var base: int = VEHICLES[vehicle_id]["upgrade_base"]
	return int(roundf(base * pow(UPGRADE_GROWTH, level) / 10.0)) * 10


static func upgrade_effect(key: String, level: int) -> float:
	match key:
		"engine":
			return 1.0 + 0.07 * level
		"tyres":
			return 1.0 + 0.05 * level
		"fuel":
			return 1.0 + 0.1 * level
		"suspension":
			return float(level) / MAX_UPGRADE_LEVEL
	push_error("Unknown upgrade key: %s" % key)
	return 1.0
