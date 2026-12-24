if minetest.get_modpath("upgrade_packs") then
	minetest.clear_craft({ output = 'upgrade_packs:hp_10' })

	minetest.register_craft({
		output = "upgrade_packs:hp_10",
		recipe = {
			{"terralibmt:heart_crystal", "mcl_core:goldblock", "terralibmt:heart_crystal"},
			{"mcl_core:goldblock", "vessels:steel_bottle", "mcl_core:goldblock"},
			{"terralibmt:heart_crystal", "mcl_core:goldblock", "terralibmt:heart_crystal"},
		}
	})
end

if minetest.get_modpath("more_up_packs") then
	minetest.clear_craft({ output = 'more_up_packs:hp_20' })

	minetest.register_craft({
		output = "more_up_packs:hp_20",
		recipe = {
			{"terralibmt:life_fruit", "mcl_core:goldblock", "terralibmt:life_fruit"},
			{"mcl_core:goldblock", "upgrade_packs:hp_10", "mcl_core:goldblock"},
			{"terralibmt:life_fruit", "mcl_core:goldblock", "terralibmt:fire_fruit"},
		}
	})
end
