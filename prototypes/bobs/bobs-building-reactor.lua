local hit_effects = require("__base__.prototypes.entity.hit-effects")
local sounds = require("__base__.prototypes.entity.sounds")

local empty_input_graphic =
{
    sprite =
    {
        filename = "__core__/graphics/empty.png",
        priority = "extra-high",
        width = 1,
        height = 1
    }
}

local function make_turbine_anim(dir)
    if dir == "vertical" then
        return
        {
            layers =
            {
                {
                    filename = "__base__/graphics/entity/steam-turbine/steam-turbine-V.png",
                    width = 217,
                    height = 374,
                    frame_count = 8,
                    line_length = 4,
                    shift = util.by_pixel(4.75, 0.0),
                    scale = 0.5
                },
                {
                    filename = "__base__/graphics/entity/steam-turbine/steam-turbine-V-shadow.png",
                    width = 302,
                    height = 260,
                    repeat_count = 8,
                    frame_count = 1,
                    line_length = 1,
                    draw_as_shadow = true,
                    shift = util.by_pixel(39.5, 24.5),
                    scale = 0.5
                }
            }
        }
    else
        return
        {
            layers =
            {
                {
                    filename = "__base__/graphics/entity/steam-turbine/steam-turbine-H.png",
                    width = 320,
                    height = 245,
                    frame_count = 8,
                    line_length = 4,
                    shift = util.by_pixel(0.0, -2.75),
                    scale = 0.5
                },
                {
                    filename = "__base__/graphics/entity/steam-turbine/steam-turbine-H-shadow.png",
                    width = 435,
                    height = 150,
                    repeat_count = 8,
                    frame_count = 1,
                    line_length = 1,
                    draw_as_shadow = true,
                    shift = util.by_pixel(28.5, 18.0),
                    scale = 0.5
                }
            }
        }
    end
end

local turbine_graphics_set =
{
    glow_color = {0.1, 0.5, 1.0, 1},
    north_graphics_set =
    {
        animation = make_turbine_anim("vertical"),
        fluid_input_graphics = {empty_input_graphic}
    },
    east_graphics_set =
    {
        animation = make_turbine_anim("horizontal"),
        fluid_input_graphics = {empty_input_graphic}
    },
    south_graphics_set =
    {
        animation = make_turbine_anim("vertical"),
        fluid_input_graphics = {empty_input_graphic}
    },
    west_graphics_set =
    {
        animation = make_turbine_anim("horizontal"),
        fluid_input_graphics = {empty_input_graphic}
    }
}

heavy_water_reactor = "heavy-water-reactor"
local HWR = heavy_water_reactor

heavy_water_generator = "heavy-water-generator"
data:extend
({
    {
        type = item,
        name = heavy_water_reactor,
        subgroup = is_energy_reactor,
        icon = "__space-age__/graphics/icons/fusion-reactor.png",
        order = e,
        place_result = heavy_water_reactor,
        stack_size = 4,
        weight = 250000
    },
    {
        type = recipe,
        name = heavy_water_reactor,
        categories = {crafting},
        subgroup = is_energy_reactor,
        icon = "__space-age__/graphics/icons/fusion-reactor.png",
        order = e,
        enabled = false,
        auto_recycle = true,
        allow_productivity = false,
        allow_quality = true,
        allow_decomposition = true,
        energy_required = 64,
        ingredients =
        {
            {type = item, name = advanced_processing_unit, amount = 512},
            {type = item, name = stainless_steel_plate, amount = 512},
            {type = item, name = uranium_238_plate, amount = 512},
            {type = item, name = molybdenum_rhenium_plate, amount = 512},
            {type = item, name = carbon_concrete_brick, amount = 1024}
        },
        results = {{type = item, name = heavy_water_reactor, amount = 1}},
        main_product = heavy_water_reactor
    },
    {
        type = fusion_reactor,
        name = heavy_water_reactor,
        icon = "__space-age__/graphics/icons/fusion-reactor.png",
        flags = {flag_placeable_neutral, flag_placeable_player, flag_player_creation},
        minable = {mining_time = 1, result = heavy_water_reactor},
        max_health = 1000,
        impact_category = "metal",
        corpse = fusion_reactor .. _remnants,
        dying_explosion = fusion_reactor .. "-explosion",
        collision_box = {{-2.9, -2.9}, {2.9, 2.9}},
        selection_box = {{-3, -3}, {3, 3}},
        damaged_trigger_effect = hit_effects.entity(),
        fast_replaceable_group = fusion_reactor,
        neighbour_connectable =
        {
            connections =
            {
                {location = {position = {-1.5, -3}, direction = defines.direction.north}, category = HWR .. "-T2O",  neighbour_category = {HWR .. "-T2O", HWR .. "-D2O"}},
                {location = {position = {1.5, -3}, direction = defines.direction.north}, category = HWR .. "-T2O",  neighbour_category = {HWR .. "-T2O", HWR .. "-D2O"}},
                {location = {position = {3, -1.5}, direction = defines.direction.east}, category = HWR .. "-D2O", neighbour_category = {HWR .. "-T2O", HWR .. "-D2O"}},
                {location = {position = {3, 1.5}, direction = defines.direction.east}, category = HWR .. "-D2O", neighbour_category = {HWR .. "-T2O", HWR .. "-D2O"}},
                {location = {position = {1.5, 3}, direction = defines.direction.south}, category = HWR .. "-T2O",  neighbour_category = {HWR .. "-T2O", HWR .. "-D2O"}},
                {location = {position = {-1.5, 3}, direction = defines.direction.south}, category = HWR .. "-T2O",  neighbour_category = {HWR .. "-T2O", HWR .. "-D2O"}},
                {location = {position = {-3, 1.5}, direction = defines.direction.west}, category = HWR .. "-D2O", neighbour_category = {HWR .. "-T2O", HWR .. "-D2O"}},
                {location = {position = {-3, -1.5}, direction = defines.direction.west}, category = HWR .. "-D2O", neighbour_category = {HWR .. "-T2O", HWR .. "-D2O"}}
            }
        },

        two_direction_only = true,
        graphics_set = require("__space-age__.prototypes.entity.fusion-system-pictures").reactor_graphics_set,
        working_sound = table.deepcopy(data_reactor_fusion[fusion_reactor].working_sound),
        perceived_performance = {minimum = 0.25, performance_to_activity_rate = 2.0},

        vehicle_impact_sound = sounds.generic_impact,
        open_sound = sounds.reactor_open,
        close_sound = sounds.reactor_close,

        energy_source = {type = electric, usage_priority = "primary-input"},
        power_input = 15360 .. kW,
        max_fluid_usage = 16,

        burner =
        {
            type = burner,
            fuel_categories = {nuclear_fuel_T1, nuclear_fuel_T2, nuclear_fuel_T3, nuclear_fuel_T4},
            effectivity = 1,
            fuel_inventory_size = 1,
            burnt_inventory_size = 1,
            emissions_per_minute = {pollution = 0},
            light_flicker =
            {
                color = {1, 0, 0.7},
                minimum_intensity = 0.0,
                maximum_intensity = 0.1
            }
        },
        input_fluid_box =
        {
            production_type = input,
            volume = 960,
            filter = water_heavy_angels,
            pipe_connections =
            {
                {flow_direction = input_output, direction = defines.direction.west, position = {-2.5, -1.5}},
                {flow_direction = input_output, direction = defines.direction.west, position = {-2.5, 1.5}},
                {flow_direction = input_output, direction = defines.direction.east, position = {2.5, -1.5}},
                {flow_direction = input_output, direction = defines.direction.east, position = {2.5, 1.5}}
            }
        },
        output_fluid_box =
        {
            production_type = output,
            volume = 960,
            filter = steam_superheavy,
            pipe_connections =
            {
                {flow_direction = input_output, direction = defines.direction.south, position = {-1.5, 2.5}},
                {flow_direction = input_output, direction = defines.direction.south, position = {1.5, 2.5}},
                {flow_direction = input_output, direction = defines.direction.north, position = {-1.5, -2.5}},
                {flow_direction = input_output, direction = defines.direction.north, position = {1.5, -2.5}}
            }
        },
        water_reflection =
        {
            pictures =
            {
                filename = "__space-age__/graphics/entity/fusion-reactor/fusion-reactor-reflection.png",
                width = 74,
                height = 74,
                scale = 5,
            },
            rotate = false
        }
    },
    {
        type = item,
        name = heavy_water_generator,
        subgroup = is_energy_steam_turbine,
        icon = "__base__/graphics/icons/steam-turbine.png",
        order = e,
        place_result = heavy_water_generator,
        stack_size = 16,
        weight = 62500
    },
    {
        type = recipe,
        name = heavy_water_generator,
        categories = {crafting},
        subgroup = is_energy_steam_turbine,
        icon = "__base__/graphics/icons/steam-turbine.png",
        order = e,
        enabled = false,
        auto_recycle = true,
        allow_productivity = false,
        allow_quality = true,
        allow_decomposition = true,
        energy_required = 32,
        ingredients =
        {
            {type = item, name = advanced_processing_unit, amount = 256},
            {type = item, name = stainless_steel_plate, amount = 512},
            {type = item, name = uranium_238_plate, amount = 512},
            {type = item, name = molybdenum_rhenium_plate, amount = 512},
            {type = item, name = carbon_concrete_brick, amount = 512}
        },
        results = {{type = item, name = heavy_water_generator, amount = 1}},
        main_product = heavy_water_generator
    },
    {
        type = fusion_generator,
        name = heavy_water_generator,
        icon = "__base__/graphics/icons/steam-turbine.png",
        flags = {flag_placeable_neutral, flag_placeable_player, flag_player_creation},
        minable = {mining_time = 0.25, result = heavy_water_generator},
        max_health = 1000,
        impact_category = "metal",
        corpse = fusion_generator .. _remnants,
        dying_explosion = fusion_generator .. "-explosion",
        collision_box = {{-1.4, -2.4}, {1.4, 2.4}},
        selection_box = {{-1.5, -2.5}, {1.5, 2.5}},
        damaged_trigger_effect = hit_effects.entity(),
        fast_replaceable_group = fusion_generator,
        graphics_set = turbine_graphics_set,
        working_sound = table.deepcopy(data_generator[steam_turbine_1].working_sound),
        perceived_performance = {minimum = 0.25, performance_to_activity_rate = 2.0},

        vehicle_impact_sound = sounds.generic_impact,

        energy_source =
        {
            type = electric,
            usage_priority = secondary_output,
            output_flow_limit = (30720 / 4) .. kW
        },
        max_fluid_usage = 4,

        input_fluid_box =
        {
            production_type = input,
            pipe_covers = pipecoverspictures(),
            volume = 240,
            filter = steam_superheavy,
            volume_reservation_fraction = 0.5,
            pipe_connections = {{flow_direction = input,  direction = defines.direction.south, position = {0, 2}}}
        },
        output_fluid_box =
        {
            production_type = output,
            pipe_covers = pipecoverspictures(),
            volume = 240,
            filter = water_superheavy,
            pipe_connections = {{flow_direction = output, direction = defines.direction.north, position = {0, -2}}}
        }
    }
})