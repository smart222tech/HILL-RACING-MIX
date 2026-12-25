class_name HomeScreen
extends MenuScreen
## Main menu: the title, the way to the garage, the stages and the settings, and DRIVE circled in red.
## MenuRoot shows the selected vehicle on the selected stage behind it (HomeWorld).

const DRIVE_SIZE := Vector2(356.0, 168.0)
const NAV_GAP := 40


func _ready() -> void:
	var page := UiKit.vbox(0)
	add_child(page)
	page.add_child(_build_top_row())
	page.add_child(BlockTitle.new(LocaleManager.text("PVUL RIDGE RUSH")))
	var row := UiKit.hbox(0)
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	page.add_child(row)
	row.add_child(_build_nav())
	row.add_child(UiKit.spacer())
	row.add_child(_build_drive_button())
	var credits := UiKit.vbox(2)
	var creator := UiKit.label(LocaleManager.text("Created by Pavel • PVUL"), 18)
	creator.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	credits.add_child(creator)
	var origin := UiKit.label(LocaleManager.text("PVUL edition by Pavel • MIT base: saifcs50-cs50"), 14)
	origin.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	credits.add_child(origin)
	page.add_child(credits)


func _build_top_row() -> HBoxContainer:
	var row := UiKit.hbox(0)
	row.add_child(UiKit.label(LocaleManager.text("Climb the hills. Collect coins. Upgrade."), 32))
	row.add_child(UiKit.spacer())
	row.add_child(CoinBadge.new())
	return row


func _build_nav() -> VBoxContainer:
	var column := UiKit.vbox(0)
	var links := UiKit.hbox(NAV_GAP)
	for entry: Array in [[LocaleManager.text("Garage"), "garage"], [LocaleManager.text("Stages"), "stages"], [LocaleManager.text("Settings"), "settings"]]:
		var button := UiButton.create(entry[0], UiButton.Kind.LINK, 48)
		button.name = entry[0]
		button.pressed.connect(go.bind(entry[1]))
		links.add_child(button)
	column.add_child(links)
	column.add_child(UiKit.label("  " + _ride_text(), 28))
	return column


func _ride_text() -> String:
	var vehicle_name: String = LocaleManager.text(Catalog.VEHICLES[GameState.selected_vehicle]["name"])
	var stage_name: String = LocaleManager.text(Catalog.STAGES[GameState.selected_stage]["name"])
	var best := GameState.best_for(GameState.selected_stage, GameState.selected_vehicle)
	var best_text := LocaleManager.text("best %s m") % UiKit.format_int(int(best)) if best > 0.0 else LocaleManager.text("no run yet")
	return "%s on %s, %s" % [vehicle_name, stage_name, best_text]


func _build_drive_button() -> UiButton:
	var drive := UiButton.create(LocaleManager.text("DRIVE"), UiButton.Kind.CIRCLED, 78)
	drive.name = "Drive"
	drive.custom_minimum_size = DRIVE_SIZE
	drive.pressed.connect(go.bind("drive"))
	return drive
