extends Control

# BBCode for the About page's RichTextLabel. [font_size=14] lines are section headings.
const ABOUT_TEXT = """[center][font_size=20][b]Baker Fantasy[/b][/font_size]
[i]Every legend starts on an empty stomach.[/i][/center]

Baker Fantasy is an open-world sandbox RPG set in [b]Alloron[/b], a world where magic soaks into everything that grows, swims, flies or burns, and so into everything you can eat. You are a baker, a cook, a wandering cuisinier with one dream: to cook the finest mythical food the world has ever tasted.

There is no set path. You choose where to build your farm, what to grow, what to cook, who to feed and where to go. Your food can level up heroes and villains alike. It can feed gods and tame monsters. Gather legendary ingredients yourself, or send the heroes you've fed to bring them back to you.

[font_size=14][b]The World of Alloron[/b][/font_size]
Mages call the magic of Alloron [i]aether[/i]. Cooks just call it [i]flavor[/i]. Wheat grown on a ley line bakes into bread that mends broken bones. A stew of drakefin makes a coward brave until sundown. Whoever controls the kitchen controls a quiet kind of power, and kings, cults and gods all know it.

In the oldest myth, the gods once shared a single table: [b]the Godfeast[/b]. Every season they sat together, and their harmony kept the harvests full and the seas calm. Then came the quarrel over the Last Bite. The table split, the gods scattered to their own heavens, and they have not eaten together since. The divine are hungry. The world slowly frays. And from the empty seat at the broken table, something new was born.

[font_size=14][b]The Grey Hunger[/b][/font_size]
Across Alloron, crops are turning grey. Bread tastes of ash, honey of nothing at all. Where the blight spreads, food loses its magic, and people lose their will. Scholars call it the [b]Grey Hunger[/b]. The faithful whisper of the [b]Nameless Glutton[/b], a god born of the Last Bite who eats flavor itself.

The Grey Hunger creeps across the map day by day. Land you care for, cook for and feed holds out against it, and you can push it back. Regions left alone fall grey. Swords cannot cut a hunger, but a cook can hold it back.

[font_size=14][b]Your Bakery, Your Way[/b][/font_size]
You arrive in [b]Emberwick[/b], a sleepy village in the green hills of Hearthvale, with a pouch of wheat seeds and the keys to the cold oven of your grandmother, [b]Nana Odette[/b]. She was once the greatest chef in Alloron, until she vanished. She left you a set of well-worn knives, a 300-year-old talking sourdough starter named [b]Old Crusty[/b], and the [b]Hearthbook[/b], her recipe book with most of its pages torn out.

What comes next is up to you. Till your own fields, raise your own animals and build your own kitchen, bakery and homestead, wherever in Alloron you choose to put down roots.

[font_size=14][b]Regions of Alloron[/b][/font_size]
[b]Hearthvale[/b]: rolling wheatfields, windmills and Emberwick, your home. Golden grain, cockatrice eggs, river trout, orchard apples.
[b]The Saltspire Coast[/b]: sea cliffs, merfolk markets and kraken waters. Sea-glass salt, kraken ink, siren pearls, tidekelp.
[b]The Thornwild[/b]: a fey forest where mushrooms sing and paths rearrange themselves at night. Moonbee honey, dreamcaps, faeberries. The fey trade only in riddles and sweets.
[b]The Cinderpeaks[/b]: volcanoes, dragon roosts and the Ashen Steppes below. Fireroot peppers, magma salt, drakefin, and once in a lifetime a phoenix egg, freely given only at a rebirth.
[b]Frostmere[/b]: the frozen north, where frost giants herd woolly mammoths. Glacier berries, mammoth cream, ice-wine, rimefish.
[b]Gloamhollow[/b]: deep caverns shared uneasily by dwarves and goblins. Cave truffles, glowmoss, ember-ale yeast, crystal sugar.
[b]The Skyreach Isles[/b]: floating islands among the clouds. Griffon eggs, cloud cotton, windmelons and starfruit, which are literal fallen stars.
[b]The Dread Marches[/b]: the shadowed lands of necromancers and warlords. Nightshade, void plums, grave-moss and bloodwine. Dangerous, delicious, and a little cursed.
[b]The Heavens[/b]: the realms of the gods, reached only through deeds, devotion or a truly divine dish.

[font_size=14][b]Peoples & Characters[/b][/font_size]
Humans, elves, dwarves, orcs, halflings, merfolk, fey, goblins and dragonkin all live in Alloron, and every one of them has a cuisine, a sweet tooth and a grudge.
[b]Old Crusty[/b]: your sentient sourdough starter. Grumpy, wise and three centuries old. He remembers every recipe Nana Odette ever baked, but only when he's properly fed.
[b]Sir Aldric Brightmantle[/b]: a knight down on his luck and your very first hero customer. Feed him well and watch him become a legend.
[b]Varra Ironbelly[/b]: a dwarven merchant who sells anything from anywhere, at a price.
[b]Maximilian Saucier[/b]: Grand Chef of the [b]Gilded Ladle[/b], the royal chefs' guild. Your rival, a brilliant snob and keeper of a terrible secret.
[b]Morwen of Bramble Hollow[/b]: a witch who pays in curses and in kindness, depending on the pie.
[b]Kael the Bandit King[/b]: a villain with a fine palate. Feed him and his raids grow bolder. Refuse him and he'll remember.
[b]Ignathrax the Ember Wyrm[/b]: an ancient dragon who demands a feast from Emberwick every year, or the village burns.

[font_size=14][b]The Gods[/b][/font_size]
[b]Solenne[/b], goddess of sun and harvest. [b]Thal[/b], lord of the deep. [b]Mirrin[/b], the moon and keeper of dreams. [b]Grumbold[/b], the jolly god of hearth and hospitality. [b]Vesk[/b], the stormbringer. And the empty chair of the [b]Nameless Glutton[/b]. Offer them a dish worthy of their table and they'll grant blessings that change the world: endless summers, calm seas, prophetic dreams.

[font_size=14][b]What You Will Do[/b][/font_size]
[b]Farm.[/b] Till the soil, plant, water and harvest. Grow seasonal and magical crops, plant orchards, keep cockatrice hens and moonbee hives, and discover what grows when you plant a fallen star.
[b]Build.[/b] Chop wood, quarry stone and craft. Raise barns, mills, greenhouses and your own bakery, then furnish and decorate it any way you like. Claim land anywhere in the world.
[b]Prepare & Cook.[/b] Mill, churn, chop, press and ferment your harvest, then bake, roast, stew, brew, fry and make sweets at stations from a humble oven up to a star-forged hearth. Hands-on cooking means timing, heat and technique, and every dish is graded on taste, quality, freshness and presentation.
[b]Master the Aspects.[/b] Every ingredient carries magical aspects: [color=#e8743b]Ember[/color], [color=#4a9fd8]Tide[/color], [color=#a8d8e8]Gale[/color], [color=#a08060]Stone[/color], [color=#f0d860]Light[/color], [color=#8a6abf]Shadow[/color], [color=#6abf5a]Life[/color] and [color=#888888]Void[/color]. How you combine them decides what a dish [i]does[/i]. Ingredients come in rarities from Common, Fine, Rare and Mythic up to Divine.
[b]Run the Bakery.[/b] Set your menu and prices, serve a queue of villagers, adventurers and monsters, then upgrade and hire staff, from a goblin dishwasher to an elven pastry chef.
[b]Feed Heroes & Villains.[/b] Your food grants buffs, permanent level-ups and new abilities. The heroes you feed grow stronger, remember your kindness and come back. Villains do too. Who you feed shapes who rules Alloron.
[b]Commission Heroes.[/b] Post requests on your bakery's board. Heroes you've fed take on the quests, and the better you fed them, the better their odds. They bring back ingredients, stories and sometimes injuries.
[b]Adventure.[/b] Leave the village and explore in first person, in any direction. Forage, fish, hunt, mine and fight your way through dungeons armed with a rolling pin, a cleaver, a cast-iron pan and whatever you cooked that morning.
[b]Grow Your Skills.[/b] Farming, cooking, foraging, fishing, mining, combat, taming and trading all level up as you use them. Eat well: your own cooking fuels your health, stamina and strength.
[b]Tame Creatures.[/b] A well-fed monster is a friend for life. Feed creatures to win them as companions, helpers and mounts.
[b]Discover Recipes.[/b] Trade recipes with chefs across the world, find old recipe scrolls, or just experiment. Some discoveries will be legendary. Some will explode.
[b]Compete.[/b] Enter the cook-offs of every region and the [b]Grand Feast Tourney[/b], where the best chefs of the Gilded Ladle, the royal chefs' guild, wait for you.

[font_size=14][b]The World Moves Without You[/b][/font_size]
Alloron doesn't wait for you. Days and seasons turn, bringing festivals, weather and seasonal ingredients. Factions like the Gilded Ladle, the Adventurers' Guild, bandit clans and witch covens pursue their own plans, and territory shifts depending on who grows strong at your table. Rival chefs open shops of their own. Dragons demand their yearly feast, towns fall into famine, hero parties come home with tales and treasure, and the Grey Hunger never stops spreading.

[font_size=14][b]A Taste of the Menu[/b][/font_size]
[b]Phoenix Egg Souffle[/b]: revives the eater once from death.
[b]Troll Bread[/b]: slow, steady regeneration. Chewy.
[b]Kraken Ink Pasta[/b]: breathe underwater for an hour.
[b]Dragonpepper Chili[/b]: fire immunity, and fire breath.
[b]Moonbee Honey Cake[/b]: prophetic dreams.
[b]Frostberry Giant's Tart[/b]: grow to twice your size, briefly.
[b]Starfall Pie[/b]: a permanent increase to every stat. Divine rarity.
[b]Mimic Pie[/b]: sometimes it bites back.

[font_size=14][b]Long-Term Goals[/b][/font_size]
Set your own goals, or chase the great ones Alloron offers, all of them optional:
[b]Nana Odette's Trail.[/b] Her missing Hearthbook pages are hidden across the world, in dragon hoards, sunken ships and fey riddles. Find them to learn her recipes, and perhaps what became of her.
[b]The Blessings of the Gods.[/b] Earn every god's favor with dishes worthy of their table.
[b]The Godfeast.[/b] Gather one Divine ingredient from every heaven, climb to the Highest Table and cook the meal no mortal has ever cooked. Set the Godfeast again and face the Nameless Glutton, a hunger that can only be ended by being [i]satisfied[/i].
Whatever you achieve leaves its mark on the world, and the world keeps going. Build a bakery in every town, train apprentices to carry on your craft, or go home to Emberwick, where the bread is warm and the oven never goes cold again.

[font_size=14][b]Controls (prototype)[/b][/font_size]
WASD move, Space jump, E interact, Esc pauses."""

const Save = preload("res://save.gd")

var pages := {} # name -> VBoxContainer, only one visible at a time
var background := Color(0.3, 0.18, 0.1)


# The pause menu (pause.gd) extends this script and overrides _build_pages.
func _ready() -> void:
	set_anchors_preset(PRESET_FULL_RECT)
	var bg := ColorRect.new()
	bg.color = background
	bg.set_anchors_preset(PRESET_FULL_RECT)
	add_child(bg)
	_build_pages()
	_show("main")


func _build_pages() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	var main := _add_page("main")
	_add_title(main, "Baker Fantasy")
	if Save.exists():
		_add_button(main, "Continue", _start_game) # main.gd loads the save
	_add_button(main, "New Game", _new_game)
	_add_button(main, "Settings", _show.bind("settings"))
	_add_button(main, "About", _show.bind("about"))
	_add_settings_page()

	var about := _add_page("about")
	var text := RichTextLabel.new() # scrolls on its own
	text.bbcode_enabled = true
	text.text = ABOUT_TEXT
	text.custom_minimum_size = Vector2(440, 220)
	text.size_flags_horizontal = SIZE_SHRINK_CENTER
	text.add_theme_font_size_override("normal_font_size", 10)
	text.add_theme_font_size_override("bold_font_size", 10)
	text.add_theme_font_size_override("italics_font_size", 10)
	about.add_child(text)
	_add_button(about, "Back", _show.bind("main"))


func _start_game() -> void:
	get_tree().change_scene_to_file("res://main.tscn")


func _new_game() -> void:
	if not Save.exists():
		_start_game()
		return
	var confirm := ConfirmationDialog.new()
	confirm.dialog_text = "Overwrite your save?"
	confirm.ok_button_text = "Start New Game"
	confirm.confirmed.connect(func():
		Save.delete()
		_start_game())
	add_child(confirm)
	confirm.popup_centered()


func _add_settings_page() -> void:
	var settings := _add_page("settings")
	var fullscreen := CheckButton.new()
	fullscreen.text = "Fullscreen"
	fullscreen.size_flags_horizontal = SIZE_SHRINK_CENTER
	fullscreen.button_pressed = DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN
	fullscreen.toggled.connect(func(on): DisplayServer.window_set_mode(
		DisplayServer.WINDOW_MODE_FULLSCREEN if on else DisplayServer.WINDOW_MODE_WINDOWED))
	settings.add_child(fullscreen)
	_add_button(settings, "Back", _show.bind("main"))


func _add_title(parent: Node, text: String) -> void:
	var title := Label.new()
	title.text = text
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 32)
	parent.add_child(title)


func _add_page(page_name: String) -> VBoxContainer:
	var box := VBoxContainer.new()
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	box.set_anchors_preset(PRESET_FULL_RECT)
	box.add_theme_constant_override("separation", 8)
	add_child(box)
	pages[page_name] = box
	return box


func _add_button(parent: Node, text: String, on_press: Callable) -> Button:
	var b := Button.new()
	b.text = text
	b.custom_minimum_size.x = 120
	b.size_flags_horizontal = SIZE_SHRINK_CENTER
	b.pressed.connect(on_press)
	parent.add_child(b)
	return b


func _show(page_name: String) -> void:
	for p in pages:
		pages[p].visible = p == page_name
	if is_visible_in_tree(): # keyboard/gamepad navigation; the pause menu starts hidden
		pages[page_name].find_children("*", "BaseButton", false, false)[0].grab_focus()
