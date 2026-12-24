terralibmt_mcl = terralibmt_mcl or {}

terralibmt_mcl.resource_default = {}
terralibmt_mcl.sounds_default = {}

local mtg_default = {
	brick="default:brick",
	clay="default:clay",
	cobble="default:cobble",
	diamond="default:diamond",
	dirt="default:dirt",
	goldblock="default:goldblock",
	mossycobble="default:mossycobble",
	obsidian="default:obsidian",
	stick="default:stick",
	stone="default:stone",
}

local mcl_core_default = {
	brick="mcl_core:brick",
	clay="mcl_core:clay",
	cobble="mcl_core:cobble",
	diamond="mcl_core:diamond",
	dirt="mcl_core:dirt",
	goldblock="mcl_core:goldblock",
	mossycobble="mcl_core:mossycobble",
	obsidian="mcl_core:obsidian",
	stick="mcl_core:stick",
	stone="mcl_core:stone",
}

local mcl_modules={"mcl_core","mcl_sounds","mcl_trees"}
local use_mcl = true
for _,mod in ipairs(mcl_modules) do
        if not minetest.get_modpath(mod) then
                use_mcl=false
                break
        end
end

if use_mcl then
	terralibmt_mcl.resource_default = mcl_core_default
	terralibmt_mcl.sounds_default = mcl_sounds
else
	terralibmt_mcl.resource_default = mtg_default
	terralibmt_mcl.sounds_default = default
end
