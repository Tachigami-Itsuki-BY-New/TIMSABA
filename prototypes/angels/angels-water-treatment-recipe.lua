water_purified_2 = "water-purified-2"
water_purified_3 = "water-purified-3"
magnesium_chloride_from_water_thermal = "magnesium-chloride-from-water-thermal"
potassium_chloride_from_water_thermal = "potassium-chloride-from-water-thermal"
calcium_chloride_from_water_thermal = "calcium-chloride-from-water-thermal"
TIMSABA.functions.create_recipes
({
    -- PURIFIED WATER
    {
        localised_name = {"fluid-name." .. water_purified_angels},
        name = water_purified_2,
        categories = {angels_water_treatment},
        subgroup = is_water_treatment,
        icons = TWO_I(water, water_purified_angels, number_1),
        order = b_b,
        energy_required = 8,
        ingredients =
        {
            {type = fluid, name = water, amount = 480},
            {type = item, name = filter_coal, amount = 1}
        },
        results =
        {
            {type = fluid, name = water_purified_angels, amount = 480},
            {type = item, name = filter_coal, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = filter_frame, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = water_purified_angels
    },
    {
        localised_name = {"fluid-name." .. water_purified_angels},
        name = water_purified_3,
        categories = {angels_water_treatment},
        subgroup = is_water_treatment,
        icons = TWO_I(water, water_purified_angels, number_2),
        order = b_c,
        energy_required = 8,
        ingredients =
        {
            {type = fluid, name = water, amount = 480},
            {type = item, name = filter_ceramic, amount = 1}
        },
        results =
        {
            {type = fluid, name = water_purified_angels, amount = 480},
            {type = item, name = filter_ceramic, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = filter_ceramic_used, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = water_purified_angels
    },
    -- THERMAL WATER
    {
        localised_name = {"item-name." .. magnesium_chloride},
        name = magnesium_chloride_from_water_thermal,
        categories = {angels_salination},
        subgroup = is_water_treatment,
        icons = TWO_I(water_thermal_angels, magnesium_chloride),
        order = g_a,
        energy_required = 8,
        ingredients = {{type = fluid, name = water_thermal_angels, amount = 480}},
        results = {{type = item, name = magnesium_chloride, amount = 8}},
        main_product = magnesium_chloride
    },
    {
        localised_name = {"item-name." .. potassium_chloride},
        name = potassium_chloride_from_water_thermal,
        categories = {angels_salination},
        subgroup = is_water_treatment,
        icons = TWO_I(water_thermal_angels, potassium_chloride),
        order = g_b,
        energy_required = 8,
        ingredients = {{type = fluid, name = water_thermal_angels, amount = 480}},
        results = {{type = item, name = potassium_chloride, amount = 16}},
        main_product = potassium_chloride
    },
    {
        localised_name = {"item-name." .. calcium_chloride_angels},
        name = calcium_chloride_from_water_thermal,
        categories = {angels_salination},
        subgroup = is_water_treatment,
        icons = TWO_I(water_thermal_angels, calcium_chloride_angels),
        order = g_c,
        energy_required = 8,
        ingredients = {{type = fluid, name = water_thermal_angels, amount = 480}},
        results = {{type = item, name = calcium_chloride_angels, amount = 8}},
        main_product = calcium_chloride_angels
    },
    -- WATER
    {
        name = mud_angels,
        categories = {angels_washing},
        subgroup = is_water_salination,
        icons = TWO_I(water_viscous_mud, mud_angels),
        order = a,
        energy_required = 8,
        ingredients = {{type = fluid, name = water_viscous_mud, amount = 240}},
        results = {{type = item, name = mud_angels, amount = 8}},
        main_product = mud_angels
    }
})