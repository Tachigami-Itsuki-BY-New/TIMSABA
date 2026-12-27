-- BASE
data_recipe[T1_transport_belt].enabled = false

data_lamp[small_lamp].next_upgrade = nil

if mods[bobwarfare] then
    data_recipe[gun_cotton].ingredients =
    {
        {type = item, name = cellulose_fiber_angels, amount = 4},
        {type = fluid, name = nitric_acid_angels, amount = 60},
        {type = fluid, name = sulfuric_acid_angels, amount = 60}
    }
end

data_recipe[lubricant].localised_name = {"fluid-name." .. lubricant}
data_recipe[lubricant].hidden = false
data_recipe[lubricant].hidden_in_factoriopedia = false

-- BOBS FIX
if mods[bobwarfare] then
    data_fluid[nitroglycerin_bob].subgroup = is_explosives
    data_fluid[nitroglycerin_bob].order = d
    data_recipe[nitroglycerin_bob].subgroup = is_explosives
    data_recipe[nitroglycerin_bob].order = d
    data_recipe[nitroglycerin_bob].ingredients =
    {
        {type = fluid, name = glycerol_angels, amount = 240},
        {type = fluid, name = nitric_acid_angels, amount = 240},
        {type = fluid, name = sulfuric_acid_angels, amount = 240}
    }
end

data_inserter[T2_inserter].rotation_speed = (720/21600)
data_inserter[T2_inserter].extension_speed = 0.08

if settings.startup[setting_bobmods_logistics_drainlessinserters].value then
    data_inserter[T2_inserter].energy_per_rotation = ((60 / 2) / ((720/21600) * 60)) .. kJ -- rotation_speed
    data_inserter[T2_inserter].energy_per_movement = ((60 / 2) / (0.08 * 60)) .. kJ -- extension_speed
else
    data_inserter[T2_inserter].energy_per_rotation = (((60 - ((drain * 4) / 8)) / 2) / ((720/21600) * 60)) .. kJ -- rotation_speed
    data_inserter[T2_inserter].energy_per_movement = (((60 - ((drain * 4) / 8)) / 2) / (0.08 * 60)) .. kJ -- extension_speed
    data_inserter[T2_inserter].energy_source.drain = ((drain * 4) / 8) .. kW
end

data_recipe[lithium_perchlorate_bob].categories = {chemistry}

if data_recipe[orange_alloy] then
    data_recipe[orange_alloy].categories = {smelting_filtering}
end
if data_recipe[blue_alloy] then
    data_recipe[blue_alloy].categories = {smelting_filtering}
end



-- ANGELS FIX
local oil_refinery_1 = "oil-refinery"
data_item[oil_refinery_1].order = a
data_recipe[oil_refinery_1].order = a
data_assembling[oil_refinery_1].order = a

data_storage_tank[storage_tank_A1].fluid_box.volume = 122880
data_storage_tank[storage_tank_A2].fluid_box.volume = 122880
data_storage_tank[storage_tank_A3].fluid_box.volume = 61440
data_storage_tank[pressure_tank_A1].fluid_box.volume = 245760

data_resource[ore_saphirite].icons = nil
data_resource[ore_saphirite].icon = data_item[ore_saphirite].icon
data_resource[ore_saphirite].icon_size = data_item[ore_saphirite].icon_size

data_item[lead_oxide_II].hidden = false
data_item[lead_oxide_II].hidden_in_factoriopedia = false
if mods[muria_mods] then
    data_item[lead_powder].hidden = false
    data_item[lead_powder].hidden_in_factoriopedia = false
end
data_item[silicon_powder].hidden = false
data_item[silicon_powder].hidden_in_factoriopedia = false
data_recipe[silicon_powder].hidden = false
data_recipe[silicon_powder].hidden_in_factoriopedia = false
if not mods[castra_mods] then
    data_item[nickel_powder].hidden = true
    data_item[nickel_powder].hidden_in_factoriopedia = true
end
data_recipe[nickel_powder].hidden = true
data_recipe[nickel_powder].hidden_in_factoriopedia = true
data_item[aluminium_oxide].hidden = false
data_item[aluminium_oxide].hidden_in_factoriopedia = false
data_item[aluminium_powder].hidden = false
data_item[aluminium_powder].hidden_in_factoriopedia = false
data_recipe[aluminium_powder].hidden = false
data_recipe[aluminium_powder].hidden_in_factoriopedia = false
data_recipe[zinc_ingot_2].hidden = true
data_recipe[zinc_ingot_2].hidden_in_factoriopedia = true
data_recipe[zinc_oxide].hidden = false
data_recipe[zinc_oxide].hidden_in_factoriopedia = false
data_item[silver_nitrate_I].hidden = false
data_item[silver_nitrate_I].hidden_in_factoriopedia = false
data_recipe[titanium_ingot_2].hidden = true
data_recipe[titanium_ingot_2].hidden_in_factoriopedia = true
data_recipe[titanium_chloride_IV_2].hidden = true
data_recipe[titanium_chloride_IV_2].hidden_in_factoriopedia = true
data_item[cobalt_oxide_II_III].hidden = false
data_item[cobalt_oxide_II_III].hidden_in_factoriopedia = false
data_item[tungsten_powder].hidden = false
data_item[tungsten_powder].hidden_in_factoriopedia = false
data_item[tungsten_oxide_VI].hidden = false
data_item[tungsten_oxide_VI].hidden_in_factoriopedia = false
data_item[platinum_powder].hidden = false
data_item[platinum_powder].hidden_in_factoriopedia = false

data_item[steel_rod].hidden = false
data_item[steel_rod].hidden_in_factoriopedia = false
data_recipe[steel_rod].hidden = false
data_recipe[steel_rod].hidden_in_factoriopedia = false
data_recipe[lead_plate_bob].hidden = false
data_recipe[lead_plate_bob].hidden_in_factoriopedia = false
data_recipe[tin_plate_bob].hidden = false
data_recipe[tin_plate_bob].hidden_in_factoriopedia = false
data_item[tin_cable].hidden = false
data_item[tin_cable].hidden_in_factoriopedia = false
data_recipe[tin_cable].hidden = false
data_recipe[tin_cable].hidden_in_factoriopedia = false
data_fluid[manganese_molten_angels].hidden = false
data_fluid[manganese_molten_angels].hidden_in_factoriopedia = false
data_recipe[nickel_plate_bob].categories = {smelting}
data_recipe[nickel_plate_bob].hidden = false
data_recipe[nickel_plate_bob].hidden_in_factoriopedia = false
data_recipe[zinc_plate_bob].categories = {smelting}
data_recipe[zinc_plate_bob].hidden = false
data_recipe[zinc_plate_bob].hidden_in_factoriopedia = false
data_recipe[gold_plate_bob].categories = {smelting}
data_recipe[gold_plate_bob].hidden = false
data_recipe[gold_plate_bob].hidden_in_factoriopedia = false
data_item[gold_cable].hidden = false
data_item[gold_cable].hidden_in_factoriopedia = false
data_recipe[gold_cable].hidden = false
data_recipe[gold_cable].hidden_in_factoriopedia = false
data_fluid[cobalt_molten_angels].hidden = false
data_fluid[cobalt_molten_angels].hidden_in_factoriopedia = false
data_recipe[cobalt_molten_angels].hidden = false
data_recipe[cobalt_molten_angels].hidden_in_factoriopedia = false
data_item[cobalt_roll].hidden = false
data_item[cobalt_roll].hidden_in_factoriopedia = false
data_recipe[cobalt_roll].localised_name = {"item-name." .. cobalt_roll}
data_recipe[cobalt_roll].hidden = false
data_recipe[cobalt_roll].hidden_in_factoriopedia = false
data_recipe[cobalt_roll_2].localised_name = {"item-name." .. cobalt_roll}
data_recipe[cobalt_roll_2].hidden = false
data_recipe[cobalt_roll_2].hidden_in_factoriopedia = false
data_item[cobalt_plate].hidden = false
data_item[cobalt_plate].hidden_in_factoriopedia = false
--data_recipe[cobalt_plate].hidden = false
--data_recipe[cobalt_plate].hidden_in_factoriopedia = false
data_recipe[cobalt_plate_2].hidden = false
data_recipe[cobalt_plate_2].hidden_in_factoriopedia = false
if mods[corrundum_mods] then data_recipe[platinum_plate].categories = {smelting} end
data_recipe[glass_bob].hidden = false
data_recipe[glass_bob].hidden_in_factoriopedia = false
data_recipe[solder_molten_angels].hidden = false
data_recipe[solder_molten_angels].hidden_in_factoriopedia = false

data_item[nuclear_fuel].fuel_categories = {transport_fuel}

data_recipe[sodium_oxide].categories = {smelting_filtering}
data_recipe[magnesium_boride].categories = {smelting_filtering}
data_recipe[potassium_oxide].categories = {smelting_filtering}
data_recipe[sulfur_2].categories = {smelting_filtering}

data_assembling[sintering_oven_1].crafting_categories = {angels_sintering_1}
data_assembling[sintering_oven_2].crafting_categories = {angels_sintering_1, angels_sintering_2}
data_assembling[sintering_oven_3].crafting_categories = {angels_sintering_1, angels_sintering_2, angels_sintering_3}
data_assembling[sintering_oven_4].crafting_categories = {angels_sintering_1, angels_sintering_2, angels_sintering_3, angels_sintering_4}

data_technology[tech_cobalt_steel_smelting_1].icons = nil
data_technology[tech_cobalt_steel_smelting_1].icon = "__reskins-assets-angels__/graphics/technology/casting/casting-cobalt.png"
data_technology[tech_cobalt_steel_smelting_1].icon_size = 256

data_technology[tech_cobalt_casting_2].effects =
{
    {type = unlock_recipe, recipe = cobalt_roll},
    {type = unlock_recipe, recipe = cobalt_plate_2}
}

data_technology[tech_cobalt_casting_3].effects = {{type = unlock_recipe, recipe = cobalt_roll_2}}

if mods[bobwarfare] then
    data_technology[tech_advanced_chemistry_4].effects =
    {
        {type = unlock_recipe, recipe = electrolyser_4},
        {type = unlock_recipe, recipe = air_filter_4},
        {type = unlock_recipe, recipe = liquifier_4},
        {type = unlock_recipe, recipe = chemical_plant_4},
        {type = unlock_recipe, recipe = advanced_chemical_plant_3},
        {type = unlock_recipe, recipe = gas_refinery_3},
        {type = unlock_recipe, recipe = advanced_gas_refinery_2},
        {type = unlock_recipe, recipe = oil_refinery_3},
        {type = unlock_recipe, recipe = separator_3},
        {type = unlock_recipe, recipe = steam_cracker_3},
        {type = unlock_recipe, recipe = ammonia_gas_2},
        {type = unlock_recipe, recipe = liquid_fuel_2},
        {type = unlock_recipe, recipe = methane_from_ethane_2},
        {type = unlock_recipe, recipe = propionic_acid_2},
        {type = unlock_recipe, recipe = formaldehyde_gas_2},
        {type = unlock_recipe, recipe = ethylene_oxide_gas_2},
        {type = unlock_recipe, recipe = lubricant_2},
        {type = unlock_recipe, recipe = methane_and_propene_from_butane_2},
        {type = unlock_recipe, recipe = ethane_and_ethylene_from_butane_2},
        {type = unlock_recipe, recipe = catalyst_steam_cracking_naphtha_2},
        {type = unlock_recipe, recipe = ethylbenzene_liquid_2},
        {type = unlock_recipe, recipe = toluene_from_benzene_2},
        {type = unlock_recipe, recipe = petroleum_jelly_2},
        {type = unlock_recipe, recipe = synthesis_gas_methanation_2},
        {type = unlock_recipe, recipe = naphtha_catalyst_2},
        {type = unlock_recipe, recipe = synthesis_gas_methanol_2},
        {type = unlock_recipe, recipe = methanol_liquid_2},
        {type = unlock_recipe, recipe = propene_gas_2},
        {type = unlock_recipe, recipe = butene_gas_from_butane_gas_2},
        {type = unlock_recipe, recipe = steam_cracking_gas_residual_2},
        {type = unlock_recipe, recipe = butene_gas_2},
        {type = unlock_recipe, recipe = toluene_liquid_2},
        {type = unlock_recipe, recipe = ethylene_carbonate_liquid_2},
        {type = unlock_recipe, recipe = nitrogen_monoxide_2},
        {type = unlock_recipe, recipe = nitrous_acid},
        {type = unlock_recipe, recipe = nitric_acid_3},
        {type = unlock_recipe, recipe = lubricant},
        {type = unlock_recipe, recipe = cumene_process},
        {type = unlock_recipe, recipe = s_steel_catalyst_carrier},
        {type = unlock_recipe, recipe = s_steel_catalyst_iron},
        {type = unlock_recipe, recipe = s_steel_catalyst_nickel},
        {type = unlock_recipe, recipe = s_steel_catalyst_silver},
        {type = unlock_recipe, recipe = s_steel_catalyst_zeolite},
        {type = unlock_recipe, recipe = s_steel_catalyst_Fe_K_Cu},
        {type = unlock_recipe, recipe = s_steel_catalyst_Cu_Zn_Al},
        {type = unlock_recipe, recipe = s_steel_catalyst_Sn_zeolite},
        {type = unlock_recipe, recipe = s_steel_catalyst_Ni_zeolite},
        {type = unlock_recipe, recipe = s_steel_catalyst_Zn_zeolite},
        {type = unlock_recipe, recipe = s_steel_catalyst_K_Al},
        {type = unlock_recipe, recipe = s_steel_catalyst_platinum}
    }
else
    data_technology[tech_advanced_chemistry_4].effects =
    {
        {type = unlock_recipe, recipe = electrolyser_4},
        {type = unlock_recipe, recipe = air_filter_4},
        {type = unlock_recipe, recipe = liquifier_4},
        {type = unlock_recipe, recipe = chemical_plant_4},
        {type = unlock_recipe, recipe = advanced_chemical_plant_3},
        {type = unlock_recipe, recipe = gas_refinery_3},
        {type = unlock_recipe, recipe = advanced_gas_refinery_2},
        {type = unlock_recipe, recipe = oil_refinery_3},
        {type = unlock_recipe, recipe = separator_3},
        {type = unlock_recipe, recipe = steam_cracker_3},
        {type = unlock_recipe, recipe = ammonia_gas_2},
        {type = unlock_recipe, recipe = liquid_fuel_2},
        {type = unlock_recipe, recipe = methane_from_ethane_2},
        {type = unlock_recipe, recipe = propionic_acid_2},
        {type = unlock_recipe, recipe = formaldehyde_gas_2},
        {type = unlock_recipe, recipe = ethylene_oxide_gas_2},
        {type = unlock_recipe, recipe = lubricant_2},
        {type = unlock_recipe, recipe = methane_and_propene_from_butane_2},
        {type = unlock_recipe, recipe = ethane_and_ethylene_from_butane_2},
        {type = unlock_recipe, recipe = catalyst_steam_cracking_naphtha_2},
        {type = unlock_recipe, recipe = ethylbenzene_liquid_2},
        {type = unlock_recipe, recipe = toluene_from_benzene_2},
        {type = unlock_recipe, recipe = synthesis_gas_methanation_2},
        {type = unlock_recipe, recipe = naphtha_catalyst_2},
        {type = unlock_recipe, recipe = synthesis_gas_methanol_2},
        {type = unlock_recipe, recipe = methanol_liquid_2},
        {type = unlock_recipe, recipe = propene_gas_2},
        {type = unlock_recipe, recipe = butene_gas_from_butane_gas_2},
        {type = unlock_recipe, recipe = steam_cracking_gas_residual_2},
        {type = unlock_recipe, recipe = butene_gas_2},
        {type = unlock_recipe, recipe = toluene_liquid_2},
        {type = unlock_recipe, recipe = ethylene_carbonate_liquid_2},
        {type = unlock_recipe, recipe = nitrogen_monoxide_2},
        {type = unlock_recipe, recipe = nitrous_acid},
        {type = unlock_recipe, recipe = nitric_acid_3},
        {type = unlock_recipe, recipe = lubricant},
        {type = unlock_recipe, recipe = cumene_process},
        {type = unlock_recipe, recipe = s_steel_catalyst_carrier},
        {type = unlock_recipe, recipe = s_steel_catalyst_iron},
        {type = unlock_recipe, recipe = s_steel_catalyst_nickel},
        {type = unlock_recipe, recipe = s_steel_catalyst_silver},
        {type = unlock_recipe, recipe = s_steel_catalyst_zeolite},
        {type = unlock_recipe, recipe = s_steel_catalyst_Fe_K_Cu},
        {type = unlock_recipe, recipe = s_steel_catalyst_Cu_Zn_Al},
        {type = unlock_recipe, recipe = s_steel_catalyst_Sn_zeolite},
        {type = unlock_recipe, recipe = s_steel_catalyst_Ni_zeolite},
        {type = unlock_recipe, recipe = s_steel_catalyst_Zn_zeolite},
        {type = unlock_recipe, recipe = s_steel_catalyst_K_Al},
        {type = unlock_recipe, recipe = s_steel_catalyst_platinum}
    }
end

data_technology[tech_aluminium_lithium_smelting].prerequisites = {tech_aluminium_smelting_1, tech_lithium_processing, production_science_pack, utility_science_pack}

-- SPACE AGE
table.insert(data_technology[rocket_silo].prerequisites, tech_aluminium_lithium_smelting)

data_recipe[lithium_plate].categories = {chemistry}
data_technology[tech_lithium_processing_aquilo].prerequisites = {planet_discovery_aquilo}

data_armor[mech_armor].resistances =
{
    {type = "physical", decrease = 20, percent = 50 },
    {type = "acid", decrease = 16, percent = 85},
    {type = "explosion", decrease = 80, percent = 50},
    {type = "impact", decrease = 20, percent = 50},
    {type = "poison", decrease = 10, percent = 70},
    {type = "fire", decrease = 15, percent = 90},
    {type = "laser", decrease = 20, percent = 50},
    {type = "electric", decrease = 15, percent = 50}
}

if mods[bobwarfare] then
    table.insert(data_armor[mech_armor].resistances, {type = "bob-pierce", percent = 45})
    table.insert(data_armor[mech_armor].resistances, {type = "bob-plasma", percent = 100})
end

data_recipe[casting_low_density_structure].energy_required = 4
data_recipe[casting_low_density_structure].ingredients =
{
    {type = item, name = plastic, amount = 8},
    {type = fluid, name = aluminium_molten_angels, amount = 60},
    {type = fluid, name = titanium_molten_angels, amount = 60}
}

data_technology[processing_unit .. _productivity].effects = {{type = change_recipe_productivity, recipe = processing_unit, change = 0.1}}

data_recipe[lithium_space].categories = {smelting_filtering}

data_technology[tech_asteroid_productivity].prerequisites = {tech_advanced_asteroid_processing}

if mods[muluna_mods] then
    data_technology[tech_asteroid_productivity].effects =
    {
        {type = change_recipe_productivity, recipe = metallic_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = metallic_asteroid_crushing_2, change = 0.1},
        {type = change_recipe_productivity, recipe = metallic_asteroid_crushing_3, change = 0.1},
        {type = change_recipe_productivity, recipe = metallic_asteroid_crushing_4, change = 0.1},
        {type = change_recipe_productivity, recipe = metallic_asteroid_crushing_5, change = 0.1},
        {type = change_recipe_productivity, recipe = metallic_asteroid_crushing_6, change = 0.1},
        {type = change_recipe_productivity, recipe = carbonic_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = carbonic_asteroid_crushing_2, change = 0.1},
        {type = change_recipe_productivity, recipe = carbonic_asteroid_crushing_3, change = 0.1},
        {type = change_recipe_productivity, recipe = oxide_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = oxide_asteroid_crushing_2, change = 0.1},
        {type = change_recipe_productivity, recipe = oxide_asteroid_crushing_3, change = 0.1},
        {type = change_recipe_productivity, recipe = oxide_asteroid_crushing_4, change = 0.1},
        {type = change_recipe_productivity, recipe = oxide_asteroid_crushing_5, change = 0.1},
        {type = change_recipe_productivity, recipe = anorthite_crushing_1, change = 0.1}, -- Muluna
        {type = change_recipe_productivity, recipe = anorthite_crushing_2, change = 0.1}, -- Muluna
        {type = change_recipe_productivity, recipe = anorthite_crushing_3, change = 0.1}, -- Muluna
        {type = change_recipe_productivity, recipe = advanced_metallic_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_metallic_asteroid_crushing_2, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_metallic_asteroid_crushing_3, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_metallic_asteroid_crushing_4, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_carbonic_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_carbonic_asteroid_crushing_2, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_oxide_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_oxide_asteroid_crushing_2, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_anorthite_crushing_1, change = 0.1} -- Muluna
    }
else
    data_technology[tech_asteroid_productivity].effects =
    {
        {type = change_recipe_productivity, recipe = metallic_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = metallic_asteroid_crushing_2, change = 0.1},
        {type = change_recipe_productivity, recipe = metallic_asteroid_crushing_3, change = 0.1},
        {type = change_recipe_productivity, recipe = metallic_asteroid_crushing_4, change = 0.1},
        {type = change_recipe_productivity, recipe = metallic_asteroid_crushing_5, change = 0.1},
        {type = change_recipe_productivity, recipe = metallic_asteroid_crushing_6, change = 0.1},
        {type = change_recipe_productivity, recipe = carbonic_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = carbonic_asteroid_crushing_2, change = 0.1},
        {type = change_recipe_productivity, recipe = carbonic_asteroid_crushing_3, change = 0.1},
        {type = change_recipe_productivity, recipe = oxide_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = oxide_asteroid_crushing_2, change = 0.1},
        {type = change_recipe_productivity, recipe = oxide_asteroid_crushing_3, change = 0.1},
        {type = change_recipe_productivity, recipe = oxide_asteroid_crushing_4, change = 0.1},
        {type = change_recipe_productivity, recipe = oxide_asteroid_crushing_5, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_metallic_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_metallic_asteroid_crushing_2, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_metallic_asteroid_crushing_3, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_metallic_asteroid_crushing_4, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_carbonic_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_carbonic_asteroid_crushing_2, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_oxide_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_oxide_asteroid_crushing_2, change = 0.1}
    }
end

if mods[moshine_mods] and not mods[lignumis_mods] then
    data_technology[tech_advanced_full_asteroid_processing].effects =
    {
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_1},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_2},
        --{type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_3}, -- Lignumis
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_4},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_5},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_6},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_7},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_8},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_9},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_10}, -- Moshine
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_11}, -- Moshine
        {type = unlock_recipe, recipe = oxygen_fluoride_gas},
        {type = unlock_recipe, recipe = fluoroketone_liquid},
        {type = unlock_recipe, recipe = hydrogen_liquid},
        {type = unlock_recipe, recipe = oxygen_liquid},
        {type = unlock_recipe, recipe = thruster_fuel_4},
        {type = unlock_recipe, recipe = thruster_oxidizer_4}
    }

    data_technology[tech_advanced_full_asteroid_productivity].effects =
    {
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_2, change = 0.1},
        --{type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_3, change = 0.1}, -- Lignumis
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_4, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_5, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_6, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_7, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_8, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_9, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_10, change = 0.1}, -- Moshine
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_11, change = 0.1}, -- Moshine
    }
elseif mods[lignumis_mods] and not mods[moshine_mods] then
    data_technology[tech_advanced_full_asteroid_processing].effects =
    {
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_1},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_2},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_3}, -- Lignumis
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_4},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_5},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_6},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_7},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_8},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_9},
        --{type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_10}, -- Moshine
        --{type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_11}, -- Moshine
        {type = unlock_recipe, recipe = oxygen_fluoride_gas},
        {type = unlock_recipe, recipe = fluoroketone_liquid},
        {type = unlock_recipe, recipe = hydrogen_liquid},
        {type = unlock_recipe, recipe = oxygen_liquid},
        {type = unlock_recipe, recipe = thruster_fuel_4},
        {type = unlock_recipe, recipe = thruster_oxidizer_4}
    }

    data_technology[tech_advanced_full_asteroid_productivity].effects =
    {
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_2, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_3, change = 0.1}, -- Lignumis
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_4, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_5, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_6, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_7, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_8, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_9, change = 0.1},
        --{type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_10, change = 0.1}, -- Moshine
        --{type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_11, change = 0.1}, -- Moshine
    }
elseif mods[moshine_mods] and mods[lignumis_mods] then
    data_technology[tech_advanced_full_asteroid_processing].effects =
    {
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_1},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_2},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_3}, -- Lignumis
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_4},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_5},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_6},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_7},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_8},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_9},
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_10}, -- Moshine
        {type = unlock_recipe, recipe = advanced_full_metallic_asteroid_crushing_11}, -- Moshine
        {type = unlock_recipe, recipe = oxygen_fluoride_gas},
        {type = unlock_recipe, recipe = fluoroketone_liquid},
        {type = unlock_recipe, recipe = hydrogen_liquid},
        {type = unlock_recipe, recipe = oxygen_liquid},
        {type = unlock_recipe, recipe = thruster_fuel_4},
        {type = unlock_recipe, recipe = thruster_oxidizer_4}
    }

    data_technology[tech_advanced_full_asteroid_productivity].effects =
    {
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_1, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_2, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_3, change = 0.1}, -- Lignumis
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_4, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_5, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_6, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_7, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_8, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_9, change = 0.1},
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_10, change = 0.1}, -- Moshine
        {type = change_recipe_productivity, recipe = advanced_full_metallic_asteroid_crushing_11, change = 0.1}, -- Moshine
    }
end

-- MULUNA
if mods[muluna_mods] then
    data_rocket_silo[big_rocket_silo].energy_usage = (15360 - (drain * 4)) .. kW
    data_rocket_silo[big_rocket_silo].energy_source.drain = (drain * 4) .. kW

    data_item[aluminium_pipe].hidden = false
    data_item[aluminium_pipe].hidden_in_factoriopedia = false
    data_recipe[aluminium_pipe].hidden = false
    data_recipe[aluminium_pipe].hidden_in_factoriopedia = false
    data_pipe[aluminium_pipe].hidden = false
    data_pipe[aluminium_pipe].hidden_in_factoriopedia = false

    data_item[aluminium_pipe_to_ground].hidden = false
    data_item[aluminium_pipe_to_ground].hidden_in_factoriopedia = false
    data_recipe[aluminium_pipe_to_ground].hidden = false
    data_recipe[aluminium_pipe_to_ground].hidden_in_factoriopedia = false
    data_pipe_to_ground[aluminium_pipe_to_ground].hidden = false
    data_pipe_to_ground[aluminium_pipe_to_ground].hidden_in_factoriopedia = false

    data_recipe[casting_low_density_structure_muluna].ingredients =
    {
        {type = item, name = plastic, amount = 4},
        {type = fluid, name = aluminium_molten_angels, amount = 240},
        {type = fluid, name = titanium_molten_angels, amount = 30}
    }

    local muluna_mining_machine =
    {
        {name = electric_mining_drill_1, order = a, tier = 1, energy_usage = 120},
        {name = electric_mining_drill_2, order = b, tier = 2, energy_usage = 240},
        {name = electric_mining_drill_3, order = c, tier = 3, energy_usage = 360},
        {name = electric_mining_drill_4, order = d, tier = 4, energy_usage = 480},
        {name = electric_mining_drill_5, order = e, tier = 5, energy_usage = 600},
        {name = electric_mining_drill_6, order = f, tier = 6, energy_usage = 720}
    }
    for _, BUILD in pairs(muluna_mining_machine) do
        data_assembling[BUILD.name .. _ground_digger].subgroup = is_extraction_machine_muluna
        data_assembling[BUILD.name .. _ground_digger].icons = R_P_IS(BUILD.name, lunar_regolith, nil, nil, sand_angels)
        data_assembling[BUILD.name .. _ground_digger].order = BUILD.order
        data_assembling[BUILD.name .. _ground_digger].module_slots = BUILD.tier
        data_assembling[BUILD.name .. _ground_digger].energy_usage = (BUILD.energy_usage - (BUILD.tier * drain)) .. kW
        data_assembling[BUILD.name .. _ground_digger].energy_source.emissions_per_minute.pollution = BUILD.tier
        data_assembling[BUILD.name .. _ground_digger].energy_source.drain = (BUILD.tier * drain) .. kW
        data_assembling[BUILD.name .. _ground_digger].allowed_effects = {speed, consumption, productivity, pollution}
        data_assembling[BUILD.name .. _ground_digger].allowed_module_categories = {speed, efficiency, productivity, pollution_clean}
    end

    data_assembling[big_mining_drill .. _ground_digger].icons = R_P_I(big_mining_drill, lunar_regolith, nil, nil, sand_angels)
    data_assembling[big_mining_drill .. _ground_digger].module_slots = 8
    data_assembling[big_mining_drill .. _ground_digger].energy_usage = (2400 - 480) .. kW
    data_assembling[big_mining_drill .. _ground_digger].energy_source.emissions_per_minute.pollution = 32
    data_assembling[big_mining_drill .. _ground_digger].energy_source.drain = 480 .. kW
    data_assembling[big_mining_drill .. _ground_digger].allowed_effects = {speed, consumption, productivity, pollution}
    data_assembling[big_mining_drill .. _ground_digger].allowed_module_categories = {speed, efficiency, productivity, pollution_clean}

    if data_item[area_mining_drill_1] then
        local muluna_large_area_mining_machine =
        {
            {name = area_mining_drill_1, order = g, tier = 1, energy_usage = 240},
            {name = area_mining_drill_2, order = h, tier = 2, energy_usage = 480},
            {name = area_mining_drill_3, order = i, tier = 3, energy_usage = 720},
            {name = area_mining_drill_4, order = j, tier = 4, energy_usage = 960}
        }
        for _, BUILD in pairs(muluna_large_area_mining_machine) do
            data_assembling[BUILD.name .. _ground_digger].subgroup = is_extraction_machine_muluna
            data_assembling[BUILD.name .. _ground_digger].icons = R_P_IS(BUILD.name, lunar_regolith, nil, nil, sand_angels)
            data_assembling[BUILD.name .. _ground_digger].order = BUILD.order
            data_assembling[BUILD.name .. _ground_digger].module_slots = (BUILD.tier * 2)
            data_assembling[BUILD.name .. _ground_digger].energy_usage = (BUILD.energy_usage - (BUILD.tier * (drain * 2))) .. kW
            data_assembling[BUILD.name .. _ground_digger].energy_source.emissions_per_minute.pollution = (BUILD.tier * 2)
            data_assembling[BUILD.name .. _ground_digger].energy_source.drain = (BUILD.tier * (drain * 2)) .. kW
            data_assembling[BUILD.name .. _ground_digger].allowed_effects = {speed, consumption, productivity, pollution}
            data_assembling[BUILD.name .. _ground_digger].allowed_module_categories = {speed, efficiency, productivity, pollution_clean}
        end
    end

    data_assembling[vacuum_heating_tower].subgroup = is_muluna_heating
    data_assembling[vacuum_heating_tower].icons = nil
    data_assembling[vacuum_heating_tower].icon = "__TIMSABA-graphics__/graphics/icons/muluna/muluna-vacuum-heating-tower.png"
    data_assembling[vacuum_heating_tower].order = z
    data_assembling[vacuum_heating_tower].crafting_speed = 64
    data_assembling[vacuum_heating_tower].energy_usage = 14400 .. kW
    data_assembling[vacuum_heating_tower].energy_source.fuel_categories = {base_fuel, advanced_fuel}
    data_assembling[vacuum_heating_tower].energy_source.emissions_per_minute.pollution = 128
    data_assembling[vacuum_heating_tower].energy_source.effectivity = 4
    data_assembling[vacuum_heating_tower].fixed_recipe = heat

    local vacuum_heating_tower_reactor = "heat-assembling-machine-muluna-vacuum-heating-tower-reactor"
    data_reactor[vacuum_heating_tower_reactor].subgroup = is_muluna_heating
    data_reactor[vacuum_heating_tower_reactor].icons = nil
    data_reactor[vacuum_heating_tower_reactor].icon = "__TIMSABA-graphics__/graphics/icons/muluna/muluna-vacuum-heating-tower.png"
    data_reactor[vacuum_heating_tower_reactor].order = z
    data_reactor[vacuum_heating_tower_reactor].consumption = 86400 .. kW
    data_reactor[vacuum_heating_tower_reactor].heat_buffer.max_temperature = 2000
    data_reactor[vacuum_heating_tower_reactor].heat_buffer.specific_heat = 10800 .. kJ
    data_reactor[vacuum_heating_tower_reactor].heat_buffer.max_transfer = 10800000 .. kW
    data_reactor[vacuum_heating_tower_reactor].heat_buffer.minimum_glow_temperature = 250

    tech_rocket_part_productivity_aquilo = "rocket-part-productivity-aquilo"
    data_technology[tech_rocket_part_productivity_aquilo].effects =
    {
        {type = change_recipe_productivity, recipe = rocket_part, change = 0.1},
        {type = change_recipe_productivity, recipe = rocket_part_nauvis, change = 0.1}
    }
    table.insert(data_technology[tech_rocket_part_productivity_aquilo].unit.ingredients, {utility_science_pack, 1})
    table.insert(data_technology[tech_rocket_part_productivity_aquilo].unit.ingredients, {metallurgic_science_pack, 1})
    table.insert(data_technology[tech_rocket_part_productivity_aquilo].unit.ingredients, {agricultural_science_pack, 1})
    table.insert(data_technology[tech_rocket_part_productivity_aquilo].unit.ingredients, {electromagnetic_science_pack, 1})

    if mods[arig_mods] then
        table.insert(data_technology[tech_rocket_part_productivity_aquilo].effects, {type = change_recipe_productivity, recipe = rocket_part_arig, change = 0.1})
    end

    if mods[hyarion_mods] then
        table.insert(data_technology[tech_rocket_part_productivity_aquilo].effects, {type = change_recipe_productivity, recipe = rocket_part_hyarion, change = 0.1})
    end

    if mods[tellus_mods] then
        table.insert(data_technology[tech_rocket_part_productivity_aquilo].effects, {type = change_recipe_productivity, recipe = rocket_part_tellus, change = 0.1})
    end

    if mods[maraxsis_mods] then
        table.insert(data_technology[tech_rocket_part_productivity_aquilo].effects, {type = change_recipe_productivity, recipe = rocket_part_maraxsis, change = 0.1})
    end

    if mods[muria_mods] then
        table.insert(data_technology[tech_rocket_part_productivity_aquilo].effects, {type = change_recipe_productivity, recipe = rocket_part_muria, change = 0.1})
    end

    if mods[pelagos_mods] then
        table.insert(data_technology[tech_rocket_part_productivity_aquilo].effects, {type = change_recipe_productivity, recipe = rocket_part_pelagos, change = 0.1})
    end

    if mods[lignumis_mods] then
        table.insert(data_technology[tech_rocket_part_productivity_aquilo].effects, {type = change_recipe_productivity, recipe = rocket_part_lignumis, change = 0.1})
    end
end

-- MOSHINE
if mods[moshine_mods] then
    data_resource[multi_ore].hidden = false
    data_resource[multi_ore].hidden_in_factoriopedia = false

    data_recipe[boron].categories = {smelting_filtering}

    local cosmicscanner_construction_stage_2 = "moshine_cosmicscanner-construction-stage-2"
    data_assembling[cosmicscanner_construction_stage_2].energy_usage = ((960 * 256 * 2) - (drain * 256 * 2)) .. kW
    data_assembling[cosmicscanner_construction_stage_2].energy_source.drain = (drain * 256 * 2) .. kW

    local cosmicscanner_construction_stage_3 = "moshine_cosmicscanner-construction-stage-3"
    data_assembling[cosmicscanner_construction_stage_3].energy_usage = ((960 * 256 * 3) - (drain * 256 * 3)) .. kW
    data_assembling[cosmicscanner_construction_stage_3].energy_source.drain = (drain * 256 * 3) .. kW

    local cosmicscanner_construction_stage_4 = "moshine_cosmicscanner-construction-stage-4"
    data_assembling[cosmicscanner_construction_stage_4].energy_usage = ((960 * 256 * 4) - (drain * 256 * 4)) .. kW
    data_assembling[cosmicscanner_construction_stage_4].energy_source.drain = (drain * 256 * 4) .. kW

    local cosmicscanner = "moshine_cosmicscanner"
    data_assembling[cosmicscanner].module_slots = 4
    data_assembling[cosmicscanner].energy_usage = (((960 * 256 * 128) - (drain / 8))) .. kW
    data_assembling[cosmicscanner].energy_source.drain = (drain / 8) .. kW
end

if mods[panglia_mods] then
    table.insert(data_technology[processing_unit .. _productivity].effects, {type = change_recipe_productivity, recipe = processing_unit_from_panglite_fiber, change = 0.1})
end

-- ARIG
if mods[arig_mods] then
    if mods[loaders_modernized_integrations] then
        if data_item[stack_loader] then
            data_item[stack_loader].subgroup = is_gleba_logistic
            data_item[stack_loader].order = b
            data_recipe[stack_loader].subgroup = is_gleba_logistic
            data_recipe[stack_loader].order = b
            data_loader_1x1[stack_loader].subgroup = is_gleba_logistic
            data_loader_1x1[stack_loader].order = b
        end

        data_item[hyper_loader_arig].stack_size = 32
        data_item[hyper_loader_arig].weight = 31250
        data_recipe[hyper_loader_arig].ingredients =
        {
            {type = item, name = niobium_tungsten_molybdenum_gear_wheel, amount = 8},
            {type = item, name = niobium_iron_bearing, amount = 8},
            {type = item, name = advanced_processing_unit, amount = 8},
            {type = item, name = niobium_titanium_plate, amount = 8},
            {type = item, name = vulcanus_loader, amount = 2},
            {type = item, name = hyper_underground_belt_arig, amount = 2}
        }
        data_recipe[hyper_loader_arig].results[1].amount = 2
        if settings.startup[setting_mdrn_use_electricity].value then
            data_loader_1x1[hyper_loader_arig].energy_per_item = ((60 * 16) - (7.5 * 16)) .. kW
            data_loader_1x1[hyper_loader_arig].energy_source.drain = (15 * 16) .. kW
        end

        bobmods.lib.recipe.update_recycling_recipe({hyper_loader_arig})
    end

    if mods[hyarion_mods] then
        if mods[loaders_modernized_integrations] then
            data_item[hyper_loader_arig].subgroup = is_hyarion_logistic
            data_item[hyper_loader_arig].order = e
            data_recipe[hyper_loader_arig].subgroup = is_hyarion_logistic
            data_recipe[hyper_loader_arig].order = e
            data_recipe[hyper_loader_arig].ingredients[3].name = simulating_unit
            data_loader_1x1[hyper_loader_arig].subgroup = is_hyarion_logistic
            data_loader_1x1[hyper_loader_arig].order = e
        end
    else
        if mods[loaders_modernized_integrations] then
            data_item[hyper_loader_arig].subgroup = is_arig_logistic
            data_item[hyper_loader_arig].order = k
            data_recipe[hyper_loader_arig].subgroup = is_arig_logistic
            data_recipe[hyper_loader_arig].order = k
            data_loader_1x1[hyper_loader_arig].subgroup = is_arig_logistic
            data_loader_1x1[hyper_loader_arig].order = k
        end
    end
end

-- HYARION
if mods[hyarion_mods] then
    data_item[raw_quartz_arig].subgroup = is_arig_recipe
    data_recipe[raw_quartz_arig].subgroup = is_arig_recipe
    data_recipe[raw_quartz_arig].icons = TWO_I(sandstone_brick, raw_quartz_arig, number_1)

    -- RECIPE
    local remelting_of_metal_ore_1 = "planetaris-iron-metallic-sifting"
    data_recipe[remelting_of_metal_ore_1].localised_name = {"recipe-name.remelting-of-metal-ore", {"item-name." .. iron_ore}}
    data_recipe[remelting_of_metal_ore_1].categories = {metallurgy}
    data_recipe[remelting_of_metal_ore_1].subgroup = is_hyarion_recipe_ore
    data_recipe[remelting_of_metal_ore_1].icons = THREE_I(metallic_ore, lava, iron_ore)
    data_recipe[remelting_of_metal_ore_1].order = a_a
    data_recipe[remelting_of_metal_ore_1].energy_required = 8
    data_recipe[remelting_of_metal_ore_1].ingredients =
    {
        {type = item, name = metallic_ore, amount = 4},
        {type = fluid, name = lava, amount = 60}
    }
    data_recipe[remelting_of_metal_ore_1].results[1].amount = 8

    local remelting_of_metal_ore_2 = "planetaris-copper-metallic-sifting"
    data_recipe[remelting_of_metal_ore_2].localised_name = {"recipe-name.remelting-of-metal-ore", {"item-name." .. copper_ore}}
    data_recipe[remelting_of_metal_ore_2].categories = {metallurgy}
    data_recipe[remelting_of_metal_ore_2].subgroup = is_hyarion_recipe_ore
    data_recipe[remelting_of_metal_ore_2].icons = THREE_I(metallic_ore, lava, copper_ore)
    data_recipe[remelting_of_metal_ore_2].order = a_b
    data_recipe[remelting_of_metal_ore_2].energy_required = 8
    data_recipe[remelting_of_metal_ore_2].ingredients =
    {
        {type = item, name = metallic_ore, amount = 4},
        {type = fluid, name = lava, amount = 60}
    }
    data_recipe[remelting_of_metal_ore_2].results[1].amount = 8

    data_recipe[carbon_nanotube_hyarion].localised_name = {"item-name." .. carbon_nanotube}

    -- BUILDING
    local lamp_post = "lamp-post"
    data_item[lamp_post].subgroup = is_hyarion_building
    data_item[lamp_post].order = i
    data_item[lamp_post].stack_size = 32
    data_item[lamp_post].weight = 31250
    data_recipe[lamp_post].subgroup = is_hyarion_building
    data_recipe[lamp_post].order = i
    data_recipe[lamp_post].energy_required = 16
    data_recipe[lamp_post].ingredients =
    {
        {type = item, name = small_lamp, amount = 1},
        {type = item, name = niobium_tungsten_molybdenum_plate, amount = 1},
        {type = item, name = charged_alexandrite_hyarion, amount = 1}
    }
    data_lamp[lamp_post].subgroup = is_hyarion_building
    data_lamp[lamp_post].order = h
    data_lamp[lamp_post].energy_usage_per_tick = (drain / 4) .. kW

    bobmods.lib.recipe.update_recycling_recipe({lamp_post})

    -- SPACE
    if mods[aegis_bellicos_mods] then
        data_recipe[rocket_part_hyarion].icons = R_P_I(rocket_part, planet_hyarion)
    else
        data_recipe[rocket_part_hyarion].icons = R_P_I(rocket_part, beryllium_plate_hyarion)
    end
    data_recipe[rocket_part_hyarion].order = c .. "-" .. data_planet[planet_tellus].order
    data_recipe[rocket_part_hyarion].energy_required = 4
    if mods[aegis_bellicos_mods] then
        data_recipe[rocket_part_hyarion].ingredients =
        {
            {type = item, name = low_density_structure, amount = 4},
            {type = item, name = beryllium_plate, amount = 16},
            {type = item, name = simulating_unit, amount = 4},
            {type = item, name = carbon_nanotube, amount = 16},
            {type = item, name = rocket_fuel, amount = 8}
        }
    else
        data_recipe[rocket_part_hyarion].ingredients =
        {
            {type = item, name = low_density_structure, amount = 4},
            {type = item, name = beryllium_plate_hyarion, amount = 16},
            {type = item, name = simulating_unit, amount = 4},
            {type = item, name = carbon_nanotube, amount = 16},
            {type = item, name = rocket_fuel, amount = 8}
        }
    end

    -- TECHNOLOGY
    table.insert(data_technology[hyper_transport_belt_arig].prerequisites, simulating_unit)
    table.insert(data_technology[hyper_transport_belt_arig].unit.ingredients, {utility_science_pack, 1})
    table.insert(data_technology[hyper_transport_belt_arig].unit.ingredients, {electromagnetic_science_pack, 1})
    if mods[bobtech] then
        table.insert(data_technology[hyper_transport_belt_arig].unit.ingredients, {transport_science_pack, 1})
    end

    table.insert(data_technology[stack_inserter].unit.ingredients, {electromagnetic_science_pack, 1})

    table.insert(data_technology[tech_transport_belt_capacity_1].unit.ingredients, {electromagnetic_science_pack, 1})

    table.insert(data_technology[tech_transport_belt_capacity_2].unit.ingredients, {electromagnetic_science_pack, 1})

    data_technology["planetaris-metallic-ore-processing"].effects =
    {
        {type = unlock_recipe, recipe = refraction_ray_collector},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_1},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_2},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_3},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_4},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_5},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_6},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_7},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_8},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_9},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_10},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_11},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_12},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_13},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_14},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_15},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_16},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_17},
        {type = unlock_recipe, recipe = remelting_of_metal_ore_18}
    }
end

-- PARACELSIN
if mods[paracelsin_mods] then
    local tech_concrete_productivity = "concrete-productivity"
    data_technology[tech_concrete_productivity].effects =
    {
        {type = change_recipe_productivity, recipe = concrete, change = 0.1},
        {type = change_recipe_productivity, recipe = concrete_2, change = 0.1},
        {type = change_recipe_productivity, recipe = reinforced_concrete, change = 0.1},
        {type = change_recipe_productivity, recipe = reinforced_concrete_2, change = 0.1}
    }
    data_technology[tech_concrete_productivity].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1},
        {space_science_pack, 1},
        {metallurgic_science_pack, 1},
        {agricultural_science_pack, 1},
        {electromagnetic_science_pack, 1}
    }
end

-- CASTRA
if mods[castra_mods] then
    table.insert(data_technology[processing_unit .. _productivity].effects, {type = change_recipe_productivity, recipe = processing_unit_battlefield_data, change = 0.1})
end

-- MARAXSIS
if mods[maraxsis_mods] then
    local maraxsis_mining_machine = {{name = electric_mining_drill_1, order = a, tier = 1, energy_usage = 120}}
    for _, BUILD in pairs(maraxsis_mining_machine) do
        if data_assembling[BUILD.name .. _sand_extractor] then
            data_assembling[BUILD.name .. _sand_extractor].subgroup = is_extraction_machine_maraxsis
            data_assembling[BUILD.name .. _sand_extractor].icons = R_P_IS(BUILD.name, sand_angels)
            data_assembling[BUILD.name .. _sand_extractor].order = BUILD.order
            data_assembling[BUILD.name .. _sand_extractor].module_slots = BUILD.tier
            data_assembling[BUILD.name .. _sand_extractor].energy_usage = (BUILD.energy_usage - (BUILD.tier * drain)) .. kW
            data_assembling[BUILD.name .. _sand_extractor].energy_source.emissions_per_minute.pollution = BUILD.tier
            data_assembling[BUILD.name .. _sand_extractor].energy_source.drain = (BUILD.tier * drain) .. kW
            data_assembling[BUILD.name .. _sand_extractor].allowed_effects = {speed, consumption, productivity, pollution}
            data_assembling[BUILD.name .. _sand_extractor].allowed_module_categories = {speed, efficiency, productivity, pollution_clean}
        end
    end

    if data_assembling[big_mining_drill .. _sand_extractor] then
        data_assembling[big_mining_drill .. _sand_extractor].icons = R_P_I(big_mining_drill, sand_angels)
        data_assembling[big_mining_drill .. _sand_extractor].crafting_speed = 8
        data_assembling[big_mining_drill .. _sand_extractor].module_slots = 8
        data_assembling[big_mining_drill .. _sand_extractor].energy_usage = (2400 - 480) .. kW
        data_assembling[big_mining_drill .. _sand_extractor].energy_source.emissions_per_minute.pollution = 32
        data_assembling[big_mining_drill .. _sand_extractor].energy_source.drain = 480 .. kW
        data_assembling[big_mining_drill .. _sand_extractor].allowed_effects = {speed, consumption, productivity, pollution}
        data_assembling[big_mining_drill .. _sand_extractor].allowed_module_categories = {speed, efficiency, productivity, pollution_clean}
    end
end

if mods [vesta_mods] then
    local stellar_discovery_solar_system_edge = "stellar-discovery-solar-system-edge"
    data_technology[stellar_discovery_solar_system_edge].prerequisites =
    {
        tech_molybdenite_processing_4,
        tech_powellite_processing_4,
        tech_wolframite_processing_4,
        tech_samarskite_processing_4,
        tech_brannerite_processing_4,
        tech_rheniite_processing_4,
        tech_antimonite_processing_3,
        tech_germanite_processing_3
    }
    if mods[moshine_mods] then
        table.insert(data_technology[stellar_discovery_solar_system_edge].prerequisites, tech_monazite_processing_4)
        table.insert(data_technology[stellar_discovery_solar_system_edge].prerequisites, tech_aeschynite_processing_4)
    end
    if mods[paracelsin_mods] then
        table.insert(data_technology[stellar_discovery_solar_system_edge].prerequisites, tech_sphalerite_processing_3)
        table.insert(data_technology[stellar_discovery_solar_system_edge].prerequisites, tech_tetrahedrite_processing_3)
    end
    if mods[corrundum_mods] then
        table.insert(data_technology[stellar_discovery_solar_system_edge].prerequisites, tech_chalcopyrite_processing_3)
        table.insert(data_technology[stellar_discovery_solar_system_edge].prerequisites, tech_sperrylite_processing_3)
    end
    if mods[castra_mods] then
        table.insert(data_technology[stellar_discovery_solar_system_edge].prerequisites, tech_millerite_processing_4)
    end
    if mods[shchierbin_mods] then
        table.insert(data_technology[stellar_discovery_solar_system_edge].prerequisites, tech_vanadinite_processing_4)
    end
    if mods[secretas_frozeta_mods] then
        table.insert(data_technology[stellar_discovery_solar_system_edge].prerequisites, tech_gallite_processing_3)
    end
    if mods[lignumis_mods] then
        table.insert(data_technology[stellar_discovery_solar_system_edge].prerequisites, tech_wodginite_processing_4)
    end
    if mods[aegis_bellicos_mods] then
        table.insert(data_technology[stellar_discovery_solar_system_edge].prerequisites, pulsar_science_pack)
    end

    data_technology[promethium_science_pack].prerequisites = {stellar_discovery_solar_system_edge}
end

-- PELAGOS
if mods[pelagos_mods] then
    for name in pairs(data_item) do
        if (string.find(name, "^cargo%-crate%-") or string.find(name, "^unpack%-cargo%-crate%-") or string.find(name, "^cargo%-crate%-spoiled%-")) then
            if data_item[name] then data_item[name] = nil end
        end
    end
    for name in pairs(data_recipe) do
        if (string.find(name, "^cargo%-crate%-") or string.find(name, "^unpack%-cargo%-crate%-") or string.find(name, "^cargo%-crate%-spoiled%-")) then
            if data_recipe[name] then data_recipe[name] = nil end
        end
    end
    data_technology["cargo-crates"] = nil

    -- EXCAVATOR RESOURCE PLANETS
    local canex_rsc_digable_ = "canex-rsc-digable-"
    data_resource[canex_rsc_digable_ .. planet_nauvis].subgroup = is_excavator_rp
    data_resource[canex_rsc_digable_ .. planet_nauvis].order = data_planet[planet_nauvis].order

    data_resource[canex_rsc_digable_ .. planet_vulcanus].subgroup = is_excavator_rp
    data_resource[canex_rsc_digable_ .. planet_vulcanus].order = data_planet[planet_vulcanus].order

    data_resource[canex_rsc_digable_ .. planet_gleba].subgroup = is_excavator_rp
    data_resource[canex_rsc_digable_ .. planet_gleba].order = data_planet[planet_gleba].order
    data_resource[canex_rsc_digable_ .. planet_gleba].minable.results = {{type = item, name = stone, amount = 1}}

    data_resource[canex_rsc_digable_ .. planet_fulgora].subgroup = is_excavator_rp
    data_resource[canex_rsc_digable_ .. planet_fulgora].order = data_planet[planet_fulgora].order
    data_resource[canex_rsc_digable_ .. planet_fulgora].minable.results = {{type = item, name = stone, amount = 1}}
    data_resource[canex_rsc_digable_ .. planet_fulgora].minable.mining_time = 2

    data_resource[canex_rsc_digable_ .. planet_aquilo].subgroup = is_excavator_rp
    data_resource[canex_rsc_digable_ .. planet_aquilo].order = data_planet[planet_aquilo].order
    data_resource[canex_rsc_digable_ .. planet_aquilo].minable.results = {{type = item, name = stone, amount = 1}}

    if mods[moshine_mods] then
        data_resource[canex_rsc_digable_ .. planet_moshine].subgroup = is_excavator_rp
        data_resource[canex_rsc_digable_ .. planet_moshine].order = data_planet[planet_moshine].order
        data_resource[canex_rsc_digable_ .. planet_moshine].minable.results = {{type = item, name = stone, amount = 1}}
    end

    if mods[arig_mods] then
        data_resource[canex_rsc_digable_ .. planet_arig].subgroup = is_excavator_rp
        data_resource[canex_rsc_digable_ .. planet_arig].order = data_planet[planet_arig].order
    end

    if mods[paracelsin_mods] then
        data_resource[canex_rsc_digable_ .. planet_paracelsin].subgroup = is_excavator_rp
        data_resource[canex_rsc_digable_ .. planet_paracelsin].order = data_planet[planet_paracelsin].order
        data_resource[canex_rsc_digable_ .. planet_paracelsin].minable.mining_time = 4
    end

    if mods[shchierbin_mods] then
        data_resource[canex_rsc_digable_ .. planet_shchierbin].subgroup = is_excavator_rp
        data_resource[canex_rsc_digable_ .. planet_shchierbin].order = data_planet[planet_shchierbin].order
    end

    if mods[vesta_mods] then
        data_resource[canex_rsc_digable_ .. planet_vesta].subgroup = is_excavator_rp
        data_resource[canex_rsc_digable_ .. planet_vesta].order = data_planet[planet_vesta].order
    end

    data_resource[canex_rsc_digable_ .. planet_pelagos].subgroup = is_excavator_rp
    data_resource[canex_rsc_digable_ .. planet_pelagos].order = data_planet[planet_pelagos].order

    -- EXCAVATOR RESOURCE MOONS
    if mods[panglia_mods] then
        data_resource[canex_rsc_digable_ .. planet_panglia].subgroup = is_excavator_rm
        data_resource[canex_rsc_digable_ .. planet_panglia].order = data_planet[planet_panglia].order
        data_resource[canex_rsc_digable_ .. planet_panglia].minable.results = {{type = item, name = stone, amount = 1}}
    end

    if mods[lignumis_mods] then
        data_resource[canex_rsc_digable_ .. planet_lignumis].subgroup = is_excavator_rm
        data_resource[canex_rsc_digable_ .. planet_lignumis].order = data_planet[planet_lignumis].order
        data_resource[canex_rsc_digable_ .. planet_lignumis].minable.results = {{type = item, name = stone, amount = 1}}
    end
end

-- APIA and CARNOVA
if mods[apia_carnova_mods] then
    for name in pairs(data_recipe) do
        if string.find(name, "%-refresh%-freshness$") then
            if data_recipe[name] then data_recipe[name] = nil end
        end
    end
end

-- 

-- LIGNUMIS
if mods[lignumis_mods] then
    data_recipe[iron_bearing_ball].enabled = false
    data_recipe[iron_bearing].enabled = false

    if data_recipe[T0_transport_belt] then
        data_recipe[T0_transport_belt].enabled = false
    end

    data_item[sulfur].fuel_categories = {base_fuel}
    data_item[sulfur].fuel_value = 15360 .. kJ

    data_item[rocket_fuel].fuel_categories = {transport_fuel}

    if data_technology[tech_logistics_0] then
        data_technology[tech_logistics_0].prerequisites = {tech_iron_processing, tech_copper_processing, "wood-logistics"}
    else
        table.insert(data_technology[tech_logistics_1].prerequisites, "wood-logistics")
    end

    data_technology[tech_tree_seeding].unit.ingredients = {{wood_science_pack, 1}}

    table.insert(data_technology[automation_science_pack].effects, {type = unlock_recipe, recipe = stone_crushed_angels})
    table.insert(data_technology[automation_science_pack].effects, {type = unlock_recipe, recipe = sand_from_crushed_stone})
    table.insert(data_technology[automation_science_pack].effects, {type = unlock_recipe, recipe = crushed_rubyte})
    table.insert(data_technology[automation_science_pack].effects, {type = unlock_recipe, recipe = lead_plate_bob})
    table.insert(data_technology[automation_science_pack].effects, {type = unlock_recipe, recipe = crushed_bobmonium})
    table.insert(data_technology[automation_science_pack].effects, {type = unlock_recipe, recipe = tin_plate_bob})
    table.insert(data_technology[automation_science_pack].effects, {type = unlock_recipe, recipe = steam_science_pack .. "-" .. steam})
    table.insert(data_technology[automation_science_pack].effects, {type = unlock_recipe, recipe = wood_liquefaction .. "-" .. steam})

    data_technology[tech_automation_2].effects = {{type = unlock_recipe, recipe = assembling_machine_2}}

    data_technology[production_science_pack].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1}
    }

    data_technology[utility_science_pack].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1}
    }

    data_technology[rocket_fuel].effects =
    {
        {type = unlock_recipe, recipe = oxidizer_capsule_angels},
        {type = unlock_recipe, recipe = fuel_capsule_angels},
        {type = unlock_recipe, recipe = rocket_fuel}
    }

    data_technology[rocket_silo].prerequisites =
    {
        rocket_fuel, low_density_structure,
        "bob-heat-shield", tech_robots_4, tech_advanced_material_processing_4, tech_multi_purpose_furnace_2
    }

    data_technology[tech_space_platform_thruster].prerequisites = {rocket_silo}

    data.raw["tips-and-tricks-item"]["lignumis-steam"].trigger.technology = "gold-fluid-handling"
end

if mods[aegis_bellicos_mods] then
    data_technology[tech_space_logistic].prerequisites = {lightweight_science_pack, stack_inserter}

    if mods[arig_mods] then
        if mods[hyarion_mods] then
            data_technology[hyper_transport_belt_arig].prerequisites = {simulating_unit, vulcanus_transport_belt}
        else
            data_technology[hyper_transport_belt_arig].prerequisites = {silica_arig .. _processing, vulcanus_transport_belt}
        end
    end

    data_technology[tritium_RTG].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1},
        {space_science_pack, 1},
        {metallurgic_science_pack, 1},
        {agricultural_science_pack, 1},
        {electromagnetic_science_pack, 1}
    }
end

-- AEGIS
if mods[aegis_bellicos_mods] then
    if mods[asteroid_belt_mods] and data_technology[space_discovery_kuiper_belt] then
        data_technology[discovery_aegis_outer].prerequisites = {space_discovery_kuiper_belt}
    end
    table.insert(data_technology[discovery_aegis_outer].prerequisites, tech_advanced_full_asteroid_processing)
    table.insert(data_technology[discovery_aegis_outer].prerequisites, railgun)
    table.insert(data_technology[discovery_aegis_outer].prerequisites, fusion_reactor)
end

-- MODS
if mods["RPGsystem"] then
    data_capsule["rpg_amnesia_potion"].subgroup = nil
    data_capsule["rpg_big_healing_potion"].subgroup = nil
    data_capsule["rpg_big_xp_potion"].subgroup = nil
    data_capsule["rpg_crafting_potion"].subgroup = nil
    data_capsule["rpg_level_up_potion"].subgroup = nil
    data_capsule["rpg_small_healing_potion"].subgroup = nil
    data_capsule["rpg_small_xp_potion"].subgroup = nil
    data_capsule["rpg_speed_potion"].subgroup = nil
end

if mods[space_age_science_packs] then
    local list_base_or_space = {}
    if settings.startup[setting_science_pack_nostalgia].value then
        list_base_or_space =
        {
            metallurgic_science_pack,
            agricultural_science_pack,
            electromagnetic_science_pack,
            cryogenic_science_pack,
            promethium_science_pack
        }
    else
        list_base_or_space =
        {
            automation_science_pack,
            logistic_science_pack,
            military_science_pack,
            chemical_science_pack,
            production_science_pack,
            utility_science_pack,
            space_science_pack
        }
    end
    for _, pack in pairs(list_base_or_space) do
        data_technology[pack].icons = nil
        data_technology[pack].icon = "__sa-science-packs-fix__/graphics/techs/sasp-" .. pack .. ".png"
        data_technology[pack].icon_size = 256
    end

    if mods[bobtech] then
        if settings.startup[setting_science_pack_nostalgia].value == false then
            data_technology[transport_science_pack].icons = nil
            data_technology[transport_science_pack].icon = "__TIMSABA-graphics__/graphics/icons/bobs/technology/sasp-transport-science-pack-technology.png"
            data_technology[transport_science_pack].icon_size = 256

            data_technology[tech_alien_research].icons = nil
            data_technology[tech_alien_research].icon = "__TIMSABA-graphics__/graphics/icons/bobs/technology/sasp-gold-science-pack-technology.png"
            data_technology[tech_alien_research].icon_size = 256
        end
    end

    if mods[lignumis_mods] then
        if settings.startup[setting_science_pack_nostalgia].value == false then
            data_technology[wood_science_pack].icons = nil
            data_technology[wood_science_pack].icon = "__TIMSABA-graphics__/graphics/icons/lignumis/technology/sasp-" .. wood_science_pack .. "-technology.png"
            data_technology[wood_science_pack].icon_size = 256

            data_technology[steam_science_pack].icons = nil
            data_technology[steam_science_pack].icon = "__TIMSABA-graphics__/graphics/icons/lignumis/technology/sasp-" .. steam_science_pack .. "-technology.png"
            data_technology[steam_science_pack].icon_size = 256
        end
    end
end

if mods[loaders_modernized_integrations] and data_technology[stack_loader] then
    data_technology[stack_loader].prerequisites = {stack_inserter, T5_loader}
end

if mods["Bio_Industries_2"] then
    data_logistic_robot[logistic_robot_1].next_upgrade = nil
    data_logistic_robot[logistic_robot_2].next_upgrade = nil
    data_logistic_robot[logistic_robot_3].next_upgrade = nil
    data_logistic_robot[logistic_robot_4].next_upgrade = nil

    data_construction_robot[construction_robot_1].next_upgrade = nil
    data_construction_robot[construction_robot_2].next_upgrade = nil
    data_construction_robot[construction_robot_3].next_upgrade = nil
    data_construction_robot[construction_robot_4].next_upgrade = nil

    if mods[lignumis_mods] then
        data_construction_robot["basic-construction-robot-gold"].next_upgrade = nil
    end

    if mods[linox_mods] then
        data_logistic_robot["linox_samarium-" .. logistic_robot_1].next_upgrade = nil
        data_construction_robot["linox_samarium-" .. construction_robot_1].next_upgrade = nil
    end
end

if mods[loaders_modernized_integrations] then
    data_loader_1x1[T4_loader].next_upgrade = T5_loader
    if mods[arig_mods] then
        data_loader_1x1[vulcanus_loader].next_upgrade = hyper_loader_arig
        if data_loader_1x1[stack_loader] then
            data_loader_1x1[hyper_loader_arig].next_upgrade = stack_loader
            data_loader_1x1[stack_loader].next_upgrade = nil
        else
            data_loader_1x1[hyper_loader_arig].next_upgrade = nil
        end
    else
        if data_loader_1x1[stack_loader] then
            data_loader_1x1[vulcanus_loader].next_upgrade = stack_loader
        else
            data_loader_1x1[vulcanus_loader].next_upgrade = nil
        end
    end

    if data_technology[vulcanus_loader] then
        table.insert(data_technology[vulcanus_loader].prerequisites, vulcanus_transport_belt)
        if data_item[transport_science_pack] then
            table.insert(data_technology[vulcanus_loader].unit.ingredients, {transport_science_pack, 1})
        end
        table.insert(data_technology[vulcanus_loader].unit.ingredients, {utility_science_pack, 1})
    end

    if data_technology[stack_loader] then
        data_technology[stack_loader].prerequisites = {vulcanus_loader, stack_inserter}
        if data_item[transport_science_pack] then
            table.insert(data_technology[stack_loader].unit.ingredients, {transport_science_pack, 1})
        end
        table.insert(data_technology[stack_loader].unit.ingredients, {metallurgic_science_pack, 1})
        table.insert(data_technology[stack_loader].unit.ingredients, {electromagnetic_science_pack, 1})
    end

    if data_technology[hyper_loader_arig] then
        data_technology[hyper_loader_arig].prerequisites = {vulcanus_loader, hyper_transport_belt_arig}
        table.insert(data_technology[hyper_loader_arig].unit.ingredients, {electromagnetic_science_pack, 1})
        if data_technology[stack_loader] then
            data_technology[stack_loader].prerequisites = {hyper_loader_arig, stack_inserter}
        end
    end
end