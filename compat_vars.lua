terralibmt = terralibmt or {}

terralibmt.resource_default = {}
terralibmt.sounds_default = {}
terralibmt.corelib = {}
terralibmt.upgrade_packs = "upgrade_packs"

local mtg_default = {
	brick="default:brick",
	clay="default:clay",
	cobble="default:cobble",
	diamond="default:diamond",
	dirt="default:dirt",
	dirt_with_grass="default:dirt_with_grass",
	goldblock="default:goldblock",
	gold_ingot="default:gold_ingot",
	mese_crystal="default:mese_crystal",
	tin_ingot="default:tin_ingot",
	mossycobble="default:mossycobble",
	obsidian="default:obsidian",
	stick="default:stick",
	flint="default:flint",
	paper="default:paper",
	torch="default:torch",
	stone="default:stone",
	silver_sand="default:silver_sand",
	sand="default:sand",
	water_source="default:water_source",
	lava_source="default:lava_source",
}

local mcl_core_default = {
	brick="mcl_core:brick",
	clay="mcl_core:clay",
	cobble="mcl_core:cobble",
	diamond="mcl_core:diamond",
	dirt="mcl_core:dirt",
	dirt_with_grass="mcl_core:dirt_with_grass",
	goldblock="mcl_core:goldblock",
	gold_ingot="mcl_core:gold_ingot",
	tin_ingot="mcl_core:copper_ingot", --no tin in mcl
	mese_crystal="mcl_redstone:redstone",
	mossycobble="mcl_core:mossycobble",
	obsidian="mcl_core:obsidian",
	stick="mcl_core:stick",
	flint="mcl_core:flint",
	paper="mcl_core:paper",
	torch="mcl_core:torch",
	stone="mcl_core:stone",
	silver_sand="mcl_core:sand",
	sand="mcl_core:sand",
	water_source="mcl_core:water_source",
	lava_source="mcl_core:lava_source",
}

local mcl_modules={"mcl_core","mcl_sounds","mcl_trees", "mcl_redstone"}
local use_mcl = true
for _,mod in ipairs(mcl_modules) do
        if not minetest.get_modpath(mod) then
                use_mcl=false
                break
        end
end

if use_mcl then
	terralibmt.resource_default = mcl_core_default
	terralibmt.sounds_default = mcl_sounds
	terralibmt.corelib = core
	terralibmt.mobslib = mcl_mobs
	terralibmt.add_plant_func = function(plant_id, definition) return false end -- replace default.register_plant with mcl_farming.add_plant wrapper.  Dummy for now.
else
	terralibmt.resource_default = mtg_default
	terralibmt.sounds_default = default
	terralibmt.corelib = minetest
	terralibmt.mobslib = mobs
	terralibmt.add_plant_func = farming.register_plant --(identifier, full_grown, names, interval, chance)
end
