if minetest.get_modpath("upgrade_packs") then
	minetest.clear_craft({ output = 'upgrade_packs:hp_10' })

	minetest.register_craft({
		output = "upgrade_packs:hp_10",
		recipe = {
			{"terralibmt:heart_crystal", terralibmt_mcl.resource_default.goldblock, "terralibmt:heart_crystal"},
			{terralibmt_mcl.resource_default.goldblock, "vessels:steel_bottle", terralibmt_mcl.resource_default.goldblock},
			{"terralibmt:heart_crystal", terralibmt_mcl.resource_default.goldblock, "terralibmt:heart_crystal"},
		}
	})
end

if minetest.get_modpath("more_up_packs") then
	minetest.clear_craft({ output = 'more_up_packs:hp_20' })

	minetest.register_craft({
		output = "more_up_packs:hp_20",
		recipe = {
			{"terralibmt:life_fruit", terralibmt_mcl.resource_default.goldblock, "terralibmt:life_fruit"},
			{terralibmt_mcl.resource_default.goldblock, "upgrade_packs:hp_10", terralibmt_mcl.resource_default.goldblock},
			{"terralibmt:life_fruit", terralibmt_mcl.resource_default.goldblock, "terralibmt:fire_fruit"},
		}
	})
end
