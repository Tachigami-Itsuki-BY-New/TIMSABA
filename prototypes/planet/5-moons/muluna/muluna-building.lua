if mods[muluna_mods] then
    local item_sounds = require("__base__.prototypes.item_sounds")
    lumber_mill_muluna = "lumber-mill-muluna"
    data:extend
    ({
        {
            type = item,
            name = lumber_mill_muluna,
            subgroup = is_muluna_recipe_tree,
            icon = "__TIMSABA-graphics__/graphics/icons/muluna/lumber-mill.png",
            order = z_a,
            place_result = lumber_mill_muluna,
            stack_size = 32,
            weight = 31250,
            drop_sound = item_sounds.mechanical_large_inventory_move,
            inventory_move_sound = item_sounds.mechanical_large_inventory_pickup,
            pick_sound = item_sounds.mechanical_large_inventory_move
        },
        {
            type = recipe,
            name = lumber_mill_muluna,
            categories = {crafting},
            subgroup = is_muluna_recipe_tree,
            icon = "__TIMSABA-graphics__/graphics/icons/muluna/lumber-mill.png",
            order = z_a,
            enabled = false,
            auto_recycle = true,
            allow_show = true,
            allow_productivity = false,
            allow_quality = true,
            allow_decomposition = true,
            energy_required = 1,
            ingredients =
            {
                {type = item, name = molybdenum_gear_wheel, amount = 64},
                {type = item, name = advanced_processing_unit, amount = 16},
                {type = item, name = rhenium_plate, amount = 64},
                {type = item, name = reinforced_graphene_concrete_brick, amount = 32},
                {type = item, name = saw_crystal_full, amount = 32}
            },
            results = {{type = item, name = lumber_mill_muluna, amount = 1}},
            main_product = lumber_mill_muluna
        },
        {
            type = assembling_machine,
            name = lumber_mill_muluna,
            subgroup = is_muluna_recipe_tree,
            icon = "__TIMSABA-graphics__/graphics/icons/muluna/lumber-mill.png",
            order = z_a,
            minable = {mining_time = 1, result = lumber_mill_muluna},
            flags = {flag_placeable_neutral, flag_placeable_player, flag_player_creation},
            fast_replaceable_group = lumber_mill_lignumis,
            max_health = 1000,
            corpse = "big-remnants",
            dying_explosion = "medium-explosion",
            icon_draw_specification = {shift = {0, -0.3}},
            resistances = {{type = "fire", percent = 70}},
            collision_box = {{-2.2, -2.2}, {2.2, 2.2}},
            selection_box = {{-2.5, -2.5}, {2.5, 2.5}},
            alert_icon_shift = util.by_pixel(0, -12),
            graphics_set =
            {
                animation =
                {
                    layers =
                    {
                        {
                            filename = "__TIMSABA-graphics__/graphics/entity/lumber-mill/lumber-mill-hr-shadow.png",
                            priority = high,
                            width = 660,
                            height = 700,
                            frame_count = 1,
                            repeat_count = 80,
                            shift = util.by_pixel(15, 2),
                            scale = 0.3125,
                            draw_as_shadow = false
                        },
                        {
                            filenames = {"__TIMSABA-graphics__/graphics/entity/lumber-mill/lumber-mill-hr-animation-1.png", "__TIMSABA-graphics__/graphics/entity/lumber-mill/lumber-mill-hr-animation-2.png"},
                            priority = high,
                            width = 525,
                            height = 557,
                            frame_count = 80,
                            line_length = 8,
                            lines_per_file = 8,
                            shift = util.by_pixel(0, 2),
                            scale = 0.3125
                        },
                        {
                            filenames = {"__TIMSABA-graphics__/graphics/entity/lumber-mill/lumber-mill-hr-emission-1.png", "__TIMSABA-graphics__/graphics/entity/lumber-mill/lumber-mill-hr-emission-2.png"},
                            priority = high,
                            width = 525,
                            height = 557,
                            frame_count = 80,
                            line_length = 8,
                            lines_per_file = 8,
                            shift = util.by_pixel(0, 2),
                            scale = 0.3125,
                            draw_as_glow = true
                        }
                    }
                }
            },
            crafting_categories = {advanced_wood_processing},
            crafting_speed = 4,
            module_slots = 8,
            energy_usage = (3840 - 240) .. kW,
            energy_source =
            {
                type = electric,
                usage_priority = secondary_input,
                emissions_per_minute = {pollution = 0},
                drain = 240 .. kW
            },
            allowed_effects = {speed, consumption, productivity, quality},
            allowed_module_categories = {speed, efficiency, productivity, quality},
            effect_receiver = {base_effect = {productivity = 1}},
            impact_category = "metal",
            open_sound = {filename = "__base__/sound/open-close/train-stop-open.ogg", volume = 0.6},
            close_sound = {filename = "__base__/sound/open-close/train-stop-close.ogg", volume = 0.5},
            working_sound =
            {
                sound = {filename = "__base__/sound/assembling-machine-t1-1.ogg", volume = 0.5, audible_distance_modifier = 0.5},
                fade_in_ticks = 4,
                fade_out_ticks = 20
            },
            circuit_wire_max_distance = assembling_machine_circuit_wire_max_distance,
            circuit_connector = circuit_connector_definitions.create_vector(universal_connector_template,
            {
                {variation = 30, main_offset = util.by_pixel(59, 70), shadow_offset = util.by_pixel(59, 70), show_shadow = true},
                {variation = 30, main_offset = util.by_pixel(59, 70), shadow_offset = util.by_pixel(59, 70), show_shadow = true},
                {variation = 30, main_offset = util.by_pixel(59, 70), shadow_offset = util.by_pixel(59, 70), show_shadow = true},
                {variation = 30, main_offset = util.by_pixel(59, 70), shadow_offset = util.by_pixel(59, 70), show_shadow = true}
            }),
            perceived_performance = {minimum = 0.25, performance_to_activity_rate = 0.25, maximum = 4}
        }
    })

    if mods[lignumis_mods] then
        data_recipe[lumber_mill_muluna].surface_conditions = {{property = pressure, min = 900, max = 900}, {property = gravity, min = 4, max = 4}}
    else
        data_recipe[lumber_mill_muluna].surface_conditions = {{property = gravity, min = 2, max = 2}, {property = oxygen, min = 0, max = 0}}
    end
end