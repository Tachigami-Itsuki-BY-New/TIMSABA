pyrochemical_uranium_reprocessing = "pyrochemical-uranium-reprocessing"
electrorefining_uranium_reprocessing = "electrorefining-uranium-reprocessing"
pyrochemical_MOX_reprocessing = "pyrochemical-mixed-oxide-reprocessing"
electrorefining_MOX_reprocessing = "electrorefining-mixed-oxide-reprocessing"
pyrochemical_thorium_reprocessing = "pyrochemical-thorium-reprocessing"
electrorefining_thorium_reprocessing = "electrorefining-thorium-reprocessing"
uranium_thorium_reprocessing = "uranium-thorium-reprocessing"
advanced_uranium_thorium_reprocessing = "advanced-uranium-thorium-reprocessing"
pyrochemical_uranium_thorium_reprocessing = "pyrochemical-uranium-thorium-reprocessing"
electrorefining_uranium_thorium_reprocessing = "electrorefining-uranium-thorium-reprocessing"
tritium_reprocessing = "tritium-fuel-cell-reprocessing"
TIMSABA.functions.create_recipes
({
    {
        name = copper_tungsten_gear_wheel,
        categories = {crafting},
        subgroup = is_gears,
        icons = TWO_I(copper_tungsten_plate_bob, copper_tungsten_gear_wheel),
        order = i,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 1,
        ingredients = {{type = item, name = copper_tungsten_plate_bob, amount = 1}},
        results = {{type = item, name = copper_tungsten_gear_wheel, amount = 1}},
        main_product = copper_tungsten_gear_wheel
    },
    -- BEARING BALL
    {
        name = iron_bearing_ball,
        categories = {crafting},
        subgroup = is_bearing_ball,
        icons = TWO_I(iron_plate, iron_bearing_ball),
        order = a,
        enabled = true,
        auto_recycle = true,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 1,
        ingredients = {{type = item, name = iron_plate, amount = 1}},
        results = {{type = item, name = iron_bearing_ball, amount = 8}},
        main_product = iron_bearing_ball
    },
    {
        name = brass_bearing_ball,
        categories = {crafting},
        subgroup = is_bearing_ball,
        icons = TWO_I(brass_plate_bob, brass_bearing_ball),
        order = c,
        auto_recycle = true,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 1,
        ingredients = {{type = item, name = brass_plate_bob, amount = 1}},
        results = {{type = item, name = brass_bearing_ball, amount = 8}},
        main_product = brass_bearing_ball
    },
    {
        name = tungsten_bearing_ball,
        categories = {crafting},
        subgroup = is_bearing_ball,
        icons = TWO_I(tungsten_plate_bob, tungsten_bearing_ball),
        order = g,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 1,
        ingredients = {{type = item, name = tungsten_plate_bob, amount = 1}},
        results = {{type = item, name = tungsten_bearing_ball, amount = 8}},
        main_product = tungsten_bearing_ball
    },
    {
        name = copper_tungsten_bearing_ball,
        categories = {crafting},
        subgroup = is_bearing_ball,
        icons = TWO_I(copper_tungsten_plate_bob, copper_tungsten_bearing_ball),
        order = i,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 1,
        ingredients = {{type = item, name = copper_tungsten_plate_bob, amount = 1}},
        results = {{type = item, name = copper_tungsten_bearing_ball, amount = 8}},
        main_product = copper_tungsten_bearing_ball
    },
    -- BEARING
    {
        name = iron_bearing,
        categories = {crafting},
        subgroup = is_bearing,
        icons = TWO_I(iron_plate, iron_bearing),
        order = a,
        enabled = true,
        auto_recycle = true,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 2,
        ingredients =
        {
            {type = item, name = iron_bearing_ball, amount = 16},
            {type = item, name = iron_plate, amount = 2}
        },
        results = {{type = item, name = iron_bearing, amount = 2}},
        main_product = iron_bearing
    },
    {
        name = brass_bearing,
        categories = {crafting_fluid},
        subgroup = is_bearing,
        icons = B_F_L(lubricant, brass_bearing_ball, brass_plate_bob, brass_bearing),
        order = c,
        auto_recycle = true,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 2,
        ingredients =
        {
            {type = item, name = brass_bearing_ball, amount = 16},
            {type = item, name = brass_plate_bob, amount = 2},
            {type = fluid, name = lubricant, amount = 30}
        },
        results = {{type = item, name = brass_bearing, amount = 2}},
        main_product = brass_bearing
    },
    {
        name = tungsten_bearing,
        categories = {crafting},
        subgroup = is_bearing,
        icons = B_F_L(nil, tungsten_bearing_ball, tungsten_plate_bob, tungsten_bearing),
        order = g,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 2,
        ingredients =
        {
            {type = item, name = tungsten_bearing_ball, amount = 16},
            {type = item, name = tungsten_plate_bob, amount = 2}
        },
        results = {{type = item, name = tungsten_bearing, amount = 2}},
        main_product = tungsten_bearing
    },
    {
        name = copper_tungsten_bearing,
        categories = {crafting},
        subgroup = is_bearing,
        icons = B_F_L(nil, copper_tungsten_bearing_ball, copper_tungsten_plate_bob, copper_tungsten_bearing),
        order = i,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 2,
        ingredients =
        {
            {type = item, name = copper_tungsten_bearing_ball, amount = 16},
            {type = item, name = copper_tungsten_plate_bob, amount = 2}
        },
        results = {{type = item, name = copper_tungsten_bearing, amount = 2}},
        main_product = copper_tungsten_bearing
    },
    -- BATTERY
    {
        name = battery_graphene,
        categories = {chemistry, cryogenics},
        subgroup = "intermediate-product",
        icon = data_item[battery_graphene].icon,
        order = d,
        auto_recycle = true,
        allow_productivity = true,
        allow_quality = true,
        ingredients =
        {
            {type = item, name = graphite_plate, amount = 2},
            {type = item, name = graphene, amount = 2},
            {type = item, name = manganese_oxide_II, amount = 2},
            {type = item, name = aluminium_plate_bob, amount = 2},
            {type = item, name = plastic, amount = 4},
            {type = fluid, name = lithium_hexafluorophosphate_solution_carbonate, amount = 60}
        },
        results = {{type = item, name = battery_graphene, amount = 1}},
        main_product = battery_graphene
    },
    -- FUEL CELL
    -- URANIUM
    {
        name = pyrochemical_uranium_reprocessing,
        categories = {angels_advanced_chemistry},
        subgroup = is_uranium_cell,
        icons = RECYCLING_I(recycling_png, depleted_uranium_fuel_cell, number_3),
        order = c_c,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 8,
        ingredients =
        {
            {type = item, name = depleted_uranium_fuel_cell, amount = 16},
            {type = fluid, name = molten_salt, amount = 240}
        },
        results =
        {
            {type = item, name = uranium_oxide_IV_238, amount = 16, ignored_by_productivity = 16, affected_by_quality = false},
            {type = item, name = lead_plate_bob, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = uranium_238_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = neptunium_239, amount = 1, independent_probability = 0.5},
            {type = item, name = plutonium_239_bob, amount = 1, independent_probability = 0.25},
            {type = fluid, name = molten_salt, amount = 120, ignored_by_productivity = 120} -- 240
        }
    },
    {
        name = electrorefining_uranium_reprocessing,
        categories = {angels_electrolysis},
        subgroup = is_uranium_cell,
        icons = RECYCLING_I(recycling_png, depleted_uranium_fuel_cell, number_4),
        order = c_d,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 8,
        ingredients =
        {
            {type = item, name = depleted_uranium_fuel_cell, amount = 16},
            {type = fluid, name = molten_salt, amount = 240}
        },
        results =
        {
            {type = item, name = uranium_oxide_IV_238, amount = 16, ignored_by_productivity = 16, affected_by_quality = false},
            {type = item, name = lead_plate_bob, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = uranium_238_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = neptunium_239, amount = 1, independent_probability = 0.5},
            {type = item, name = plutonium_239_bob, amount = 1, independent_probability = 0.25},
            {type = item, name = americium_241_angels, amount = 1, independent_probability = 0.0625},
            {type = item, name = curium_245_angels, amount = 1, independent_probability = 0.0625},
            {type = fluid, name = molten_salt, amount = 120, ignored_by_productivity = 120} -- 240
        }
    },
    -- MOX
    {
        name = pyrochemical_MOX_reprocessing,
        categories = {angels_advanced_chemistry},
        subgroup = is_MOX_cell,
        icons = RECYCLING_I(recycling_png, depleted_MOX_fuel_cell, number_3),
        order = c_c,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 8,
        ingredients =
        {
            {type = item, name = depleted_MOX_fuel_cell, amount = 16},
            {type = fluid, name = molten_salt, amount = 240}
        },
        results =
        {
            {type = item, name = plutonium_239_bob, amount = 1, independent_probability = 0.125},
            {type = item, name = uranium_oxide_IV_238, amount = 16, ignored_by_productivity = 16, affected_by_quality = false},
            {type = item, name = stainless_steel_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = uranium_238_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = americium_241_angels, amount = 1, independent_probability = 0.25},
            {type = item, name = curium_245_angels, amount = 1, independent_probability = 0.0625},
            {type = fluid, name = molten_salt, amount = 120, ignored_by_productivity = 120} -- 240
        }
    },
    {
        name = electrorefining_MOX_reprocessing,
        categories = {angels_electrolysis},
        subgroup = is_MOX_cell,
        icons = RECYCLING_I(recycling_png, depleted_MOX_fuel_cell, number_4),
        order = c_d,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 8,
        ingredients =
        {
            {type = item, name = depleted_MOX_fuel_cell, amount = 16},
            {type = fluid, name = molten_salt, amount = 240}
        },
        results =
        {
            {type = item, name = plutonium_239_bob, amount = 1, independent_probability = 0.25},
            {type = item, name = uranium_oxide_IV_238, amount = 16, ignored_by_productivity = 16, affected_by_quality = false},
            {type = item, name = stainless_steel_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = uranium_238_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = americium_241_angels, amount = 1, independent_probability = 0.50},
            {type = item, name = curium_245_angels, amount = 1, independent_probability = 0.125},
            {type = fluid, name = molten_salt, amount = 120, ignored_by_productivity = 120} -- 240
        }
    },
    -- THORIUM
    {
        name = pyrochemical_thorium_reprocessing,
        categories = {angels_advanced_chemistry},
        subgroup = is_thorium_cell,
        icons = RECYCLING_I(recycling_png, depleted_thorium_fuel_cell, number_3),
        order = c_c,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 8,
        ingredients =
        {
            {type = item, name = depleted_thorium_fuel_cell, amount = 16},
            {type = fluid, name = molten_salt, amount = 240}
        },
        results =
        {
            {type = item, name = thorium_oxide_IV_232, amount = 16, ignored_by_productivity = 16, affected_by_quality = false},
            {type = item, name = stainless_steel_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = uranium_238_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = muon_fusion_catalyst, amount = 4, independent_probability = 0.125},
            {type = item, name = uranium_233, amount = 1, independent_probability = 0.25},
            {type = item, name = neptunium_239, amount = 4, independent_probability = 0.25},
            {type = fluid, name = molten_salt, amount = 120, ignored_by_productivity = 120} -- 240
        }
    },
    {
        name = electrorefining_thorium_reprocessing,
        categories = {angels_electrolysis},
        subgroup = is_thorium_cell,
        icons = RECYCLING_I(recycling_png, depleted_thorium_fuel_cell, number_4),
        order = c_d,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 8,
        ingredients =
        {
            {type = item, name = depleted_thorium_fuel_cell, amount = 16},
            {type = fluid, name = molten_salt, amount = 240}
        },
        results =
        {
            {type = item, name = thorium_oxide_IV_232, amount = 16, ignored_by_productivity = 16, affected_by_quality = false},
            {type = item, name = stainless_steel_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = uranium_238_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = muon_fusion_catalyst, amount = 4, independent_probability = 0.25},
            {type = item, name = uranium_233, amount = 1, independent_probability = 0.5},
            {type = item, name = neptunium_239, amount = 4, independent_probability = 0.5},
            {type = fluid, name = molten_salt, amount = 120, ignored_by_productivity = 120} -- 240
        }
    },
    -- URANIUM-THORIUM
    {
        name = uranium_thorium_fuel_cell,
        categories = {advanced_crafting},
        subgroup = is_U_Th_cell,
        order = a,
        allow_quality = true,
        energy_required = 16,
        ingredients =
        {
            {type = item, name = thorium_oxide_IV_232, amount = 32},
            {type = item, name = uranium_oxide_IV_233, amount = 1},
            {type = item, name = stainless_steel_plate, amount = 16},
            {type = item, name = uranium_238_plate, amount = 16}
        },
        results = {{type = item, name = uranium_thorium_fuel_cell, amount = 16}},
        main_product = uranium_thorium_fuel_cell
    },
    {
        name = uranium_thorium_reprocessing,
        categories = {advanced_crafting},
        subgroup = is_U_Th_cell,
        icons = RECYCLING_I(recycling_png, depleted_uranium_thorium_fuel_cell, number_1),
        order = c_a,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 16,
        ingredients = {{type = item, name = depleted_uranium_thorium_fuel_cell, amount = 16}},
        results =
        {
            {type = item, name = thorium_oxide_IV_232, amount = 16, ignored_by_productivity = 16, affected_by_quality = false},
            {type = item, name = stainless_steel_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = uranium_238_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = muon_fusion_catalyst, amount = 4, independent_probability = 0.5}
        }
    },
    {
        name = advanced_uranium_thorium_reprocessing,
        categories = {chemistry},
        subgroup = is_U_Th_cell,
        icons = RECYCLING_I(recycling_png, depleted_uranium_thorium_fuel_cell, number_2),
        order = c_b,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 16,
        ingredients =
        {
            {type = item, name = depleted_uranium_thorium_fuel_cell, amount = 16},
            {type = fluid, name = hydrofluoric_acid_angels, amount = 240}
        },
        results =
        {
            {type = item, name = thorium_oxide_IV_232, amount = 16, ignored_by_productivity = 16, affected_by_quality = false},
            {type = item, name = stainless_steel_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = uranium_238_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = muon_fusion_catalyst, amount = 4, independent_probability = 0.625},
            {type = item, name = uranium_233, amount = 1, independent_probability = 0.625},
            {type = fluid, name = hydrofluoric_acid_angels, amount = 120, ignored_by_productivity = 120} -- 240
        },
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"UUU", "UUU", "UUU", "ThThTh"})
    },
    {
        name = pyrochemical_uranium_thorium_reprocessing,
        categories = {angels_advanced_chemistry},
        subgroup = is_U_Th_cell,
        icons = RECYCLING_I(recycling_png, depleted_uranium_thorium_fuel_cell, number_3),
        order = c_c,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 8,
        ingredients =
        {
            {type = item, name = depleted_uranium_thorium_fuel_cell, amount = 16},
            {type = fluid, name = molten_salt, amount = 240}
        },
        results =
        {
            {type = item, name = thorium_oxide_IV_232, amount = 16, ignored_by_productivity = 16, affected_by_quality = false},
            {type = item, name = stainless_steel_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = uranium_238_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = uranium_233, amount = 1, independent_probability = 0.75},
            {type = item, name = muon_fusion_catalyst, amount = 4, independent_probability = 0.75},
            {type = fluid, name = molten_salt, amount = 120, ignored_by_productivity = 120} -- 240
        }
    },
    {
        name = electrorefining_uranium_thorium_reprocessing,
        categories = {angels_electrolysis},
        subgroup = is_U_Th_cell,
        icons = RECYCLING_I(recycling_png, depleted_uranium_thorium_fuel_cell, number_4),
        order = c_d,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 8,
        ingredients =
        {
            {type = item, name = depleted_uranium_thorium_fuel_cell, amount = 16},
            {type = fluid, name = molten_salt, amount = 240}
        },
        results =
        {
            {type = item, name = thorium_oxide_IV_232, amount = 16, ignored_by_productivity = 16, affected_by_quality = false},
            {type = item, name = stainless_steel_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = uranium_238_plate, amount = 8, ignored_by_productivity = 8, affected_by_quality = false},
            {type = item, name = uranium_233, amount = 1, independent_probability = 0.875},
            {type = item, name = muon_fusion_catalyst, amount = 4, independent_probability = 0.875},
            {type = fluid, name = molten_salt, amount = 120, ignored_by_productivity = 120} -- 240
        }
    },
    -- TRITIUM
    {
        name = tritium_fuel_cell,
        categories = {advanced_crafting},
        subgroup = is_tritium_cell,
        order = a,
        allow_quality = true,
        ingredients =
        {
            {type = item, name = muon_fusion_catalyst, amount = 1},
            {type = item, name = stainless_steel_plate, amount = 4},
            {type = item, name = uranium_238_plate, amount = 4},
            {type = fluid, name = tritium_gas, amount = 60}
        },
        results = {{type = item, name = tritium_fuel_cell, amount = 4}},
        main_product = tritium_fuel_cell
    },
    {
        name = tritium_reprocessing,
        categories = {advanced_crafting},
        subgroup = is_tritium_cell,
        icons = RECYCLING_I(recycling_png, depleted_tritium_fuel_cell),
        order = b_a,
        allow_productivity = true,
        allow_quality = true,
        ingredients = {{type = item, name = depleted_tritium_fuel_cell, amount = 4}},
        results =
        {
            {type = item, name = muon_fusion_catalyst, amount = 1, independent_probability = 0.875},
            {type = item, name = stainless_steel_plate, amount = 2, ignored_by_productivity = 2, affected_by_quality = false},
            {type = item, name = uranium_238_plate, amount = 2, ignored_by_productivity = 2, affected_by_quality = false}
        }
    }
})