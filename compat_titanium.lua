if minetest.get_modpath("titanium") then

	minetest.register_node("terralibmt:titanstone", {
		description = ("Titanstone"),
		tiles = {"terralibmt_titanstone.png"},
		groups = {cracky = 1, level = 2},
		drop = terralibmt_mcl.resource_default.obsidian,
		sounds = terralibmt_mcl.sounds_default.node_sound_stone_defaults(),
	})

	minetest.register_node("terralibmt:titanstone_brick", {
		description = ("Titanstone Brick"),
		tiles = {"terralibmt_titanstone_brick.png"},
		groups = {cracky = 1, level = 2},
		drop = terralibmt_mcl.resource_default.obsidian,
		sounds = terralibmt_mcl.sounds_default.node_sound_stone_defaults(),
	})

	minetest.register_craft({
		output = "terralibmt:titanstone 4",
		recipe = {
			{terralibmt_mcl.resource_default.obsidian, terralibmt_mcl.resource_default.obsidian, terralibmt_mcl.resource_default.obsidian},
			{terralibmt_mcl.resource_default.obsidian, "titanium:titanium", terralibmt_mcl.resource_default.obsidian},
			{terralibmt_mcl.resource_default.obsidian, terralibmt_mcl.resource_default.obsidian, terralibmt_mcl.resource_default.obsidian},
		}
	})

	minetest.register_craft({
		output = "terralibmt:titanstone_brick 4",
		recipe = {
			{"terralibmt:titanstone", "terralibmt:titanstone"},
			{"terralibmt:titanstone", "terralibmt:titanstone"},
		}
	})
end
