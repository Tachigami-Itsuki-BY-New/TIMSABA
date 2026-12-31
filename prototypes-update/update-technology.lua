-- LOGISTICS
if settings.startup[setting_flow_control_new].value then
    data_technology[tech_steam_power].effects =
    {
        {type = unlock_recipe, recipe = iron_pipe},
        {type = unlock_recipe, recipe = iron_pipe_to_ground},
        {type = unlock_recipe, recipe = iron_pipe .. _straight},
        {type = unlock_recipe, recipe = iron_pipe .. _elbow},
        {type = unlock_recipe, recipe = iron_pipe .. _junction},
        {type = unlock_recipe, recipe = copper_pipe},
        {type = unlock_recipe, recipe = copper_pipe_to_ground},
        {type = unlock_recipe, recipe = copper_pipe .. _straight},
        {type = unlock_recipe, recipe = copper_pipe .. _elbow},
        {type = unlock_recipe, recipe = copper_pipe .. _junction},
        {type = unlock_recipe, recipe = offshore_pump},
        {type = unlock_recipe, recipe = boiler_1},
        {type = unlock_recipe, recipe = steam_engine_1}
    }
else
    data_technology[tech_steam_power].effects =
    {
        {type = unlock_recipe, recipe = iron_pipe},
        {type = unlock_recipe, recipe = iron_pipe_to_ground},
        {type = unlock_recipe, recipe = copper_pipe},
        {type = unlock_recipe, recipe = copper_pipe_to_ground},
        {type = unlock_recipe, recipe = offshore_pump},
        {type = unlock_recipe, recipe = boiler_1},
        {type = unlock_recipe, recipe = steam_engine_1}
    }
end

if mods[lignumis_mods] then
    table.insert(data_technology[tech_steam_power].effects, {type = unlock_recipe, recipe = burner_electric_generator})
end

if data_technology[tech_logistics_0] then
    data_technology[tech_logistics_0].effects =
    {
        {type = unlock_recipe, recipe = T0_transport_belt},
        {type = unlock_recipe, recipe = T0_underground_belt},
        {type = unlock_recipe, recipe = T0_splitter}
    }
    if mods[loaders_modernized_integrations] and settings.startup[setting_mdrn_unlock_technology].value == "belt" then
        table.insert(data_technology[tech_logistics_0].effects, {type = unlock_recipe, recipe = T0_loader})
    end
end

data_technology[tech_logistics_5].prerequisites = {tech_logistics_4, tech_nitinol_processing, advanced_processing_unit, utility_science_pack}

local tech_logistic_system = "logistic-system"
if mods[bobtech] then
    data_technology[tech_logistic_system].prerequisites = {transport_science_pack, tech_construction_robotics, tech_logistic_robotics}
    data_technology[tech_logistic_system].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1},
        {transport_science_pack, 1}
    }
else
    data_technology[tech_logistic_system].prerequisites = {chemical_science_pack, tech_construction_robotics, tech_logistic_robotics}
    data_technology[tech_logistic_system].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1}
    }
end

local _capacity_bonus_ = "-capacity-bonus-"
data_technology[inserter .. _capacity_bonus_ .. "4"].prerequisites = {inserter .. _capacity_bonus_ .. "3"}
data_technology[inserter .. _capacity_bonus_ .. "5"].prerequisites = {inserter .. _capacity_bonus_ .. "4"}
if data_technology[transport_science_pack] then
    table.insert(data_technology[inserter .. _capacity_bonus_ .. "5"].prerequisites, transport_science_pack)
end

data_technology[tech_electric_pole_1].prerequisites = {tech_rubbers}

table.insert(data_technology[tech_electric_pole_3].prerequisites, processing_unit)

data_technology[tech_electric_substation_1].prerequisites = {tech_electric_pole_1}
data_technology[tech_electric_substation_1].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1}
}

data_technology[tech_electric_substation_2].prerequisites = {tech_electric_substation_1, chemical_science_pack, tech_aluminium_smelting_1}

local tech_toolbelt_3 = "toolbelt-3"
table.insert(data_technology[tech_toolbelt_3].prerequisites, production_science_pack)
data_technology[tech_toolbelt_3].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1}
}

local tech_toolbelt_4 = "toolbelt-4"
table.insert(data_technology[tech_toolbelt_4].prerequisites, utility_science_pack)
data_technology[tech_toolbelt_4].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1},
    {utility_science_pack, 1}
}

data_technology["toolbelt-5"].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1},
    {utility_science_pack, 1},
    {space_science_pack, 1}
}

-- ADVANCED LOGISTICS
data_technology[tech_lamp].prerequisites = {tech_rubbers}

table.insert(data_technology[tech_lamp].unit.ingredients, {logistic_science_pack, 1})

data_technology["circuit-network"].prerequisites = {tech_rubbers}

data_technology[tech_railway].effects =
{
    {type = unlock_recipe, recipe = steel_rod},
    {type = unlock_recipe, recipe = rail},
    {type = unlock_recipe, recipe = locomotive_1},
    {type = unlock_recipe, recipe = cargo_wagon_1}
}

if data_technology[tech_robotics_1] then
    if mods[bobmodules] then
        data_technology[tech_robotics_1].effects =
        {
            {type = unlock_recipe, recipe = flying_robot_frame_1},
            {type = unlock_recipe, recipe = module_case},
            {type = unlock_recipe, recipe = robot_brain_1},
        }
    else
        data_technology[tech_robotics_1].effects =
        {
            {type = unlock_recipe, recipe = flying_robot_frame_1},
            {type = unlock_recipe, recipe = robot_brain_1},
        }
    end
end

if data_technology[tech_robotics_2] then
    table.insert(data_technology[tech_robotics_2].prerequisites, battery_lithium_ion)
end

if data_technology[tech_robotics_3] then
    table.insert(data_technology[tech_robotics_3].prerequisites, battery_silver_zinc)

    local already_has_pack = false
    for _, ingredient in ipairs(data_technology[tech_robotics_3].unit.ingredients) do -- tech_robots_2
        if ingredient[1] == production_science_pack or ingredient.name == production_science_pack then
            already_has_pack = true
            break
        end
    end

    if not already_has_pack then
        table.insert(data_technology[tech_robotics_3].unit.ingredients, {production_science_pack, 1})
    end
end

if data_technology[tech_robotics_4] then
    table.insert(data_technology[tech_robotics_4].prerequisites, tech_battery_4)
    if mods[bobtech] then
        local target_technologies = {tech_robotics_4, tech_robots_3}
        for _, tech_name in ipairs(target_technologies) do
            if data_technology[tech_name] and data_technology[tech_name].unit and data_technology[tech_name].unit.ingredients then
                local already_has_pack = false
                for _, ingredient in ipairs(data_technology[tech_name].unit.ingredients) do
                    if ingredient == utility_science_pack or ingredient.name == utility_science_pack then
                        already_has_pack = true
                        break
                    end
                end
                if not already_has_pack then
                    table.insert(data_technology[tech_name].unit.ingredients, {utility_science_pack, 1})
                end
            end
        end
    end
end

table.insert(data_technology[tech_robots_2].prerequisites, processing_unit)
local already_has_pack = false

for _, ingredient in ipairs(data_technology[tech_robots_2].unit.ingredients) do
    if ingredient[1] == production_science_pack or ingredient.name == production_science_pack then
        already_has_pack = true
        break
    end
end

if not already_has_pack then
    table.insert(data_technology[tech_robots_2].unit.ingredients, {production_science_pack, 1})
end

table.insert(data_technology[tech_robots_3].prerequisites, advanced_processing_unit)

table.insert(data_technology[tech_robo_modular_1].prerequisites, tech_rubbers)
data_technology[tech_robo_modular_1].effects =
{
    {type = unlock_recipe, recipe = roboport_1},
    {type = unlock_recipe, recipe = robochest_1},
    {type = unlock_recipe, recipe = logistic_zone_expander_1},
    {type = unlock_recipe, recipe = robo_charge_port_1},
    {type = unlock_recipe, recipe = robo_charge_port_large_1},
    {type = unlock_recipe, recipe = roboport_antenna_1},
    {type = unlock_recipe, recipe = roboport_chargepad_1},
    {type = unlock_recipe, recipe = roboport_door_1}
}

if mods[warehousing_mods] then
    data_technology["warehouse-logistics-research-gate"].prerequisites = {tech_robo_modular_1}

    local tech_warehouse_logistics_research_2 = "warehouse-logistics-research-2"
    data_technology[tech_warehouse_logistics_research_2].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1}
    }
    if mods[bobtech] then
        table.insert(data_technology[tech_warehouse_logistics_research_2].unit.ingredients, {transport_science_pack, 1})
    end
end

if mods[bobwarfare] then
    data_technology[artillery_wagon_2].localised_name = {"entity-name.artillery-wagon-2"}
    data_technology[artillery_wagon_2].prerequisites = {tech_artillery, space_science_pack}
    data_technology[artillery_wagon_2].unit.count = 4000
    data_technology[artillery_wagon_2].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {military_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1},
        {space_science_pack, 1}
    }

    data_technology[artillery_wagon_3].localised_name = {"entity-name.artillery-wagon-3"}
    data_technology[artillery_wagon_3].prerequisites = {artillery_wagon_2, metallurgic_science_pack}
    data_technology[artillery_wagon_3].unit.count = 8000
    data_technology[artillery_wagon_3].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {military_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1},
        {space_science_pack, 1},
        {metallurgic_science_pack, 1}
    }
end

local tech_walking_vehicle = "bob-walking-vehicle"
if data_technology[tech_walking_vehicle] then
    data_technology[tech_walking_vehicle].prerequisites = {advanced_processing_unit, "electric-engine", low_density_structure, tech_nitinol_processing, tech_military_3, tech_rubbers, gun_turret_1}
end

data_technology[spidertron].prerequisites = {space_science_pack, tech_military_4, tech_rocketry}
if data_technology[tankotron] then
    table.insert(data_technology[spidertron].prerequisites, tankotron)
end
data_technology[spidertron].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {military_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1},
    {utility_science_pack, 1},
    {space_science_pack, 1}
}

if data_technology[heavy_spidertron] then
    data_technology[heavy_spidertron].prerequisites = {spidertron, rocket_turret}
    table.insert(data_technology[heavy_spidertron].unit.ingredients, {space_science_pack, 1})
    table.insert(data_technology[heavy_spidertron].unit.ingredients, {agricultural_science_pack, 1})
end

data_technology[tech_robo_modular_2].prerequisites = {tech_robo_modular_1, tech_cobalt_processing, battery_lithium_ion}
data_technology[tech_robo_modular_3].prerequisites = {tech_robo_modular_2, tech_titanium_processing, battery_silver_zinc, processing_unit}
data_technology[tech_robo_modular_4].prerequisites = {tech_robo_modular_3, tech_nitinol_processing, tech_battery_4, advanced_processing_unit}

-- PRODUCTION
data_technology[tech_electronics_0].effects =
{
    {type = unlock_recipe, recipe = copper_cable},
    {type = unlock_recipe, recipe = glass_bob},
    {type = unlock_recipe, recipe = wooden_board},
    {type = unlock_recipe, recipe = basic_circuit_board},
    {type = unlock_recipe, recipe = T1_inserter},
    {type = unlock_recipe, recipe = lab_1},
    {type = unlock_recipe, recipe = small_electric_pole}
}

data_technology[boiler_3].prerequisites = {boiler_2, tech_brass_processing, chemical_science_pack}
data_technology[boiler_4].prerequisites = {boiler_3, tech_tungsten_processing}
table.insert(data_technology[boiler_5].prerequisites, tech_molybdenum_rhenium_processing)

data_technology[steam_engine_3].prerequisites = {steam_engine_2, tech_brass_processing, chemical_science_pack}
data_technology[steam_engine_4].prerequisites = {steam_engine_3, tech_tungsten_processing}
data_technology[steam_engine_5].prerequisites = {steam_engine_4, tech_copper_tungsten_processing}
table.insert(data_technology[steam_engine_6].prerequisites, tech_molybdenum_processing)
table.insert(data_technology[steam_engine_6].prerequisites, tech_rhenium_processing)
table.insert(data_technology[steam_engine_6].prerequisites, tech_molybdenum_rhenium_processing)

if settings.startup[setting_bobmods_power_fluidgenerator].value then
    data_technology[fluid_generator_2].prerequisites = {tech_fluid_generator_1, tech_brass_processing, tech_aluminium_smelting_1, chemical_science_pack}
    data_technology[fluid_generator_3].prerequisites = {tech_tungsten_processing, fluid_generator_2}
end

table.insert(data_technology[tech_solar_energy_1].prerequisites, tech_rubbers)
data_technology[tech_solar_energy_3].prerequisites = {processing_unit, tech_solar_energy_2, production_science_pack}

data_technology[tech_electric_energy_accumulators_1].effects = {{type = unlock_recipe, recipe = accumulator_1}}
data_technology[tech_electric_energy_accumulators_2].effects = {{type = unlock_recipe, recipe = accumulator_2}}
data_technology[tech_electric_energy_accumulators_3].effects = {{type = unlock_recipe, recipe = accumulator_3}}

if settings.startup[setting_bobmods_mining_miningdrills].value then
    data_technology[tech_drills_3].prerequisites = {tech_drills_2, chemical_science_pack, tech_brass_processing}
    data_technology[tech_drills_4].prerequisites = {tech_drills_3, tech_tungsten_processing}
end

data_technology[tech_heat_pipe_1].prerequisites = {chemical_science_pack, tech_brass_smelting_1}
data_technology[tech_heat_pipe_1].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1}
}

data_technology[tech_heat_exchanger_1].prerequisites = {tech_heat_pipe_1, tech_brass_processing}
data_technology[tech_heat_exchanger_1].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1}
}

data_technology[heat_pipe_2].prerequisites = {tech_heat_pipe_1, tech_tungsten_smelting_1}
data_technology[heat_pipe_2].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1}
}

data_technology[heat_exchanger_2].prerequisites = {tech_heat_exchanger_1, heat_pipe_2, tech_tungsten_processing}
data_technology[heat_exchanger_2].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1}
}

data_technology[heat_pipe_3].prerequisites = {heat_pipe_2, tech_copper_tungsten_processing, tech_platinum_smelting_1}
data_technology[heat_pipe_3].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1},
    {utility_science_pack, 1}
}

data_technology[heat_exchanger_3].prerequisites = {heat_exchanger_2, heat_pipe_3}
data_technology[heat_exchanger_3].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1},
    {utility_science_pack, 1}
}

data_technology[heat_pipe_4].prerequisites = {heat_pipe_3, space_science_pack, tech_molybdenum_processing, tech_rhenium_processing}
data_technology[heat_pipe_4].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1},
    {utility_science_pack, 1},
    {space_science_pack, 1}
}

data_technology[heat_exchanger_4].prerequisites = {heat_exchanger_3, heat_pipe_4, tech_molybdenum_rhenium_processing}
data_technology[heat_exchanger_4].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1},
    {utility_science_pack, 1},
    {space_science_pack, 1}
}

data_technology[tech_steam_turbine_1].prerequisites = {tech_brass_processing, chemical_science_pack}
data_technology[steam_turbine_2].prerequisites = {tech_steam_turbine_1, tech_tungsten_processing}
data_technology[steam_turbine_3].prerequisites = {steam_turbine_2, tech_copper_tungsten_processing}
table.insert(data_technology[steam_turbine_4].prerequisites, tech_molybdenum_processing)
table.insert(data_technology[steam_turbine_4].prerequisites, tech_rhenium_processing)
table.insert(data_technology[steam_turbine_4].prerequisites, tech_molybdenum_rhenium_processing)

data_technology[tech_advanced_material_processing_2].prerequisites = {chemical_science_pack, tech_brass_smelting_1, tech_aluminium_smelting_1, tech_advanced_material_processing_1}
data_technology[tech_advanced_material_processing_3].prerequisites = {production_science_pack, tech_tungsten_smelting_1, tech_titanium_smelting_1, tech_advanced_material_processing_2}
data_technology[tech_advanced_material_processing_4].prerequisites = {utility_science_pack, tech_copper_tungsten_processing, tech_nitinol_processing, tech_advanced_material_processing_3}
table.insert(data_technology[tech_advanced_material_processing_5].prerequisites, tech_molybdenum_processing)
table.insert(data_technology[tech_advanced_material_processing_5].prerequisites, tech_rhenium_processing)

data_technology[steel_mixing_furnace].prerequisites = {logistic_science_pack, tech_steel_processing}
data_technology[electric_mixing_furnace_1].prerequisites = {chemical_science_pack, tech_brass_smelting_1, tech_aluminium_smelting_1, steel_mixing_furnace}
data_technology[tech_multi_purpose_furnace_1].prerequisites = {production_science_pack, tech_tungsten_smelting_1, tech_titanium_smelting_1, electric_mixing_furnace_1}
data_technology[tech_multi_purpose_furnace_2].prerequisites = {utility_science_pack, tech_copper_tungsten_processing, tech_nitinol_processing, tech_multi_purpose_furnace_1}
table.insert(data_technology[tech_multi_purpose_furnace_3].prerequisites, tech_molybdenum_processing)
table.insert(data_technology[tech_multi_purpose_furnace_3].prerequisites, tech_rhenium_processing)

data_technology[centrifuge_2].localised_name = {"technology-name." .. centrifuge_2}
data_technology[centrifuge_2].prerequisites = {centrifuge_1, tech_tungsten_processing}

data_technology[centrifuge_3].localised_name = {"technology-name." .. centrifuge_3}
data_technology[centrifuge_3].prerequisites = {advanced_processing_unit, centrifuge_2, tech_stone_smelting_4, tech_copper_tungsten_processing}

table.insert(data_technology[centrifuge_4].prerequisites, tech_molybdenum_processing)
table.insert(data_technology[centrifuge_4].prerequisites, tech_rhenium_processing)
table.insert(data_technology[centrifuge_4].prerequisites, tech_molybdenum_rhenium_processing)

data_technology[tech_automation_5].prerequisites = {advanced_processing_unit, utility_science_pack, tech_automation_4, tech_nitinol_processing}
table.insert(data_technology[tech_automation_6].prerequisites, tech_molybdenum_processing)
table.insert(data_technology[tech_automation_6].prerequisites, tech_rhenium_processing)
table.insert(data_technology[tech_automation_6].prerequisites, tech_molybdenum_rhenium_processing)

if data_technology[electronics_machine_2] then
    data_technology[electronics_machine_2].prerequisites = {electronics_machine_1, tech_automation_4}
end

if data_technology[electronics_machine_3] then
    data_technology[electronics_machine_3].prerequisites = {electronics_machine_2, tech_automation_6}
end

table.insert(data_technology[tech_drills_6].prerequisites, tech_molybdenum_processing)

table.insert(data_technology[tech_pumpjacks_5].prerequisites, tech_molybdenum_processing)
table.insert(data_technology[tech_pumpjacks_5].prerequisites, tech_molybdenum_rhenium_processing)

table.insert(data_technology[tech_pumpjacks_6].prerequisites, tech_niobium_iron_processing)
table.insert(data_technology[tech_pumpjacks_6].prerequisites, tech_niobium_tungsten_molybdenum_processing)

local function replace_prerequisites(tech_name, old_prereq, new_prereq)
    local tech = data_technology[tech_name]
    if not tech then return end
    tech.prerequisites = tech.prerequisites or {}
    local found = false
    for i, name in ipairs(tech.prerequisites) do
        if name == old_prereq then
            tech.prerequisites[i] = new_prereq
            found = true
            break
        end
    end
    if not found then
        local already_exists = false
        for _, name in ipairs(tech.prerequisites) do
            if name == new_prereq then
                already_exists = true
                break
            end
        end
        if not already_exists then
            table.insert(tech.prerequisites, new_prereq)
        end
    end
end
if settings.startup[setting_bobmods_mining_miningdrills].value then
    replace_prerequisites(tech_drills_5, tech_tungsten_processing, tech_copper_tungsten_processing)
end
if data_technology[tech_area_drills_4] then
    replace_prerequisites(tech_area_drills_4, tech_tungsten_processing, tech_copper_tungsten_processing)
end
replace_prerequisites(tech_advanced_ore_refining_4, tech_tungsten_processing, tech_copper_tungsten_processing)
replace_prerequisites(tech_ore_processing_4, tech_tungsten_processing, tech_copper_tungsten_processing)
replace_prerequisites(tech_powder_metallurgy_5, tech_tungsten_processing, tech_copper_tungsten_processing)
replace_prerequisites(tech_strand_casting_4, tech_tungsten_processing, tech_copper_tungsten_processing)
replace_prerequisites(tech_advanced_chemistry_5, tech_tungsten_processing, tech_copper_tungsten_processing)

-- INTERMEDIATE PRODUCTS
data_technology[logistic_science_pack].prerequisites = {tech_electronics, tech_logistics_1, tech_steel_processing}

if mods[bobtech] then
    data_technology[transport_science_pack].prerequisites = {tech_robots_1, "bob-bulk-inserter-2", roboport_eq_2, vehicle_roboport_eq_2, tech_robo_modular_2, tech_fluid_handling_2, "bob-railway-2", tech_electric_substation_2, tech_electric_pole_2}
end

data_technology[production_science_pack].prerequisites = {tech_railway, tech_advanced_material_processing_2, productivity_module_1}

table.insert(data_technology[advanced_circuit].prerequisites, tech_iron_smelting_2)
table.insert(data_technology[advanced_circuit].prerequisites, tech_rubbers)
data_technology[advanced_circuit].effects =
{
    {type = unlock_recipe, recipe = phenolic_board},
    {type = unlock_recipe, recipe = circuit_board},
    {type = unlock_recipe, recipe = transistor},
    {type = unlock_recipe, recipe = advanced_circuit},
    {type = unlock_recipe, recipe = silver_insulated_cable}
}

table.insert(data_technology[processing_unit].effects, {type = unlock_recipe, recipe = gold_insulated_cable})

table.insert(data_technology[advanced_processing_unit].effects, {type = unlock_recipe, recipe = platinum_insulated_cable})

data_technology[tech_bronze_processing].icons = nil
data_technology[tech_bronze_processing].icon = "__reskins-angels__/graphics/icons/smelting/plates/bob-bronze-alloy.png"
data_technology[tech_bronze_processing].icon_size = 64
if settings.startup[setting_flow_control_new].value then
    table.insert(data_technology[tech_bronze_processing].effects, {type = unlock_recipe, recipe = bronze_pipe .. _straight})
    table.insert(data_technology[tech_bronze_processing].effects, {type = unlock_recipe, recipe = bronze_pipe .. _elbow})
    table.insert(data_technology[tech_bronze_processing].effects, {type = unlock_recipe, recipe = bronze_pipe .. _junction})
end

data_technology[tech_steel_processing].icons = nil
data_technology[tech_steel_processing].icon = "__base__/graphics/icons/steel-plate.png"
data_technology[tech_steel_processing].icon_size = 64
if settings.startup[setting_flow_control_new].value then
    table.insert(data_technology[tech_steel_processing].effects, {type = unlock_recipe, recipe = steel_pipe .. _straight})
    table.insert(data_technology[tech_steel_processing].effects, {type = unlock_recipe, recipe = steel_pipe .. _elbow})
    table.insert(data_technology[tech_steel_processing].effects, {type = unlock_recipe, recipe = steel_pipe .. _junction})
end

data_technology[tech_silicon_processing].icons = nil
data_technology[tech_silicon_processing].icon = "__reskins-library__/graphics/icons/shared/items/silicon-wafer.png"
data_technology[tech_silicon_processing].icon_size = 64

data_technology[tech_plastic_processing].icon = "__base__/graphics/icons/plastic-bar.png"
data_technology[tech_plastic_processing].icon_size = 64
data_technology[tech_plastic_processing].effects =
{
    {type = unlock_recipe, recipe = plastic_angels},
    {type = unlock_recipe, recipe = plastic_pipe},
    {type = unlock_recipe, recipe = plastic_pipe_to_ground}
}
if settings.startup[setting_flow_control_new].value then
    table.insert(data_technology[tech_plastic_processing].effects, {type = unlock_recipe, recipe = plastic_pipe .. _straight})
    table.insert(data_technology[tech_plastic_processing].effects, {type = unlock_recipe, recipe = plastic_pipe .. _elbow})
    table.insert(data_technology[tech_plastic_processing].effects, {type = unlock_recipe, recipe = plastic_pipe .. _junction})
end

data_technology[tech_brass_processing].icon = "__reskins-angels__/graphics/icons/smelting/plates/bob-brass-alloy.png"
data_technology[tech_brass_processing].icon_size = 64
data_technology[tech_brass_processing].prerequisites = {tech_brass_smelting_1, lubricant}
data_technology[tech_brass_processing].effects =
{
    {type = unlock_recipe, recipe = brass_gear_wheel},
    {type = unlock_recipe, recipe = brass_bearing_ball},
    {type = unlock_recipe, recipe = brass_bearing},
    {type = unlock_recipe, recipe = brass_pipe},
    {type = unlock_recipe, recipe = brass_pipe_to_ground}
}
if settings.startup[setting_flow_control_new].value then
    table.insert(data_technology[tech_brass_processing].effects, {type = unlock_recipe, recipe = brass_pipe .. _straight})
    table.insert(data_technology[tech_brass_processing].effects, {type = unlock_recipe, recipe = brass_pipe .. _elbow})
    table.insert(data_technology[tech_brass_processing].effects, {type = unlock_recipe, recipe = brass_pipe .. _junction})
end

data_technology[tech_cobalt_processing].icons = nil
data_technology[tech_cobalt_processing].icon = "__reskins-angels__/graphics/icons/smelting/plates/bob-cobalt-steel-alloy.png"
data_technology[tech_cobalt_processing].icon_size = 64

data_technology[tech_ceramic_processing].icons = nil
data_technology[tech_ceramic_processing].icon = "__reskins-bobs__/graphics/icons/plates/powders/bob-silicon-nitride.png"
data_technology[tech_ceramic_processing].icon_size = 64
data_technology[tech_ceramic_processing].prerequisites = {chemical_science_pack}
data_technology[tech_ceramic_processing].effects =
{
    {type = unlock_recipe, recipe = silicon_nitride_bob},
    {type = unlock_recipe, recipe = ceramic_pipe},
    {type = unlock_recipe, recipe = ceramic_pipe_to_ground}
}
if settings.startup[setting_flow_control_new].value then
    table.insert(data_technology[tech_ceramic_processing].effects, {type = unlock_recipe, recipe = ceramic_pipe .. _straight})
    table.insert(data_technology[tech_ceramic_processing].effects, {type = unlock_recipe, recipe = ceramic_pipe .. _elbow})
    table.insert(data_technology[tech_ceramic_processing].effects, {type = unlock_recipe, recipe = ceramic_pipe .. _junction})
end
data_technology[tech_ceramic_processing].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1}
}

data_technology[tech_titanium_processing].icons = nil
data_technology[tech_titanium_processing].icon = "__reskins-angels__/graphics/icons/smelting/plates/angels-plate-titanium.png"
data_technology[tech_titanium_processing].icon_size = 64
data_technology[tech_titanium_processing].effects =
{
    {type = unlock_recipe, recipe = titanium_gear_wheel},
    {type = unlock_recipe, recipe = titanium_bearing_ball},
    {type = unlock_recipe, recipe = titanium_bearing},
    {type = unlock_recipe, recipe = titanium_pipe},
    {type = unlock_recipe, recipe = titanium_pipe_to_ground}
}
if settings.startup[setting_flow_control_new].value then
    table.insert(data_technology[tech_titanium_processing].effects, {type = unlock_recipe, recipe = titanium_pipe .. _straight})
    table.insert(data_technology[tech_titanium_processing].effects, {type = unlock_recipe, recipe = titanium_pipe .. _elbow})
    table.insert(data_technology[tech_titanium_processing].effects, {type = unlock_recipe, recipe = titanium_pipe .. _junction})
end

data_technology[tech_tungsten_processing].icons = nil
data_technology[tech_tungsten_processing].icon = "__reskins-angels__/graphics/icons/smelting/plates/angels-plate-tungsten.png"
data_technology[tech_tungsten_processing].icon_size = 64
data_technology[tech_tungsten_processing].prerequisites = {tech_tungsten_smelting_1}
data_technology[tech_tungsten_processing].effects =
{
    {type = unlock_recipe, recipe = tungsten_gear_wheel},
    {type = unlock_recipe, recipe = tungsten_bearing_ball},
    {type = unlock_recipe, recipe = tungsten_bearing},
    {type = unlock_recipe, recipe = tungsten_pipe},
    {type = unlock_recipe, recipe = tungsten_pipe_to_ground}
}
if settings.startup[setting_flow_control_new].value then
    table.insert(data_technology[tech_tungsten_processing].effects, {type = unlock_recipe, recipe = tungsten_pipe .. _straight})
    table.insert(data_technology[tech_tungsten_processing].effects, {type = unlock_recipe, recipe = tungsten_pipe .. _elbow})
    table.insert(data_technology[tech_tungsten_processing].effects, {type = unlock_recipe, recipe = tungsten_pipe .. _junction})
end
table.insert(data_technology[tech_tungsten_processing].effects, {type = unlock_recipe, recipe = tungsten_carbide_bob})

data_technology[tech_nitinol_processing].icons = nil
data_technology[tech_nitinol_processing].icon = "__reskins-angels__/graphics/icons/smelting/plates/bob-nitinol-alloy.png"
data_technology[tech_nitinol_processing].icon_size = 64
data_technology[tech_nitinol_processing].effects =
{
    {type = unlock_recipe, recipe = nitinol_gear_wheel},
    {type = unlock_recipe, recipe = nitinol_bearing_ball},
    {type = unlock_recipe, recipe = nitinol_bearing},
    {type = unlock_recipe, recipe = nitinol_pipe},
    {type = unlock_recipe, recipe = nitinol_pipe_to_ground}
}
if settings.startup[setting_flow_control_new].value then
    table.insert(data_technology[tech_nitinol_processing].effects, {type = unlock_recipe, recipe = nitinol_pipe .. _straight})
    table.insert(data_technology[tech_nitinol_processing].effects, {type = unlock_recipe, recipe = nitinol_pipe .. _elbow})
    table.insert(data_technology[tech_nitinol_processing].effects, {type = unlock_recipe, recipe = nitinol_pipe .. _junction})
end

data_technology[tech_copper_tungsten_processing].icon = "__reskins-bobs__/graphics/icons/plates/plates/bob-copper-tungsten-alloy.png"
data_technology[tech_copper_tungsten_processing].icon_size = 64
data_technology[tech_copper_tungsten_processing].prerequisites = {tech_tungsten_processing, tech_copper_smelting_2, utility_science_pack}
data_technology[tech_copper_tungsten_processing].effects =
{
    {type = unlock_recipe, recipe = copper_tungsten_powder},
    {type = unlock_recipe, recipe = copper_tungsten_plate_bob},
    {type = unlock_recipe, recipe = copper_tungsten_gear_wheel},
    {type = unlock_recipe, recipe = copper_tungsten_bearing_ball},
    {type = unlock_recipe, recipe = copper_tungsten_bearing},
    {type = unlock_recipe, recipe = copper_tungsten_pipe},
    {type = unlock_recipe, recipe = copper_tungsten_pipe_to_ground}
}
if settings.startup[setting_flow_control_new].value then
    table.insert(data_technology[tech_copper_tungsten_processing].effects, {type = unlock_recipe, recipe = copper_tungsten_pipe .. _straight})
    table.insert(data_technology[tech_copper_tungsten_processing].effects, {type = unlock_recipe, recipe = copper_tungsten_pipe .. _elbow})
    table.insert(data_technology[tech_copper_tungsten_processing].effects, {type = unlock_recipe, recipe = copper_tungsten_pipe .. _junction})
end
data_technology[tech_copper_tungsten_processing].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1},
    {utility_science_pack, 1}
}

data_technology[battery_lead_acid].effects =
{
    {type = unlock_recipe, recipe = lead_oxide_IV},
    {type = unlock_recipe, recipe = lead_sponge},
    {type = unlock_recipe, recipe = battery_lead_acid}
}

data_technology[battery_lithium_ion].localised_description = {"technology-description.battery"}
data_technology[battery_lithium_ion].prerequisites = {tech_lithium_processing, tech_potassium_processing_1, tech_cobalt_smelting_1, battery_lead_acid}
data_technology[battery_lithium_ion].effects =
{
    {type = unlock_recipe, recipe = phosgene_gas},
    {type = unlock_recipe, recipe = dimethyl_carbonate},
    {type = unlock_recipe, recipe = ethylene_oxide_gas},
    {type = unlock_recipe, recipe = ethylene_carbonate_liquid},
    {type = unlock_recipe, recipe = lithium_cobaltate_III_bob},
    {type = unlock_recipe, recipe = battery_lithium_ion},
    {type = unlock_recipe, recipe = acetic_anhydride_3}
}

data_technology[battery_silver_zinc].localised_description = {"technology-description.battery"}
data_technology[battery_silver_zinc].prerequisites = {tech_metallurgy_4, tech_silver_smelting_2}
data_technology[battery_silver_zinc].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1}
}

data_technology[tech_uranium_power_1].prerequisites = {tech_uranium_processing, tech_heat_exchanger_1, tech_steam_turbine_1}
data_technology[tech_uranium_power_1].effects =
{
    {type = unlock_recipe, recipe = uranium_oxide_IV_234},
    {type = unlock_recipe, recipe = uranium_oxide_IV_235},
    {type = unlock_recipe, recipe = uranium_oxide_IV_238},
    {type = unlock_recipe, recipe = uranium_reactor},
    {type = unlock_recipe, recipe = uranium_234_fuel_cell},
    {type = unlock_recipe, recipe = uranium_235_fuel_cell}
}
data_technology[tech_uranium_power_1].unit.count = 1024

data_technology[tech_uranium_processing].prerequisites = {tech_uranium_smelting_1, tech_magnesium_smelting_2}
data_technology[tech_uranium_processing].effects =
{
    {type = unlock_recipe, recipe = uranium_fluoride_IV_234},
    {type = unlock_recipe, recipe = uranium_fluoride_IV_235},
    {type = unlock_recipe, recipe = uranium_235},
    {type = unlock_recipe, recipe = magnesium_ingot_2}
}
data_technology[tech_uranium_processing].unit =
{
    count = 200,
    ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1}
    },
    time = 30
}
data_technology[tech_uranium_processing].research_trigger = nil

data_technology[tech_plutonium_based_power_systems].prerequisites = {"nuclear-fuel-reprocessing", centrifuge_2, tech_stainless_steel_smelting}
data_technology[tech_plutonium_based_power_systems].effects =
{
    {type = unlock_recipe, recipe = advanced_uranium_reprocessing},
    {type = unlock_recipe, recipe = plutonium_oxide_IV_239},
    {type = unlock_recipe, recipe = MOX_fuel_cell},
    {type = unlock_recipe, recipe = MOX_reprocessing}
}
data_technology[tech_plutonium_based_power_systems].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1}
}

data_technology[tech_thorium_power].prerequisites = {heat_exchanger_2, steam_turbine_2, tech_plutonium_based_power_systems, tech_thorium_smelting_1}
data_technology[tech_thorium_power].effects =
{
    {type = unlock_recipe, recipe = molten_salt},
    {type = unlock_recipe, recipe = pyrochemical_uranium_reprocessing},
    {type = unlock_recipe, recipe = advanced_MOX_reprocessing},
    {type = unlock_recipe, recipe = curium_oxide_IV_245},
    {type = unlock_recipe, recipe = thorium_reactor},
    {type = unlock_recipe, recipe = thorium_fuel_cell},
    {type = unlock_recipe, recipe = thorium_fuel_cell_reprocessing}
}
data_technology[tech_thorium_power].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1}
}

data_technology[rtg].effects =
{
    {type = unlock_recipe, recipe = sodium_cobaltate_III_bob},
    {type = unlock_recipe, recipe = americium_oxide_IV_241},
    {type = unlock_recipe, recipe = rtg}
}

data_technology[tech_deuterium_power].localised_name = {"technology-name.deuterium-power"}
data_technology[tech_deuterium_power].localised_description = {"technology-description.deuterium-power"}
data_technology[tech_deuterium_power].prerequisites = {centrifuge_3, tech_thorium_power, heat_exchanger_3, steam_turbine_3, "angels-water-chemistry-2"}
data_technology[tech_deuterium_power].effects =
{
    {type = unlock_recipe, recipe = electrorefining_uranium_reprocessing},
    {type = unlock_recipe, recipe = pyrochemical_MOX_reprocessing},
    {type = unlock_recipe, recipe = advanced_thorium_fuel_cell_reprocessing},
    {type = unlock_recipe, recipe = uranium_oxide_IV_233},
    {type = unlock_recipe, recipe = uranium_thorium_fuel_cell},
    {type = unlock_recipe, recipe = uranium_thorium_reprocessing},
    {type = unlock_recipe, recipe = advanced_uranium_thorium_reprocessing},
    {type = unlock_recipe, recipe = deuterium_reactor},
    {type = unlock_recipe, recipe = deuterium_fuel_cell},
    {type = unlock_recipe, recipe = deuterium_fuel_cell_reprocessing}
}

-- COMBAT
data_technology[nitroglycerin_bob .. _processing].prerequisites = {tech_explosives_2, tech_nitrogen_processing_2}

data_technology[cordite .. _processing].prerequisites = {nitroglycerin_bob .. _processing, tech_advanced_chemistry_3}
table.insert(data_technology[cordite .. _processing].unit.ingredients, {chemical_science_pack, 1})

table.insert(data_technology[bullet .. "s"].unit.ingredients, {chemical_science_pack, 1})

table.insert(data_technology["bob-" .. shotgun_shell .. "s"].unit.ingredients, {chemical_science_pack, 1})

data_technology[tech_military_3].prerequisites = {chemical_science_pack, military_science_pack, tech_gunmetal_smelting_1, "flammables", tech_glass_smelting_1, tech_brass_processing, tech_aluminium_smelting_1}

data_technology[tech_uranium_ammo].prerequisites = {tank_1, tech_military_4, tech_uranium_smelting_1}
if mods[bobwarfare] then
    data_technology[tech_uranium_ammo].effects =
    {
        {type = unlock_recipe, recipe = uranium_rounds_magazine},
        {type = unlock_recipe, recipe = uranium_shotgun_shell},
        {type = unlock_recipe, recipe = uranium_cannon_shell},
        {type = unlock_recipe, recipe = uranium_explosive_cannon_shell}
    }
else
    data_technology[tech_uranium_ammo].effects =
    {
        {type = unlock_recipe, recipe = uranium_rounds_magazine},
        {type = unlock_recipe, recipe = uranium_cannon_shell},
        {type = unlock_recipe, recipe = uranium_explosive_cannon_shell}
    }
end

table.insert(data_technology[modular_armor].prerequisites, tech_bronze_smelting_1)

table.insert(data_technology[power_armor_1].prerequisites, tech_brass_smelting_1)

if mods[bobequipment] then
    local tech_battery_eq_4 = "bob-battery-equipment-4"
    for i, prerequisite in ipairs(data_technology[tech_battery_eq_4].prerequisites) do
        if prerequisite == electromagnetic_science_pack then
            table.remove(data_technology[tech_battery_eq_4].prerequisites, i) break
        end
    end
end

data_technology[energy_shield_eq_2].prerequisites = {energy_shield_eq_1, power_armor_1, productivity_module_1, tech_military_3}
data_technology[energy_shield_eq_2].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {military_science_pack, 1},
    {chemical_science_pack, 1}
}
data_technology[energy_shield_eq_2].unit.count = 200

table.insert(data_technology[roboport_eq_1].prerequisites, tech_rubbers)

if mods[bobequipment] then
    table.insert(data_technology[fission_reactor_eq_4].prerequisites, tech_deuterium_power)

    data_technology[roboport_eq_2].prerequisites = {roboport_eq_1, tech_cobalt_steel_smelting_1, battery_lithium_ion}
    data_technology[roboport_eq_2].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1}
    }
    table.insert(data_technology[roboport_eq_3].prerequisites, battery_silver_zinc)
    table.insert(data_technology[roboport_eq_3].unit.ingredients, {production_science_pack, 1})

    table.insert(data_technology[roboport_eq_4].prerequisites, tech_battery_4)
    if mods[bobtech] then
        table.insert(data_technology[roboport_eq_4].unit.ingredients, {utility_science_pack, 1})
    end

    table.insert(data_technology[laser_defense_eq_3].prerequisites, tech_invar_smelting_1)
    table.insert(data_technology[laser_defense_eq_4].prerequisites, battery_silver_zinc)
    table.insert(data_technology[laser_defense_eq_5].prerequisites, tech_battery_4)
    table.insert(data_technology[laser_defense_eq_6].prerequisites, tech_battery_4)

    for i, prerequisite in ipairs(data_technology[solar_panel_eq_3].prerequisites) do
        if prerequisite == advanced_processing_unit then
            table.remove(data_technology[solar_panel_eq_3].prerequisites, i) break
        end
    end
else
    for i, prerequisite in ipairs(data_technology[roboport_eq_2].prerequisites) do
        if prerequisite == electromagnetic_science_pack then
            table.remove(data_technology[roboport_eq_2].prerequisites, i) break
        end
    end
end

if mods[bobvehicleequipment] then
    table.insert(data_technology[vehicle_roboport_eq_1].prerequisites, tech_rubbers)

    data_technology[vehicle_roboport_eq_2].prerequisites = {vehicle_roboport_eq_1, tech_cobalt_steel_smelting_1, battery_lithium_ion}

    table.insert(data_technology[vehicle_roboport_eq_3].prerequisites, battery_silver_zinc)
    table.insert(data_technology[vehicle_roboport_eq_3].unit.ingredients, {production_science_pack, 1})

    table.insert(data_technology[vehicle_roboport_eq_4].prerequisites, tech_battery_4)
    if mods[bobtech] then
        table.insert(data_technology[vehicle_roboport_eq_4].unit.ingredients, {utility_science_pack, 1})
    end

    table.insert(data_technology[vehicle_fission_cell_eq_5].prerequisites, tech_deuterium_power)
    table.insert(data_technology[vehicle_fission_cell_eq_6].prerequisites, tech_tritium_power)
    if mods[bobmodules] then
        table.insert(data_technology[vehicle_fission_cell_eq_6].prerequisites, efficiency_module_5)
    end

    table.insert(data_technology[vehicle_fission_reactor_eq_5].prerequisites, tech_deuterium_power)
    table.insert(data_technology[vehicle_fission_reactor_eq_6].prerequisites, tech_tritium_power)

    table.insert(data_technology[vehicle_plasma_cannon_eq_1].prerequisites, tech_cobalt_steel_smelting_1)
    data_technology[vehicle_plasma_cannon_eq_2].prerequisites = {vehicle_plasma_cannon_eq_1, tech_tungsten_smelting_1, processing_unit, production_science_pack}

    table.insert(data_technology[vehicle_laser_defense_eq_3].prerequisites, tech_invar_smelting_1)
    table.insert(data_technology[vehicle_laser_defense_eq_4].prerequisites, battery_silver_zinc)
    table.insert(data_technology[vehicle_laser_defense_eq_5].prerequisites, tech_battery_4)
    table.insert(data_technology[vehicle_laser_defense_eq_6].prerequisites, tech_battery_4)

    table.insert(data_technology[vehicle_plasma_cannon_eq_4].prerequisites, tech_battery_4)

    for i, prerequisite in ipairs(data_technology[vehicle_solar_panel_eq_3].prerequisites) do
        if prerequisite == advanced_processing_unit then
            table.remove(data_technology[vehicle_solar_panel_eq_3].prerequisites, i) break
        end
    end
end

if mods[bobwarfare] then
    data_technology[radar_5].prerequisites = {radar_4, advanced_processing_unit, tech_nitinol_processing, tech_military_4}

    data_technology[tech_gun_turret_3].prerequisites = {tech_gun_turret_2, tech_cobalt_steel_smelting_1, military_science_pack}
    table.insert(data_technology[tech_gun_turret_3].unit.ingredients, {chemical_science_pack, 1})

    data_technology[tech_gun_turret_4].prerequisites = {tech_gun_turret_3, tech_titanium_processing, tech_military_3, production_science_pack}
    table.insert(data_technology[tech_gun_turret_4].unit.ingredients, {production_science_pack, 1})

    data_technology[tech_gun_turret_5].prerequisites = {tech_gun_turret_4, tech_nitinol_processing, tech_military_4}
    table.insert(data_technology[tech_gun_turret_5].unit.ingredients, {utility_science_pack, 1})

    table.insert(data_technology[laser_turret_1].prerequisites, tech_gunmetal_smelting_1)

    table.insert(data_technology[tech_laser_turret_2].prerequisites, tech_invar_smelting_1)

    table.insert(data_technology[tech_laser_turret_3].prerequisites, tech_cobalt_steel_smelting_1)

    table.insert(data_technology[tech_laser_turret_4].prerequisites, battery_silver_zinc)

    table.insert(data_technology[tech_laser_turret_5].prerequisites, tech_battery_4)

    table.insert(data_technology[tech_sniper_turret_1].prerequisites, tech_gunmetal_smelting_1)

    data_technology[tech_sniper_turret_3].prerequisites = {tech_sniper_turret_2, tech_military_3, tech_tungsten_smelting_1}
    data_technology[tech_sniper_turret_3].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {military_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1}
    }

    data_technology[tech_artillery].prerequisites = {tech_tungsten_processing, tech_military_4}
    data_technology[tech_artillery].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {military_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1}
    }

    data_technology[artillery_turret_2].localised_name = {"entity-name.artillery-turret-2"}
    data_technology[artillery_turret_2].prerequisites = {tech_artillery, space_science_pack}
    data_technology[artillery_turret_2].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {military_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1},
        {space_science_pack, 1}
    }

    data_technology[artillery_turret_3].localised_name = {"entity-name.artillery-turret-3"}
    data_technology[artillery_turret_3].prerequisites = {artillery_turret_2, metallurgic_science_pack}
    data_technology[artillery_turret_3].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {military_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1},
        {space_science_pack, 1},
        {metallurgic_science_pack, 1}
    }

    data_technology["bob-atomic-artillery-shell"].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {military_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1}
    }

    local tech_artillery_shell_damage_1 = "artillery-shell-damage-1"
    data_technology[tech_artillery_shell_damage_1].prerequisites = {artillery_turret_4, artillery_wagon_4}
    data_technology[tech_artillery_shell_damage_1].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {military_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1},
        {space_science_pack, 1},
        {metallurgic_science_pack, 1},
        {agricultural_science_pack, 1},
        {electromagnetic_science_pack, 1},
        {cryogenic_science_pack, 1}
    }

    local tech_artillery_shell_range_1 = "artillery-shell-range-1"
    data_technology[tech_artillery_shell_range_1].prerequisites = {artillery_turret_4, artillery_wagon_4}
    data_technology[tech_artillery_shell_range_1].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {military_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1},
        {space_science_pack, 1},
        {metallurgic_science_pack, 1},
        {agricultural_science_pack, 1},
        {electromagnetic_science_pack, 1},
        {cryogenic_science_pack, 1}
    }

    local tech_artillery_shell_speed_1 = "artillery-shell-speed-1"
    data_technology[tech_artillery_shell_speed_1].prerequisites = {artillery_turret_4, artillery_wagon_4}
    data_technology[tech_artillery_shell_speed_1].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {military_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1},
        {space_science_pack, 1},
        {metallurgic_science_pack, 1},
        {agricultural_science_pack, 1},
        {electromagnetic_science_pack, 1},
        {cryogenic_science_pack, 1}
    }

    table.insert(data_technology[tech_plasma_turret_1].prerequisites, tech_cobalt_steel_smelting_1)

    data_technology[tech_plasma_turret_2].prerequisites = {tech_plasma_turret_1, tech_tungsten_smelting_1}
end

data_technology[atomic_rocket].prerequisites = {tech_rocketry, tech_military_4, tech_deuterium_power}
data_technology[atomic_rocket].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {military_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1},
    {utility_science_pack, 1}
}

data_technology[tank_1].prerequisites = {explosives, "automobilism", tech_brass_processing, tech_invar_smelting_1, tech_military_2, military_science_pack}
data_technology[tank_1].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {military_science_pack, 1}
}

if mods[bobwarfare] then
    data_technology[tech_tank_2].prerequisites = {tank_1, tech_titanium_processing, processing_unit, tech_military_3}
    data_technology[tech_tank_2].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {military_science_pack, 1},
        {chemical_science_pack, 1}
    }

    data_technology[tech_tank_3].prerequisites = {tech_tank_2, tech_copper_tungsten_processing, advanced_processing_unit, tech_military_4}
    data_technology[tech_tank_3].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {military_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1}
    }

    table.insert(data_technology[tech_plasma_turret_4].prerequisites, tech_battery_4)
end

if mods[bobwarfare] then
    data_technology[atomic_artillery_shell].localised_name = {"item-name.bob-atomic-artillery-shell"}
end

local technologies = {vehicle_fission_cell_eq_6, vehicle_fission_reactor_eq_6, fission_reactor_eq_4}

for _, tech_name in ipairs(technologies) do
    local tech = data_technology[tech_name]
    if tech then
        for i = #tech.prerequisites, 1, -1 do
            if tech.prerequisites[i] == cryogenic_science_pack then
                table.remove(tech.prerequisites, i)
            end
        end
    end
end

if mods[bobvehicleequipment] then
    if not mods[bobtech] then
        table.insert(data_technology[vehicle_solar_panel_eq_5].prerequisites, tech_molybdenum_processing)
        table.insert(data_technology[vehicle_solar_panel_eq_5].prerequisites, tech_rhenium_processing)
    end
end

data_technology[destroyer_entity].prerequisites = {"bob-gem-processing-3", tech_robotics_3, distractor_entity}
table.insert(data_technology[destroyer_entity].unit.ingredients, {production_science_pack, 1})

local tech_electric_weapons_damage_1 = "electric-weapons-damage-1"
table.insert(data_technology[tech_electric_weapons_damage_1].prerequisites, utility_science_pack)
table.insert(data_technology["electric-weapons-damage-2"].unit.ingredients, {production_science_pack, 1})
table.insert(data_technology["electric-weapons-damage-3"].unit.ingredients, {production_science_pack, 1})
table.insert(data_technology["electric-weapons-damage-4"].unit.ingredients, {production_science_pack, 1})

-- ANGELS RESOURCE REFINING
if mods[lignumis_mods] then
    data_technology[tech_ore_crushing].effects =
    {
        {type = unlock_recipe, recipe = ore_crusher_1},
        {type = unlock_recipe, recipe = ore_sorting_facility_1},
        {type = unlock_recipe, recipe = ore_saphirite .. _sorting},
        {type = unlock_recipe, recipe = ore_stiratite .. _sorting},
        {type = unlock_recipe, recipe = ore_jivolite .. _sorting},
        {type = unlock_recipe, recipe = ore_crotinnium .. _sorting},
        {type = unlock_recipe, recipe = ore_senaite .. _sorting},
        {type = unlock_recipe, recipe = ore_franckeite .. _sorting},
        {type = unlock_recipe, recipe = crushed_jivolite},
        {type = unlock_recipe, recipe = crushed_crotinnium},
        {type = unlock_recipe, recipe = crushed_senaite},
        {type = unlock_recipe, recipe = crushed_franckeite},
        {type = unlock_recipe, recipe = crushed_saphirite .. _processing},
        {type = unlock_recipe, recipe = crushed_jivolite .. _processing},
        {type = unlock_recipe, recipe = crushed_stiratite .. _processing},
        {type = unlock_recipe, recipe = crushed_crotinnium .. _processing},
        {type = unlock_recipe, recipe = crushed_rubyte .. _processing},
        {type = unlock_recipe, recipe = crushed_bobmonium .. _processing},
        {type = unlock_recipe, recipe = crushed_senaite .. _sorting},
        {type = unlock_recipe, recipe = crushed_franckeite .. _sorting},
        {type = unlock_recipe, recipe = crushed_stone_sorting_1},
        {type = unlock_recipe, recipe = sand_sorting_1}
    }
else
    data_technology[tech_ore_crushing].effects =
    {
        {type = unlock_recipe, recipe = ore_crusher_1},
        {type = unlock_recipe, recipe = ore_sorting_facility_1},
        {type = unlock_recipe, recipe = ore_jivolite .. _sorting},
        {type = unlock_recipe, recipe = ore_crotinnium .. _sorting},
        {type = unlock_recipe, recipe = ore_rubyte .. _sorting},
        {type = unlock_recipe, recipe = ore_bobmonium .. _sorting},
        {type = unlock_recipe, recipe = ore_senaite .. _sorting},
        {type = unlock_recipe, recipe = ore_franckeite .. _sorting},
        {type = unlock_recipe, recipe = crushed_jivolite},
        {type = unlock_recipe, recipe = crushed_crotinnium},
        {type = unlock_recipe, recipe = crushed_senaite},
        {type = unlock_recipe, recipe = crushed_franckeite},
        {type = unlock_recipe, recipe = crushed_saphirite .. _processing},
        {type = unlock_recipe, recipe = crushed_jivolite .. _processing},
        {type = unlock_recipe, recipe = crushed_stiratite .. _processing},
        {type = unlock_recipe, recipe = crushed_crotinnium .. _processing},
        {type = unlock_recipe, recipe = crushed_rubyte .. _processing},
        {type = unlock_recipe, recipe = crushed_bobmonium .. _processing},
        {type = unlock_recipe, recipe = crushed_senaite .. _sorting},
        {type = unlock_recipe, recipe = crushed_franckeite .. _sorting},
        {type = unlock_recipe, recipe = slag_sorting_1},
        {type = unlock_recipe, recipe = crushed_stone_sorting_1},
        {type = unlock_recipe, recipe = sand_sorting_1}
    }
end

table.insert(data_technology[tech_ore_floatation].prerequisites, tech_chlorine_processing_1)
data_technology[tech_ore_floatation].effects =
{
    {type = unlock_recipe, recipe = ore_floatation_cell_1},
    {type = unlock_recipe, recipe = chunk_saphirite},
    {type = unlock_recipe, recipe = chunk_jivolite},
    {type = unlock_recipe, recipe = chunk_stiratite},
    {type = unlock_recipe, recipe = chunk_crotinnium},
    {type = unlock_recipe, recipe = chunk_rubyte},
    {type = unlock_recipe, recipe = chunk_bobmonium},
    {type = unlock_recipe, recipe = chunk_senaite},
    {type = unlock_recipe, recipe = chunk_franckeite},
    {type = unlock_recipe, recipe = chunk_saphirite .. _processing},
    {type = unlock_recipe, recipe = chunk_jivolite .. _processing},
    {type = unlock_recipe, recipe = chunk_stiratite .. _processing},
    {type = unlock_recipe, recipe = chunk_crotinnium .. _processing},
    {type = unlock_recipe, recipe = chunk_rubyte .. _processing},
    {type = unlock_recipe, recipe = chunk_bobmonium .. _processing},
    {type = unlock_recipe, recipe = chunk_senaite .. _sorting},
    {type = unlock_recipe, recipe = chunk_franckeite .. _sorting},
    {type = unlock_recipe, recipe = slag_sorting_2},
    {type = unlock_recipe, recipe = crushed_stone_sorting_2},
    {type = unlock_recipe, recipe = sand_sorting_2}
}

data_technology[tech_ore_leaching].effects =
{
    {type = unlock_recipe, recipe = ore_leaching_plant_1},
    {type = unlock_recipe, recipe = crystal_saphirite},
    {type = unlock_recipe, recipe = crystal_jivolite},
    {type = unlock_recipe, recipe = crystal_stiratite},
    {type = unlock_recipe, recipe = crystal_crotinnium},
    {type = unlock_recipe, recipe = crystal_rubyte},
    {type = unlock_recipe, recipe = crystal_bobmonium},
    {type = unlock_recipe, recipe = crystal_senaite},
    {type = unlock_recipe, recipe = crystal_franckeite},
    {type = unlock_recipe, recipe = crystal_saphirite .. _processing},
    {type = unlock_recipe, recipe = crystal_jivolite .. _processing},
    {type = unlock_recipe, recipe = crystal_stiratite .. _processing},
    {type = unlock_recipe, recipe = crystal_crotinnium .. _processing},
    {type = unlock_recipe, recipe = crystal_rubyte .. _processing},
    {type = unlock_recipe, recipe = crystal_bobmonium .. _processing},
    {type = unlock_recipe, recipe = crystal_senaite .. _sorting},
    {type = unlock_recipe, recipe = crystal_franckeite .. _sorting},
    {type = unlock_recipe, recipe = slag_sorting_3},
    {type = unlock_recipe, recipe = crushed_stone_sorting_3},
    {type = unlock_recipe, recipe = sand_sorting_3}
}

data_technology[tech_ore_refining].effects =
{
    {type = unlock_recipe, recipe = ore_refinery_1},
    {type = unlock_recipe, recipe = calcium_carbide},
    {type = unlock_recipe, recipe = calcium_hydroxide},
    {type = unlock_recipe, recipe = calcium_chloride_solution},
    {type = unlock_recipe, recipe = calcium_hydroxide_solution},
    {type = unlock_recipe, recipe = calcium_hypochlorite_solution},
    {type = unlock_recipe, recipe = powdered_chlorine_bleach},
    {type = unlock_recipe, recipe = powdered_oxygen_bleach},
    {type = unlock_recipe, recipe = purified_saphirite},
    {type = unlock_recipe, recipe = purified_jivolite},
    {type = unlock_recipe, recipe = purified_stiratite},
    {type = unlock_recipe, recipe = purified_crotinnium},
    {type = unlock_recipe, recipe = purified_rubyte},
    {type = unlock_recipe, recipe = purified_bobmonium},
    {type = unlock_recipe, recipe = purified_senaite},
    {type = unlock_recipe, recipe = purified_franckeite},
    {type = unlock_recipe, recipe = purified_saphirite .. _processing},
    {type = unlock_recipe, recipe = purified_jivolite .. _processing},
    {type = unlock_recipe, recipe = purified_stiratite .. _processing},
    {type = unlock_recipe, recipe = purified_crotinnium .. _processing},
    {type = unlock_recipe, recipe = purified_rubyte .. _processing},
    {type = unlock_recipe, recipe = purified_bobmonium .. _processing},
    {type = unlock_recipe, recipe = purified_senaite .. _sorting},
    {type = unlock_recipe, recipe = purified_franckeite .. _sorting},
    {type = unlock_recipe, recipe = slag_sorting_4},
    {type = unlock_recipe, recipe = crushed_stone_sorting_4},
    {type = unlock_recipe, recipe = sand_sorting_4}
}

data_technology[tech_ore_advanced_crushing].effects =
{
    {type = unlock_recipe, recipe = crushed_ferrium},
    {type = unlock_recipe, recipe = crushed_cuprium},
    {type = unlock_recipe, recipe = crushed_plumbium},
    {type = unlock_recipe, recipe = crushed_stannium},
    {type = unlock_recipe, recipe = crushed_ferrium_processing},
    {type = unlock_recipe, recipe = crushed_cuprium_processing},
    {type = unlock_recipe, recipe = crushed_plumbium_processing},
    {type = unlock_recipe, recipe = crushed_stannium_processing}
}

data_technology[tech_ore_powderizer].effects =
{
    {type = unlock_recipe, recipe = powderizer_1},
    {type = unlock_recipe, recipe = milling_drum},
    {type = unlock_recipe, recipe = milling_drum_lubricated},
    {type = unlock_recipe, recipe = powder_ferrium},
    {type = unlock_recipe, recipe = powder_cuprium},
    {type = unlock_recipe, recipe = powder_plumbium},
    {type = unlock_recipe, recipe = powder_stannium},
    {type = unlock_recipe, recipe = powder_ferrium_processing},
    {type = unlock_recipe, recipe = powder_cuprium_processing},
    {type = unlock_recipe, recipe = powder_plumbium_processing},
    {type = unlock_recipe, recipe = powder_stannium_processing}
}

table.insert(data_technology[tech_ore_advanced_floatation].prerequisites, tech_sodium_processing_1)
data_technology[tech_ore_advanced_floatation].effects =
{
    {type = unlock_recipe, recipe = powderizer_2},
    {type = unlock_recipe, recipe = sludge_ferrium},
    {type = unlock_recipe, recipe = dust_ferrium},
    {type = unlock_recipe, recipe = sludge_cuprium},
    {type = unlock_recipe, recipe = dust_cuprium},
    {type = unlock_recipe, recipe = sludge_plumbium},
    {type = unlock_recipe, recipe = dust_plumbium},
    {type = unlock_recipe, recipe = sludge_stannium},
    {type = unlock_recipe, recipe = dust_stannium},
    {type = unlock_recipe, recipe = dust_ferrium_processing},
    {type = unlock_recipe, recipe = dust_cuprium_processing},
    {type = unlock_recipe, recipe = dust_plumbium_processing},
    {type = unlock_recipe, recipe = dust_stannium_processing}
}

data_technology[tech_ore_electro_whinning_cell].effects =
{
    {type = unlock_recipe, recipe = electro_whinning_cell_1},
    {type = unlock_recipe, recipe = slurry_ferrium},
    {type = unlock_recipe, recipe = concentrate_ferrium},
    {type = unlock_recipe, recipe = concentrate_anodized_ferrium},
    {type = unlock_recipe, recipe = crystal_ferrium},
    {type = unlock_recipe, recipe = slurry_cuprium},
    {type = unlock_recipe, recipe = concentrate_cuprium},
    {type = unlock_recipe, recipe = concentrate_anodized_cuprium},
    {type = unlock_recipe, recipe = crystal_cuprium},
    {type = unlock_recipe, recipe = slurry_plumbium},
    {type = unlock_recipe, recipe = concentrate_plumbium},
    {type = unlock_recipe, recipe = concentrate_anodized_plumbium},
    {type = unlock_recipe, recipe = crystal_plumbium},
    {type = unlock_recipe, recipe = slurry_stannium},
    {type = unlock_recipe, recipe = concentrate_stannium},
    {type = unlock_recipe, recipe = concentrate_anodized_stannium},
    {type = unlock_recipe, recipe = crystal_stannium},
    {type = unlock_recipe, recipe = crystal_ferrium_processing},
    {type = unlock_recipe, recipe = crystal_cuprium_processing},
    {type = unlock_recipe, recipe = crystal_plumbium_processing},
    {type = unlock_recipe, recipe = crystal_stannium_processing}
}

table.insert(data_technology[tech_advanced_ore_refining_1].effects, {type = unlock_recipe, recipe = manganese_ore_recipe})
table.insert(data_technology[tech_advanced_ore_refining_1].effects, {type = unlock_recipe, recipe = magnesium_ore_recipe})

table.insert(data_technology[tech_advanced_ore_refining_2].effects, {type = unlock_recipe, recipe = sodium_recipe})

data_technology[tech_advanced_ore_refining_3].effects =
{
    {type = unlock_recipe, recipe = ore_crusher_4},
    {type = unlock_recipe, recipe = ore_floatation_cell_3},
    {type = unlock_recipe, recipe = ore_leaching_plant_2},
    {type = unlock_recipe, recipe = ore_sorting_facility_4},
    {type = unlock_recipe, recipe = powderizer_3},
    {type = unlock_recipe, recipe = titanium_ore_recipe},
    {type = unlock_recipe, recipe = gold_ore_recipe},
    {type = unlock_recipe, recipe = cobalt_ore_recipe},
    --{type = unlock_recipe, recipe = "angels-ore-crystal-mix4-processing"} ???
    {type = unlock_recipe, recipe = uranium_ore_recipe}
}

table.insert(data_technology[tech_advanced_ore_refining_4].prerequisites, tech_stone_smelting_4)
data_technology[tech_advanced_ore_refining_4].effects =
{
    {type = unlock_recipe, recipe = ore_floatation_cell_4},
    {type = unlock_recipe, recipe = ore_leaching_plant_3},
    {type = unlock_recipe, recipe = ore_refinery_2},
    {type = unlock_recipe, recipe = ore_sorting_facility_5},
    {type = unlock_recipe, recipe = powderizer_4},
    {type = unlock_recipe, recipe = electro_whinning_cell_2},
    {type = unlock_recipe, recipe = filtration_unit_4},
    {type = unlock_recipe, recipe = crystallizer_4},
    {type = unlock_recipe, recipe = thorium_ore_recipe},
    {type = unlock_recipe, recipe = chromium_ore_recipe},
    {type = unlock_recipe, recipe = tungsten_ore_recipe},
    {type = unlock_recipe, recipe = platinum_ore_recipe}
}

table.insert(data_technology[tech_advanced_ore_refining_5].prerequisites, tech_molybdenum_processing)
table.insert(data_technology[tech_advanced_ore_refining_5].prerequisites, tech_molybdenum_rhenium_processing)
table.insert(data_technology[tech_advanced_ore_refining_5].prerequisites, tech_advanced_chemistry_6)
if mods[lignumis_mods] then
    table.insert(data_technology[tech_advanced_ore_refining_5].prerequisites, tech_wodginite_processing_1)
end
table.insert(data_technology[tech_advanced_ore_refining_5].effects, {type = unlock_recipe, recipe = molybdenum_crushed_recipe})

table.insert(data_technology[tech_advanced_ore_refining_6].prerequisites, tech_powellite_processing_2)
table.insert(data_technology[tech_advanced_ore_refining_6].prerequisites, tech_molybdenite_processing_2)
table.insert(data_technology[tech_advanced_ore_refining_6].effects, {type = unlock_recipe, recipe = calcium_crushed_recipe})
table.insert(data_technology[tech_advanced_ore_refining_6].effects, {type = unlock_recipe, recipe = rhenium_crushed_recipe})
table.insert(data_technology[tech_advanced_ore_refining_6].effects, {type = unlock_recipe, recipe = niobium_crushed_recipe})
table.insert(data_technology[tech_advanced_ore_refining_6].effects, {type = unlock_recipe, recipe = holmium_crushed_recipe})
if mods[lignumis_mods] then
    table.insert(data_technology[tech_advanced_ore_refining_6].prerequisites, tech_wodginite_processing_2)
    --table.insert(data_technology[tech_advanced_ore_refining_6].effects, {type = unlock_recipe, recipe = tantalum_crushed_recipe})
end

table.insert(data_technology[tech_advanced_ore_refining_6].effects, {type = unlock_recipe, recipe = molybdenum_chunks_recipe})

data_technology[tech_slag_processing_1].effects =
{
    {type = unlock_recipe, recipe = filtration_unit_1},
    {type = unlock_recipe, recipe = crystallizer_1},
    {type = unlock_recipe, recipe = mineral_catalyst},
    {type = unlock_recipe, recipe = slag_processing_1},
    {type = unlock_recipe, recipe = slag_processing_2},
    {type = unlock_recipe, recipe = slag_processing_3},
    {type = unlock_recipe, recipe = slag_processing_4},
    {type = unlock_recipe, recipe = filter_frame},
    {type = unlock_recipe, recipe = filter_coal},
    {type = unlock_recipe, recipe = slag_processing_dissolution},
    {type = unlock_recipe, recipe = stone_dissolution},
    {type = unlock_recipe, recipe = stone_crushed_dissolution},
    {type = unlock_recipe, recipe = slag_processing_filtering_1},
    {type = unlock_recipe, recipe = water_purified_2}
}

table.insert(data_technology[tech_slag_processing_2].prerequisites, tech_ceramic_processing)
table.insert(data_technology[tech_slag_processing_2].effects, {type = unlock_recipe, recipe = water_purified_3})

data_technology[tech_thermal_water_extraction_1].prerequisites = {tech_slag_processing_1}
data_technology[tech_thermal_water_extraction_1].effects =
{
    {type = unlock_recipe, recipe = thermal_extractor_1},
    {type = unlock_recipe, recipe = thermal_water_filtering_1},
    {type = unlock_recipe, recipe = water_thermal_electrolysis}
}

table.insert(data_technology[tech_thermal_water_extraction_2].effects, {type = unlock_recipe, recipe = water_thermal_electrolysis_2})

data_technology[tech_thermal_water_processing].effects = {{type = unlock_recipe, recipe = thermal_water_filtering_2}}

-- ANGELS METALLURGY SMELTING
-- IRON and STEEL
data_technology[tech_iron_smelting_1].prerequisites = {tech_metallurgy_1, tech_coal_processing_1}

data_technology[tech_iron_smelting_2].prerequisites = {tech_ore_processing_1, tech_iron_smelting_1, tech_powder_metallurgy_2}
data_technology[tech_iron_smelting_2].effects =
{
    {type = unlock_recipe, recipe = iron_processed},
    {type = unlock_recipe, recipe = iron_hydroxide_II},
    {type = unlock_recipe, recipe = iron_ingot_2},
    {type = unlock_recipe, recipe = iron_powder},
    {type = unlock_recipe, recipe = iron_chloride_III_solution_angels}
}

data_technology[tech_iron_smelting_3].prerequisites = {tech_ore_processing_2, tech_iron_smelting_2, tech_nitrogen_processing_2, tech_sulfur_processing_1, tech_advanced_chemistry_2}
data_technology[tech_iron_smelting_3].effects =
{
    {type = unlock_recipe, recipe = iron_pellet},
    {type = unlock_recipe, recipe = iron_sulfate_II},
    {type = unlock_recipe, recipe = iron_sulfate_II_solution},
    {type = unlock_recipe, recipe = ammonium_sulfate},
    {type = unlock_recipe, recipe = ammonium_sulfate_solution},
    {type = unlock_recipe, recipe = iron_cathode},
    {type = unlock_recipe, recipe = iron_ingot_3}
}

-- COPPER
data_technology[tech_copper_smelting_1].prerequisites = {tech_metallurgy_1, tech_coal_processing_1}

data_technology[tech_copper_smelting_2].prerequisites = {tech_ore_processing_1, tech_copper_smelting_1, tech_powder_metallurgy_2}
data_technology[tech_copper_smelting_2].effects =
{
    {type = unlock_recipe, recipe = copper_processed},
    {type = unlock_recipe, recipe = copper_hydroxide_II},
    {type = unlock_recipe, recipe = copper_ingot_2},
    {type = unlock_recipe, recipe = copper_powder},
}

data_technology[tech_copper_smelting_3].prerequisites = {tech_ore_processing_2, tech_copper_smelting_2, tech_sulfur_processing_3}
data_technology[tech_copper_smelting_3].effects =
{
    {type = unlock_recipe, recipe = copper_pellet},
    {type = unlock_recipe, recipe = copper_sulfate_II},
    {type = unlock_recipe, recipe = copper_sulfate_II_solution},
    {type = unlock_recipe, recipe = copper_cathode},
    {type = unlock_recipe, recipe = copper_ingot_3},
    {type = unlock_recipe, recipe = sodium_nitrate_processing}
}

-- LEAD
data_technology[tech_lead_smelting_1].prerequisites = {tech_metallurgy_1, tech_coal_processing_1}

data_technology[tech_lead_smelting_2].prerequisites = {tech_ore_processing_1, tech_lead_smelting_1, tech_powder_metallurgy_2}
data_technology[tech_lead_smelting_2].effects =
{
    {type = unlock_recipe, recipe = lead_processed},
    {type = unlock_recipe, recipe = lead_oxide_II},
    {type = unlock_recipe, recipe = lead_ingot_2},
    {type = unlock_recipe, recipe = lead_powder}
}

data_technology[tech_lead_smelting_3].prerequisites = {tech_ore_processing_2, tech_lead_smelting_2, tech_sulfur_processing_1, tech_advanced_chemistry_2}
data_technology[tech_lead_smelting_3].effects =
{
    {type = unlock_recipe, recipe = lead_pellet},
    {type = unlock_recipe, recipe = hexafluorosilicic_acid},
    {type = unlock_recipe, recipe = hexafluorosilicate_lead_II_solution},
    {type = unlock_recipe, recipe = lead_cathode},
    {type = unlock_recipe, recipe = lead_ingot_3},
    {type = unlock_recipe, recipe = hexafluorosilicic_acid_from_silicon_fluoride_IV_gas}
}

-- TIN
data_technology[tech_tin_smelting_1].prerequisites = {tech_metallurgy_1, tech_coal_processing_1}

data_technology[tech_tin_smelting_2].prerequisites = {tech_ore_processing_1, tech_tin_smelting_1, tech_powder_metallurgy_2, tech_chlorine_processing_1}
data_technology[tech_tin_smelting_2].effects =
{
    {type = unlock_recipe, recipe = tin_processed},
    {type = unlock_recipe, recipe = tin_chloride_IV},
    {type = unlock_recipe, recipe = tin_ingot_2},
    {type = unlock_recipe, recipe = tin_powder},
    {type = unlock_recipe, recipe = hydrogen_chloride_separation}
}

data_technology[tech_tin_smelting_3].prerequisites = {tech_ore_processing_2, tech_tin_smelting_2, tech_sulfur_processing_1, tech_advanced_chemistry_2}
data_technology[tech_tin_smelting_3].effects =
{
    {type = unlock_recipe, recipe = tin_pellet},
    {type = unlock_recipe, recipe = hexafluorosilicic_acid},
    {type = unlock_recipe, recipe = hexafluorosilicate_tin_II_solution},
    {type = unlock_recipe, recipe = tin_cathode},
    {type = unlock_recipe, recipe = tin_ingot_3},
    {type = unlock_recipe, recipe = hexafluorosilicic_acid_from_silicon_fluoride_IV_gas}
}

-- MANGANESE
data_technology[tech_manganese_smelting_1].prerequisites = {tech_metallurgy_1, tech_ore_advanced_crushing, tech_coal_processing_1}
data_technology[tech_manganese_smelting_1].effects =
{
    {type = unlock_recipe, recipe = manganese_oxide_IV},
    {type = unlock_recipe, recipe = manganese_ingot},
    {type = unlock_recipe, recipe = manganese_molten_angels}
}

table.insert(data_technology[tech_manganese_smelting_2].prerequisites, tech_sulfur_processing_2)
data_technology[tech_manganese_smelting_2].effects =
{
    {type = unlock_recipe, recipe = manganese_processed},
    {type = unlock_recipe, recipe = manganese_oxide_II},
    {type = unlock_recipe, recipe = manganese_sulfate_II},
    {type = unlock_recipe, recipe = manganese_sulfate_II_solution},
    {type = unlock_recipe, recipe = manganese_cathode},
    {type = unlock_recipe, recipe = manganese_ingot_2},
    {type = unlock_recipe, recipe = manganese_powder}
}

data_technology[tech_manganese_smelting_3].prerequisites = {tech_ore_processing_2, tech_manganese_smelting_2, tech_nitrogen_processing_2, tech_sulfur_processing_3}
data_technology[tech_manganese_smelting_3].effects =
{
    {type = unlock_recipe, recipe = manganese_pellet},
    {type = unlock_recipe, recipe = manganese_oxide_II_2},
    {type = unlock_recipe, recipe = manganese_sulfate_II_solution_from_manganese_oxide_II},
    {type = unlock_recipe, recipe = ammonium_sulfate},
    {type = unlock_recipe, recipe = ammonium_sulfate_solution},
    {type = unlock_recipe, recipe = manganese_cathode_2}
}

-- SILICON
data_technology[tech_silicon_smelting_1].prerequisites = {tech_powder_metallurgy_2, tech_ore_floatation, tech_nitrogen_processing_1, tech_magnesium_smelting_2}
data_technology[tech_silicon_smelting_1].effects =
{
    {type = unlock_recipe, recipe = silicon_oxide_IV},
    {type = unlock_recipe, recipe = silicon_ingot},
    {type = unlock_recipe, recipe = silicon_molten_angels},
    {type = unlock_recipe, recipe = silicon_mono_seed},
    {type = unlock_recipe, recipe = silicon_mono},
    {type = unlock_recipe, recipe = silicon_powder},
    {type = unlock_recipe, recipe = metasilicic_acid},
    {type = unlock_recipe, recipe = silicon_fluoride_IV_gas},
    {type = unlock_recipe, recipe = silicon_oxide_IV_from_silicon_fluoride_IV_gas},
    {type = unlock_recipe, recipe = hydrogen_fluoride_2}
}

data_technology[tech_silicon_smelting_2].prerequisites = {tech_ore_processing_2, tech_silicon_smelting_1, tech_chlorine_processing_1}
data_technology[tech_silicon_smelting_2].effects =
{
    {type = unlock_recipe, recipe = silicon_processed},
    {type = unlock_recipe, recipe = trichlorosilane},
    {type = unlock_recipe, recipe = silicon_ingot_2},
    {type = unlock_recipe, recipe = silicon_oxide_IV_from_silicon_chloride_IV_liquid},
    {type = unlock_recipe, recipe = silicon_chloride_IV_liquid},
    {type = unlock_recipe, recipe = orthosilicic_acid},
    {type = unlock_recipe, recipe = moist_silica_gel},
    {type = unlock_recipe, recipe = silica_gel}
}

data_technology[tech_silicon_smelting_3].prerequisites = {tech_ore_processing_3, tech_silicon_smelting_2, tech_bio_fermentation, tech_aluminium_smelting_2}
data_technology[tech_silicon_smelting_3].effects =
{
    {type = unlock_recipe, recipe = silicon_pellet},
    {type = unlock_recipe, recipe = diethyl_ether},
    {type = unlock_recipe, recipe = aluminium_chloride_solution_ether},
    {type = unlock_recipe, recipe = lithium_hydride},
    {type = unlock_recipe, recipe = lithium_aluminium_hydride_solution_ether},
    {type = unlock_recipe, recipe = silane_gas},
    {type = unlock_recipe, recipe = silicon_ingot_3}
}

-- NICKEL
data_technology[tech_nickel_smelting_1].prerequisites = {tech_metallurgy_2, tech_ore_floatation}

data_technology[tech_nickel_smelting_2].prerequisites = {tech_ore_processing_2, tech_nickel_smelting_1, tech_powder_metallurgy_3, tech_zinc_smelting_2}
data_technology[tech_nickel_smelting_2].effects =
{
    {type = unlock_recipe, recipe = nickel_processed},
    {type = unlock_recipe, recipe = nickel_sulfate_II},
    {type = unlock_recipe, recipe = nickel_hydroxide_II},
    {type = unlock_recipe, recipe = nickel_chloride_II_solution},
    {type = unlock_recipe, recipe = tetracarbonyl_nickel},
    {type = unlock_recipe, recipe = nickel_ingot_2},
    {type = unlock_recipe, recipe = nickel_powder}
}

data_technology[tech_nickel_smelting_3].prerequisites = {tech_ore_processing_3, tech_nickel_smelting_2, tech_boron_processing_1, tech_sulfur_processing_3}
data_technology[tech_nickel_smelting_3].effects =
{
    {type = unlock_recipe, recipe = nickel_pellet},
    {type = unlock_recipe, recipe = nickel_oxide_II},
    {type = unlock_recipe, recipe = nickel_sulfate_II_solution},
    {type = unlock_recipe, recipe = nickel_cathode},
    {type = unlock_recipe, recipe = nickel_ingot_3}
}

-- ALUMINIUM
data_technology[tech_aluminium_smelting_1].prerequisites = {tech_metallurgy_2, tech_ore_floatation, tech_bio_processing_green}
data_technology[tech_aluminium_smelting_1].effects =
{
    {type = unlock_recipe, recipe = calcium_aluminate},
    {type = unlock_recipe, recipe = aluminium_chloride_solution},
    {type = unlock_recipe, recipe = aluminium_hydroxide},
    {type = unlock_recipe, recipe = aluminium_oxide},
    {type = unlock_recipe, recipe = aluminium_ingot},
    {type = unlock_recipe, recipe = aluminium_molten_angels},
    {type = unlock_recipe, recipe = aluminium_plate_angels}
}

data_technology[tech_aluminium_smelting_2].prerequisites = {tech_ore_processing_2, tech_aluminium_smelting_1, tech_powder_metallurgy_3, tech_nitrogen_processing_2}
data_technology[tech_aluminium_smelting_2].effects =
{
    {type = unlock_recipe, recipe = aluminium_processed},
    {type = unlock_recipe, recipe = aluminium_carbide},
    {type = unlock_recipe, recipe = aluminium_sulfate},
    {type = unlock_recipe, recipe = aluminium_hydroxide_2},
    {type = unlock_recipe, recipe = aluminium_powder},
    {type = unlock_recipe, recipe = aluminium_chloride},
    {type = unlock_recipe, recipe = triethylaluminium_liquid},
    {type = unlock_recipe, recipe = aluminium_fluoride},
    {type = unlock_recipe, recipe = aluminium_sulfate_2},
    {type = unlock_recipe, recipe = aluminium_chloride_solution_3},
    {type = unlock_recipe, recipe = aluminium_hydroxide_3}
}

data_technology[tech_aluminium_smelting_3].effects =
{
    {type = unlock_recipe, recipe = aluminium_pellet},
    {type = unlock_recipe, recipe = sodium_aluminate},
    {type = unlock_recipe, recipe = aluminium_chloride_solution_2},
    {type = unlock_recipe, recipe = aluminium_oxide_2},
    {type = unlock_recipe, recipe = aluminium_chloride_2},
    {type = unlock_recipe, recipe = sodium_aluminate_2},
    {type = unlock_recipe, recipe = orthosilicic_acid_2},
    {type = unlock_recipe, recipe = orthosilicic_acid_3}
}

-- ZINC
data_technology[tech_zinc_smelting_1].prerequisites = {tech_metallurgy_2, tech_ore_floatation, tech_chlorine_processing_1, tech_magnesium_smelting_2}
data_technology[tech_zinc_smelting_1].effects =
{
    {type = unlock_recipe, recipe = zinc_chloride},
    {type = unlock_recipe, recipe = zinc_chloride_solution},
    {type = unlock_recipe, recipe = zinc_ingot},
    {type = unlock_recipe, recipe = zinc_molten_angels},
    {type = unlock_recipe, recipe = zinc_plate_angels},
    {type = unlock_recipe, recipe = magnesium_hydroxide_3},
    {type = unlock_recipe, recipe = zinc_oxide}
}

data_technology[tech_zinc_smelting_2].prerequisites = {tech_ore_processing_2, tech_zinc_smelting_1, tech_powder_metallurgy_3, tech_sodium_processing_1}
data_technology[tech_zinc_smelting_2].effects =
{
    {type = unlock_recipe, recipe = zinc_processed},
    {type = unlock_recipe, recipe = sodium_tetrahydroxozincate_II_solution},
    {type = unlock_recipe, recipe = zinc_hydroxide},
    {type = unlock_recipe, recipe = zinc_chloride_solution_2},
    {type = unlock_recipe, recipe = zinc_ingot_2},
    {type = unlock_recipe, recipe = zinc_powder}
}

data_technology[tech_zinc_smelting_3].prerequisites = {tech_ore_processing_3, tech_zinc_smelting_2, tech_sulfur_processing_3}
data_technology[tech_zinc_smelting_3].effects =
{
    {type = unlock_recipe, recipe = zinc_pellet},
    {type = unlock_recipe, recipe = zinc_oxide_2},
    {type = unlock_recipe, recipe = zinc_sulfate_solution},
    {type = unlock_recipe, recipe = zinc_cathode},
    {type = unlock_recipe, recipe = zinc_ingot_3}
}

-- SILVER
data_technology[tech_silver_smelting_1].prerequisites = {tech_metallurgy_2, tech_ore_floatation}

data_technology[tech_silver_smelting_2].prerequisites = {tech_ore_processing_2, tech_silver_smelting_1, tech_powder_metallurgy_3, tech_nitrogen_processing_2}

data_technology[tech_silver_smelting_3].prerequisites = {tech_ore_processing_3, tech_silver_smelting_2, tech_sodium_processing_2, tech_advanced_chemistry_2}
data_technology[tech_silver_smelting_3].effects =
{
    {type = unlock_recipe, recipe = silver_pellet},
    {type = unlock_recipe, recipe = sodium_dicyanoargentate_I},
    {type = unlock_recipe, recipe = sodium_dicyanoargentate_I_solution},
    {type = unlock_recipe, recipe = silver_cathode},
    {type = unlock_recipe, recipe = silver_ingot_3},
    {type = unlock_recipe, recipe = sodium_cyanide_2}
}

-- TITANIUM
data_technology[tech_titanium_smelting_1].effects =
{
    {type = unlock_recipe, recipe = titanium_oxide_IV},
    {type = unlock_recipe, recipe = titanium_chloride_IV},
    {type = unlock_recipe, recipe = titanium_sponge},
    {type = unlock_recipe, recipe = titanium_ingot},
    {type = unlock_recipe, recipe = titanium_molten_angels},
    {type = unlock_recipe, recipe = titanium_plate_angels}
}

table.insert(data_technology[tech_titanium_smelting_2].prerequisites, tech_magnesium_smelting_2)
data_technology[tech_titanium_smelting_2].effects =
{
    {type = unlock_recipe, recipe = titanium_processed},
    {type = unlock_recipe, recipe = titanium_oxide_IV_2},
    {type = unlock_recipe, recipe = titanium_chloride_IV_2},
    {type = unlock_recipe, recipe = titanium_powder}
}

data_technology[tech_titanium_smelting_3].prerequisites = {tech_ore_processing_4, tech_titanium_smelting_2, tech_bio_processing_green, tech_potassium_processing_2, tech_sulfur_processing_3}
data_technology[tech_titanium_smelting_3].effects =
{
    {type = unlock_recipe, recipe = titanium_pellet},
    {type = unlock_recipe, recipe = titanium_carbide},
    {type = unlock_recipe, recipe = titanium_iodide_IV_gas},
    {type = unlock_recipe, recipe = metatitanic_acid},
    {type = unlock_recipe, recipe = titanium_oxide_IV_3},
    {type = unlock_recipe, recipe = iodine_gas_2},
    {type = unlock_recipe, recipe = potassium_permanganate_2}
}

-- GOLD
table.insert(data_technology[tech_gold_smelting_2].prerequisites, tech_advanced_chemistry_2)

data_technology[tech_gold_smelting_3].prerequisites = {tech_ore_processing_4, tech_gold_smelting_2, tech_sodium_processing_2}
data_technology[tech_gold_smelting_3].effects =
{
    {type = unlock_recipe, recipe = gold_pellet},
    {type = unlock_recipe, recipe = sodium_dicyanoaurate_I},
    {type = unlock_recipe, recipe = sodium_dicyanoaurate_I_solution},
    {type = unlock_recipe, recipe = gold_cathode_2},
    {type = unlock_recipe, recipe = sodium_cyanide_2},
    {type = unlock_recipe, recipe = gold_chloride_dimer_III}
}

-- COBALT
data_technology[tech_cobalt_smelting_1].prerequisites = {tech_metallurgy_3, tech_ore_leaching}
data_technology[tech_cobalt_smelting_1].effects =
{
    {type = unlock_recipe, recipe = cobalt_ingot},
    {type = unlock_recipe, recipe = cobalt_oxide_II_III},
    {type = unlock_recipe, recipe = cobalt_molten_angels},
    {type = unlock_recipe, recipe = cobalt_plate_2_TIMSABA}
}

data_technology[tech_cobalt_smelting_3].prerequisites = {tech_ore_processing_4, tech_cobalt_smelting_2, tech_chlorine_processing_1}
data_technology[tech_cobalt_smelting_3].effects =
{
    {type = unlock_recipe, recipe = cobalt_pellet},
    {type = unlock_recipe, recipe = cobalt_chloride_II_solution},
    {type = unlock_recipe, recipe = cobalt_hydroxide_II},
    {type = unlock_recipe, recipe = cobalt_oxide_II_III_3}
}

-- CHROMIUM
data_technology[tech_chromium_smelting_1].prerequisites = {tech_metallurgy_4, tech_ore_electro_whinning_cell, tech_ore_refining, tech_advanced_chemistry_1}
data_technology[tech_chromium_smelting_1].effects =
{
    {type = unlock_recipe, recipe = chromium_sulfate_II_solution},
    {type = unlock_recipe, recipe = chromium_ingot}
}

data_technology[tech_chromium_smelting_2].prerequisites = {tech_ore_processing_4, tech_chromium_smelting_1, tech_potassium_processing_2, tech_lithium_processing, tech_silicon_smelting_3}
data_technology[tech_chromium_smelting_2].effects =
{
    {type = unlock_recipe, recipe = chromium_processed},
    {type = unlock_recipe, recipe = chromium_oxide_III},
    {type = unlock_recipe, recipe = potassium_chromate_solution},
    {type = unlock_recipe, recipe = potassium_dichromate_solution},
    {type = unlock_recipe, recipe = chromium_sulfate_III},
    {type = unlock_recipe, recipe = chromium_hydroxide_III},
    {type = unlock_recipe, recipe = chromium_ingot_2},
    {type = unlock_recipe, recipe = acetaldehyde},
    {type = unlock_recipe, recipe = lithium_tetraethoxy_aluminate_solution_ether},
    {type = unlock_recipe, recipe = ethanol_liquid_2},
    {type = unlock_recipe, recipe = lithium_chloride_solution_from_lithium_hydroxide},
    {type = unlock_recipe, recipe = fertilizer_2}
}

data_technology[tech_chromium_smelting_3].prerequisites = {tech_ore_processing_5, tech_chromium_smelting_2, tech_sulfur_processing_3, tech_advanced_chemistry_5}
data_technology[tech_chromium_smelting_3].effects =
{
    {type = unlock_recipe, recipe = chromium_pellet},
    {type = unlock_recipe, recipe = chromium_oxide_VI},
    {type = unlock_recipe, recipe = chromic_acid},
    {type = unlock_recipe, recipe = chromium_cathode},
    {type = unlock_recipe, recipe = chromium_ingot_3},
    {type = unlock_recipe, recipe = chromium_molten_angels}
}

-- TUNGSTEN
data_technology[tech_tungsten_smelting_1].prerequisites = {tech_powder_metallurgy_4, tech_ore_electro_whinning_cell, tech_ore_refining}
data_technology[tech_tungsten_smelting_1].effects =
{
    {type = unlock_recipe, recipe = tungsten_oxide_VI},
    {type = unlock_recipe, recipe = tungsten_fluoride_VI_gas},
    {type = unlock_recipe, recipe = tungsten_powder},
    {type = unlock_recipe, recipe = tungsten_plate_angels},
    {type = unlock_recipe, recipe = magnesium_silicide},
    {type = unlock_recipe, recipe = silane_gas_from_magnesium_silicide}
}

data_technology[tech_tungsten_smelting_2].prerequisites = {tech_metallurgy_5, tech_ore_processing_4, tech_powder_metallurgy_5}
data_technology[tech_tungsten_smelting_2].effects =
{
    {type = unlock_recipe, recipe = tungsten_processed},
    {type = unlock_recipe, recipe = ammonium_paratungstate},
    {type = unlock_recipe, recipe = tungsten_oxide_VI_2},
    {type = unlock_recipe, recipe = tungsten_gear_wheel_casting},
    {type = unlock_recipe, recipe = tungsten_bearing_ball_casting},
    {type = unlock_recipe, recipe = tungsten_bearing_casting}
}

table.insert(data_technology[tech_tungsten_smelting_3].prerequisites, tech_sulfur_processing_3)
table.insert(data_technology[tech_tungsten_smelting_3].prerequisites, tech_powder_metallurgy_6)
data_technology[tech_tungsten_smelting_3].effects =
{
    {type = unlock_recipe, recipe = tungsten_pellet},
    {type = unlock_recipe, recipe = peroxo_tungstic_acid},
    {type = unlock_recipe, recipe = tungstic_acid},
    {type = unlock_recipe, recipe = ammonium_tungstate_solution},
    {type = unlock_recipe, recipe = ammonium_paratungstate_2},
    {type = unlock_recipe, recipe = copper_tungsten_gear_wheel_casting},
    {type = unlock_recipe, recipe = copper_tungsten_bearing_ball_casting},
    {type = unlock_recipe, recipe = copper_tungsten_bearing_casting}
}

-- PLATINUM
data_technology[tech_platinum_smelting_1].prerequisites = {tech_metallurgy_4, tech_ore_electro_whinning_cell, tech_ore_refining}
data_technology[tech_platinum_smelting_1].effects =
{
    {type = unlock_recipe, recipe = platinum_chloride_II},
    {type = unlock_recipe, recipe = platinum_fluoride_IV},
    {type = unlock_recipe, recipe = platinum_ingot},
    {type = unlock_recipe, recipe = platinum_molten_angels},
    {type = unlock_recipe, recipe = platinum_plate_2_TIMSABA},
    {type = unlock_recipe, recipe = platinum_cable}
}

data_technology[tech_platinum_smelting_2].effects =
{
    {type = unlock_recipe, recipe = platinum_processed},
    {type = unlock_recipe, recipe = hexachloroplatinic_acid},
    {type = unlock_recipe, recipe = ammonium_hexachloroplatinate_IV},
    {type = unlock_recipe, recipe = platinum_ingot_2},
    {type = unlock_recipe, recipe = formic_acid},
    {type = unlock_recipe, recipe = copper_nitrate_II_solution},
    {type = unlock_recipe, recipe = copper_hydroxide_II_from_copper_nitrate_II_solution},
    {type = unlock_recipe, recipe = ammonium_chloride_reprocess}
}

data_technology[tech_platinum_smelting_3].effects =
{
    {type = unlock_recipe, recipe = platinum_pellet},
    {type = unlock_recipe, recipe = sodium_hexachloroplatinate_IV_solution},
    {type = unlock_recipe, recipe = platinum_hydroxide_IV},
    {type = unlock_recipe, recipe = sodium_hexahydroxoplatinate_IV_solution},
    {type = unlock_recipe, recipe = platinum_ingot_3}
}

-- MOLYBDENUM RHENIUM
table.insert(data_technology[tech_molybdenum_rhenium_processing].effects, {type = unlock_recipe, recipe = rocket_part_nauvis})

-- ANGELS METALLURGY CASTING
-- IRON and STEEL
data_technology[tech_iron_casting_2].prerequisites = {tech_iron_smelting_2, tech_manganese_smelting_1, tech_magnesium_smelting_1, tech_strand_casting_1}
data_technology[tech_iron_casting_2].effects =
{
    {type = unlock_recipe, recipe = iron_molten_2},
    {type = unlock_recipe, recipe = iron_roll},
    {type = unlock_recipe, recipe = iron_plate_2},
    {type = unlock_recipe, recipe = iron_gear_wheel_casting},
    {type = unlock_recipe, recipe = iron_bearing_ball_casting},
    {type = unlock_recipe, recipe = iron_bearing_casting}
}

data_technology[tech_iron_casting_3].prerequisites = {tech_iron_smelting_3, tech_iron_casting_2, tech_strand_casting_2, tech_nickel_smelting_1}
data_technology[tech_iron_casting_3].effects =
{
    {type = unlock_recipe, recipe = iron_molten_3},
    {type = unlock_recipe, recipe = iron_roll_2},
    {type = unlock_recipe, recipe = iron_rod_casting}
}

data_technology[tech_iron_casting_4].prerequisites = {tech_iron_casting_3, tech_strand_casting_3, tech_cobalt_smelting_1}
data_technology[tech_iron_casting_4].effects = {{type = unlock_recipe, recipe = iron_molten_4}}

data_technology[tech_steel_smelting_1].prerequisites = {tech_metallurgy_1, tech_coal_processing_1, tech_iron_smelting_1}

data_technology[tech_steel_smelting_2].prerequisites = {tech_strand_casting_1, tech_steel_smelting_1, tech_iron_smelting_2, tech_manganese_smelting_1, tech_magnesium_smelting_1}
data_technology[tech_steel_smelting_2].effects =
{
    {type = unlock_recipe, recipe = steel_ingot_2},
    {type = unlock_recipe, recipe = steel_molten_2},
    {type = unlock_recipe, recipe = steel_roll},
    {type = unlock_recipe, recipe = steel_plate_2},
    {type = unlock_recipe, recipe = steel_gear_wheel_casting},
    {type = unlock_recipe, recipe = steel_bearing_ball_casting},
    {type = unlock_recipe, recipe = steel_bearing_casting}
}

data_technology[tech_steel_smelting_3].prerequisites = {tech_strand_casting_2, tech_steel_smelting_2, tech_iron_smelting_3, tech_nickel_smelting_1}
data_technology[tech_steel_smelting_3].effects =
{
    {type = unlock_recipe, recipe = iron_chloride_III},
    {type = unlock_recipe, recipe = iron_hydroxide_III},
    {type = unlock_recipe, recipe = iron_oxide_III},
    {type = unlock_recipe, recipe = steel_ingot_3},
    {type = unlock_recipe, recipe = steel_molten_3},
    {type = unlock_recipe, recipe = steel_roll_2},
    {type = unlock_recipe, recipe = steel_rod_casting}
}

data_technology[tech_steel_smelting_4].prerequisites = {tech_steel_smelting_3, tech_strand_casting_3, tech_cobalt_smelting_1}
data_technology[tech_steel_smelting_4].effects = {{type = unlock_recipe, recipe = steel_molten_4}}

-- COPPER

-- LEAD

-- TIN

-- SILICON

-- MANGANESE

-- NICKEL

-- ALUMINIUM
local tech_aluminium_casting_2 = "angels-aluminium-casting-2"
data_technology[tech_aluminium_casting_2].prerequisites = {tech_strand_casting_2, tech_aluminium_smelting_2, tech_manganese_smelting_2, tech_magnesium_smelting_2, tech_nickel_smelting_1}
data_technology[tech_aluminium_casting_2].effects =
{
    {type = unlock_recipe, recipe = aluminium_molten_2},
    {type = unlock_recipe, recipe = aluminium_roll},
    {type = unlock_recipe, recipe = aluminium_plate_2}
}

local tech_aluminium_casting_3 = "angels-aluminium-casting-3"
data_technology[tech_aluminium_casting_3].prerequisites = {tech_strand_casting_3, tech_aluminium_casting_2, tech_aluminium_smelting_3, tech_cobalt_smelting_1}
data_technology[tech_aluminium_casting_3].effects =
{
    {type = unlock_recipe, recipe = aluminium_molten_3},
    {type = unlock_recipe, recipe = aluminium_roll_2}
}

-- ZINC

-- SILVER

-- TITANIUM

local tech_titanium_casting_2 = "angels-titanium-casting-2"
data_technology[tech_titanium_casting_2].prerequisites = {tech_strand_casting_3, tech_titanium_smelting_2, tech_manganese_smelting_3, tech_magnesium_smelting_3, tech_nickel_smelting_2, tech_cobalt_smelting_1}
data_technology[tech_titanium_casting_2].effects =
{
    {type = unlock_recipe, recipe = titanium_molten_2},
    {type = unlock_recipe, recipe = titanium_roll},
    {type = unlock_recipe, recipe = titanium_plate_2},
    {type = unlock_recipe, recipe = titanium_gear_wheel_casting},
    {type = unlock_recipe, recipe = titanium_bearing_ball_casting},
    {type = unlock_recipe, recipe = titanium_bearing_casting}
}

local tech_titanium_casting_3 = "angels-titanium-casting-3"
data_technology[tech_titanium_casting_3].prerequisites = {tech_strand_casting_4, tech_titanium_casting_2, tech_titanium_smelting_3, tech_chromium_smelting_1}
data_technology[tech_titanium_casting_3].effects =
{
    {type = unlock_recipe, recipe = titanium_molten_3},
    {type = unlock_recipe, recipe = titanium_roll_2},
    {type = unlock_recipe, recipe = titanium_rod_casting}
}

-- GOLD

-- TUNGSTEN

-- PLATINUM

-- GLASS
data_technology["angels-glass-smelting-2"].effects =
{
    {type = unlock_recipe, recipe = glass_mixture_2},
    {type = unlock_recipe, recipe = glass_coil_fiber},
    {type = unlock_recipe, recipe = glass_fiber_board}
}

data_technology["angels-glass-smelting-3"].effects =
{
    {type = unlock_recipe, recipe = glass_mixture_3},
    {type = unlock_recipe, recipe = glass_mixture_4},
    {type = unlock_recipe, recipe = glass_coil_fiber_2}
}

-- STONE
data_technology[concrete].effects =
{
    {type = unlock_recipe, recipe = concrete},
    {type = unlock_recipe, recipe = hazard_concrete},
    {type = unlock_recipe, recipe = hazard_concrete_processing},
    {type = unlock_recipe, recipe = iron_rod},
    {type = unlock_recipe, recipe = reinforced_concrete},
    {type = unlock_recipe, recipe = reinforced_hazard_concrete},
    {type = unlock_recipe, recipe = reinforced_hazard_concrete_processing}
}

data_technology[tech_stone_smelting_2].effects =
{
    {type = unlock_recipe, recipe = cement},
    {type = unlock_recipe, recipe = concrete_liquid},
    {type = unlock_recipe, recipe = concrete_brick},
    {type = unlock_recipe, recipe = concrete_2},
    {type = unlock_recipe, recipe = reinforced_concrete_2}
}

data_technology[tech_stone_smelting_3].prerequisites = {tech_powder_metallurgy_3, tech_steel_smelting_3, tech_titanium_smelting_1, production_science_pack}
data_technology[tech_stone_smelting_3].effects =
{
    {type = unlock_recipe, recipe = cement_2},
    {type = unlock_recipe, recipe = "angels-liquid-concrete-2"},
    {type = unlock_recipe, recipe = reinforced_concrete_brick}
}

-- SOLDER
data_technology[tech_solder_smelting_1].effects =
{
    {type = unlock_recipe, recipe = solder_molten_angels},
    {type = unlock_recipe, recipe = solder_angels}
}

data_technology[tech_solder_smelting_2].prerequisites = {tech_strand_casting_1, tech_zinc_smelting_1, tech_solder_smelting_1}
data_technology[tech_solder_smelting_2].effects =
{
    {type = unlock_recipe, recipe = solder_molten_2},
    {type = unlock_recipe, recipe = solder_coil},
    {type = unlock_recipe, recipe = solder_2}
}

data_technology[tech_solder_smelting_3].prerequisites = {tech_strand_casting_2, tech_silver_smelting_2, tech_solder_smelting_2}
data_technology[tech_solder_smelting_3].effects =
{
    {type = unlock_recipe, recipe = solder_molten_3},
    {type = unlock_recipe, recipe = solder_coil_2}
}

-- ALLOYS
-- BRONZE
data_technology[tech_bronze_smelting_2].prerequisites = {tech_bronze_smelting_1, tech_lead_smelting_2}

data_technology[tech_bronze_smelting_3].prerequisites = {tech_bronze_smelting_2, tech_metallurgy_3, tech_zinc_smelting_3}

-- BRASS
data_technology[tech_brass_smelting_2].prerequisites = {tech_brass_smelting_1, tech_tin_smelting_3, tech_metallurgy_3}
table.insert(data_technology[tech_brass_smelting_2].effects, {type = unlock_recipe, recipe = brass_gear_wheel_casting})
table.insert(data_technology[tech_brass_smelting_2].effects, {type = unlock_recipe, recipe = brass_bearing_ball_casting})
table.insert(data_technology[tech_brass_smelting_2].effects, {type = unlock_recipe, recipe = brass_bearing_casting})

data_technology[tech_brass_smelting_3].prerequisites = {tech_brass_smelting_2, tech_metallurgy_4, tech_lead_smelting_3}

-- GUNMETAL
data_technology[tech_gunmetal_smelting_1].prerequisites = {tech_copper_smelting_2, tech_tin_smelting_2, tech_zinc_smelting_1}

-- INVAR
data_technology[tech_invar_smelting_1].prerequisites = {tech_iron_smelting_2, tech_nickel_smelting_1}

-- COBALT-STEEL
data_technology[tech_cobalt_steel_smelting_1].prerequisites = {tech_steel_smelting_2, tech_cobalt_smelting_1}

-- NITINOL
data_technology[tech_nitinol_smelting_1].prerequisites = {tech_titanium_smelting_1, tech_nickel_smelting_2, tech_metallurgy_4}

data_technology[tech_ore_processing_2].prerequisites = {tech_ore_processing_1, tech_metallurgy_3}
data_technology[tech_ore_processing_2].effects =
{
    {type = unlock_recipe, recipe = ore_processing_machine_2},
    {type = unlock_recipe, recipe = pellet_press_1}
}

table.insert(data_technology[tech_ore_processing_5].prerequisites, tech_molybdenum_processing)
table.insert(data_technology[tech_ore_processing_5].prerequisites, tech_stone_smelting_5)

data_technology[tech_powder_metallurgy_2].localised_name = {"technology-name." .. tech_powder_metallurgy_2}
data_technology[tech_powder_metallurgy_2].prerequisites = {tech_metallurgy_2}
data_technology[tech_powder_metallurgy_2].effects =
{
    {type = unlock_recipe, recipe = powder_mixer_1},
    {type = unlock_recipe, recipe = powderizer_1}
}

data_technology[tech_powder_metallurgy_3].localised_name = {"technology-name." .. tech_powder_metallurgy_3}
data_technology[tech_powder_metallurgy_3].effects =
{
    {type = unlock_recipe, recipe = powder_mixer_2},
    {type = unlock_recipe, recipe = powderizer_2}
}

data_technology[tech_powder_metallurgy_4].localised_name = {"technology-name." .. tech_powder_metallurgy_4}

data_technology[tech_powder_metallurgy_5].localised_name = {"technology-name." .. tech_powder_metallurgy_5}

table.insert(data_technology[tech_powder_metallurgy_6].prerequisites, tech_molybdenum_rhenium_processing)

data_technology[tech_metallurgy_5].prerequisites = {advanced_processing_unit, tech_copper_tungsten_processing, tech_iron_smelting_3, tech_copper_smelting_3, tech_stone_smelting_4}
data_technology[tech_metallurgy_5].effects =
{
    {type = unlock_recipe, recipe = chemical_furnace_4},
    {type = unlock_recipe, recipe = copper_chloride_II_solution_angels},
    {type = unlock_recipe, recipe = copper_chloride_I},
    {type = unlock_recipe, recipe = ammonium_chloride},
    {type = unlock_recipe, recipe = ammonium_chloride_solution_2},
    {type = unlock_recipe, recipe = ammonium_dichlorocuprate_I_solution}
}

-- ANGELS WATER TREATMENT
data_technology[tech_water_washing_2].effects =
{
    {type = unlock_recipe, recipe = washing_plant_2},
    {type = unlock_recipe, recipe = water_viscous_mud},
    {type = unlock_recipe, recipe = mud_angels},
    {type = unlock_recipe, recipe = solid_geodes},
    {type = unlock_recipe, recipe = landfill_from_mud}
}

table.insert(data_technology[tech_water_treatment_3].prerequisites, tech_water_washing_2)
data_technology[tech_water_treatment_3].effects =
{
    {type = unlock_recipe, recipe = heavy_offshore_pump},
    {type = unlock_recipe, recipe = hydro_plant_3},
    {type = unlock_recipe, recipe = washing_plant_3},
    {type = unlock_recipe, recipe = salination_plant_1},
    {type = unlock_recipe, recipe = water_saline_from_water},
    {type = unlock_recipe, recipe = salt_angels}
}

data_technology[tech_water_treatment_4].prerequisites = {tech_stone_smelting_3, tech_titanium_processing, tech_water_treatment_3, processing_unit}
data_technology[tech_water_treatment_4].effects =
{
    {type = unlock_recipe, recipe = hydro_plant_4},
    {type = unlock_recipe, recipe = washing_plant_4},
    {type = unlock_recipe, recipe = salination_plant_2},
    {type = unlock_recipe, recipe = solid_salt_from_saline},
    {type = unlock_recipe, recipe = magnesium_chloride_from_water_thermal}
}

table.insert(data_technology[tech_water_treatment_6].prerequisites, tech_molybdenum_rhenium_processing)

data_technology[electric_boiler_3].prerequisites = {electric_boiler_2, tech_tungsten_processing, production_science_pack}
data_technology[electric_boiler_3].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1}
}

data_technology[tech_coolant_1].prerequisites = {"angels-cooling", tech_slag_processing_2, "angels-oil-processing", battery_lithium_ion}
data_technology[tech_coolant_1].effects =
{
    {type = unlock_recipe, recipe = cooling_tower_2},
    {type = unlock_recipe, recipe = coolant},
    {type = unlock_recipe, recipe = coolant_hot_filtration_1},
    {type = unlock_recipe, recipe = coolant_cool_100},
    {type = unlock_recipe, recipe = coolant_cool_200},
    {type = unlock_recipe, recipe = coolant_cool_300}
}

table.insert(data_technology[tech_coolant_2].prerequisites, tech_tungsten_processing)
data_technology[tech_coolant_2].effects =
{
    {type = unlock_recipe, recipe = cooling_tower_3},
    {type = unlock_recipe, recipe = coolant_hot_filtration_2}
}

-- ANGELS PETROCHEM REFINING
data_technology[tech_coal_processing_1].icons = TIMSABA.functions.create_gas_tech_icon("CCC")

data_technology[tech_coal_processing_2].icons = TIMSABA.functions.create_gas_tech_icon("CCC")
data_technology[tech_coal_processing_2].effects = {{type = unlock_recipe, recipe = carbon_monoxide_angels}}

data_technology[tech_coal_processing_3].icons = TIMSABA.functions.create_gas_tech_icon("CCC")
data_technology[tech_coal_processing_3].prerequisites = {tech_coal_processing_2, chemical_science_pack}
data_technology[tech_coal_processing_3].effects = {{type = unlock_recipe, recipe = advanced_decomposition_of_coal_crushed}}
table.insert(data_technology[tech_coal_processing_3].unit.ingredients, {chemical_science_pack, 1})

table.insert(data_technology[tech_coal_cracking].prerequisites, tech_iron_smelting_3)
data_technology[tech_coal_cracking].icons = TIMSABA.functions.create_gas_tech_icon("CCC")
table.insert(data_technology[tech_coal_cracking].effects, {type = unlock_recipe, recipe = iron_chloride_II})
table.insert(data_technology[tech_coal_cracking].effects, {type = unlock_recipe, recipe = iron_chloride_III_2})

data_technology[tech_nitrogen_processing_2].effects =
{
    {type = unlock_recipe, recipe = air_filter_2},
    {type = unlock_recipe, recipe = ammonia_angels},
    {type = unlock_recipe, recipe = nitrogen_oxide_II_angels},
    {type = unlock_recipe, recipe = nitrogen_oxide_IV_angels},
    {type = unlock_recipe, recipe = sodium_nitrate_solution},
    {type = unlock_recipe, recipe = sodium_nitrate_solution_electrolysis},
    {type = unlock_recipe, recipe = urea_solution_angels},
    {type = unlock_recipe, recipe = nitric_acid_angels},
    {type = unlock_recipe, recipe = nitrous_acid_decomposition},
    {type = unlock_recipe, recipe = sodium_nitrate_acid_processing},
    {type = unlock_recipe, recipe = sodium_sulfate_solution_3},
    {type = unlock_recipe, recipe = sodium_sulfate_solution_electrolysis},
    {type = unlock_recipe, recipe = gaseous_nitric_acid_cooling}
}

table.insert(data_technology[tech_nitrogen_processing_3].prerequisites, tech_chlorine_processing_3)
table.insert(data_technology[tech_nitrogen_processing_3].prerequisites, tech_sulfur_processing_3)
data_technology[tech_nitrogen_processing_3].effects =
{
    {type = unlock_recipe, recipe = air_filter_3},
    {type = unlock_recipe, recipe = melamine_solution_angels},
    {type = unlock_recipe, recipe = monochloramine_angels},
    {type = unlock_recipe, recipe = polyvinyl_acetate},
    {type = unlock_recipe, recipe = hydrazine_angels},
    {type = unlock_recipe, recipe = solid_fuel_hydrazine},
    {type = unlock_recipe, recipe = nitrogen_oxide_III_liquid},
    {type = unlock_recipe, recipe = nitric_acid_2}
}

data_technology[tech_nitrogen_processing_4].prerequisites = {tech_nitrogen_processing_3, tech_copper_tungsten_processing, tech_advanced_chemistry_5, tech_metallurgy_5}
data_technology[tech_nitrogen_processing_4].effects =
{
    {type = unlock_recipe, recipe = dinitrogen_tetroxide_angels},
    {type = unlock_recipe, recipe = methylamine_angels},
    {type = unlock_recipe, recipe = dimethylamine_angels},
    {type = unlock_recipe, recipe = dimethylhydrazine_angels},
    {type = unlock_recipe, recipe = ammonium_chloride_solution_angels},
    {type = unlock_recipe, recipe = dicyandiamide_solution},
    {type = unlock_recipe, recipe = melamine_solution_2},
    {type = unlock_recipe, recipe = hydrogen_cyanide_gas},
    {type = unlock_recipe, recipe = sodium_cyanide_solution_2},
    {type = unlock_recipe, recipe = acrylonitrile}
}

table.insert(data_technology[tech_sodium_processing_1].prerequisites, tech_water_treatment_3)
table.insert(data_technology[tech_sodium_processing_1].prerequisites, tech_silicon_smelting_2)
data_technology[tech_sodium_processing_1].icons = TIMSABA.functions.create_gas_tech_icon("NaNaNa")
data_technology[tech_sodium_processing_1].effects =
{
    {type = unlock_recipe, recipe = sodium_hydroxide_2},
    --{type = unlock_recipe, recipe = sodium_chloride},
    {type = unlock_recipe, recipe = sodium_chloride_solution},
    {type = unlock_recipe, recipe = sodium_chloride_solution_electrolysis},
    {type = unlock_recipe, recipe = sodium_sulfate_angels},
    --{type = unlock_recipe, recipe = sodium_sulfate},
    {type = unlock_recipe, recipe = sodium_sulfate_solution},
    {type = unlock_recipe, recipe = sodium_hypochlorite_angels},
    {type = unlock_recipe, recipe = sodium_hypochlorite_decomposition}
}

data_technology[tech_sodium_processing_2].icons = TIMSABA.functions.create_gas_tech_icon("NaNaNa")
data_technology[tech_sodium_processing_2].effects =
{
    {type = unlock_recipe, recipe = sodium_angels},
    {type = unlock_recipe, recipe = sodium_carbonate_solution_electrolysis},
    {type = unlock_recipe, recipe = sodium_carbonate_angels},
    --{type = unlock_recipe, recipe = sodium_carbonate},
    {type = unlock_recipe, recipe = sodium_carbonate_solution},
    {type = unlock_recipe, recipe = sodium_cyanide_angels},
    {type = unlock_recipe, recipe = sodium_cyanide_solution}
}

data_technology[tech_sulfur_processing_1].effects =
{
    {type = unlock_recipe, recipe = sulfur_dioxide_angels},
    {type = unlock_recipe, recipe = sulfur_trioxide_gas},
    {type = unlock_recipe, recipe = sulfuric_acid_angels}
}

table.insert(data_technology[tech_sulfur_processing_3].prerequisites, tech_rubber_1)
data_technology[tech_sulfur_processing_3].effects =
{
    {type = unlock_recipe, recipe = filter_lime},
    {type = unlock_recipe, recipe = methane_angels},
    {type = unlock_recipe, recipe = hydrogen_sulfide_angels},
    {type = unlock_recipe, recipe = filter_lime_used_cleaning},
    {type = unlock_recipe, recipe = peroxydisulfuric_acid},
    {type = unlock_recipe, recipe = hydrogen_peroxide},
    {type = unlock_recipe, recipe = sodium_hydroxide_3}
}

data_technology[tech_chlorine_processing_1].effects =
{
    {type = unlock_recipe, recipe = water_saline_electrolysis},
    {type = unlock_recipe, recipe = hydrogen_chloride_angels},
    {type = unlock_recipe, recipe = hydrochloric_acid_angels}
}

data_technology[tech_chlorine_processing_2].effects =
{
    {type = unlock_recipe, recipe = water_saline_electrolysis_2},
    {type = unlock_recipe, recipe = sodium_hydroxide_angels},
    {type = unlock_recipe, recipe = sodium_hydroxide_solution_angels},
    {type = unlock_recipe, recipe = chloromethane_angels},
    {type = unlock_recipe, recipe = allyl_chloride_angels},
    {type = unlock_recipe, recipe = epichlorohydrin_angels},
    {type = unlock_recipe, recipe = ethane_angels},
    {type = unlock_recipe, recipe = chloroethane_gas},
    {type = unlock_recipe, recipe = butane_angels}
}

table.insert(data_technology[tech_chlorine_processing_3].prerequisites, tech_sodium_processing_1)
table.insert(data_technology[tech_chlorine_processing_3].prerequisites, tech_advanced_chemistry_3)
table.insert(data_technology[tech_chlorine_processing_3].prerequisites, tech_explosives_2)
data_technology[tech_chlorine_processing_3].effects =
{
    {type = unlock_recipe, recipe = hydrochloric_acid_from_sodium_chloride},
    {type = unlock_recipe, recipe = sodium_hypochlorite_solution},
    {type = unlock_recipe, recipe = sodium_chlorate_solution},
    {type = unlock_recipe, recipe = sodium_perchlorate_solution}
}

data_technology[tech_chlorine_processing_4].prerequisites = {tech_chlorine_processing_3, tech_advanced_chemistry_4}
data_technology[tech_chlorine_processing_4].effects =
{
    {type = unlock_recipe, recipe = sodium_chlorate_angels},
    {type = unlock_recipe, recipe = sodium_perchlorate_angels},
    {type = unlock_recipe, recipe = perchloric_acid_angels}
}
table.insert(data_technology[tech_chlorine_processing_4].unit.ingredients, {production_science_pack, 1})

data_technology[rocket_booster_2].prerequisites = {"angels-rocket-booster-1", tech_chlorine_processing_4}
table.insert(data_technology[rocket_booster_2].unit.ingredients, {production_science_pack, 1})

data_technology[tech_basic_chemistry_3].effects =
{
    {type = unlock_recipe, recipe = electrode},
    {type = unlock_recipe, recipe = electrode_used},
    {type = unlock_recipe, recipe = dirt_water_separation_2},
    {type = unlock_recipe, recipe = water_separation_2}
}

data_technology[tech_steam_cracking_1].effects =
{
    {type = unlock_recipe, recipe = steam_cracker_1},
    {type = unlock_recipe, recipe = steam_cracking_methane},
    {type = unlock_recipe, recipe = ethylene_angels},
    {type = unlock_recipe, recipe = butene_gas},
    {type = unlock_recipe, recipe = propene_angels},
    {type = unlock_recipe, recipe = catalyst_steam_cracking_naphtha},
    {type = unlock_recipe, recipe = steam_cracking_butane},
    {type = unlock_recipe, recipe = butadiene_angels},
    {type = unlock_recipe, recipe = residual_angels}
}

table.insert(data_technology[tech_advanced_chemistry_1].prerequisites, tech_silicon_smelting_1)
table.insert(data_technology[tech_advanced_chemistry_1].prerequisites, tech_nickel_smelting_1)
table.insert(data_technology[tech_advanced_chemistry_1].prerequisites, tech_aluminium_smelting_1)
table.insert(data_technology[tech_advanced_chemistry_1].prerequisites, tech_zinc_smelting_1)
table.insert(data_technology[tech_advanced_chemistry_1].prerequisites, tech_silver_smelting_1)
data_technology[tech_advanced_chemistry_1].effects =
{
    {type = unlock_recipe, recipe = electrolyser_2},
    {type = unlock_recipe, recipe = liquifier_2},
    {type = unlock_recipe, recipe = chemical_plant_2},
    {type = unlock_recipe, recipe = advanced_chemical_plant_1},
    {type = unlock_recipe, recipe = methanol_angels},
    {type = unlock_recipe, recipe = formaldehyde_angels},
    {type = unlock_recipe, recipe = zeolite},
    {type = unlock_recipe, recipe = active_acidic_zeolite},
    {type = unlock_recipe, recipe = catalyst_carrier},
    {type = unlock_recipe, recipe = catalyst_iron},
    {type = unlock_recipe, recipe = catalyst_nickel},
    {type = unlock_recipe, recipe = catalyst_silver},
    {type = unlock_recipe, recipe = catalyst_zeolite},
    {type = unlock_recipe, recipe = catalyst_Cu_Zn_Al},
    {type = unlock_recipe, recipe = catalyst_Sn_zeolite},
    {type = unlock_recipe, recipe = catalyst_Ni_zeolite}
}

data_technology[tech_advanced_chemistry_2].effects =
{
    {type = unlock_recipe, recipe = electrolyser_3},
    {type = unlock_recipe, recipe = liquifier_3},
    {type = unlock_recipe, recipe = chemical_plant_3},
    {type = unlock_recipe, recipe = advanced_chemical_plant_2},
    {type = unlock_recipe, recipe = gas_refinery_2},
    {type = unlock_recipe, recipe = oil_refinery_2},
    {type = unlock_recipe, recipe = separator_2},
    {type = unlock_recipe, recipe = styrene_angels},
    {type = unlock_recipe, recipe = ethylbenzene_angels},
    {type = unlock_recipe, recipe = butene_gas_from_butane_gas},
    {type = unlock_recipe, recipe = catalyst_Zn_zeolite}
}

table.insert(data_technology[tech_advanced_chemistry_3].prerequisites, tech_aluminium_smelting_2)
table.insert(data_technology[tech_advanced_chemistry_3].prerequisites, tech_cobalt_smelting_1)
table.insert(data_technology[tech_advanced_chemistry_3].prerequisites, tech_titanium_smelting_1)
table.insert(data_technology[tech_advanced_chemistry_3].prerequisites, tech_potassium_processing_1)
data_technology[tech_advanced_chemistry_3].effects =
{
    {type = unlock_recipe, recipe = condensates_refining},
    {type = unlock_recipe, recipe = mineral_oil_catalyst},
    {type = unlock_recipe, recipe = lubricant_from_naphtha},
    {type = unlock_recipe, recipe = methane_from_ethane},
    {type = unlock_recipe, recipe = methane_and_propene_from_butane},
    {type = unlock_recipe, recipe = ethane_and_ethylene_from_butane},
    {type = unlock_recipe, recipe = polyethylene},
    {type = unlock_recipe, recipe = catalyst_Fe_K_Cu},
    {type = unlock_recipe, recipe = catalyst_K_Al},
    {type = unlock_recipe, recipe = titanium_catalyst_carrier},
    {type = unlock_recipe, recipe = titanium_catalyst_cobalt}
}

data_technology[tech_advanced_chemistry_4].prerequisites = {tech_titanium_processing, tech_stone_smelting_3, processing_unit, tech_advanced_chemistry_3, tech_nitrogen_processing_3, tech_sulfur_processing_3, tech_platinum_smelting_1, tech_stainless_steel_smelting}

table.insert(data_technology[tech_advanced_chemistry_5].prerequisites, tech_potassium_processing_2)
table.insert(data_technology[tech_advanced_chemistry_5].prerequisites, tech_gold_smelting_3)
table.insert(data_technology[tech_advanced_chemistry_5].prerequisites, tech_molybdenum_smelting_1)
table.insert(data_technology[tech_advanced_chemistry_5].prerequisites, tech_rhenium_smelting_1)
table.insert(data_technology[tech_advanced_chemistry_5].prerequisites, tech_stone_smelting_4)
data_technology[tech_advanced_chemistry_5].effects =
{
    {type = unlock_recipe, recipe = advanced_chemical_plant_4},
    {type = unlock_recipe, recipe = gas_refinery_4},
    {type = unlock_recipe, recipe = advanced_gas_refinery_3},
    {type = unlock_recipe, recipe = oil_refinery_4},
    {type = unlock_recipe, recipe = separator_4},
    {type = unlock_recipe, recipe = steam_cracker_4},
    {type = unlock_recipe, recipe = benzene_angels},
    {type = unlock_recipe, recipe = nitrogen_oxide_I_gas},
    {type = unlock_recipe, recipe = phenol},
    {type = unlock_recipe, recipe = bisphenol_a},
    {type = unlock_recipe, recipe = acetone_angels},
    {type = unlock_recipe, recipe = calcium_sulfate_angels},
    {type = unlock_recipe, recipe = calcium_oxide_from_calcium_hydroxide},
    {type = unlock_recipe, recipe = calcium_cyanamide},
    {type = unlock_recipe, recipe = calcium_hydroxide_from_calcium_cyanamide},
    {type = unlock_recipe, recipe = calcium_carbonate_from_calcium_cyanamide},
    {type = unlock_recipe, recipe = calcium_carbonate_from_calcium_hydroxide_solution},
    {type = unlock_recipe, recipe = calcium_acetate},
    {type = unlock_recipe, recipe = methane_from_acetylene_gas},
    {type = unlock_recipe, recipe = ethane_from_acetylene_gas},
    {type = unlock_recipe, recipe = chloroethane_from_acetylene_gas},
    {type = unlock_recipe, recipe = s_steel_catalyst_Fe_zeolite},
    {type = unlock_recipe, recipe = s_steel_catalyst_Cu_Al},
    {type = unlock_recipe, recipe = s_steel_catalyst_Au_C},
    {type = unlock_recipe, recipe = s_steel_catalyst_Mo_Re_zeolite}
}

table.insert(data_technology[tech_advanced_chemistry_6].prerequisites, tech_molybdenum_rhenium_processing)

table.insert(data_technology[tech_advanced_chemistry_7].prerequisites, tech_advanced_ore_refining_7)

data_technology[tech_explosives_2].prerequisites = {explosives, tech_bio_processing_green, military_science_pack}
data_technology[tech_explosives_2].effects =
{
    {type = unlock_recipe, recipe = chlorine_oxide_I_gas},
    {type = unlock_recipe, recipe = hypochlorous_acid},
    {type = unlock_recipe, recipe = glycerol_dichlorohydrin},
    {type = unlock_recipe, recipe = glycerol_angels},
    {type = unlock_recipe, recipe = explosives_nitroglycerin},
    {type = unlock_recipe, recipe = sodium_chloride_solution_from_sodium_bicarbonate_solution},
    {type = unlock_recipe, recipe = sodium_sulfate_from_sodium_bicarbonate_solution},
    {type = unlock_recipe, recipe = carbonic_acid_reversed}
}

data_technology[tech_explosives_3].prerequisites = {tech_explosives_2, tech_advanced_chemistry_2}

data_technology[tech_lithium_processing].prerequisites = {tech_chlorine_processing_3}
data_technology[tech_lithium_processing].icons = TIMSABA.functions.create_gas_tech_icon("LiLiLi")
data_technology[tech_lithium_processing].effects =
{
    {type = unlock_recipe, recipe = lithium_chloride_angels},
    {type = unlock_recipe, recipe = lithium_chloride_solution},
    {type = unlock_recipe, recipe = lithium_perchlorate_solution},
    {type = unlock_recipe, recipe = lithium_perchlorate_bob},
    {type = unlock_recipe, recipe = lithium_bob}
}

data_technology[plutonium_fuel_angels].prerequisites = {tech_deuterium_power, rocket_fuel}

data_technology[lubricant].icon = nil
data_technology[lubricant].icons = TIMSABA.functions.create_fluid_tech_icon({{067, 167, 038}, {028, 117, 010}, {018, 097, 005}})

data_technology[tech_plastic_1].icons = TIMSABA.functions.create_fluid_tech_icon({{255, 255, 255}, {230, 230, 230}, {200, 200, 200}})
data_technology[tech_plastic_2].icons = TIMSABA.functions.create_fluid_tech_icon({{255, 255, 255}, {230, 230, 230}, {200, 200, 200}})
data_technology[tech_plastic_3].icons = TIMSABA.functions.create_fluid_tech_icon({{255, 255, 255}, {230, 230, 230}, {200, 200, 200}})
data_technology[tech_plastic_3].prerequisites = {tech_plastic_2, tech_advanced_chemistry_4}
data_technology[tech_plastic_3].unit.ingredients =
{
    {automation_science_pack, 1},
    {logistic_science_pack, 1},
    {chemical_science_pack, 1},
    {production_science_pack, 1}
}

data_technology[tech_resin_1].icons = TIMSABA.functions.create_fluid_tech_icon({{255, 225, 155}, {230, 205, 140}, {200, 180, 120}})
data_technology[tech_resin_2].icons = TIMSABA.functions.create_fluid_tech_icon({{255, 225, 155}, {230, 205, 140}, {200, 180, 120}})
data_technology[tech_resin_3].icons = TIMSABA.functions.create_fluid_tech_icon({{255, 225, 155}, {230, 205, 140}, {200, 180, 120}})

table.insert(data_technology[tech_rubbers].effects, {type = unlock_recipe, recipe = tin_insulated_cable})

-- BARRALING
data_technology[tech_fluid_handling_1].effects =
{
    {type = unlock_recipe, recipe = storage_tank_1},
    {type = unlock_recipe, recipe = storage_tank_1_alt},
    {type = unlock_recipe, recipe = pump_1}
}

data_technology[tech_fluid_handling_2].prerequisites = {chemical_science_pack, tech_brass_processing, tech_fluid_handling_1}

data_technology[tech_fluid_handling_3].prerequisites = {production_science_pack, tech_titanium_processing, tech_fluid_handling_2}

data_technology[tech_fluid_handling_4].prerequisites = {utility_science_pack, tech_nitinol_processing, tech_fluid_handling_3}
if mods[bobtech] then
    table.insert(data_technology[tech_fluid_handling_4].prerequisites, transport_science_pack)
end

-- ANGELS BIOPROCESSING NAUVIS
data_technology[tech_bio_processing_brown].effects =
{
    {type = unlock_recipe, recipe = algae_farm_1},
    {type = unlock_recipe, recipe = algae_green_simple},
    {type = unlock_recipe, recipe = cellulose_fiber_angels}
}

data_technology[tech_bio_processing_green].prerequisites = {tech_bio_processing_brown, tech_basic_chemistry_2, tech_electronics, tech_bronze_processing, tech_stone_smelting_1}
data_technology[tech_bio_processing_green].effects =
{
    {type = unlock_recipe, recipe = algae_farm_2},
    {type = unlock_recipe, recipe = algae_green},
    {type = unlock_recipe, recipe = methanol_from_wood},
    {type = unlock_recipe, recipe = water_mineralized_angels},
    {type = unlock_recipe, recipe = algae_brown},
    {type = unlock_recipe, recipe = calcium_carbonate_angels},
    {type = unlock_recipe, recipe = calcium_oxide},
    {type = unlock_recipe, recipe = sodium_carbonate_algae_brown},
    {type = unlock_recipe, recipe = sodium_carbonate_solution},
    {type = unlock_recipe, recipe = iodine_gas},
    {type = unlock_recipe, recipe = hydrogen_iodide_gas}
}
table.insert(data_technology[tech_bio_processing_green].unit.ingredients, {logistic_science_pack, 1})

table.insert(data_technology[tech_bio_processing_red].prerequisites, tech_brass_processing)
table.insert(data_technology[tech_bio_processing_red].prerequisites, tech_stone_smelting_2)
data_technology[tech_bio_processing_red].effects =
{
    {type = unlock_recipe, recipe = algae_farm_3},
    {type = unlock_recipe, recipe = algae_red},
    {type = unlock_recipe, recipe = cellulose_fiber_red},
    {type = unlock_recipe, recipe = lithium_chloride_cellulose_fiber_red},
    {type = unlock_recipe, recipe = sulfur_2}
}
table.insert(data_technology[tech_bio_processing_red].unit.ingredients, {chemical_science_pack, 1})

data_technology[tech_bio_processing_blue].prerequisites = {tech_bio_processing_red, tech_titanium_processing, tech_stone_smelting_3}
table.insert(data_technology[tech_bio_processing_blue].unit.ingredients, {production_science_pack, 1})

table.insert(data_technology["angels-bio-wood-processing-2"].effects, {type = unlock_recipe, recipe = activated_carbon_2})

data_technology["angels-bio-processing-alien-1"].prerequisites = {"angels-bio-refugium-fish-1", tech_bio_processing_green, tech_chlorine_processing_1}

table.insert(data_technology[tech_bio_arboretum_2].effects, {type = unlock_recipe, recipe = bio_arboretum_2})
table.insert(data_technology[tech_bio_arboretum_3].effects, {type = unlock_recipe, recipe = bio_arboretum_3})

table.insert(data_technology[tech_bio_arboretum_temperate_2].effects, {type = unlock_recipe, recipe = bio_generator_t_2})

table.insert(data_technology[tech_bio_arboretum_temperate_3].prerequisites, tech_brass_processing)
table.insert(data_technology[tech_bio_arboretum_temperate_3].prerequisites, tech_stone_smelting_2)
table.insert(data_technology[tech_bio_arboretum_temperate_3].effects, {type = unlock_recipe, recipe = bio_generator_t_3})

table.insert(data_technology[tech_bio_arboretum_swamp_2].effects, {type = unlock_recipe, recipe = bio_generator_s_2})

table.insert(data_technology[tech_bio_arboretum_swamp_3].prerequisites, tech_brass_processing)
table.insert(data_technology[tech_bio_arboretum_swamp_3].prerequisites, tech_stone_smelting_2)
table.insert(data_technology[tech_bio_arboretum_swamp_3].effects, {type = unlock_recipe, recipe = bio_generator_s_3})

table.insert(data_technology[tech_bio_arboretum_desert_2].effects, {type = unlock_recipe, recipe = bio_generator_d_2})

table.insert(data_technology[tech_bio_arboretum_desert_3].prerequisites, tech_brass_processing)
table.insert(data_technology[tech_bio_arboretum_desert_3].prerequisites, tech_stone_smelting_2)
table.insert(data_technology[tech_bio_arboretum_desert_3].effects, {type = unlock_recipe, recipe = bio_generator_d_3})

table.insert(data_technology[tech_bio_wood_processing_3].prerequisites, tech_bio_farm_1)
data_technology[tech_bio_wood_processing_3].effects = {{type = unlock_recipe, recipe = resin_from_wood}}

-- ANGELS BIOPROCESSING VEGETABLES
if mods[lignumis_mods] then
    table.insert(data_technology[tech_gardens_1].prerequisites, tech_tree_seeding)
end
table.insert(data_technology[tech_gardens_3].prerequisites, tech_brass_processing)
table.insert(data_technology[tech_gardens_3].effects, {type = unlock_recipe, recipe = seed_extractor_2})

table.insert(data_technology[tech_bio_pressing_2].effects, {type = unlock_recipe, recipe = bio_press_2})

table.insert(data_technology[tech_bio_temperate_farming_5].prerequisites, tech_molybdenum_rhenium_processing)
table.insert(data_technology[tech_bio_swamp_farming_5].prerequisites, tech_molybdenum_rhenium_processing)
table.insert(data_technology[tech_bio_desert_farming_5].prerequisites, tech_molybdenum_rhenium_processing)

data_technology["angels-bio-plastic-1"].effects =
{
    {type = unlock_recipe, recipe = sulfur_dichloride_liquid},
    {type = unlock_recipe, recipe = thionyl_chloride_liquid},
    {type = unlock_recipe, recipe = sodium_acetate},
    {type = unlock_recipe, recipe = acetyl_chloride_liquid},
    {type = unlock_recipe, recipe = acetic_anhydride_2},
    {type = unlock_recipe, recipe = cellulose_diacetate},
    {type = unlock_recipe, recipe = cellulose_triacetate},
    {type = unlock_recipe, recipe = bio_liquid_plastic_1}
}

-- ANGELS BIOPROCESSING ANIMALIS
data_technology[tech_bio_refugium_fish_2].effects =
{
    {type = unlock_recipe, recipe = factorian_fish},
    {type = unlock_recipe, recipe = levac_fish},
    {type = unlock_recipe, recipe = dorflurp_jellyfish},
    {type = unlock_recipe, recipe = santa_ray}
}

table.insert(data_technology[tech_bio_refugium_hatchery_1].prerequisites, tech_gardens_2)

data_technology[tech_bio_refugium_butchery_1].effects =
{
    {type = unlock_recipe, recipe = butchery_1},
    {type = unlock_recipe, recipe = raw_meat_from_factorian_fish},
    {type = unlock_recipe, recipe = raw_meat_from_levac_fish},
    {type = unlock_recipe, recipe = raw_meat_from_dorflurp_jelly_fish},
    {type = unlock_recipe, recipe = raw_meat_from_santa_ray_fish},
    {type = unlock_recipe, recipe = polluted_water_for_fish}
}

table.insert(data_technology[tech_bio_refugium_butchery_2].prerequisites, tech_brass_processing)
table.insert(data_technology[tech_bio_refugium_butchery_2].effects, {type = unlock_recipe, recipe = butchery_2})

data_technology[tech_bio_processing_crystal_splinter_1].effects =
{
    {type = unlock_recipe, recipe = crystal_splinter_1},
    {type = unlock_recipe, recipe = crystal_splinter_blue_cut},
    {type = unlock_recipe, recipe = crystal_splinter_green_cut},
    {type = unlock_recipe, recipe = crystal_splinter_red_cut},
    {type = unlock_recipe, recipe = crystal_splinter_blue},
    {type = unlock_recipe, recipe = crystal_splinter_green},
    {type = unlock_recipe, recipe = crystal_splinter_red},
    {type = unlock_recipe, recipe = crystal_grindstone}
}

data_technology[tech_bio_processing_crystal_shard_1].effects =
{
    {type = unlock_recipe, recipe = puffer_egg_shell_powder},
    {type = unlock_recipe, recipe = egg_shell_seed},
    {type = unlock_recipe, recipe = crystal_shard_1},
    {type = unlock_recipe, recipe = crystal_shard_blue_cut},
    {type = unlock_recipe, recipe = crystal_shard_green_cut},
    {type = unlock_recipe, recipe = crystal_shard_red_cut},
    {type = unlock_recipe, recipe = crystal_shard_blue},
    {type = unlock_recipe, recipe = crystal_shard_green},
    {type = unlock_recipe, recipe = crystal_shard_red}
}

data_technology[tech_bio_processing_crystal_full].effects =
{
    {type = unlock_recipe, recipe = crystal_full_blue_cut},
    {type = unlock_recipe, recipe = crystal_full_green_cut},
    {type = unlock_recipe, recipe = crystal_full_red_cut},
    {type = unlock_recipe, recipe = crystal_full_blue},
    {type = unlock_recipe, recipe = crystal_full_green},
    {type = unlock_recipe, recipe = crystal_full_red},
    {type = unlock_recipe, recipe = crystal_full_blue_powder},
    {type = unlock_recipe, recipe = crystal_full_green_powder},
    {type = unlock_recipe, recipe = crystal_full_red_powder},
    {type = unlock_recipe, recipe = crystal_full_harmonic}
}

table.insert(data_technology[tech_bio_refugium_hatchery_4].prerequisites, tech_molybdenum_rhenium_processing)
table.insert(data_technology[tech_bio_refugium_puffer_7].prerequisites, tech_molybdenum_rhenium_processing)
table.insert(data_technology[tech_bio_refugium_biter_5].prerequisites, tech_molybdenum_rhenium_processing)

-- MODULE
if mods[bobmodules] then
    -- SPEED
    data_technology[speed_module_2].prerequisites = {speed_module_1, tech_modules_2}
    data_technology[speed_module_2].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1}
    }

    data_technology[speed_module_3].prerequisites = {speed_module_2, tech_modules_3}
    data_technology[speed_module_3].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1}
    }

    data_technology[speed_module_4].prerequisites = {speed_module_3, tech_modules_4}
    data_technology[speed_module_4].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1}
    }

    data_technology[speed_module_5].prerequisites = {speed_module_4, tech_modules_5, tech_molybdenum_rhenium_processing}
    data_technology[speed_module_5].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1},
        {space_science_pack, 1}
    }

    -- EFFICIENCY
    data_technology[efficiency_module_2].prerequisites = {efficiency_module_1, tech_modules_2}
    data_technology[efficiency_module_2].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1}
    }

    data_technology[efficiency_module_3].prerequisites = {efficiency_module_2, tech_modules_3}
    data_technology[efficiency_module_3].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1}
    }

    data_technology[efficiency_module_4].prerequisites = {efficiency_module_3, tech_modules_4}
    data_technology[efficiency_module_4].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1}
    }

    data_technology[efficiency_module_5].prerequisites = {efficiency_module_4, tech_modules_5, tech_molybdenum_rhenium_processing}
    data_technology[efficiency_module_5].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1},
        {space_science_pack, 1}
    }

    -- PRODUCTIVITY
    data_technology[productivity_module_2].prerequisites = {productivity_module_1, tech_modules_2}
    data_technology[productivity_module_2].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1}
    }

    data_technology[productivity_module_3].prerequisites = {productivity_module_2, tech_modules_3}
    data_technology[productivity_module_3].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1}
    }

    data_technology[productivity_module_4].prerequisites = {productivity_module_3, tech_modules_4}
    data_technology[productivity_module_4].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1}
    }

    data_technology[productivity_module_5].prerequisites = {productivity_module_4, tech_modules_5, tech_molybdenum_rhenium_processing}
    data_technology[productivity_module_5].unit.ingredients =
    {
        {automation_science_pack, 1},
        {logistic_science_pack, 1},
        {chemical_science_pack, 1},
        {production_science_pack, 1},
        {utility_science_pack, 1},
        {space_science_pack, 1}
    }

    -- QUALITY
    if mods[quality_mods] then
        data_technology[quality_module_2].prerequisites = {quality_module_1, tech_modules_2}
        data_technology[quality_module_2].unit.ingredients =
        {
            {automation_science_pack, 1},
            {logistic_science_pack, 1},
            {chemical_science_pack, 1}
        }

        data_technology[quality_module_3].prerequisites = {quality_module_2, tech_modules_3}
        data_technology[quality_module_3].unit.ingredients =
        {
            {automation_science_pack, 1},
            {logistic_science_pack, 1},
            {chemical_science_pack, 1},
            {production_science_pack, 1}
        }

        data_technology[quality_module_4].prerequisites = {quality_module_3, tech_modules_4}
        data_technology[quality_module_4].unit.ingredients =
        {
            {automation_science_pack, 1},
            {logistic_science_pack, 1},
            {chemical_science_pack, 1},
            {production_science_pack, 1},
            {utility_science_pack, 1}
        }

        data_technology[quality_module_5].prerequisites = {quality_module_4, tech_modules_5, tech_molybdenum_rhenium_processing}
        data_technology[quality_module_5].unit.ingredients =
        {
            {automation_science_pack, 1},
            {logistic_science_pack, 1},
            {chemical_science_pack, 1},
            {production_science_pack, 1},
            {utility_science_pack, 1},
            {space_science_pack, 1}
        }
    end

    table.insert(data_technology[pollution_clean_module_5].prerequisites, tech_molybdenum_rhenium_processing)
    table.insert(data_technology[pollution_create_module_5].prerequisites, tech_molybdenum_rhenium_processing)
end

-- OTHERS
data_technology[rocket_fuel].prerequisites = {tech_nitrogen_processing_4}

table.insert(data_technology["inserter-stack-size-bonus-2"].prerequisites, chemical_science_pack)
table.insert(data_technology["toolbelt-2"].prerequisites, chemical_science_pack)