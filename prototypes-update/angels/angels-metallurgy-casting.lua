local function water_rolls_recipe(name, order, molten, roll, element)
    data_item[name].localised_description = show_formula and {chemical_formula, element} or nil
    data_item[name].order = order
    data_recipe[name].icons = TWO_I(molten, roll, number_1)
    data_recipe[name].order = order
    data_recipe[name].energy_required = 8
    data_recipe[name].ingredients =
    {
        {type = fluid, name = molten, amount = 240},
        {type = fluid, name = water_purified_angels, amount = 240}
    }
    data_recipe[name].results =
    {
        {type = item, name = roll, amount = 8},
        {type = fluid, name = steam, amount = 120} -- 240
    }
    data_recipe[name].main_product = roll
end

local function coolant_rolls_recipe(name, order, molten, roll)
    data_recipe[name].icons = TWO_I(molten, roll, number_2)
    data_recipe[name].order = order
    data_recipe[name].energy_required = 8
    data_recipe[name].ingredients =
    {
        {type = fluid, name = molten, amount = 240},
        {type = fluid, name = coolant, amount = 240}
    }
    data_recipe[name].results =
    {
        {type = item, name = roll, amount = 16},
        {type = fluid, name = coolant_used, amount = 120, temperature = 300} -- 240
    }
    data_recipe[name].main_product = roll
end

local function water_wire_coils_recipe(name, order, molten, wire_coil, element)
    if element then data_item[name].localised_description = show_formula and {chemical_formula, element} or nil end
    if order then data_item[name].order = order end
    data_recipe[name].icons = TWO_I(molten, wire_coil, number_1)
    if order then data_recipe[name].order = order end
    data_recipe[name].energy_required = 8
    data_recipe[name].ingredients =
    {
        {type = fluid, name = molten, amount = 240},
        {type = fluid, name = water_purified_angels, amount = 240}
    }
    data_recipe[name].results =
    {
        {type = item, name = wire_coil, amount = 16},
        {type = fluid, name = steam, amount = 120} -- 240
    }
    data_recipe[name].main_product = wire_coil
end

local function coolant_wire_coils_recipe(name, order, molten, wire_coil)
    data_recipe[name].icons = TWO_I(molten, wire_coil, number_2)
    if order then data_recipe[name].order = order end
    data_recipe[name].energy_required = 8
    data_recipe[name].ingredients =
    {
        {type = fluid, name = molten, amount = 240},
        {type = fluid, name = coolant, amount = 240}
    }
    data_recipe[name].results =
    {
        {type = item, name = wire_coil, amount = 32},
        {type = fluid, name = coolant_used, amount = 120, temperature = 300} -- 240
    }
    data_recipe[name].main_product = wire_coil
end

-- IRON and STEEL
data_item_subgroup[is_iron_casting].order = a

data_fluid[iron_molten_angels].localised_description = show_formula and {chemical_formula, "Fe"} or nil
data_fluid[iron_molten_angels].order = a
data_recipe[iron_molten_angels].icons = TWO_I(iron_ingot, iron_molten_angels, number_1)
data_recipe[iron_molten_angels].order = a
data_recipe[iron_molten_angels].energy_required = 8
data_recipe[iron_molten_angels].ingredients[1].amount = 16
data_recipe[iron_molten_angels].results[1].amount = 240

data_recipe[iron_molten_2].categories = {angels_induction_smelting_2}
data_recipe[iron_molten_2].icons = TWO_I(iron_ingot, iron_molten_angels, number_2)
data_recipe[iron_molten_2].order = a_a
data_recipe[iron_molten_2].energy_required = 8
data_recipe[iron_molten_2].ingredients =
{
    {type = item, name = iron_ingot, amount = 16},
    {type = item, name = manganese_ingot, amount = 8},
    {type = item, name = magnesium_ingot, amount = 8}
}
data_recipe[iron_molten_2].results[1].amount = 480

data_recipe[iron_molten_3].categories = {angels_induction_smelting_3}
data_recipe[iron_molten_3].icons = TWO_I(iron_ingot, iron_molten_angels, number_3)
data_recipe[iron_molten_3].order = a_b
data_recipe[iron_molten_3].energy_required = 8
data_recipe[iron_molten_3].ingredients =
{
    {type = item, name = iron_ingot, amount = 16},
    {type = item, name = manganese_ingot, amount = 4},
    {type = item, name = magnesium_ingot, amount = 4},
    {type = item, name = nickel_ingot, amount = 8}
}
data_recipe[iron_molten_3].results[1].amount = 480

data_recipe[iron_molten_4].categories = {angels_induction_smelting_4}
data_recipe[iron_molten_4].icons = TWO_I(iron_ingot, iron_molten_angels, number_4)
data_recipe[iron_molten_4].order = a_c
data_recipe[iron_molten_4].energy_required = 8
data_recipe[iron_molten_4].ingredients =
{
    {type = item, name = iron_ingot, amount = 16},
    {type = item, name = manganese_ingot, amount = 4},
    {type = item, name = magnesium_ingot, amount = 4},
    {type = item, name = nickel_ingot, amount = 4},
    {type = item, name = cobalt_ingot, amount = 4}
}
data_recipe[iron_molten_4].results[1].amount = 480

data_recipe[iron_molten_5].icons = TWO_I(iron_ingot, iron_molten_angels, number_5)
data_recipe[iron_molten_5].order = a_d
data_recipe[iron_molten_5].energy_required = 8
data_recipe[iron_molten_5].ingredients =
{
    {type = item, name = iron_ingot, amount = 16},
    {type = item, name = manganese_ingot, amount = 2},
    {type = item, name = magnesium_ingot, amount = 2},
    {type = item, name = nickel_ingot, amount = 4},
    {type = item, name = cobalt_ingot, amount = 4},
    {type = item, name = chromium_ingot, amount = 4}
}
data_recipe[iron_molten_5].results[1].amount = 480

water_rolls_recipe(iron_roll, b, iron_molten_angels, iron_roll, "Fe")
coolant_rolls_recipe(iron_roll_2, b_a, iron_molten_angels, iron_roll)

data_item[iron_plate].localised_description = show_formula and {chemical_formula, "Fe"} or nil
data_item[iron_plate].order = c
data_recipe[iron_plate].icons = TWO_I(crushed_saphirite, iron_plate)
data_recipe[iron_plate].order = c
data_recipe[iron_plate].allow_productivity = false
data_recipe[iron_plate].energy_required = 8
if settings.startup[setting_game_difficulty].value == easy then
    data_recipe[iron_plate].ingredients[1].amount = 4
    data_recipe[iron_plate].results[1].amount = 2
elseif settings.startup[setting_game_difficulty].value == normal then
    data_recipe[iron_plate].ingredients[1].amount = 4
    data_recipe[iron_plate].results[1].amount = 1
elseif settings.startup[setting_game_difficulty].value == hard then
    data_recipe[iron_plate].ingredients[1].amount = 8
    data_recipe[iron_plate].results[1].amount = 1
end

local iron_plate_angels = "angels-plate-iron"
data_recipe[iron_plate_angels].icons = TWO_I(iron_molten_angels, iron_plate)
data_recipe[iron_plate_angels].order = c_a
data_recipe[iron_plate_angels].ingredients[1].amount = 60

data_recipe[iron_plate_2].icons = TWO_I(iron_roll, iron_plate)
data_recipe[iron_plate_2].order = c_b
data_recipe[iron_plate_2].energy_required = 4

data_item[iron_rod].localised_description = show_formula and {chemical_formula, "Fe"} or nil
data_item[iron_rod].order = d
data_recipe[iron_rod].icons = TWO_I(iron_plate, iron_rod)
data_recipe[iron_rod].order = d
data_recipe[iron_rod].energy_required = 1

data_item_subgroup[is_steel_casting].order = a_a

data_fluid[steel_molten_angels].localised_description = show_formula and {chemical_formula, "FeC"} or nil
data_fluid[steel_molten_angels].order = a
data_recipe[steel_molten_angels].icons = TWO_I(steel_ingot, steel_molten_angels, number_1)
data_recipe[steel_molten_angels].order = a
data_recipe[steel_molten_angels].energy_required = 8
data_recipe[steel_molten_angels].ingredients[1].amount = 16
data_recipe[steel_molten_angels].results[1].amount = 240

data_recipe[steel_molten_2].icons = TWO_I(steel_ingot, steel_molten_angels, number_2)
data_recipe[steel_molten_2].order = a_a
data_recipe[steel_molten_2].energy_required = 8
data_recipe[steel_molten_2].ingredients =
{
    {type = item, name = steel_ingot, amount = 16},
    {type = item, name = manganese_ingot, amount = 8},
    {type = item, name = magnesium_ingot, amount = 8}
}
data_recipe[steel_molten_2].results[1].amount = 480

data_recipe[steel_molten_3].categories = {angels_induction_smelting_3}
data_recipe[steel_molten_3].icons = TWO_I(steel_ingot, steel_molten_angels, number_3)
data_recipe[steel_molten_3].order = a_b
data_recipe[steel_molten_3].energy_required = 8
data_recipe[steel_molten_3].ingredients =
{
    {type = item, name = steel_ingot, amount = 16},
    {type = item, name = manganese_ingot, amount = 4},
    {type = item, name = magnesium_ingot, amount = 4},
    {type = item, name = nickel_ingot, amount = 8}
}
data_recipe[steel_molten_3].results[1].amount = 480

data_recipe[steel_molten_4].categories = {angels_induction_smelting_4}
data_recipe[steel_molten_4].icons = TWO_I(steel_ingot, steel_molten_angels, number_4)
data_recipe[steel_molten_4].order = a_c
data_recipe[steel_molten_4].energy_required = 8
data_recipe[steel_molten_4].ingredients =
{
    {type = item, name = steel_ingot, amount = 16},
    {type = item, name = manganese_ingot, amount = 4},
    {type = item, name = magnesium_ingot, amount = 4},
    {type = item, name = nickel_ingot, amount = 4},
    {type = item, name = cobalt_ingot, amount = 4}
}
data_recipe[steel_molten_4].results[1].amount = 480

data_recipe[steel_molten_5].icons = TWO_I(steel_ingot, steel_molten_angels, number_5)
data_recipe[steel_molten_5].order = a_d
data_recipe[steel_molten_5].energy_required = 8
data_recipe[steel_molten_5].ingredients =
{
    {type = item, name = steel_ingot, amount = 16},
    {type = item, name = manganese_ingot, amount = 2},
    {type = item, name = magnesium_ingot, amount = 2},
    {type = item, name = nickel_ingot, amount = 4},
    {type = item, name = cobalt_ingot, amount = 4},
    {type = item, name = chromium_ingot, amount = 4}
}
data_recipe[steel_molten_5].results[1].amount = 480

water_rolls_recipe(steel_roll, b, steel_molten_angels, steel_roll, "FeC")
coolant_rolls_recipe(steel_roll_2, b_a, steel_molten_angels, steel_roll)

data_item[steel_plate].localised_description = show_formula and {chemical_formula, "FeC"} or nil
data_item[steel_plate].order = c

steel_plate_1 = "angels-plate-steel"
data_recipe[steel_plate_1].icons = TWO_I(steel_molten_angels, steel_plate)
data_recipe[steel_plate_1].order = c_a
data_recipe[steel_plate_1].ingredients[1].amount = 60

data_recipe[steel_plate_2].icons = TWO_I(steel_roll, steel_plate)
data_recipe[steel_plate_2].order = c_b
data_recipe[steel_plate_2].energy_required = 4

data_item[steel_rod].localised_description = show_formula and {chemical_formula, "FeC"} or nil
data_item[steel_rod].order = d
data_recipe[steel_rod].localised_name = data_item[steel_rod].localised_name
data_recipe[steel_rod].icons = TWO_I(steel_plate, steel_rod)
data_recipe[steel_rod].order = d
data_recipe[steel_rod].enabled = false
data_recipe[steel_rod].energy_required = 1
data_recipe[steel_rod].ingredients[1].amount = 1
data_recipe[steel_rod].results[1].amount = 2

-- COPPER
data_item_subgroup[is_copper_casting].order = b

data_fluid[copper_molten_angels].localised_description = show_formula and {chemical_formula, "Cu"} or nil
data_fluid[copper_molten_angels].order = a
data_recipe[copper_molten_angels].icons = TWO_I(copper_ingot, copper_molten_angels)
data_recipe[copper_molten_angels].order = a
data_recipe[copper_molten_angels].energy_required = 8
data_recipe[copper_molten_angels].ingredients[1].amount = 16
data_recipe[copper_molten_angels].results[1].amount = 240

water_rolls_recipe(copper_roll, b, copper_molten_angels, copper_roll, "Cu")
coolant_rolls_recipe(copper_roll .. "-2", b_a, copper_molten_angels, copper_roll)

data_item[copper_plate].localised_description = show_formula and {chemical_formula, "Cu"} or nil
data_item[copper_plate].order = c
data_recipe[copper_plate].icons = TWO_I(crushed_stiratite, copper_plate)
data_recipe[copper_plate].order = c
data_recipe[copper_plate].allow_productivity = false
data_recipe[copper_plate].energy_required = 8
if settings.startup[setting_game_difficulty].value == easy then
    data_recipe[copper_plate].ingredients[1].amount = 4
    data_recipe[copper_plate].results[1].amount = 2
elseif settings.startup[setting_game_difficulty].value == normal then
    data_recipe[copper_plate].ingredients[1].amount = 4
    data_recipe[copper_plate].results[1].amount = 1
elseif settings.startup[setting_game_difficulty].value == hard then
    data_recipe[copper_plate].ingredients[1].amount = 8
    data_recipe[copper_plate].results[1].amount = 1
end

local copper_plate_angels = "angels-plate-copper"
data_recipe[copper_plate_angels].icons = TWO_I(copper_molten_angels, copper_plate)
data_recipe[copper_plate_angels].order = c_a
data_recipe[copper_plate_angels].ingredients[1].amount = 60

local copper_plate_2 = "angels-plate-copper-2"
data_recipe[copper_plate_2].icons = TWO_I(copper_roll, copper_plate)
data_recipe[copper_plate_2].order = c_b
data_recipe[copper_plate_2].energy_required = 4

water_wire_coils_recipe(copper_wire_coil, d, copper_molten_angels, copper_wire_coil, "Cu")
coolant_wire_coils_recipe(copper_wire_coil .. "-2", d_a, copper_molten_angels, copper_wire_coil)

data_item[copper_cable].localised_description = show_formula and {chemical_formula, "Cu"} or nil
data_item[copper_cable].order = e
data_recipe[copper_cable].icons = TWO_I(copper_plate, copper_cable)
data_recipe[copper_cable].order = e
data_recipe[copper_cable].energy_required = 2
data_recipe[copper_cable].ingredients[1].amount = 4
data_recipe[copper_cable].results[1].amount = 2

local copper_wire_2 = "angels-wire-copper-2"
data_recipe[copper_wire_2].icons = TWO_I(copper_wire_coil, copper_cable)
data_recipe[copper_wire_2].order = e_a
data_recipe[copper_wire_2].energy_required = 8

data_item[copper_insulated_cable].subgroup = is_copper_casting
data_item[copper_insulated_cable].order = f
data_recipe[copper_insulated_cable].subgroup = is_copper_casting
data_recipe[copper_insulated_cable].icons = THREE_I(copper_cable, rubber_bob, copper_insulated_cable)
data_recipe[copper_insulated_cable].order = f
data_recipe[copper_insulated_cable].allow_productivity = false
data_recipe[copper_insulated_cable].energy_required = 4
data_recipe[copper_insulated_cable].ingredients[1].amount = 4
data_recipe[copper_insulated_cable].ingredients[2].name = copper_cable
data_recipe[copper_insulated_cable].ingredients[2].amount = 8
data_recipe[copper_insulated_cable].results[1].amount = 8

-- LEAD
data_item_subgroup["angels-lead-casting"].order = c

data_fluid[lead_molten_angels].localised_description = show_formula and {chemical_formula, "Pb"} or nil
data_fluid[lead_molten_angels].order = a
data_recipe[lead_molten_angels].icons = TWO_I(lead_ingot, lead_molten_angels)
data_recipe[lead_molten_angels].order = a
data_recipe[lead_molten_angels].energy_required = 8
data_recipe[lead_molten_angels].ingredients[1].amount = 16
data_recipe[lead_molten_angels].results[1].amount = 240

water_rolls_recipe(lead_roll, b, lead_molten_angels, lead_roll, "Pb")
coolant_rolls_recipe(lead_roll .. "-2", b_a, lead_molten_angels, lead_roll)

data_item[lead_plate_bob].localised_description = show_formula and {chemical_formula, "Pb"} or nil
data_item[lead_plate_bob].order = c
data_recipe[lead_plate_bob].localised_name = data_item[lead_plate_bob].localised_name
data_recipe[lead_plate_bob].categories = {smelting}
data_recipe[lead_plate_bob].subgroup = "angels-lead-casting"
data_recipe[lead_plate_bob].icons = TWO_I(crushed_rubyte, lead_plate_bob)
data_recipe[lead_plate_bob].order = c
if mods[lignumis_mods] then
    data_recipe[lead_plate_bob].enabled = false
else
    data_recipe[lead_plate_bob].enabled = true
end
data_recipe[lead_plate_bob].allow_productivity = false
data_recipe[lead_plate_bob].allow_quality = true
data_recipe[lead_plate_bob].energy_required = 8
if settings.startup[setting_game_difficulty].value == easy then
    data_recipe[lead_plate_bob].ingredients = {{type = item, name = crushed_rubyte, amount = 4}}
    data_recipe[lead_plate_bob].results = {{type = item, name = lead_plate_bob, amount = 2}}
elseif settings.startup[setting_game_difficulty].value == normal then
    data_recipe[lead_plate_bob].ingredients = {{type = item, name = crushed_rubyte, amount = 4}}
    data_recipe[lead_plate_bob].results = {{type = item, name = lead_plate_bob, amount = 1}}
elseif settings.startup[setting_game_difficulty].value == hard then
    data_recipe[lead_plate_bob].ingredients = {{type = item, name = crushed_rubyte, amount = 8}}
    data_recipe[lead_plate_bob].results = {{type = item, name = lead_plate_bob, amount = 1}}
end
data_recipe[lead_plate_bob].main_product = lead_plate_bob

local lead_plate_angels = "angels-plate-lead"
data_recipe[lead_plate_angels].icons = TWO_I(lead_molten_angels, lead_plate_bob)
data_recipe[lead_plate_angels].order = c_a
data_recipe[lead_plate_angels].ingredients[1].amount = 60

local lead_plate_2 = "angels-plate-lead-2"
data_recipe[lead_plate_2].icons = TWO_I(lead_roll, lead_plate_bob)
data_recipe[lead_plate_2].order = c_b
data_recipe[lead_plate_2].energy_required = 4

-- TIN 
data_item_subgroup["angels-tin-casting"].order = d

data_fluid[tin_molten_angels].localised_description = show_formula and {chemical_formula, "Sn"} or nil
data_fluid[tin_molten_angels].order = a
data_recipe[tin_molten_angels].icons = TWO_I(tin_ingot, tin_molten_angels)
data_recipe[tin_molten_angels].order = a
data_recipe[tin_molten_angels].energy_required = 8
data_recipe[tin_molten_angels].ingredients[1].amount = 16
data_recipe[tin_molten_angels].results[1].amount = 240

water_rolls_recipe(tin_roll, b, tin_molten_angels, tin_roll, "Sn")
coolant_rolls_recipe(tin_roll .. "-2", b_a, tin_molten_angels, tin_roll)

data_item[tin_plate_bob].localised_description = show_formula and {chemical_formula, "Sn"} or nil
data_item[tin_plate_bob].order = c
data_recipe[tin_plate_bob].localised_name = data_item[tin_plate_bob].localised_name
data_recipe[tin_plate_bob].categories = {smelting}
data_recipe[tin_plate_bob].subgroup = is_tin_casting
data_recipe[tin_plate_bob].icons = TWO_I(crushed_bobmonium, tin_plate_bob)
data_recipe[tin_plate_bob].order = c
data_recipe[tin_plate_bob].main_product = tin_plate_bob
if mods[lignumis_mods] then
    data_recipe[tin_plate_bob].enabled = false
else
    data_recipe[tin_plate_bob].enabled = true
end
data_recipe[tin_plate_bob].allow_productivity = false
data_recipe[tin_plate_bob].allow_quality = true
data_recipe[tin_plate_bob].energy_required = 8
if settings.startup[setting_game_difficulty].value == easy then
    data_recipe[tin_plate_bob].ingredients = {{type = item, name = crushed_bobmonium, amount = 4}}
    data_recipe[tin_plate_bob].results = {{type = item, name = tin_plate_bob, amount = 2}}
elseif settings.startup[setting_game_difficulty].value == normal then
    data_recipe[tin_plate_bob].ingredients = {{type = item, name = crushed_bobmonium, amount = 4}}
    data_recipe[tin_plate_bob].results = {{type = item, name = tin_plate_bob, amount = 1}}
elseif settings.startup[setting_game_difficulty].value == hard then
    data_recipe[tin_plate_bob].ingredients = {{type = item, name = crushed_bobmonium, amount = 8}}
    data_recipe[tin_plate_bob].results = {{type = item, name = tin_plate_bob, amount = 1}}
end

local tin_plate_angels = "angels-plate-tin"
data_recipe[tin_plate_angels].icons = TWO_I(tin_molten_angels, tin_plate_bob)
data_recipe[tin_plate_angels].order = c_a
data_recipe[tin_plate_angels].ingredients[1].amount = 60

local tin_plate_2 = "angels-plate-tin-2"
data_recipe[tin_plate_2].icons = TWO_I(tin_roll, tin_plate_bob)
data_recipe[tin_plate_2].order = c_b
data_recipe[tin_plate_2].energy_required = 4

water_wire_coils_recipe(tin_wire_coil, d, tin_molten_angels, tin_wire_coil, "Sn")
coolant_wire_coils_recipe(tin_wire_coil .. "-2", d_a, tin_molten_angels, tin_wire_coil)

data_item[tin_cable].localised_description = show_formula and {chemical_formula, "Sn"} or nil
data_item[tin_cable].order = e
data_recipe[tin_cable].icons = TWO_I(tin_plate_bob, tin_cable)
data_recipe[tin_cable].order = e
data_recipe[tin_cable].energy_required = 2
data_recipe[tin_cable].ingredients = {{type = item, name = tin_plate_bob, amount = 4}}
data_recipe[tin_cable].results[1].amount = 2

local tin_wire_2 = "angels-wire-tin-2"
data_recipe[tin_wire_2].icons = TWO_I(tin_wire_coil, tin_cable)
data_recipe[tin_wire_2].order = e_a
data_recipe[tin_wire_2].energy_required = 8

-- MANGANESE
data_item_subgroup["angels-manganese-casting"].order = e

data_fluid[manganese_molten_angels].localised_description = show_formula and {chemical_formula, "Mn"} or nil
data_fluid[manganese_molten_angels].order = a
data_recipe[manganese_molten_angels].localised_name = data_fluid[manganese_molten_angels].localised_name
data_recipe[manganese_molten_angels].icons = TWO_I(manganese_ingot, manganese_molten_angels)
data_recipe[manganese_molten_angels].order = a
data_recipe[manganese_molten_angels].energy_required = 8
data_recipe[manganese_molten_angels].ingredients[1].amount = 16
data_recipe[manganese_molten_angels].results[1].amount = 240

-- SILICON
data_item_subgroup["angels-silicon-casting"].order = g

data_fluid[silicon_molten_angels].localised_description = show_formula and {chemical_formula, "Si"} or nil
data_fluid[silicon_molten_angels].order = a
data_recipe[silicon_molten_angels].icons = TWO_I(silicon_ingot, silicon_molten_angels)
data_recipe[silicon_molten_angels].order = a
data_recipe[silicon_molten_angels].energy_required = 8
data_recipe[silicon_molten_angels].ingredients[1].amount = 16
data_recipe[silicon_molten_angels].results[1].amount = 240

data_item[silicon_mono_seed].localised_description = show_formula and {chemical_formula, "Si"} or nil
data_item[silicon_mono_seed].order = b
data_recipe[silicon_mono_seed].icons = TWO_I(silicon_molten_angels, silicon_mono_seed)
data_recipe[silicon_mono_seed].order = b
data_recipe[silicon_mono_seed].ingredients[1].amount = 60
data_recipe[silicon_mono_seed].ingredients[2].amount = 30
data_recipe[silicon_mono_seed].results =
{
    {type = item, name = silicon_mono_seed, amount = 4},
    {type = fluid, name = nitrogen_angels, amount = 15}
}
data_recipe[silicon_mono_seed].main_product = silicon_mono_seed

data_item[silicon_crucible].localised_description = show_formula and {chemical_formula, "Si"} or nil
data_item[silicon_crucible].order = c
data_recipe[silicon_crucible].icons = TWO_I(silicon_ingot, silicon_crucible)
data_recipe[silicon_crucible].order = c
data_recipe[silicon_crucible].ingredients[1].name = silicon_ingot

data_item[silicon_mono].localised_description = show_formula and {chemical_formula, "Si"} or nil
data_item[silicon_mono].order = d
data_recipe[silicon_mono].icons = THREE_I(silicon_mono_seed, silicon_molten_angels, silicon_mono, number_1)
data_recipe[silicon_mono].order = d
data_recipe[silicon_mono].energy_required = 4
data_recipe[silicon_mono].ingredients[1].amount = 60
data_recipe[silicon_mono].ingredients[2].amount = 4

local silicon_mono_2 = "angels-mono-silicon-2"
data_recipe[silicon_mono_2].icons = THREE_I(silicon_mono_seed, silicon_molten_angels, silicon_mono, number_2)
data_recipe[silicon_mono_2].order = d_a
data_recipe[silicon_mono_2].energy_required = 4
data_recipe[silicon_mono_2].ingredients[1].amount = 60
data_recipe[silicon_mono_2].ingredients[2].amount = 4
data_recipe[silicon_mono_2].ingredients[3].amount = 4
data_recipe[silicon_mono_2].results[1].amount = 8
data_recipe[silicon_mono_2].results[2].amount = 4
data_recipe[silicon_mono_2].results[2].independent_probability = 0.5

data_item[silicon_wafer].localised_description = show_formula and {chemical_formula, "Si"} or nil
data_item[silicon_wafer].stack_size = 200
data_item[silicon_wafer].order = e
data_recipe[silicon_wafer].icons = TWO_I(silicon_mono, silicon_wafer)
data_recipe[silicon_wafer].order = e
data_recipe[silicon_wafer].results[1].amount = 4

-- NICKEL
data_item_subgroup["angels-nickel-casting"].order = h

data_fluid[nickel_molten_angels].localised_description = show_formula and {chemical_formula, "Ni"} or nil
data_fluid[nickel_molten_angels].order = a
data_recipe[nickel_molten_angels].icons = TWO_I(nickel_ingot, nickel_molten_angels)
data_recipe[nickel_molten_angels].order = a
data_recipe[nickel_molten_angels].energy_required = 8
data_recipe[nickel_molten_angels].ingredients[1].amount = 16
data_recipe[nickel_molten_angels].results[1].amount = 240

water_rolls_recipe(nickel_roll, b, nickel_molten_angels, nickel_roll, "Ni")
coolant_rolls_recipe(nickel_roll .. "-2", b_a, nickel_molten_angels, nickel_roll)

data_item[nickel_plate_bob].localised_description = show_formula and {chemical_formula, "Ni"} or nil
data_item[nickel_plate_bob].order = c
if mods[castra_mods] then
    data_recipe[nickel_plate_bob].localised_name = data_item[nickel_plate_bob].localised_name
    data_recipe[nickel_plate_bob].subgroup = "angels-nickel-casting"
    data_recipe[nickel_plate_bob].icons = TWO_I(millerite_crushed, nickel_plate_bob)
    data_recipe[nickel_plate_bob].order = c
    data_recipe[nickel_plate_bob].enabled = false
    data_recipe[nickel_plate_bob].allow_productivity = false
    data_recipe[nickel_plate_bob].allow_quality = true
    data_recipe[nickel_plate_bob].energy_required = 8
    if settings.startup[setting_game_difficulty].value == easy then
        data_recipe[nickel_plate_bob].ingredients = {{type = item, name = millerite_crushed, amount = 4}}
        data_recipe[nickel_plate_bob].results = {{type = item, name = nickel_plate_bob, amount = 2}}
    elseif settings.startup[setting_game_difficulty].value == normal then
        data_recipe[nickel_plate_bob].ingredients = {{type = item, name = millerite_crushed, amount = 4}}
        data_recipe[nickel_plate_bob].results = {{type = item, name = nickel_plate_bob, amount = 1}}
    elseif settings.startup[setting_game_difficulty].value == hard then
        data_recipe[nickel_plate_bob].ingredients = {{type = item, name = millerite_crushed, amount = 8}}
        data_recipe[nickel_plate_bob].results = {{type = item, name = nickel_plate_bob, amount = 1}}
    end
    data_recipe[nickel_plate_bob].main_product = nickel_plate_bob
end

local nickel_plate_angels = "angels-plate-nickel"
data_recipe[nickel_plate_angels].icons = TWO_I(nickel_molten_angels, nickel_plate_bob)
data_recipe[nickel_plate_angels].order = c_a
data_recipe[nickel_plate_angels].ingredients[1].amount = 60

local nickel_plate_2 = "angels-plate-nickel-2"
data_recipe[nickel_plate_2].icons = TWO_I(nickel_roll, nickel_plate_bob)
data_recipe[nickel_plate_2].order = c_b
data_recipe[nickel_plate_2].energy_required = 4

-- ALUMINIUM
data_item_subgroup[is_aluminium_casting].order = i

data_fluid[aluminium_molten_angels].localised_description = show_formula and {chemical_formula, "Al"} or nil
data_fluid[aluminium_molten_angels].order = a
data_recipe[aluminium_molten_angels].icons = TWO_I(aluminium_ingot, aluminium_molten_angels, number_1)
data_recipe[aluminium_molten_angels].order = a
data_recipe[aluminium_molten_angels].energy_required = 8
data_recipe[aluminium_molten_angels].ingredients[1].amount = 16
data_recipe[aluminium_molten_angels].results[1].amount = 240

data_recipe[aluminium_molten_2].icons = TWO_I(aluminium_ingot, aluminium_molten_angels, number_2)
data_recipe[aluminium_molten_2].order = a_a
data_recipe[aluminium_molten_2].energy_required = 8
data_recipe[aluminium_molten_2].ingredients =
{
    {type = item, name = aluminium_ingot, amount = 16},
    {type = item, name = manganese_ingot, amount = 4},
    {type = item, name = magnesium_ingot, amount = 4},
    {type = item, name = nickel_ingot, amount = 8}
}
data_recipe[aluminium_molten_2].results[1].amount = 480

data_recipe[aluminium_molten_3].icons = TWO_I(aluminium_ingot, aluminium_molten_angels, number_3)
data_recipe[aluminium_molten_3].order = a_b
data_recipe[aluminium_molten_3].energy_required = 8
data_recipe[aluminium_molten_3].ingredients =
{
    {type = item, name = aluminium_ingot, amount = 16},
    {type = item, name = manganese_ingot, amount = 4},
    {type = item, name = magnesium_ingot, amount = 4},
    {type = item, name = nickel_ingot, amount = 4},
    {type = item, name = cobalt_ingot, amount = 4}
}
data_recipe[aluminium_molten_3].results[1].amount = 480

water_rolls_recipe(aluminium_roll, b, aluminium_molten_angels, aluminium_roll, "Al")
coolant_rolls_recipe(aluminium_roll_2, b_a, aluminium_molten_angels, aluminium_roll)

data_item[aluminium_plate_bob].localised_description = show_formula and {chemical_formula, "Al"} or nil
data_item[aluminium_plate_bob].order = c

data_recipe[aluminium_plate_angels].icons = TWO_I(aluminium_molten_angels, aluminium_plate_bob)
data_recipe[aluminium_plate_angels].order = c_a
data_recipe[aluminium_plate_angels].ingredients[1].amount = 60

data_recipe[aluminium_plate_2].icons = TWO_I(aluminium_roll, aluminium_plate_bob)
data_recipe[aluminium_plate_2].order = c_b
data_recipe[aluminium_plate_2].energy_required = 4

-- ZINC
data_item_subgroup["angels-zinc-casting"].order = j

data_fluid[zinc_molten_angels].localised_description = show_formula and {chemical_formula, "Zn"} or nil
data_fluid[zinc_molten_angels].order = a
data_recipe[zinc_molten_angels].icons = TWO_I(zinc_ingot, zinc_molten_angels)
data_recipe[zinc_molten_angels].order = a
data_recipe[zinc_molten_angels].energy_required = 8
data_recipe[zinc_molten_angels].ingredients[1].amount = 16
data_recipe[zinc_molten_angels].results[1].amount = 240

water_rolls_recipe(zinc_roll, b, zinc_molten_angels, zinc_roll, "Zn")
coolant_rolls_recipe(zinc_roll .. "-2", b_a, zinc_molten_angels, zinc_roll)

data_item[zinc_plate_bob].localised_description = show_formula and {chemical_formula, "Zn"} or nil
data_item[zinc_plate_bob].order = c
if mods[paracelsin_mods] then
    data_recipe[zinc_plate_bob].localised_name = data_item[zinc_plate_bob].localised_name
    data_recipe[zinc_plate_bob].subgroup = "angels-nickel-casting"
    data_recipe[zinc_plate_bob].icons = TWO_I(sphalerite_crushed, zinc_plate_bob)
    data_recipe[zinc_plate_bob].order = c
    data_recipe[zinc_plate_bob].enabled = false
    data_recipe[zinc_plate_bob].allow_productivity = false
    data_recipe[zinc_plate_bob].allow_quality = true
    data_recipe[zinc_plate_bob].energy_required = 8
    if settings.startup[setting_game_difficulty].value == easy then
        data_recipe[zinc_plate_bob].ingredients = {{type = item, name = sphalerite_crushed, amount = 4}}
        data_recipe[zinc_plate_bob].results = {{type = item, name = zinc_plate_bob, amount = 2}}
    elseif settings.startup[setting_game_difficulty].value == normal then
        data_recipe[zinc_plate_bob].ingredients = {{type = item, name = sphalerite_crushed, amount = 4}}
        data_recipe[zinc_plate_bob].results = {{type = item, name = zinc_plate_bob, amount = 1}}
    elseif settings.startup[setting_game_difficulty].value == hard then
        data_recipe[zinc_plate_bob].ingredients = {{type = item, name = sphalerite_crushed, amount = 8}}
        data_recipe[zinc_plate_bob].results = {{type = item, name = zinc_plate_bob, amount = 1}}
    end
    data_recipe[zinc_plate_bob].main_product = zinc_plate_bob
end

data_recipe[zinc_plate_angels].icons = TWO_I(zinc_molten_angels, zinc_plate_bob)
data_recipe[zinc_plate_angels].order = c_a
data_recipe[zinc_plate_angels].ingredients[1].amount = 60

local zinc_plate_2 = "angels-plate-zinc-2"
data_recipe[zinc_plate_2].icons = TWO_I(zinc_roll, zinc_plate_bob)
data_recipe[zinc_plate_2].order = c_b
data_recipe[zinc_plate_2].energy_required = 4

-- SILVER
data_item_subgroup["angels-silver-casting"].order = k

data_fluid[silver_molten_angels].localised_description = show_formula and {chemical_formula, "Ag"} or nil
data_fluid[silver_molten_angels].order = a
data_recipe[silver_molten_angels].icons = TWO_I(silver_ingot, silver_molten_angels)
data_recipe[silver_molten_angels].order = a
data_recipe[silver_molten_angels].energy_required = 8
data_recipe[silver_molten_angels].ingredients[1].amount = 16
data_recipe[silver_molten_angels].results[1].amount = 240

water_rolls_recipe(silver_roll, b, silver_molten_angels, silver_roll, "Ag")
coolant_rolls_recipe(silver_roll .. "-2", b_a, silver_molten_angels, silver_roll)

data_item[silver_plate_bob].localised_description = show_formula and {chemical_formula, "Ag"} or nil
data_item[silver_plate_bob].order = c
data_item[silver_plate_bob].weight = 5000

local silver_plate_angels = "angels-plate-silver"
data_recipe[silver_plate_angels].icons = TWO_I(silver_molten_angels, silver_plate_bob)
data_recipe[silver_plate_angels].order = c_a
data_recipe[silver_plate_angels].ingredients[1].amount = 60

local silver_plate_2 = "angels-plate-silver-2"
data_recipe[silver_plate_2].icons = TWO_I(silver_roll, silver_plate_bob)
data_recipe[silver_plate_2].order = c_b
data_recipe[silver_plate_2].energy_required = 4

water_wire_coils_recipe(silver_wire_coil, d, silver_molten_angels, silver_wire_coil, "Ag")
coolant_wire_coils_recipe(silver_wire_coil .. "-2", d_a, silver_molten_angels, silver_wire_coil)

data_item[silver_cable].localised_description = show_formula and {chemical_formula, "Ag"} or nil
data_item[silver_cable].order = e
data_recipe[silver_cable].icons = TWO_I(silver_plate_bob, silver_cable)
data_recipe[silver_cable].order = e
data_recipe[silver_cable].energy_required = 2
data_recipe[silver_cable].ingredients = {{type = item, name = silver_plate_bob, amount = 4}}
data_recipe[silver_cable].results[1].amount = 2

local silver_wire_2 = "angels-wire-silver-2"
data_recipe[silver_wire_2].icons = TWO_I(silver_wire_coil, silver_cable)
data_recipe[silver_wire_2].order = e_a
data_recipe[silver_wire_2].energy_required = 8

-- TITANIUM
data_item_subgroup["angels-titanium-casting"].order = l

data_fluid[titanium_molten_angels].localised_description = show_formula and {chemical_formula, "Ti"} or nil
data_fluid[titanium_molten_angels].order = a
data_recipe[titanium_molten_angels].icons = TWO_I(titanium_ingot, titanium_molten_angels, number_1)
data_recipe[titanium_molten_angels].order = a
data_recipe[titanium_molten_angels].energy_required = 8
data_recipe[titanium_molten_angels].ingredients[1].amount = 16
data_recipe[titanium_molten_angels].results[1].amount = 240

data_recipe[titanium_molten_2].icons = TWO_I(titanium_ingot, titanium_molten_angels, number_2)
data_recipe[titanium_molten_2].order = a_a
data_recipe[titanium_molten_2].energy_required = 8
data_recipe[titanium_molten_2].ingredients =
{
    {type = item, name = titanium_ingot, amount = 16},
    {type = item, name = manganese_ingot, amount = 4},
    {type = item, name = magnesium_ingot, amount = 4},
    {type = item, name = nickel_ingot, amount = 4},
    {type = item, name = cobalt_ingot, amount = 4}
}
data_recipe[titanium_molten_2].results[1].amount = 480

data_recipe[titanium_molten_3].icons = TWO_I(titanium_ingot, titanium_molten_angels, number_3)
data_recipe[titanium_molten_3].order = a_b
data_recipe[titanium_molten_3].energy_required = 8
data_recipe[titanium_molten_3].ingredients =
{
    {type = item, name = titanium_ingot, amount = 16},
    {type = item, name = manganese_ingot, amount = 2},
    {type = item, name = magnesium_ingot, amount = 2},
    {type = item, name = nickel_ingot, amount = 4},
    {type = item, name = cobalt_ingot, amount = 4},
    {type = item, name = chromium_ingot, amount = 4}
}
data_recipe[titanium_molten_3].results[1].amount = 480

water_rolls_recipe(titanium_roll, b, titanium_molten_angels, titanium_roll, "Ti")
coolant_rolls_recipe(titanium_roll_2, b_a, titanium_molten_angels, titanium_roll)

data_item[titanium_plate_bob].localised_description = show_formula and {chemical_formula, "Ti"} or nil
data_item[titanium_plate_bob].order = c
data_item[titanium_plate_bob].weight = 5000

data_recipe[titanium_plate_angels].icons = TWO_I(titanium_molten_angels, titanium_plate_bob)
data_recipe[titanium_plate_angels].order = c_a
data_recipe[titanium_plate_angels].ingredients[1].amount = 60

data_recipe[titanium_plate_2].icons = TWO_I(titanium_roll, titanium_plate_bob)
data_recipe[titanium_plate_2].order = c_b
data_recipe[titanium_plate_2].energy_required = 4

-- GOLD
data_item_subgroup["angels-gold-casting"].order = m

data_fluid[gold_molten_angels].localised_description = show_formula and {chemical_formula, "Au"} or nil
data_fluid[gold_molten_angels].order = a
data_recipe[gold_molten_angels].icons = TWO_I(gold_ingot, gold_molten_angels)
data_recipe[gold_molten_angels].order = a
data_recipe[gold_molten_angels].energy_required = 8
data_recipe[gold_molten_angels].ingredients[1].amount = 16
data_recipe[gold_molten_angels].results[1].amount = 240

water_rolls_recipe(gold_roll, b, gold_molten_angels, gold_roll, "Au")
coolant_rolls_recipe(gold_roll .. "-2", b_a, gold_molten_angels, gold_roll)

data_item[gold_plate_bob].localised_description = show_formula and {chemical_formula, "Au"} or nil
data_item[gold_plate_bob].order = c
data_item[gold_plate_bob].weight = 5000
if mods[secretas_frozeta_mods] then
    data_recipe[gold_plate_bob].localised_name = data_item[gold_plate_bob].localised_name
    data_recipe[gold_plate_bob].subgroup = is_gold_casting
    data_recipe[gold_plate_bob].icons = TWO_I(sylvanite_crushed, gold_plate_bob)
    data_recipe[gold_plate_bob].order = c
    data_recipe[gold_plate_bob].enabled = false
    data_recipe[gold_plate_bob].allow_productivity = false
    data_recipe[gold_plate_bob].allow_quality = true
    data_recipe[gold_plate_bob].energy_required = 8
    if settings.startup[setting_game_difficulty].value == easy then
        data_recipe[gold_plate_bob].ingredients = {{type = item, name = sylvanite_crushed, amount = 4}}
        data_recipe[gold_plate_bob].results = {{type = item, name = gold_plate_bob, amount = 2}}
    elseif settings.startup[setting_game_difficulty].value == normal then
        data_recipe[gold_plate_bob].ingredients = {{type = item, name = sylvanite_crushed, amount = 4}}
        data_recipe[gold_plate_bob].results = {{type = item, name = gold_plate_bob, amount = 1}}
    elseif settings.startup[setting_game_difficulty].value == hard then
        data_recipe[gold_plate_bob].ingredients = {{type = item, name = sylvanite_crushed, amount = 8}}
        data_recipe[gold_plate_bob].results = {{type = item, name = gold_plate_bob, amount = 1}}
    end
    data_recipe[gold_plate_bob].main_product = gold_plate_bob
end

local gold_plate_angels = "angels-plate-gold"
data_recipe[gold_plate_angels].icons = TWO_I(gold_molten_angels, gold_plate_bob)
data_recipe[gold_plate_angels].order = c_a
data_recipe[gold_plate_angels].ingredients[1].amount = 60

local gold_plate_2 = "angels-plate-gold-2"
data_recipe[gold_plate_2].icons = TWO_I(gold_roll, gold_plate_bob)
data_recipe[gold_plate_2].order = c_b
data_recipe[gold_plate_2].energy_required = 4

water_wire_coils_recipe(gold_wire_coil, d, gold_molten_angels, gold_wire_coil, "Au")
coolant_wire_coils_recipe(gold_wire_coil .. "-2", d_a, gold_molten_angels, gold_wire_coil)

data_item[gold_cable].localised_description = show_formula and {chemical_formula, "Au"} or nil
data_item[gold_cable].order = e
data_recipe[gold_cable].icons = TWO_I(gold_plate_bob, gold_cable)
data_recipe[gold_cable].order = e
data_recipe[gold_cable].energy_required = 2
data_recipe[gold_cable].ingredients = {{type = item, name = gold_plate_bob, amount = 4}}
data_recipe[gold_cable].results[1].amount = 2

local gold_wire_2 = "angels-wire-gold-2"
data_recipe[gold_wire_2].icons = TWO_I(gold_wire_coil, gold_cable)
data_recipe[gold_wire_2].order = e_a
data_recipe[gold_wire_2].energy_required = 8

-- COBALT
data_item_subgroup["angels-cobalt-casting"].order = n

data_fluid[cobalt_molten_angels].localised_description = show_formula and {chemical_formula, "Co"} or nil
data_fluid[cobalt_molten_angels].order = a
data_recipe[cobalt_molten_angels].localised_name = data_fluid[cobalt_molten_angels].localised_name
data_recipe[cobalt_molten_angels].icons = TWO_I(cobalt_ingot, cobalt_molten_angels)
data_recipe[cobalt_molten_angels].order = a
data_recipe[cobalt_molten_angels].energy_required = 8
data_recipe[cobalt_molten_angels].ingredients[1].amount = 16
data_recipe[cobalt_molten_angels].results[1].amount = 240

-- URANIUM


-- THORIUM


-- CHROMIUM
data_item_subgroup["angels-chrome-casting"].order = q

data_fluid[chromium_molten_angels].localised_name = {"fluid-name.angels-liquid-molten-chrome"}
data_fluid[chromium_molten_angels].localised_description = show_formula and {chemical_formula, "Cr"} or nil
data_fluid[chromium_molten_angels].order = a
data_recipe[chromium_molten_angels].localised_name = data_fluid[chromium_molten_angels].localised_name
data_recipe[chromium_molten_angels].icons = TWO_I(chromium_ingot, chromium_molten_angels)
data_recipe[chromium_molten_angels].order = a
data_recipe[chromium_molten_angels].energy_required = 8
data_recipe[chromium_molten_angels].ingredients[1].amount = 16
data_recipe[chromium_molten_angels].results[1].amount = 240

-- TUNGSTEN
data_item_subgroup["angels-tungsten-casting"].order = r

data_item[tungsten_plate_bob].localised_description = show_formula and {chemical_formula, "W"} or nil
data_item[tungsten_plate_bob].order = a
if settings.startup[setting_game_difficulty].value == easy then
    data_recipe[tungsten_plate_bob].ingredients = {{type = item, name = wolframite_crushed, amount = 4}}
    data_recipe[tungsten_plate_bob].results = {{type = item, name = tungsten_plate_bob, amount = 2}}
elseif settings.startup[setting_game_difficulty].value == normal then
elseif settings.startup[setting_game_difficulty].value == hard then
    data_recipe[tungsten_plate_bob].ingredients = {{type = item, name = wolframite_crushed, amount = 8}}
    data_recipe[tungsten_plate_bob].results = {{type = item, name = tungsten_plate_bob, amount = 1}}
end

data_recipe[tungsten_plate_angels].categories = {angels_sintering_1}
data_recipe[tungsten_plate_angels].icons = TWO_I(tungsten_powder, tungsten_plate_bob)
data_recipe[tungsten_plate_angels].order = a_a
data_recipe[tungsten_plate_angels].energy_required = 8 -- W --> W
data_recipe[tungsten_plate_angels].ingredients[1].name = tungsten_powder
data_recipe[tungsten_plate_angels].ingredients[1].amount = 16
data_recipe[tungsten_plate_angels].results[1].amount = 16

data_item[copper_tungsten_plate_bob].localised_description = show_formula and {chemical_formula, "WCu"} or nil
data_item[copper_tungsten_plate_bob].order = e
data_recipe[copper_tungsten_plate_bob].categories = {angels_sintering_1}
data_recipe[copper_tungsten_plate_bob].icons = TWO_I(copper_tungsten_powder, copper_tungsten_plate_bob)
data_recipe[copper_tungsten_plate_bob].order = e
data_recipe[copper_tungsten_plate_bob].energy_required = 8 -- WCu --> WCu
data_recipe[copper_tungsten_plate_bob].ingredients = {{type = item, name = copper_tungsten_powder, amount = 16}}
data_recipe[copper_tungsten_plate_bob].results[1].amount = 16

-- PLATINUM
data_item_subgroup["angels-platinum-casting"].order = s

data_fluid[platinum_molten_angels].localised_description = show_formula and {chemical_formula, "Pt"} or nil
data_fluid[platinum_molten_angels].order = a
data_recipe[platinum_molten_angels].icons = TWO_I(platinum_ingot, platinum_molten_angels)
data_recipe[platinum_molten_angels].order = a
data_recipe[platinum_molten_angels].energy_required = 8
data_recipe[platinum_molten_angels].ingredients[1].amount = 16
data_recipe[platinum_molten_angels].results[1].amount = 240

water_rolls_recipe(platinum_roll, b, platinum_molten_angels, platinum_roll, "Pt")
coolant_rolls_recipe(platinum_roll .. "-2", b_a, platinum_molten_angels, platinum_roll)

data_item[platinum_plate].localised_description = show_formula and {chemical_formula, "Pt"} or nil
data_item[platinum_plate].order = c
if mods[corrundum_mods] then
    data_recipe[platinum_plate].icons = TWO_I(sperrylite_crushed, platinum_plate)
    data_recipe[platinum_plate].order = c
    data_recipe[platinum_plate].allow_productivity = false
    data_recipe[platinum_plate].energy_required = 8
    if settings.startup[setting_game_difficulty].value == easy then
        data_recipe[platinum_plate].ingredients = {{type = item, name = sperrylite_crushed, amount = 4}}
        data_recipe[platinum_plate].results = {{type = item, name = platinum_plate, amount = 2}}
    elseif settings.startup[setting_game_difficulty].value == normal then
        data_recipe[platinum_plate].ingredients = {{type = item, name = sperrylite_crushed, amount = 4}}
        data_recipe[platinum_plate].results = {{type = item, name = platinum_plate, amount = 1}}
    elseif settings.startup[setting_game_difficulty].value == hard then
        data_recipe[platinum_plate].ingredients = {{type = item, name = sperrylite_crushed, amount = 8}}
        data_recipe[platinum_plate].results = {{type = item, name = platinum_plate, amount = 1}}
    end
end

local platinum_plate_2 = "angels-plate-platinum-2"
data_recipe[platinum_plate_2].icons = TWO_I(platinum_roll, platinum_plate)
data_recipe[platinum_plate_2].order = c_b
data_recipe[platinum_plate_2].energy_required = 4

water_wire_coils_recipe(platinum_wire_coil, d, platinum_molten_angels, platinum_wire_coil, "Pt")
coolant_wire_coils_recipe(platinum_wire_coil .. "-2", d_a, platinum_molten_angels, platinum_wire_coil)

data_item[platinum_cable].localised_description = show_formula and {chemical_formula, "Pt"} or nil
data_item[platinum_cable].order = e
data_recipe[platinum_cable].icons = TWO_I(platinum_plate, platinum_cable)
data_recipe[platinum_cable].order = e
data_recipe[platinum_cable].energy_required = 2
data_recipe[platinum_cable].ingredients = {{type = item, name = gold_plate_bob, amount = 4}}
data_recipe[platinum_cable].results[1].amount = 2

local platinum_cable_2 = "angels-wire-platinum-2"
data_recipe[platinum_cable_2].icons = TWO_I(platinum_wire_coil, platinum_cable)
data_recipe[platinum_cable_2].order = e_a
data_recipe[platinum_cable_2].energy_required = 8

-- ALLOYS
-- SOLDER
data_item_subgroup["angels-solder-casting"].order = u

data_fluid[solder_molten_angels].localised_description = show_formula and {chemical_formula, "PbSn"} or nil
data_fluid[solder_molten_angels].order = a
data_recipe[solder_molten_angels].localised_name = data_fluid[solder_molten_angels].localised_name
data_recipe[solder_molten_angels].categories = {angels_induction_smelting_1}
data_recipe[solder_molten_angels].icons = THREE_I(lead_ingot, tin_ingot, solder_molten_angels, number_1)
data_recipe[solder_molten_angels].order = a
data_recipe[solder_molten_angels].energy_required = 8
data_recipe[solder_molten_angels].ingredients =
{
    {type = item, name = lead_ingot, amount = 16},
    {type = item, name = tin_ingot, amount = 16}
}
data_recipe[solder_molten_angels].results = {{type = fluid, name = solder_molten_angels, amount = 240}}
data_recipe[solder_molten_angels].main_product = solder_molten_angels

data_recipe[solder_molten_2].categories = {angels_induction_smelting_2}
data_recipe[solder_molten_2].icons = THREE_I(lead_ingot, tin_ingot, solder_molten_angels, number_2)
data_recipe[solder_molten_2].order = a_a
data_recipe[solder_molten_2].energy_required = 8
data_recipe[solder_molten_2].ingredients =
{
    {type = item, name = lead_ingot, amount = 16},
    {type = item, name = tin_ingot, amount = 16},
    {type = item, name = zinc_ingot, amount = 16}
}
data_recipe[solder_molten_2].results[1].amount = 480

data_recipe[solder_molten_3].categories = {angels_induction_smelting_3}
data_recipe[solder_molten_3].icons = THREE_I(lead_ingot, tin_ingot, solder_molten_angels, number_3)
data_recipe[solder_molten_3].order = a_b
data_recipe[solder_molten_3].energy_required = 8
data_recipe[solder_molten_3].ingredients =
{
    {type = item, name = lead_ingot, amount = 16},
    {type = item, name = tin_ingot, amount = 16},
    {type = item, name = zinc_ingot, amount = 8},
    {type = item, name = silver_ingot, amount = 8}
}
data_recipe[solder_molten_3].results[1].amount = 480

water_wire_coils_recipe(solder_coil, b, solder_molten_angels, solder_coil, "PbSn")
coolant_wire_coils_recipe(solder_coil_2, b_a, solder_molten_angels, solder_coil)

data_item[solder].localised_description = show_formula and {chemical_formula, "PbSn"} or nil
data_item[solder].order = c

data_recipe[solder_angels].icons = TWO_I(solder_molten_angels, solder)
data_recipe[solder_angels].order = c_a
data_recipe[solder_angels].ingredients[1].amount = 60
data_recipe[solder_angels].results[1].amount = 8

data_recipe[solder_2].icons = TWO_I(solder_coil, solder)
data_recipe[solder_2].order = c_b
data_recipe[solder_2].energy_required = 8
data_recipe[solder_2].results[1].amount = 16

-- BRONZE
data_item_subgroup["angels-alloys-casting"].order = u_a

data_fluid[bronze_molten_angels].localised_description = show_formula and {chemical_formula, "CuSn"} or nil
data_recipe[bronze_molten_angels].icons = THREE_I(copper_ingot, tin_ingot, bronze_molten_angels, number_1)
data_recipe[bronze_molten_angels].energy_required = 8
data_recipe[bronze_molten_angels].ingredients[1].amount = 16
data_recipe[bronze_molten_angels].ingredients[2].amount = 16

local bronze_molten_2 = "angels-liquid-molten-bronze-2"
data_recipe[bronze_molten_2].icons = THREE_I(copper_ingot, tin_ingot, bronze_molten_angels, number_2)
data_recipe[bronze_molten_2].energy_required = 8
data_recipe[bronze_molten_2].ingredients[1].amount = 16
data_recipe[bronze_molten_2].ingredients[2].amount = 16
data_recipe[bronze_molten_2].ingredients[3].name = lead_ingot
data_recipe[bronze_molten_2].ingredients[3].amount = 16
data_recipe[bronze_molten_2].results[1].amount = 480

local bronze_molten_3 = "angels-liquid-molten-bronze-3"
data_recipe[bronze_molten_3].icons = THREE_I(copper_ingot, tin_ingot, bronze_molten_angels, number_3)
data_recipe[bronze_molten_3].energy_required = 8
data_recipe[bronze_molten_3].ingredients =
{
    {type = item, name = copper_ingot, amount = 16},
    {type = item, name = tin_ingot, amount = 16},
    {type = item, name = lead_ingot, amount = 8},
    {type = item, name = zinc_ingot, amount = 8}
}
data_recipe[bronze_molten_3].results[1].amount = 480

data_item[bronze_plate_bob].localised_description = show_formula and {chemical_formula, "CuSn"} or nil

local bronze_plate_angels = "angels-plate-bronze"
data_recipe[bronze_plate_angels].icons = TWO_I(bronze_molten_angels, bronze_plate_bob)
data_recipe[bronze_plate_angels].ingredients[1].amount = 60

-- BRASS
data_fluid[brass_molten_angels].localised_description = show_formula and {chemical_formula, "CuZn"} or nil
data_fluid[brass_molten_angels].subgroup = is_alloys_casting_2
data_fluid[brass_molten_angels].order = a
data_recipe[brass_molten_angels].subgroup = is_alloys_casting_2
data_recipe[brass_molten_angels].icons = THREE_I(copper_ingot, zinc_ingot, brass_molten_angels, number_1)
data_recipe[brass_molten_angels].order = a
data_recipe[brass_molten_angels].energy_required = 8
data_recipe[brass_molten_angels].ingredients[1].amount = 16
data_recipe[brass_molten_angels].ingredients[2].amount = 16

local brass_molten_2 = "angels-liquid-molten-brass-2"
data_recipe[brass_molten_2].subgroup = is_alloys_casting_2
data_recipe[brass_molten_2].icons = THREE_I(copper_ingot, zinc_ingot, brass_molten_angels, number_2)
data_recipe[brass_molten_2].order = a_a
data_recipe[brass_molten_2].energy_required = 8
data_recipe[brass_molten_2].ingredients[1].amount = 16
data_recipe[brass_molten_2].ingredients[2].amount = 16
data_recipe[brass_molten_2].ingredients[3].amount = 16
data_recipe[brass_molten_2].results[1].amount = 480

local brass_molten_3 = "angels-liquid-molten-brass-3"
data_recipe[brass_molten_3].subgroup = is_alloys_casting_2
data_recipe[brass_molten_3].icons = THREE_I(copper_ingot, zinc_ingot, brass_molten_angels, number_3)
data_recipe[brass_molten_3].order = a_b
data_recipe[brass_molten_3].energy_required = 8
data_recipe[brass_molten_3].ingredients =
{
    {type = item, name = copper_ingot, amount = 16},
    {type = item, name = zinc_ingot, amount = 16},
    {type = item, name = tin_ingot, amount = 8},
    {type = item, name = lead_ingot, amount = 8}
}
data_recipe[brass_molten_3].results[1].amount = 480

data_item[brass_plate_bob].localised_description = show_formula and {chemical_formula, "CuZn"} or nil
data_item[brass_plate_bob].subgroup = is_alloys_casting_2
data_item[brass_plate_bob].order = b
data_item[brass_plate_bob].weight = 5000

local brass_plate_angels = "angels-plate-brass"
data_recipe[brass_plate_angels].subgroup = is_alloys_casting_2
data_recipe[brass_plate_angels].icons = TWO_I(brass_molten_angels, brass_plate_bob)
data_recipe[brass_plate_angels].order = b_a
data_recipe[brass_plate_angels].ingredients[1].amount = 60

-- GUNMETAL
data_fluid[gunmetal_molten_angels].localised_description = show_formula and {chemical_formula, "CuSnZn"} or nil
data_fluid[gunmetal_molten_angels].subgroup = is_alloys_casting_3
data_recipe[gunmetal_molten_angels].subgroup = is_alloys_casting_3
data_recipe[gunmetal_molten_angels].icons = B_F_L(copper_ingot, tin_ingot, zinc_ingot, gunmetal_molten_angels)
data_recipe[gunmetal_molten_angels].energy_required = 8
data_recipe[gunmetal_molten_angels].ingredients[1].amount = 16 -- Sn
data_recipe[gunmetal_molten_angels].ingredients[2].amount = 16 -- Zn
data_recipe[gunmetal_molten_angels].ingredients[3].amount = 16 -- Cu
data_recipe[gunmetal_molten_angels].results[1].amount = 240

data_item[gunmetal_plate_bob].localised_description = show_formula and {chemical_formula, "SnZnCu"} or nil
data_item[gunmetal_plate_bob].subgroup = is_alloys_casting_3

local gunmetal_plate_angels = "angels-plate-gunmetal"
data_recipe[gunmetal_plate_angels].subgroup = is_alloys_casting_3
data_recipe[gunmetal_plate_angels].icons = TWO_I(gunmetal_molten_angels, gunmetal_plate_bob)
data_recipe[gunmetal_plate_angels].ingredients[1].amount = 60

-- INVAR
data_fluid[invar_molten_angels].localised_description = show_formula and {chemical_formula, "FeNi"} or nil
data_fluid[invar_molten_angels].subgroup = is_alloys_casting_4
data_recipe[invar_molten_angels].subgroup = is_alloys_casting_4
data_recipe[invar_molten_angels].icons = THREE_I(iron_ingot, nickel_ingot, invar_molten_angels)
data_recipe[invar_molten_angels].energy_required = 8
data_recipe[invar_molten_angels].ingredients[1].name = iron_ingot
data_recipe[invar_molten_angels].ingredients[1].amount = 16
data_recipe[invar_molten_angels].ingredients[2].name = nickel_ingot
data_recipe[invar_molten_angels].ingredients[2].amount = 16
data_recipe[invar_molten_angels].results[1].amount = 240

data_item[invar_plate_bob].localised_description = show_formula and {chemical_formula, "FeNi"} or nil
data_item[invar_plate_bob].subgroup = is_alloys_casting_4

local invar_plate_angels = "angels-plate-invar"
data_recipe[invar_plate_angels].subgroup = is_alloys_casting_4
data_recipe[invar_plate_angels].icons = TWO_I(invar_molten_angels, invar_plate_bob)
data_recipe[invar_plate_angels].ingredients[1].amount = 60

-- COBALT-STEEL
data_fluid[cobalt_steel_molten_angels].localised_description = show_formula and {chemical_formula, "CoFeC"} or nil
data_fluid[cobalt_steel_molten_angels].subgroup = is_alloys_casting_5
data_fluid[cobalt_steel_molten_angels].order = a
data_recipe[cobalt_steel_molten_angels].subgroup = is_alloys_casting_5
data_recipe[cobalt_steel_molten_angels].icons = THREE_I(steel_ingot, cobalt_ingot, cobalt_steel_molten_angels)
data_recipe[cobalt_steel_molten_angels].order = a
data_recipe[cobalt_steel_molten_angels].energy_required = 8
data_recipe[cobalt_steel_molten_angels].ingredients[1].amount = 16
data_recipe[cobalt_steel_molten_angels].ingredients[2].amount = 16
data_recipe[cobalt_steel_molten_angels].results[1].amount = 240

data_item[cobalt_steel_plate_bob].localised_description = show_formula and {chemical_formula, "CoFeC"} or nil
data_item[cobalt_steel_plate_bob].subgroup = is_alloys_casting_5
data_item[cobalt_steel_plate_bob].order = b

local cobalt_steel_plate_angels = "angels-plate-cobalt-steel"
data_recipe[cobalt_steel_plate_angels].subgroup = is_alloys_casting_5
data_recipe[cobalt_steel_plate_angels].icons = TWO_I(cobalt_steel_molten_angels, cobalt_steel_plate_bob)
data_recipe[cobalt_steel_plate_angels].order = b_a
data_recipe[cobalt_steel_plate_angels].ingredients[1].amount = 60

-- NITINOL
data_fluid[nitinol_molten_angels].localised_description = show_formula and {chemical_formula, "NiTi"} or nil
data_fluid[nitinol_molten_angels].subgroup = is_alloys_casting_6
data_fluid[nitinol_molten_angels].order = a
data_recipe[nitinol_molten_angels].subgroup = is_alloys_casting_6
data_recipe[nitinol_molten_angels].order = a
data_recipe[nitinol_molten_angels].icons = THREE_I(titanium_ingot, nickel_ingot, nitinol_molten_angels)
data_recipe[nitinol_molten_angels].energy_required = 8
data_recipe[nitinol_molten_angels].ingredients[1].amount = 16
data_recipe[nitinol_molten_angels].ingredients[2].amount = 16
data_recipe[nitinol_molten_angels].results[1].amount = 240

data_item[nitinol_plate_bob].localised_description = show_formula and {chemical_formula, "NiTi"} or nil
data_item[nitinol_plate_bob].subgroup = is_alloys_casting_6
data_item[nitinol_plate_bob].order = b

local nitinol_plate_angels = "angels-plate-nitinol"
data_recipe[nitinol_plate_angels].subgroup = is_alloys_casting_6
data_recipe[nitinol_plate_angels].icons = TWO_I(nitinol_molten_angels, nitinol_plate_bob)
data_recipe[nitinol_plate_angels].order = b_a
data_recipe[nitinol_plate_angels].ingredients[1].amount = 60

-- GLASS
data_item_subgroup["angels-glass-casting"].order = w

data_recipe[glass_molten_angels].icons = TWO_I(glass_mixture, glass_molten_angels)
data_recipe[glass_molten_angels].energy_required = 8
data_recipe[glass_molten_angels].ingredients[1].amount = 16
data_recipe[glass_molten_angels].results[1].amount = 240

water_wire_coils_recipe(glass_coil_fiber, nil, glass_molten_angels, glass_coil_fiber)
coolant_wire_coils_recipe(glass_coil_fiber_2, nil, glass_molten_angels, glass_coil_fiber)

data_item[glass_bob].stack_size = 200
data_recipe[glass_bob].localised_name = {"item-name.angels-plate-glass"}
data_recipe[glass_bob].icons = TWO_I(sand_angels, glass_bob)
data_recipe[glass_bob].energy_required = 4
data_recipe[glass_bob].ingredients[1].name = sand_angels
data_recipe[glass_bob].ingredients[1].amount = 8

glass_angels = "angels-plate-glass"
data_recipe[glass_angels].icons = TWO_I(glass_molten_angels, glass_bob)
data_recipe[glass_angels].ingredients[1].amount = 60
data_recipe[glass_angels].results[1].amount = 4

-- BRICK
data_item[lime_angels].localised_description = show_formula and {chemical_formula, "CaO"} or nil
data_item[lime_angels].subgroup = is_bricks_casting
data_item[lime_angels].order = a
data_recipe[lime_angels].categories = {chemistry}
data_recipe[lime_angels].subgroup = is_bricks_casting
data_recipe[lime_angels].icons = THREE_R_I(limestone_angels, lime_angels, carbon_dioxide_angels)
data_recipe[lime_angels].order = a
data_recipe[lime_angels].energy_required = 4 -- CaCO₃(s) --> CaO(s) + CO₂(g)
data_recipe[lime_angels].ingredients[1].amount = 4
data_recipe[lime_angels].results[1].amount = 4
data_recipe[lime_angels].results[2].amount = 60

local clay_brick_raw = "angels-clay-brick-raw"
data_item[clay_brick_raw].subgroup = is_bricks_casting
data_item[clay_brick_raw].order = b
data_recipe[clay_brick_raw].subgroup = is_bricks_casting
data_recipe[clay_brick_raw].icons = THREE_D_I(clay_angels, lime_angels, sand_angels, clay_brick_raw)
data_recipe[clay_brick_raw].order = b

data_item[clay_brick].subgroup = is_bricks_casting
data_item[clay_brick].order = c
data_recipe[clay_brick].subgroup = is_bricks_casting
data_recipe[clay_brick].icons = TWO_I(clay_brick_raw, clay_brick)
data_recipe[clay_brick].order = c

data_item[stone_brick].subgroup = is_bricks_casting
data_item[stone_brick].order = d
data_recipe[stone_brick].subgroup = is_bricks_casting
data_recipe[stone_brick].icons = TWO_I(stone, stone_brick)
data_recipe[stone_brick].order = d
data_recipe[stone_brick].energy_required = 4

data_item[concrete_brick].subgroup = is_bricks_casting
data_item[concrete_brick].order = e
data_recipe[concrete_brick].subgroup = is_bricks_casting
data_recipe[concrete_brick].icons = AR_FOUR_ALT_I(concrete_liquid, nil, stone_brick, concrete_brick)
data_recipe[concrete_brick].order = e
data_recipe[concrete_brick].ingredients[1].amount = 60

data_item[reinforced_concrete_brick].subgroup = is_bricks_casting
data_item[reinforced_concrete_brick].order = f
data_recipe[reinforced_concrete_brick].subgroup = is_bricks_casting
data_recipe[reinforced_concrete_brick].icons = AR_FOUR_ALT_I(concrete_liquid, iron_rod, stone_brick, reinforced_concrete_brick)
data_recipe[reinforced_concrete_brick].order = f
data_recipe[reinforced_concrete_brick].ingredients[1].amount = 60
data_recipe[reinforced_concrete_brick].ingredients[3].name = iron_rod

-- STONE
data_item_subgroup[is_stone_casting].order = x

data_item[concrete].order = a
data_recipe[concrete].icons = R_P_I(concrete, nil, nil, number_1)
data_recipe[concrete].order = a
data_recipe[concrete].energy_required = 4
data_recipe[concrete].ingredients =
{
    {type = item, name = lime_angels, amount = 4},
    {type = item, name = stone_crushed_angels, amount = 4},
    {type = item, name = sand_angels, amount = 4},
    {type = fluid, name = water, amount = 60}
}
data_recipe[concrete].results[1].amount = 4

data_recipe[concrete_2].icons = R_P_I(concrete, nil, nil, number_2)
data_recipe[concrete_2].order = a_a
data_recipe[concrete_2].ingredients[1].amount = 60

data_item[hazard_concrete].order = b
data_recipe[hazard_concrete].icons = TWO_I(concrete, hazard_concrete)
data_recipe[hazard_concrete].order = b
data_recipe[hazard_concrete].energy_required = 0.25
data_recipe[hazard_concrete].ingredients[1].amount = 1
data_recipe[hazard_concrete].results[1].amount = 1

data_item[reinforced_concrete].localised_name = {"item-name.reinforced-concrete"}
data_item[reinforced_concrete].order = c
data_recipe[reinforced_concrete].localised_name = data_item[reinforced_concrete].localised_name
data_recipe[reinforced_concrete].icons = R_P_I(reinforced_concrete, nil, nil, number_1)
data_recipe[reinforced_concrete].order = c
data_recipe[reinforced_concrete].energy_required = 4
data_recipe[reinforced_concrete].ingredients =
{
    {type = item, name = lime_angels, amount = 4},
    {type = item, name = stone_crushed_angels, amount = 4},
    {type = item, name = sand_angels, amount = 4},
    {type = item, name = iron_rod, amount = 4},
    {type = fluid, name = water, amount = 60}
}
data_recipe[reinforced_concrete].results[1].amount = 4

data_item[reinforced_hazard_concrete].localised_name = {"item-name.reinforced-concrete-hazard"}
data_item[reinforced_hazard_concrete].order = d
data_recipe[reinforced_hazard_concrete].localised_name = data_item[reinforced_hazard_concrete].localised_name
data_recipe[reinforced_hazard_concrete].icons = TWO_I(reinforced_concrete, reinforced_hazard_concrete)
data_recipe[reinforced_hazard_concrete].energy_required = 0.25
data_recipe[reinforced_hazard_concrete].ingredients[1].amount = 1
data_recipe[reinforced_hazard_concrete].results[1].amount = 1

data_fluid[concrete_liquid].order = e
data_recipe[concrete_liquid].icons = THREE_D_I(cement, sand_angels, water, concrete_liquid, nil, nil, number_1)
data_recipe[concrete_liquid].order = e
data_recipe[concrete_liquid].ingredients =
{
    {type = item, name = cement, amount = 1},
    {type = item, name = sand_angels, amount = 4},
    {type = fluid, name = water, amount = 60}
}
data_recipe[concrete_liquid].results[1].amount = 60

local concrete_liquid_2 = "angels-liquid-concrete-2"
data_recipe[concrete_liquid_2].icons = FOUR_D_I(cement, stone_crushed_angels, sand_angels, water, concrete_liquid, nil, nil, nil, number_2)
data_recipe[concrete_liquid_2].order = e_a
data_recipe[concrete_liquid_2].ingredients =
{
    {type = item, name = cement, amount = 4},
    {type = item, name = stone_crushed_angels, amount = 8},
    {type = item, name = sand_angels, amount = 8},
    {type = fluid, name = water, amount = 240}
}
data_recipe[concrete_liquid_2].results[1].amount = 240

bobmods.lib.recipe.update_recycling_recipe
({
    copper_cable,
    copper_insulated_cable,
    tin_cable,
    silver_cable,
    gold_cable,
    platinum_cable,
    concrete,
    reinforced_concrete,
    concrete_brick,
    reinforced_concrete_brick,
})