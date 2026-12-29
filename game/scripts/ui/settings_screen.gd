class_name SettingsScreen
extends MenuScreen
## Settings: a checklist of switches, and a two-step erase of all progress.

const LIST_WIDTH := 760.0
const ERASED_MESSAGE := "Progress erased. You are back to the start."

var _reset_box: VBoxContainer
var _status: Label


func _ready() -> void:
	var page := build_page(LocaleManager.text("Settings"))
	var column := UiKit.vbox(6)
	column.custom_minimum_size = Vector2(LIST_WIDTH, 0.0)
	column.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	column.size_flags_vertical = Control.SIZE_EXPAND_FILL
	page.add_child(column)
	column.add_child(_build_language_picker())
	column.add_child(_build_toggle(LocaleManager.text("Music"), GameState.music_on, GameState.set_music))
	column.add_child(_build_toggle(LocaleManager.text("Sound effects"), GameState.sfx_on, GameState.set_sfx))
	column.add_child(_build_toggle(LocaleManager.text("Wobbly pen lines"), GameState.wobble_on, GameState.set_wobble))
	column.add_child(PenRule.new())
	var privacy := UiButton.create(LocaleManager.text("Privacy policy"), UiButton.Kind.LINK, 28)
	privacy.name = "PrivacyPolicy"
	privacy.pressed.connect(_open_privacy_policy)
	column.add_child(privacy)
	_reset_box = UiKit.vbox(10)
	column.add_child(_reset_box)
	_status = UiKit.label("", 30, Paper.current.red)
	_status.visible = false
	column.add_child(_status)
	_show_reset(false)


func _build_language_picker() -> VBoxContainer:
	var box := UiKit.vbox(6)
	box.add_child(UiKit.label(LocaleManager.text("Language"), 34, Paper.current.text(), UiKit.MARKER))
	var row := UiKit.hbox(16)
	for id in LocaleManager.LANGUAGES:
		var button := UiButton.create(LocaleManager.language_name(id), UiButton.Kind.PATCH if GameState.language == id else UiButton.Kind.LINK, 30)
		button.name = "Language_" + id
		button.pressed.connect(_choose_language.bind(id))
		row.add_child(button)
	box.add_child(row)
	return box


func _choose_language(id: String) -> void:
	LocaleManager.set_language(id)
	navigate.emit("settings")


func _build_toggle(title: String, is_on: bool, setter: Callable) -> UiToggle:
	var toggle := UiToggle.make_toggle(title, is_on)
	toggle.name = "Toggle_" + title.replace(" ", "")
	toggle.toggled.connect(setter)
	return toggle


## Swaps the reset area between its idle link and the confirm step.
func _show_reset(confirming: bool) -> void:
	for child in _reset_box.get_children():
		_reset_box.remove_child(child)
		child.queue_free()
	if confirming:
		_build_confirm()
	else:
		_build_idle()


func _build_idle() -> void:
	var reset := UiButton.create(LocaleManager.text("Erase my progress"), UiButton.Kind.LINK, 44)
	reset.name = "Reset"
	reset.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	reset.pressed.connect(_on_reset_pressed)
	_reset_box.add_child(reset)
	_reset_box.add_child(UiKit.label(LocaleManager.text("Coins, vehicles, stages, upgrades and best distances."), 28))


func _build_confirm() -> void:
	_reset_box.add_child(UiKit.label(LocaleManager.text("Erase everything? This cannot be undone."), 40, Paper.current.red))
	var row := UiKit.hbox(40)
	var cancel := UiButton.create(LocaleManager.text("No, keep it"), UiButton.Kind.LINK, 44)
	cancel.name = "CancelReset"
	cancel.pressed.connect(_show_reset.bind(false))
	row.add_child(cancel)
	var confirm := UiButton.create(LocaleManager.text("YES, ERASE"), UiButton.Kind.ERASE, 34)
	confirm.name = "ConfirmReset"
	confirm.pressed.connect(_on_confirm_pressed)
	row.add_child(confirm)
	_reset_box.add_child(row)


func _on_reset_pressed() -> void:
	_status.visible = false
	_show_reset(true)


func _on_confirm_pressed() -> void:
	GameState.reset_progress()
	_show_reset(false)
	_status.text = LocaleManager.text(ERASED_MESSAGE)
	_status.visible = true


func _open_privacy_policy() -> void:
	var error := OS.shell_open("https://raw.githubusercontent.com/smart222tech/RIDGE-RUSH/main/PRIVACY_POLICY.md")
	if error != OK:
		push_warning("Could not open the RIDGE RUSH privacy policy: %s" % error)
