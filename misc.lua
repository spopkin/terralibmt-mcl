-- Tonic bottle for tlib_potions

minetest.register_node("terralibmt:tonic_bottle", {
	description = ("Empty Tonic Bottle"),
	drawtype = "plantlike",
	tiles = {"terralibmt_tonic_bottle_placed.png"},
	inventory_image = "terralibmt_tonic_bottle.png",
	wield_image = "terralibmt_tonic_bottle.png",
	paramtype = "light",
	is_ground_content = false,
	walkable = false,
	selection_box = {
		type = "fixed",
		fixed = {-0.25, -0.5, -0.25, 0.25, 0.3, 0.25}
	},
	groups = {vessel = 1, dig_immediate = 3, attached_node = 1},
	sounds = mcl_sounds.node_sound_glass_defaults(),
})

minetest.register_craft( {
	output = "terralibmt:tonic_bottle 10",
	recipe = {
		{"mcl_core:obsidian", "", "mcl_core:obsidian"},
		{"mcl_core:obsidian", "", "mcl_core:obsidian"},
		{"", "mcl_core:obsidian", ""}
	}
})

	minetest.register_decoration({
		deco_type = "simple",
		place_on = {"mcl_core:dry_dirt_with_grass"},
		sidelen = 4,
		noise_params = {
			offset = -1.5,
			scale = -1.5,
			spread = {x = 200, y = 200, z = 200},
			seed = 330,
			octaves = 4,
			persist = 1.0
		},
		biomes = {"savanna"},
		y_max = 31000,
		y_min = 1,
		decoration = "mcl_core:clay",
		place_offset_y = -1,
		flags = "force_placement",
	})
