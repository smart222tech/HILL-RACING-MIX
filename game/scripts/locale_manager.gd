extends Node
## Runtime EN / DE / RU strings. Language choice is stored by GameState.
signal language_changed(language: String)

const LANGUAGES := ["en", "de", "ru"]
const NAMES := {"en":"English", "de":"Deutsch", "ru":"Русский"}
const TEXT := {
	"de": {
		"HILL GAME":"HÜGELRENNEN", "Climb the hills. Collect coins. Upgrade.":"Erklimme Hügel. Sammle Münzen. Verbessere dein Fahrzeug.",
		"Garage":"Garage", "Stages":"Strecken", "Settings":"Einstellungen", "DRIVE":"FAHREN",
		"Back":"Zurück", "Music":"Musik", "Sound effects":"Soundeffekte", "Wobbly pen lines":"Animierte Linien",
		"Language":"Sprache", "English":"Englisch", "Deutsch":"Deutsch", "Русский":"Russisch",
		"Erase my progress":"Spielstand löschen", "Coins, vehicles, stages, upgrades and best distances.":"Münzen, Fahrzeuge, Strecken, Upgrades und Bestleistungen.",
		"Erase everything? This cannot be undone.":"Alles löschen? Dieser Vorgang kann nicht rückgängig gemacht werden.",
		"No, keep it":"Nein, behalten", "YES, ERASE":"JA, LÖSCHEN", "Progress erased. You are back to the start.":"Spielstand gelöscht. Du beginnst von vorn.",
		"Speed":"Geschwindigkeit", "Grip":"Grip", "Stability":"Stabilität", "locked":"gesperrt",
		"Selected":"Ausgewählt", "SELECT":"AUSWÄHLEN", "BUY":"KAUFEN", "UPGRADE":"VERBESSERN",
		"Best: %s m":"Bestleistung: %s m", "No run yet":"Noch keine Fahrt", "no run yet":"Noch keine Fahrt",
		"Best distances are with your %s":"Bestleistungen mit deinem %s", "OUT OF FUEL":"KEIN BENZIN",
		"CRASHED!":"UNFALL!", "RUN ENDED":"FAHRT BEENDET", "fuel":"Benzin", "best %s m":"Rekord %s m",
		"Pickup":"Pickup", "Monster Truck":"Monstertruck", "Supercar":"Supersportwagen", "Hatchback":"Kleinwagen", "Horse":"Pferd", "Ostrich":"Strauß", "Buggy":"Buggy",
		"Meadow":"Wiese", "Desert":"Wüste", "Arctic":"Arktis", "Moon":"Mond", "Canyon":"Canyon",
		"Pause":"Pause", "Resume":"Weiter", "Quit":"Beenden", "Run ended":"Fahrt beendet",
	},
	"ru": {
		"HILL GAME":"ГОНКИ ПО ХОЛМАМ", "Climb the hills. Collect coins. Upgrade.":"Преодолевай холмы. Собирай монеты. Улучшай машину.",
		"Garage":"Гараж", "Stages":"Трассы", "Settings":"Настройки", "DRIVE":"ЕХАТЬ",
		"Back":"Назад", "Music":"Музыка", "Sound effects":"Звуковые эффекты", "Wobbly pen lines":"Анимация линий",
		"Language":"Язык", "English":"Английский", "Deutsch":"Немецкий", "Русский":"Русский",
		"Erase my progress":"Сбросить прогресс", "Coins, vehicles, stages, upgrades and best distances.":"Монеты, транспорт, трассы, улучшения и рекорды.",
		"Erase everything? This cannot be undone.":"Удалить весь прогресс? Это действие нельзя отменить.",
		"No, keep it":"Нет, оставить", "YES, ERASE":"ДА, УДАЛИТЬ", "Progress erased. You are back to the start.":"Прогресс сброшен. Начни сначала.",
		"Speed":"Скорость", "Grip":"Сцепление", "Stability":"Устойчивость", "locked":"закрыто",
		"Selected":"Выбрано", "SELECT":"ВЫБРАТЬ", "BUY":"КУПИТЬ", "UPGRADE":"УЛУЧШИТЬ",
		"Best: %s m":"Рекорд: %s м", "No run yet":"Пока нет заездов", "no run yet":"Пока нет заездов",
		"Best distances are with your %s":"Рекорды на транспорте: %s", "OUT OF FUEL":"ЗАКОНЧИЛОСЬ ТОПЛИВО",
		"CRASHED!":"АВАРИЯ!", "RUN ENDED":"ЗАЕЗД ЗАВЕРШЁН", "fuel":"Топливо", "best %s m":"Рекорд %s м",
		"Pickup":"Пикап", "Monster Truck":"Монстр-трак", "Supercar":"Суперкар", "Hatchback":"Хэтчбек", "Horse":"Лошадь", "Ostrich":"Страус", "Buggy":"Багги",
		"Meadow":"Луг", "Desert":"Пустыня", "Arctic":"Арктика", "Moon":"Луна", "Canyon":"Каньон",
		"Pause":"Пауза", "Resume":"Продолжить", "Quit":"Выйти", "Run ended":"Заезд завершён",
	}
}

var current := "en"

func _ready() -> void:
	current = str(GameState.language)
	if not LANGUAGES.has(current):
		current = "en"

func text(source: String) -> String:
	return str(TEXT.get(current, {}).get(source, source))

func set_language(language: String) -> void:
	if not LANGUAGES.has(language) or current == language:
		return
	current = language
	GameState.set_language(language)
	language_changed.emit(language)

func language_name(language: String) -> String:
	return str(NAMES.get(language, NAMES.en))
