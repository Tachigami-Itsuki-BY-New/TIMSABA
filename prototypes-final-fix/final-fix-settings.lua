if settings.startup[setting_no_spoilage].value then
    local types_to_clean = {item, ammo, "gun", capsule, tool, repair_tool, "item-with-entity-data", "selection-tool"}
    for _, type_name in pairs(types_to_clean) do
        if data.raw[type_name] then
            for _, proto in pairs(data.raw[type_name]) do
                if proto.spoil_ticks then
                    proto.spoil_ticks = nil
                    proto.spoil_result = nil
                end
            end
        end
    end

    local function spoil_recipe(ore, subgroup, order, bacteria)
        TIMSABA.functions.create_recipes
        ({
            {
                name = ore,
                categories = {"angels-bio-void"},
                subgroup = subgroup,
                icons = TWO_I(bacteria, ore),
                order = order,
                enabled = true,
                energy_required = 1,
                ingredients = {{type = item, name = bacteria, amount = 1}},
                results = {{type = item, name = ore, amount = 1}},
                main_product = ore
            }
        })
    end
    spoil_recipe(ore_saphirite,  is_ores, a,  saphirite_bacteria)
    spoil_recipe(ore_jivolite,   is_ores, b,   jivolite_bacteria)
    spoil_recipe(ore_stiratite,  is_ores, c,  stiratite_bacteria)
    spoil_recipe(ore_crotinnium, is_ores, d, crotinnium_bacteria)
    spoil_recipe(ore_rubyte,     is_ores, e,     rubyte_bacteria)
    spoil_recipe(ore_bobmonium,  is_ores, f,  bobmonium_bacteria)
    spoil_recipe(ore_senaite,    is_ores, g,    senaite_bacteria)
    spoil_recipe(ore_franckeite, is_ores, h, franckeite_bacteria)

    spoil_recipe(spoilage, is_spoilage, a, compost_angels)

    if mods[tellus_mods] then
        spoil_recipe(magnesium_ore, is_magnesium, a, magnesium_bacteria)
    end
end

-- BUILDING SPEEDS
local speed_types = {data_mining_drill, data_assembling, data_furnace, data_lab, data_rocket_silo}
for _, type_name in pairs(speed_types) do
    if type_name then
        for _, building in pairs(type_name) do
            if building.mining_speed then
                building.mining_speed = building.mining_speed * 0.9375
            end
            if building.crafting_speed then
                building.crafting_speed = building.crafting_speed * 0.9375
            end
            if building.researching_speed then
                building.researching_speed = building.researching_speed * 0.9375
            end
        end
    end
end

-- FUEL
local function scale_fuel_value(value_str, multiplier)
    local number, unit = string.match(value_str, "([%d%.]+)%s*(%a+)")
    if number and unit then
        local new_number = tonumber(number) / multiplier
        return string.format("%.4f%s", new_number, unit)
    end
    return value_str
end

local fuel_types = {data_item, data_capsule, data_fluid}
for _, type_name in pairs(fuel_types) do
    if type_name then
        for _, item in pairs(type_name) do
            if item.fuel_value then
                item.fuel_value = scale_fuel_value(item.fuel_value, 0.9375)
            end
        end
    end
end

-- FLUIDS IN THE RECIPES
local function scale_fluids(list)
    if not list then return end
    for _, entry in pairs(list) do
        if entry.type == fluid and entry.amount then
            entry.amount = entry.amount / 0.9375
        elseif entry.type == fluid and (entry.amount_min or entry.amount_max) then
            if entry.amount_min then entry.amount_min = entry.amount_min / 0.9375 end
            if entry.amount_max then entry.amount_max = entry.amount_max / 0.9375 end
        end
    end
end

for _, recipe in pairs(data_recipe) do
    scale_fluids(recipe.ingredients)
    scale_fluids(recipe.results)
end

-- FLUIDS IN THE RESOURCE
for _, resource in pairs(data_resource) do
    if resource.minable then
        if resource.minable.results then
            for _, entry in pairs(resource.minable.results) do
                if entry.type == fluid and entry.amount then
                    entry.amount = entry.amount / 0.9375
                elseif entry.type == fluid and (entry.amount_min or entry.amount_max) then
                    if entry.amount_min then entry.amount_min = entry.amount_min / 0.9375 end
                    if entry.amount_max then entry.amount_max = entry.amount_max / 0.9375 end
                end
            end
        end
    end
end

-- VOLUME PIPE and STORAGE TANK
for _, pipe in pairs(data_pipe) do
    if pipe.fluid_box and pipe.fluid_box.volume then
        pipe.fluid_box.volume = 60
    end
end
for _, pipe in pairs(data_pipe_to_ground) do
    if pipe.fluid_box and pipe.fluid_box.volume then
        pipe.fluid_box.volume = 240
    end
end
for _, storage_tank in pairs(data_storage_tank) do
    if storage_tank.fluid_box and storage_tank.fluid_box.volume then
        storage_tank.fluid_box.volume = storage_tank.fluid_box.volume * 4
    end
end
for _, wagon_fluid in pairs(data_wagon_fluid) do
    if wagon_fluid.capacity then
        wagon_fluid.capacity = wagon_fluid.capacity * 4
    end
end

-- TECHNOLOGY
for _, tech in pairs(data_technology) do
    if tech.prerequisites then
        for i = #tech.prerequisites, 1, -1 do
            local prereq_name = tech.prerequisites[i]
            if not data_technology[prereq_name] then
                table.remove(tech.prerequisites, i)
            end
        end
    end
end