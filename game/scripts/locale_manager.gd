extends Node
## Runtime EN / DE / RU strings. Language choice is stored by GameState.
signal language_changed(language: String)

const LANGUAGES := ["en", "de", "ru"]
const NAMES := {"en":"English", "de":"Deutsch", "ru":"Русский"}
const TEXT := {
	"de": {
		"RIDGE RUSH":"RIDGE RUSH", "Created by Pavel • PVUL":"Erstellt von Pavel • PVUL", "Original MIT base: saifcs50-cs50":"Ursprüngliche MIT-Basis: saifcs50-cs50", "Climb the hills. Collect coins. Upgrade.":"Erklimme Hügel. Sammle Münzen. Verbessere dein Fahrzeug.",
		"Garage":"Garage", "Stages":"Strecken", "Settings":"Einstellungen", "DRIVE":"FAHREN",
		"Back":"Zurück", "Privacy policy":"Datenschutzerklärung", "Music":"Musik", "Sound effects":"Soundeffekte", "Wobbly pen lines":"Animierte Linien",
		"Language":"Sprache", "English":"Englisch", "Deutsch":"Deutsch", "Русский":"Russisch",
		"Erase my progress":"Spielstand löschen", "Coins, vehicles, stages, upgrades and best distances.":"Münzen, Fahrzeuge, Strecken, Upgrades und Bestleistungen.",
		"Erase everything? This cannot be undone.":"Alles löschen? Dieser Vorgang kann nicht rückgängig gemacht werden.",
		"No, keep it":"Nein, behalten", "YES, ERASE":"JA, LÖSCHEN", "Progress erased. You are back to the start.":"Spielstand gelöscht. Du beginnst von vorn.",
		"Speed":"Geschwindigkeit", "Grip":"Grip", "Stability":"Stabilität", "locked":"gesperrt",
		"Selected":"Ausgewählt", "SELECT":"AUSWÄHLEN", "BUY":"KAUFEN", "UPGRADE":"VERBESSERN",
		"Best: %s m":"Bestleistung: %s m", "No run yet":"Noch keine Fahrt", "no run yet":"Noch keine Fahrt",
		"Best distances are with your %s":"Bestleistungen mit deinem %s", "OUT OF FUEL":"KEIN BENZIN",
		"CRASHED!":"UNFALL!", "RUN ENDED":"FAHRT BEENDET", "fuel":"Benzin", "best %s m":"Rekord %s m",
		"Pickup":"Pickup", "Monster Truck":"Monstertruck", "Supercar":"Supersportwagen", "Hatchback":"Kleinwagen", "Horse":"Pferd", "Ostrich":"Strauß", "Buggy":"Buggy", "Fox Runner":"Fuchs", "Rocket Buggy":"Raketen-Buggy", "Kick Scooter":"Tretroller", "Skateboard":"Skateboard", "Big Wheel Bed":"Bett auf Rädern", "Wheelman":"Radfahrer", "Tractor":"Traktor", "Snowmobile":"Schneemobil", "Mini Tank":"Mini-Panzer", "Shopping Cart":"Einkaufswagen", "Turbo Bathtub":"Turbo-Badewanne", "UFO":"UFO", "Sofa Racer":"Sofa-Racer", "Dino Trike":"Dino-Trike", "Giant Sneaker":"Riesensneaker", "Cow":"Kuh", "Roller Skates":"Rollschuhe", "Rubber Duck":"Quietscheente", "Office Chair":"Bürostuhl", "Pogo Stick":"Pogo-Stick", "Wheelbarrow Racer":"Schubkarren-Racer", "Fridge on Wheels":"Kühlschrank auf Rädern",
		"Meadow":"Wiese", "Desert":"Wüste", "Canyon":"Canyon", "Arctic":"Arktis", "Moon":"Mond", "Power +%d%%":"Leistung +%d%%", "Maxed out":"Maximal", "Stock":"Standard", "This is your ride":"Das ist dein Fahrzeug", "Yours, not selected":"Dein Fahrzeug, nicht ausgewählt", "Buy this vehicle to upgrade it":"Kaufe dieses Fahrzeug für Upgrades", "Pause":"Pause", "Paused":"Pausiert", "Resume":"Weiter", "Quit run":"Fahrt beenden", "Run ended":"Fahrt beendet", "No coins collected yet":"Noch keine Münzen gesammelt", "Quitting keeps your %s coins":"Beim Beenden bleiben dir %s Münzen", "TRY AGAIN":"NOCHMAL", "Name: %s":"Fahrzeug: %s", "Subject: %s":"Strecke: %s", "Coins this run":"Münzen in dieser Fahrt", "Coins in the bank":"Münzen insgesamt", "Best distance":"Bestweite", "BRAKE":"BREMSEN", "GAS":"GAS", "AIR %d cm   •   +%d PTS":"LUFT %d cm   •   +%d PTS",
	},
	"ru": {
		"RIDGE RUSH":"RIDGE RUSH", "Created by Pavel • PVUL":"Создано Павлом • PVUL", "Original MIT base: saifcs50-cs50":"Исходная основа под MIT-лицензией: saifcs50-cs50", "Climb the hills. Collect coins. Upgrade.":"Преодолевай холмы. Собирай монеты. Улучшай машину.",
		"Garage":"Гараж", "Stages":"Трассы", "Settings":"Настройки", "DRIVE":"ЕХАТЬ",
		"Back":"Назад", "Privacy policy":"Политика конфиденциальности", "Music":"Музыка", "Sound effects":"Звуковые эффекты", "Wobbly pen lines":"Анимация линий",
		"Language":"Язык", "English":"Английский", "Deutsch":"Немецкий", "Русский":"Русский",
		"Erase my progress":"Сбросить прогресс", "Coins, vehicles, stages, upgrades and best distances.":"Монеты, транспорт, трассы, улучшения и рекорды.",
		"Erase everything? This cannot be undone.":"Удалить весь прогресс? Это действие нельзя отменить.",
		"No, keep it":"Нет, оставить", "YES, ERASE":"ДА, УДАЛИТЬ", "Progress erased. You are back to the start.":"Прогресс сброшен. Начни сначала.",
		"Speed":"Скорость", "Grip":"Сцепление", "Stability":"Устойчивость", "locked":"закрыто",
		"Selected":"Выбрано", "SELECT":"ВЫБРАТЬ", "BUY":"КУПИТЬ", "UPGRADE":"УЛУЧШИТЬ",
		"Best: %s m":"Рекорд: %s м", "No run yet":"Пока нет заездов", "no run yet":"Пока нет заездов",
		"Best distances are with your %s":"Рекорды на транспорте: %s", "OUT OF FUEL":"ЗАКОНЧИЛОСЬ ТОПЛИВО",
		"CRASHED!":"АВАРИЯ!", "RUN ENDED":"ЗАЕЗД ЗАВЕРШЁН", "fuel":"Топливо", "best %s m":"Рекорд %s м",
		"Pickup":"Пикап", "Monster Truck":"Монстр-трак", "Supercar":"Суперкар", "Hatchback":"Хэтчбек", "Horse":"Лошадь", "Ostrich":"Страус", "Buggy":"Багги", "Fox Runner":"Лиса", "Rocket Buggy":"Ракетный багги", "Kick Scooter":"Самокат", "Skateboard":"Скейтборд", "Big Wheel Bed":"Кровать на колёсах", "Wheelman":"Человек на колёсах", "Tractor":"Трактор", "Snowmobile":"Снегоход", "Mini Tank":"Мини-танк", "Shopping Cart":"Тележка", "Turbo Bathtub":"Ванная на колёсах", "UFO":"НЛО", "Sofa Racer":"Диван-гонщик", "Dino Trike":"Дино-трайк", "Giant Sneaker":"Гигантский кроссовок", "Cow":"Корова", "Roller Skates":"Ролики", "Rubber Duck":"Резиновая уточка", "Office Chair":"Офисное кресло", "Pogo Stick":"Пого-стик", "Wheelbarrow Racer":"Тачка-гонщик", "Fridge on Wheels":"Холодильник на колёсах",
		"Meadow":"Луг", "Desert":"Пустыня", "Canyon":"Каньон", "Arctic":"Арктика", "Moon":"Луна", 
		"Power +%d%%":"Мощность +%d%%", "Maxed out":"Максимум", "Stock":"Стандарт", "This is your ride":"Это твой транспорт", "Yours, not selected":"Твой транспорт, не выбран", "Buy this vehicle to upgrade it":"Купи транспорт для улучшений", "Pause":"Пауза", "Paused":"Пауза", "Resume":"Продолжить", "Quit run":"Завершить заезд", "Run ended":"Заезд завершён", "No coins collected yet":"Монеты пока не собраны", "Quitting keeps your %s coins":"При выходе сохранятся %s монет", "TRY AGAIN":"ЕЩЁ РАЗ", "Name: %s":"Транспорт: %s", "Subject: %s":"Трасса: %s", "Coins this run":"Монеты за заезд", "Coins in the bank":"Всего монет", "Best distance":"Рекордная дистанция", "BRAKE":"ТОРМОЗ", "GAS":"ГАЗ", "AIR %d cm   •   +%d PTS":"ПОЛЁТ %d см   •   +%d ОЧКОВ",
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
