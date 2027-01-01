local catalyst_red = "angels-catalyst-metal-red"
local catalyst_green = "angels-catalyst-metal-green"
local catalyst_blue = "angels-catalyst-metal-blue"
local catalyst_yellow = "angels-catalyst-metal-yellow"
local replace_prototypes =
{
	[tree_seed] = tree_seed_angels,
    [catalyst_red] = catalyst_iron,
    [catalyst_green] = catalyst_iron,
    [catalyst_blue] = catalyst_iron,
    [catalyst_yellow] = catalyst_iron
}
TIMSABA.functions.replace_duplicate_prototypes(replace_prototypes)

local delete_proto =
{
    -- ANGELS RESOURCE REFINING
    "angels-thorium-ore",

    -- ANGELS METALLURGY CASTING
    "angels-plate-steel",
    "angels-plate-lead",
    "angels-plate-tin",
    "angels-silicon-wafer",
    "angels-plate-nickel",
    "angels-plate-aluminium",
    "angels-plate-zinc",
    "angels-plate-silver",
    "angels-plate-titanium",
    "angels-plate-gold",
    "angels-plate-tungsten",
    "angels-plate-glass",
    "angels-solder",

    -- ANGELS PETROCHEM REFINING
    "angels-solid-resin",
    "angels-solid-rubber",

    -- VOIDS
    "angels-chemical-void",
    "angels-water-void",

    -- SPACE AGE
    tree_seed
}
TIMSABA.functions.delete_duplicated_items(delete_proto)

local delete_prototypes =
{
    "angels-plutonium-239",
    "angels-plutonium-synthesis",
    "angels-plutonium-breeding",
    "angels-americium-regeneration",
    "angels-thorium-232",
    "angels-thorium-processing",

    -- ANGELS RESOURCE REFINING
    "angels-stone-from-crushed-stone",
    "angels-iron-pebbles",
    "angels-iron-nugget",
    "angels-iron-slag",
    "angels-copper-pebbles",
    "angels-copper-nugget",
    "angels-copper-slag",

    "angels-ore-chunk-mix6-processing",

    -- ANGELS METALLURGY SMELTING
    "angels-lead-ore",
    "angels-tin-ore",
    "angels-quartz",
    "angels-nickel-ore",
    "angels-bauxite-ore",
    "angels-zinc-ore",
    "angels-silver-ore",
    "angels-rutile-ore",
    "angels-gold-ore",
    "angels-tungsten-ore",
    "angels-solder-mixture",

    -- ANGELS METALLURGY CASTING
    "angels-rod-stack-iron",
    "angels-rod-stack-iron-2",
    "angels-rod-iron-2",
    "angels-rod-stack-steel",
    "angels-rod-stack-steel-2",
    "angels-rod-steel-2",
    "angels-mold-expendable",
    "angels-mold-non-expendable",
    "angels-mold-non-expendable-wash",
    "angels-motor-casing-0",
    "angels-spent-mold-non-expendable",
    "angels-casting-powder-tungsten",
    "angels-casting-powder-tungsten-2",
    "angels-casing-resin-mold",
    "angels-plate-glass-2",
    "angels-plate-glass-3",
    "angels-liquid-molten-solder-4",
    "angels-sintering-oven",
    "angels-sintering-oven-2",
    "angels-sintering-oven-3",
    tech_powder_metallurgy_1,

    -- ANGELS PETROCHEM REFINING
    "angels-pellet-coke",
    "angels-sulfur-air-scrubbing",
    catalyst_red,
    catalyst_green,
    catalyst_blue,
    catalyst_yellow,

    -- ANGELS WATER TREATMENT
    "angels-solid-salt-dissolving",

    -- ANGELS BIOPROCESSING
    "angels-liquid-polluted-fish-atmosphere-raw-meat",
    "angels-alien-fish-0-raw",
    "angels-angels-liquid-polluted-fish-atmosphere-raw-meat",
    "angels-crystal-splinter-cutting",
    "angels-crystal-shard-cutting",
    "angels-crystal-full-cutting"
}
TIMSABA.functions.delete_prototypes(delete_prototypes)

-- REPLACEMENT RECIPE (FLUID --> ITEM)
local delete_prototypes =
{
    "angels-liquid-polyethylene",
	"angels-liquid-phenol",
	"angels-liquid-bisphenol-a",
	"angels-liquid-cellulose-acetate-mixture",
	"angels-liquid-cellulose-acetate"
}
TIMSABA.functions.delete_prototypes(delete_prototypes)

-- REPLACEMENT RECIPE (RECIPE = ITEM)
local platinum_ore_processing = "angels-platinum-ore-processing"
local platinum_processed_processing = "angels-platinum-processed-processing"
local pellet_platinum_smelting = "angels-pellet-platinum-smelting"
local liquid_hexachloroplatinic_acid_smelting = "angels-liquid-hexachloroplatinic-acid-smelting"
local platinum_ore_smelting = "angels-platinum-ore-smelting"
local processed_platinum_smelting = "angels-processed-platinum-smelting"
local solid_ammonium_chloroplatinate_smelting = "angels-solid-ammonium-chloroplatinate-smelting"
--local 
local replacements_recipe_item =
{
	[platinum_ore_processing] = platinum_processed,
	[platinum_processed_processing] = platinum_pellet,
	[pellet_platinum_smelting] = hexachloroplatinic_acid,
	[liquid_hexachloroplatinic_acid_smelting] = ammonium_hexachloroplatinate_IV,
	[platinum_ore_smelting] = platinum_ingot,
	[processed_platinum_smelting] = platinum_ingot_2,
	[solid_ammonium_chloroplatinate_smelting] = platinum_ingot_3,
	--[] = platinum_powder
}
for _, technology in pairs(data_technology or {}) do
	if technology.effects then
		for _, effect in pairs(technology.effects) do
			if effect.type == unlock_recipe then
				local replace = replacements_recipe_item[effect.recipe]
				if replace then
					effect.recipe = replace
				end
			end
		end
	end
end
data_recipe[platinum_ore_processing] = nil
data_recipe[platinum_processed_processing] = nil
data_recipe[pellet_platinum_smelting] = nil
data_recipe[liquid_hexachloroplatinic_acid_smelting] = nil
data_recipe[platinum_ore_smelting] = nil
data_recipe[processed_platinum_smelting] = nil
data_recipe[solid_ammonium_chloroplatinate_smelting] = nil
--data_recipe[] = nil

for i, prerequisite in ipairs(data_technology[tech_sulfur_processing_1].prerequisites) do
    if prerequisite == tech_nickel_smelting_1 then
        table.remove(data_technology[tech_sulfur_processing_1].prerequisites, i) break
    end
end

for i, prerequisite in ipairs(data_technology[tech_chromium_smelting_2].prerequisites) do
    if prerequisite == cryogenic_science_pack then
        table.remove(data_technology[tech_chromium_smelting_2].prerequisites, i) break
    end
end

if not mods[corrundum_mods] then
    data_recipe[platinum_plate] = nil
end

data_mining_drill[heavy_offshore_pump] = nil
data_pump_offshore["angels-sea-pump-placeable"] = nil

local sea_pump_resource = "angels-sea-pump-resource"
data_resource[sea_pump_resource].autoplace = nil
data_resource[sea_pump_resource].hidden = true

data_technology["angels-rubber"] = nil