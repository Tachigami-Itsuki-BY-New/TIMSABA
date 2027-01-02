local graphics_uranium = "__TIMSABA-graphics__/graphics/icons/angels/metallurgy/uranium/"
local graphics_uranium_isotopes = "__TIMSABA-graphics__/graphics/icons/angels/metallurgy/uranium/isotopes/"

-- GROUPS
is_uranium = "is-uranium"
is_uranium_chemistry = "is-uranium-chemistry"
local is_uranium_isotopes = "is-uranium-isotopes"
TIMSABA.functions.create_subgroups(ig_smelting,
{
    {name = is_uranium,            order = o},
    {name = is_uranium_chemistry,  order = o_a},
    {name = is_uranium_isotopes,   order = o_b}
})
local is_uranium_casting = "is-uranium-casting"
TIMSABA.functions.create_subgroups(ig_casting, {{name = is_uranium_casting, order = o}})

-- ITEM
uranium_processed = "uranium-processed"
uranium_pellet = "uranium-pellet"
uranium_233 = "uranium-233"
uranium_oxide_IV = "uranium-oxide-IV"
uranium_fluoride_IV = "uranium-fluoride-IV"
ammonium_diuranate = "ammonium-diuranate"
uranium_oxide_VI = "uranium-oxide-VI"
uranium_fluoride_IV_234 = "uranium-fluoride-IV-234"
uranium_fluoride_IV_235 = "uranium-fluoride-IV-235"
uranium_fluoride_IV_238 = "uranium-fluoride-IV-238"
uranium_oxide_IV_233 = "uranium-oxide-IV-233"
uranium_oxide_IV_234 = "uranium-oxide-IV-234"
uranium_oxide_IV_235 = "uranium-oxide-IV-235"
uranium_oxide_IV_238 = "uranium-oxide-IV-238"
plutonium_oxide_IV_239 = "plutonium-oxide-IV-239"
americium_oxide_IV_241 = "americium-oxide-IV-241"
curium_oxide_IV_245 = "curium-oxide-IV-245"
TIMSABA.functions.create_items
({
    {
        localised_description = show_formula and {chemical_formula, "U"} or nil,
        name = uranium_processed,
        subgroup = is_uranium,
        icon = graphics_uranium .. uranium_processed .. ".png",
        order = b
    },
    {
        localised_description = show_formula and {chemical_formula, "U"} or nil,
        name = uranium_pellet,
        subgroup = is_uranium,
        icon = graphics_uranium .. uranium_pellet .. ".png",
        order = c
    },
    {
        localised_description = show_formula and {chemical_formula, "U-233"} or nil,
        name = uranium_233,
        subgroup = is_uranium,
        icon = graphics_uranium .. uranium_233 .. ".png",
        order = d,
        drop_sound = data_item[uranium_235].drop_sound,
        inventory_move_sound = data_item[uranium_235].inventory_move_sound,
        pick_sound = data_item[uranium_235].pick_sound
    },
    -- CHEMISTRY
    {
        localised_description = show_formula and {chemical_formula, "UO[font=default-tiny-bold]2[/font]"} or nil,
        name = uranium_oxide_IV,
        subgroup = is_uranium_chemistry,
        icon = graphics_uranium .. uranium_oxide_IV .. ".png",
        order = a
    },
    {
        localised_description = show_formula and {chemical_formula, "UF[font=default-tiny-bold]4[/font]"} or nil,
        name = uranium_fluoride_IV,
        subgroup = is_uranium_chemistry,
        icon = graphics_uranium .. uranium_fluoride_IV .. ".png",
        order = b
    },
    {
        localised_description = show_formula and {chemical_formula, "(NH[font=default-tiny-bold]4[/font])[font=default-tiny-bold]2[/font]U[font=default-tiny-bold]2[/font]O[font=default-tiny-bold]7[/font]"} or nil,
        name = ammonium_diuranate,
        subgroup = is_uranium_chemistry,
        icon = graphics_uranium .. ammonium_diuranate .. ".png",
        order = e
    },
    {
        localised_description = show_formula and {chemical_formula, "UO[font=default-tiny-bold]3[/font]"} or nil,
        name = uranium_oxide_VI,
        subgroup = is_uranium_chemistry,
        icon = graphics_uranium .. uranium_oxide_VI .. ".png",
        order = f
    },
    -- URANIUM ISOTOPES
    {
        localised_description = show_formula and {chemical_formula, "UА[font=default-tiny-bold]4[/font]-234"} or nil,
        name = uranium_fluoride_IV_234,
        subgroup = is_uranium_isotopes,
        icon = graphics_uranium_isotopes .. uranium_fluoride_IV_234 .. ".png",
        order = b_b
    },
    {
        localised_description = show_formula and {chemical_formula, "UF[font=default-tiny-bold]2[/font]-235"} or nil,
        name = uranium_fluoride_IV_235,
        subgroup = is_uranium_isotopes,
        icon = graphics_uranium_isotopes .. uranium_fluoride_IV_235 .. ".png",
        order = b_c
    },
    {
        localised_description = show_formula and {chemical_formula, "UF[font=default-tiny-bold]4[/font]-238"} or nil,
        name = uranium_fluoride_IV_238,
        subgroup = is_uranium_isotopes,
        icon = graphics_uranium_isotopes .. uranium_fluoride_IV_238 .. ".png",
        order = b_d
    },
    {
        localised_description = show_formula and {chemical_formula, "UO[font=default-tiny-bold]2[/font]-233"} or nil,
        name = uranium_oxide_IV_233,
        subgroup = is_uranium_isotopes,
        icon = graphics_uranium_isotopes .. uranium_oxide_IV_233 .. ".png",
        order = c_a
    },
    {
        localised_description = show_formula and {chemical_formula, "UO[font=default-tiny-bold]2[/font]-234"} or nil,
        name = uranium_oxide_IV_234,
        subgroup = is_uranium_isotopes,
        icon = graphics_uranium_isotopes .. uranium_oxide_IV_234 .. ".png",
        order = c_b
    },
    {
        localised_description = show_formula and {chemical_formula, "UO[font=default-tiny-bold]2[/font]-235"} or nil,
        name = uranium_oxide_IV_235,
        subgroup = is_uranium_isotopes,
        icon = graphics_uranium_isotopes .. uranium_oxide_IV_235 .. ".png",
        order = c_c
    },
    {
        localised_description = show_formula and {chemical_formula, "UO[font=default-tiny-bold]2[/font]-238"} or nil,
        name = uranium_oxide_IV_238,
        subgroup = is_uranium_isotopes,
        icon = graphics_uranium_isotopes .. uranium_oxide_IV_238 .. ".png",
        order = c_d
    },
    {
        localised_description = show_formula and {chemical_formula, "PuO[font=default-tiny-bold]2[/font]-239"} or nil,
        name = plutonium_oxide_IV_239,
        subgroup = is_uranium_isotopes,
        icon = graphics_uranium_isotopes .. plutonium_oxide_IV_239 .. ".png",
        order = d_b
    },
    {
        localised_description = show_formula and {chemical_formula, "AmO[font=default-tiny-bold]2[/font]-241"} or nil,
        name = americium_oxide_IV_241,
        subgroup = is_uranium_isotopes,
        icon = graphics_uranium_isotopes .. americium_oxide_IV_241 .. ".png",
        order = d_c
    },
    {
        localised_description = show_formula and {chemical_formula, "CmO[font=default-tiny-bold]2[/font]-245"} or nil,
        name = curium_oxide_IV_245,
        subgroup = is_uranium_isotopes,
        icon = graphics_uranium_isotopes .. curium_oxide_IV_245 .. ".png",
        order = d_d
    },
    -- CASTING
    {
        localised_description = show_formula and {chemical_formula, "U-238"} or nil,
        name = uranium_238_roll,
        subgroup = is_uranium_casting,
        icon = graphics_uranium .. uranium_238_roll .. ".png",
        order = b
    },
    {
        localised_description = show_formula and {chemical_formula, "U-238"} or nil,
        name = uranium_238_plate,
        subgroup = is_uranium_casting,
        icon = graphics_uranium .. uranium_238_plate .. ".png",
        order = c
    }
})

-- FLUID
uranium_fluoride_VI_gas = "uranium-fluoride-VI-gas"
uranyl_sulfate_solution = "uranyl-sulfate-solution"
uranium_fluoride_VI_234_gas = "uranium-fluoride-VI-234-gas"
uranium_fluoride_VI_235_gas = "uranium-fluoride-VI-235-gas"
uranium_fluoride_VI_238_gas = "uranium-fluoride-VI-238-gas"
uranium_238_molten = "uranium-238-molten"
TIMSABA.functions.create_fluids
({
    {
        localised_description = show_formula and {chemical_formula, "UF[font=default-tiny-bold]6[/font]"} or nil,
        name = uranium_fluoride_VI_gas,
        subgroup = is_uranium_chemistry,
        icon = graphics_uranium .. uranium_fluoride_VI_gas .. ".png",
        order = c,
        base_color = TIMSABA.functions.fluid_color("UF6"),
        flow_color = TIMSABA.functions.flow_color("UF6")
    },
    {
        localised_description = show_formula and {chemical_formula, "UO[font=default-tiny-bold]2[/font]SO[font=default-tiny-bold]4(aq)[/font]"} or nil,
        name = uranyl_sulfate_solution,
        subgroup = is_uranium_chemistry,
        icon = graphics_uranium .. uranyl_sulfate_solution .. ".png",
        order = d,
        base_color = TIMSABA.functions.fluid_color("UO2SO4Wp"),
        flow_color = TIMSABA.functions.flow_color("UO2SO4Wp")
    },
    -- ISOTOPES
    {
        localised_description = show_formula and {chemical_formula, "UF[font=default-tiny-bold]6[/font]-234"} or nil,
        name = uranium_fluoride_VI_234_gas,
        subgroup = is_uranium_isotopes,
        icon = graphics_uranium_isotopes .. uranium_fluoride_VI_234_gas .. ".png",
        order = a_b,
        base_color = TIMSABA.functions.fluid_color("UF6"),
        flow_color = TIMSABA.functions.flow_color("UF6")
    },
    {
        localised_description = show_formula and {chemical_formula, "UF[font=default-tiny-bold]6[/font]-235"} or nil,
        name = uranium_fluoride_VI_235_gas,
        subgroup = is_uranium_isotopes,
        icon = graphics_uranium_isotopes .. uranium_fluoride_VI_235_gas .. ".png",
        order = a_c,
        base_color = TIMSABA.functions.fluid_color("UF6"),
        flow_color = TIMSABA.functions.flow_color("UF6")
    },
    {
        localised_description = show_formula and {chemical_formula, "UF[font=default-tiny-bold]6[/font]-238"} or nil,
        name = uranium_fluoride_VI_238_gas,
        subgroup = is_uranium_isotopes,
        icon = graphics_uranium_isotopes .. uranium_fluoride_VI_238_gas .. ".png",
        order = a_d,
        base_color = TIMSABA.functions.fluid_color("UF6"),
        flow_color = TIMSABA.functions.flow_color("UF6")
    },
    -- CASTING
    {
        localised_description = show_formula and {chemical_formula, "U-238"} or nil,
        name = uranium_238_molten,
        subgroup = is_uranium_casting,
        icon = graphics_uranium .. uranium_238_molten .. ".png",
        order = a,
        base_color = TIMSABA.functions.fluid_color("UUU"),
        flow_color = TIMSABA.functions.flow_color("UUU")
    }
})
TIMSABA.barreling.add_gas(uranium_fluoride_VI_gas)
TIMSABA.barreling.add_dangerous_fluid(uranyl_sulfate_solution)

-- RECIPE
uranium_fluoride_IV_2 = uranium_fluoride_IV .. "-2"
uranium_fluoride_IV_3 = uranium_fluoride_IV .. "-3"
uranium_238_roll_2 = uranium_238_roll .. "-2"
uranium_238_plate_2 = uranium_238_plate .. "-2"
TIMSABA.functions.create_recipes
({
    -- SMELTING
    {
        name = uranium_processed,
        categories = {angels_processed_pressing_3},
        subgroup = is_uranium,
        icons = TWO_I(uranium_ore, uranium_processed),
        order = b,
        ingredients = {{type = item, name = uranium_ore, amount = 4}},
        results = {{type = item, name = uranium_processed, amount = 4}},
        main_product = uranium_processed,
        crafting_machine_tint = TIMSABA.functions.get_element_recipe_tint("U")
    },
    {
        name = uranium_pellet,
        categories = {angels_pellet_pressing_3},
        subgroup = is_uranium,
        icons = TWO_I(uranium_processed, uranium_pellet),
        order = c,
        ingredients = {{type = item, name = uranium_processed, amount = 4}},
        results = {{type = item, name = uranium_pellet, amount = 4}},
        main_product = uranium_pellet
    },
    {
        name = uranium_235,
        categories = {angels_blast_smelting_4},
        subgroup = is_uranium,
        icons = TWO_D_I(uranium_fluoride_IV_235, magnesium_powder, uranium_235, magnesium_fluoride),
        order = f,
        allow_quality = true,
        energy_required = 8, -- UF₄-235(s) + 2Mg(s) --> U-235(s) + 2MgF₂(g)
        ingredients =
        {
            {type = item, name = uranium_fluoride_IV_235, amount = 16},
            {type = item, name = magnesium_powder, amount = 32}
        },
        results =
        {
            {type = item, name = uranium_235, amount = 16},
            {type = item, name = magnesium_fluoride, amount = 16} -- 32
        },
        main_product = uranium_235
    },
    {
        name = uranium_238,
        categories = {angels_blast_smelting_4},
        subgroup = is_uranium,
        icons = TWO_D_I(uranium_fluoride_IV_238, magnesium_powder, uranium_238, magnesium_fluoride),
        order = g,
        allow_quality = true,
        energy_required = 8, -- UF₄-238(s) + 2Mg(s) --> U-238(s) + 2MgF₂(g)
        ingredients =
        {
            {type = item, name = uranium_fluoride_IV_238, amount = 16},
            {type = item, name = magnesium_powder, amount = 32}
        },
        results =
        {
            {type = item, name = uranium_238, amount = 16},
            {type = item, name = magnesium_fluoride, amount = 16} -- 32
        },
        main_product = uranium_238
    },
    -- CHEMISTRY
    {
        name = uranium_oxide_IV,
        categories = {angels_blast_smelting_3},
        subgroup = is_uranium_chemistry,
        icons = THREE_I(uranium_ore, oxygen_angels, uranium_oxide_IV),
        order = a,
        energy_required = 8, -- U(ore) + O₂(g) --> UO₂(s)
        ingredients =
        {
            {type = item, name = uranium_ore, amount = 32},
            {type = fluid, name = oxygen_angels, amount = 240}
        },
        results = {{type = item, name = uranium_oxide_IV, amount = 16}},
        main_product = uranium_oxide_IV
    },
    {
        name = uranium_fluoride_IV,
        categories = {angels_chemical_smelting_2},
        subgroup = is_uranium_chemistry,
        icons = TWO_D_I(uranium_oxide_IV, hydrogen_fluoride_angels, uranium_fluoride_IV, steam),
        order = b,
        energy_required = 8, -- UO₂(s) + 4HF(g) --> UF₄(s) + 2H₂O(g)
        ingredients =
        {
            {type = item, name = uranium_oxide_IV, amount = 16},
            {type = fluid, name = hydrogen_fluoride_angels, amount = 960}
        },
        results =
        {
            {type = item, name = uranium_fluoride_IV, amount = 16},
            {type = fluid, name = steam, amount = 240} -- 480
        },
        main_product = uranium_fluoride_IV
    },
    {
        localised_name = {"item-name." .. uranium_fluoride_IV},
        name = uranium_fluoride_IV_2,
        categories = {angels_chemical_smelting_3},
        subgroup = is_uranium_chemistry,
        icons = THREE_D_I(uranium_oxide_VI, hydrogen_angels, hydrogen_fluoride_angels, uranium_fluoride_VI_gas, nil, steam),
        order = b_a,
        energy_required = 8, -- UO₃(s) + H₂(g) + 4HF(g) --> UF₄(s) + 3H₂O(g)
        ingredients =
        {
            {type = item, name = uranium_oxide_VI, amount = 16},
            {type = fluid, name = hydrogen_angels, amount = 240},
            {type = fluid, name = hydrogen_fluoride_angels, amount = 960}
        },
        results =
        {
            {type = item, name = uranium_fluoride_IV, amount = 16},
            {type = fluid, name = steam, amount = 480} -- 720
        },
        main_product = uranium_fluoride_IV
    },
    {
        localised_name = {"item-name." .. uranium_fluoride_IV},
        name = uranium_fluoride_IV_3,
        categories = {angels_chemical_smelting_4},
        subgroup = is_uranium_chemistry,
        icons = TWO_D_I(uranium_pellet, hydrogen_fluoride_angels, uranium_fluoride_IV, steam),
        order = b_b,
        energy_required = 8, -- U(s) + 4HF(g) --> UF₆(g) + 2H₂O(g)
        ingredients =
        {
            {type = item, name = uranium_pellet, amount = 8},
            {type = fluid, name = hydrogen_fluoride_angels, amount = 720}
        },
        results =
        {
            {type = item, name = uranium_fluoride_IV, amount = 16},
            {type = fluid, name = steam, amount = 240} -- 480
        },
        main_product = uranium_fluoride_IV
    },
    {
        name = uranium_fluoride_VI_gas,
        categories = {angels_chemical_smelting_2},
        subgroup = is_uranium_chemistry,
        icons = TWO_D_I(uranium_fluoride_IV, hydrogen_fluoride_angels, uranium_fluoride_VI_gas, hydrogen_angels),
        order = c,
        energy_required = 8, -- UF₄(s) + 2HF(g) --> UF₆(g) + H₂(g)
        ingredients =
        {
            {type = item, name = uranium_fluoride_IV, amount = 16},
            {type = fluid, name = hydrogen_fluoride_angels, amount = 480}
        },
        results =
        {
            {type = fluid, name = uranium_fluoride_VI_gas, amount = 240},
            {type = fluid, name = hydrogen_angels, amount = 120} -- 240
        },
        main_product = uranium_fluoride_VI_gas
    },
    {
        name = uranyl_sulfate_solution,
        categories = {angels_chemical_smelting_3},
        subgroup = is_uranium_chemistry,
        icons = THREE_D_I(uranium_processed, oxygen_angels, sulfuric_acid_angels, uranyl_sulfate_solution),
        order = d,
        energy_required = 8, -- 2U(s) + 3O₂(g) + 2H₂SO₄(l) --> 2UO₂SO₄(aq)
        ingredients =
        {
            {type = item, name = uranium_processed, amount = 16},
            {type = fluid, name = oxygen_angels, amount = 360},
            {type = fluid, name = sulfuric_acid_angels, amount = 240}
        },
        results = {{type = fluid, name = uranyl_sulfate_solution, amount = 240}},
        main_product = uranyl_sulfate_solution
    },
    {
        name = ammonium_diuranate,
        categories = {angels_advanced_chemistry},
        subgroup = is_uranium_chemistry,
        icons = THREE_D_I(uranyl_sulfate_solution, ammonia_angels, water_purified_angels, ammonium_diuranate, nil, ammonium_sulfate_solution),
        order = e,
        energy_required = 8, -- 2UO₂SO₄(aq) + 6NH₃(g) + 3H₂O(l) --> (NH₄)₂U₂O₇(s) + 2(NH₄)₂SO₄(aq)
        ingredients =
        {
            {type = fluid, name = uranyl_sulfate_solution, amount = 240},
            {type = fluid, name = ammonia_angels, amount = 720},
            {type = fluid, name = water_purified_angels, amount = 360}
        },
        results =
        {
            {type = item, name = ammonium_diuranate, amount = 8},
            {type = fluid, name = ammonium_sulfate_solution, amount = 120} -- 240
        },
        main_product = ammonium_diuranate
    },
    {
        name = uranium_oxide_VI,
        categories = {angels_blast_smelting_4},
        subgroup = is_uranium_chemistry,
        icons = THREE_D_I(ammonium_diuranate, nil, nil, uranium_oxide_VI, ammonia_angels, steam),
        order = f,
        energy_required = 8, -- (NH₄)₂U₂O₇(s) --> 2UO₃(s) + 2NH₃(g) + H₂O(g)
        ingredients = {{type = item, name = ammonium_diuranate, amount = 8}},
        results =
        {
            {type = item, name = uranium_oxide_VI, amount = 16},
            {type = fluid, name = ammonia_angels, amount = 120}, -- 240
            {type = fluid, name = steam, amount = 60} -- 120
        },
        main_product = uranium_oxide_VI
    },
    -- CASTING
    {
        name = uranium_238_molten,
        categories = {angels_induction_smelting_3},
        subgroup = is_uranium_casting,
        icons = TWO_I(uranium_238, uranium_238_molten),
        order = a,
        energy_required = 8, -- U-238 --> U-238(molten)
        ingredients = {{type = item, name = uranium_238, amount = 16}},
        results = {{type = fluid, name = uranium_238_molten, amount = 240}},
        main_product = uranium_238_molten
    },
    {
        name = uranium_238_roll,
        categories = {angels_strand_casting_3},
        subgroup = is_uranium_casting,
        icons = TWO_I(uranium_238_molten, uranium_238_roll, number_1),
        order = b,
        energy_required = 8,
        ingredients =
        {
            {type = fluid, name = uranium_238_molten, amount = 240},
            {type = fluid, name = water_purified_angels, amount = 240}
        },
        results =
        {
            {type = item, name = uranium_238_roll, amount = 8},
            {type = fluid, name = steam, amount = 120} -- 240
        },
        main_product = uranium_238_roll
    },
    {
        localised_name = {"item-name." .. uranium_238_roll},
        name = uranium_238_roll_2,
        categories = {angels_strand_casting_4},
        subgroup = is_uranium_casting,
        icons = TWO_I(uranium_238_molten, uranium_238_roll, number_2),
        order = b_a,
        energy_required = 8,
        ingredients =
        {
            {type = fluid, name = uranium_238_molten, amount = 240},
            {type = fluid, name = coolant, amount = 240}
        },
        results =
        {
            {type = item, name = uranium_238_roll, amount = 16},
            {type = fluid, name = coolant_hot, amount = 120, temperature = 300} -- 240
        },
        main_product = uranium_238_roll
    },
    {
        name = uranium_238_plate,
        categories = {angels_casting_3},
        subgroup = is_uranium_casting,
        icons = TWO_I(uranium_238_molten, uranium_238_plate),
        order = c,
        allow_productivity = true,
        allow_quality = true,
        ingredients = {{type = fluid, name = uranium_238_molten, amount = 60}},
        results = {{type = item, name = uranium_238_plate, amount = 4}},
        main_product = uranium_238_plate
    },
    {
        localised_name = {"item-name." .. uranium_238_plate},
        name = uranium_238_plate_2,
        categories = {advanced_crafting},
        subgroup = is_uranium_casting,
        icons = TWO_I(uranium_238_roll, uranium_238_plate),
        order = c_a,
        allow_productivity = true,
        allow_quality = true,
        ingredients = {{type = item, name = uranium_238_roll, amount = 1}},
        results = {{type = item, name = uranium_238_plate, amount = 4}},
        main_product = uranium_238_plate
    }
})

-- URANIUM ISOTOPES
TIMSABA.functions.create_recipes
({
    {
        name = uranium_fluoride_IV_234,
        categories = {angels_chemical_smelting_2},
        subgroup = is_uranium_isotopes,
        icons = TWO_D_I(uranium_fluoride_VI_234_gas, hydrogen_angels, uranium_fluoride_IV_234, hydrogen_fluoride_angels),
        order = b_b,
        allow_quality = true,
        energy_required = 8, -- UF₆-234(g) + H₂(g) --> UF₄-234(s) + 2HF(g)
        ingredients =
        {
            {type = fluid, name = uranium_fluoride_VI_234_gas, amount = 240},
            {type = fluid, name = hydrogen_angels, amount = 240}
        },
        results =
        {
            {type = item, name = uranium_fluoride_IV_234, amount = 16},
            {type = fluid, name = hydrogen_fluoride_angels, amount = 240} -- 480
        },
        main_product = uranium_fluoride_IV_234
    },
    {
        name = uranium_fluoride_IV_235,
        categories = {angels_chemical_smelting_2},
        subgroup = is_uranium_isotopes,
        icons = TWO_D_I(uranium_fluoride_VI_235_gas, hydrogen_angels, uranium_fluoride_IV_235, hydrogen_fluoride_angels),
        order = b_c,
        allow_quality = true,
        energy_required = 8, -- UF₆-235(g) + H₂(g) --> UF₄-235(s) + 2HF(g)
        ingredients =
        {
            {type = fluid, name = uranium_fluoride_VI_235_gas, amount = 240},
            {type = fluid, name = hydrogen_angels, amount = 240}
        },
        results =
        {
            {type = item, name = uranium_fluoride_IV_235, amount = 16},
            {type = fluid, name = hydrogen_fluoride_angels, amount = 240} -- 480
        },
        main_product = uranium_fluoride_IV_235
    },
    {
        name = uranium_fluoride_IV_238,
        categories = {angels_chemical_smelting_2},
        subgroup = is_uranium_isotopes,
        icons = TWO_D_I(uranium_fluoride_VI_238_gas, hydrogen_angels, uranium_fluoride_IV_238, hydrogen_fluoride_angels),
        order = b_d,
        allow_quality = true,
        energy_required = 8, -- UF₆-238(g) + H₂(g) --> UF₄-238(s) + 2HF(g)
        ingredients =
        {
            {type = fluid, name = uranium_fluoride_VI_238_gas, amount = 240},
            {type = fluid, name = hydrogen_angels, amount = 240}
        },
        results =
        {
            {type = item, name = uranium_fluoride_IV_238, amount = 16},
            {type = fluid, name = hydrogen_fluoride_angels, amount = 240} -- 480
        },
        main_product = uranium_fluoride_IV_238
    },
    {
        name = uranium_oxide_IV_233,
        categories = {angels_blast_smelting_4},
        subgroup = is_uranium_isotopes,
        icons = THREE_I(uranium_233, oxygen_angels, uranium_oxide_IV_233),
        order = c_a,
        allow_quality = true,
        energy_required = 8, -- U-233(s) + O₂(g) --> UO₂-233(s)
        ingredients =
        {
            {type = item, name = uranium_233, amount = 16},
            {type = fluid, name = oxygen_angels, amount = 480}
        },
        results = {{type = item, name = uranium_oxide_IV_233, amount = 16}},
        main_product = uranium_oxide_IV_233
    },
    {
        name = uranium_oxide_IV_234,
        categories = {angels_chemical_smelting_2},
        subgroup = is_uranium_isotopes,
        icons = TWO_D_I(uranium_fluoride_IV_234, steam, uranium_oxide_IV_234, hydrogen_fluoride_angels),
        order = c_b,
        allow_quality = true,
        energy_required = 8, -- UF₄-234(s) + 2H₂O(g) --> UO₂-234(s) + 4HF(g)
        ingredients =
        {
            {type = item, name = uranium_fluoride_IV_234, amount = 16},
            {type = fluid, name = steam, amount = 480}
        },
        results =
        {
            {type = item, name = uranium_oxide_IV_234, amount = 16},
            {type = fluid, name = hydrogen_fluoride_angels, amount = 480} -- 960
        },
        main_product = uranium_oxide_IV_234
    },
    {
        name = uranium_oxide_IV_235,
        categories = {angels_chemical_smelting_2},
        subgroup = is_uranium_isotopes,
        icons = TWO_D_I(uranium_fluoride_IV_235, steam, uranium_oxide_IV_235, hydrogen_fluoride_angels),
        order = c_c,
        allow_quality = true,
        energy_required = 8, -- UF₄-235(s) + 2H₂O(g) --> UO₂-235(s) + 4HF(g)
        ingredients =
        {
            {type = item, name = uranium_fluoride_IV_235, amount = 16},
            {type = fluid, name = steam, amount = 480}
        },
        results =
        {
            {type = item, name = uranium_oxide_IV_235, amount = 16},
            {type = fluid, name = hydrogen_fluoride_angels, amount = 480} -- 960
        },
        main_product = uranium_oxide_IV_235
    },
    {
        name = uranium_oxide_IV_238,
        categories = {angels_chemical_smelting_2},
        subgroup = is_uranium_isotopes,
        icons = TWO_D_I(uranium_fluoride_IV_238, steam, uranium_oxide_IV_238, hydrogen_fluoride_angels),
        order = c_d,
        allow_quality = true,
        energy_required = 8, -- UF₄-238(s) + 2H₂O(g) --> UO₂-238(s) + 4HF(g)
        ingredients =
        {
            {type = item, name = uranium_fluoride_IV_238, amount = 16},
            {type = fluid, name = steam, amount = 480}
        },
        results =
        {
            {type = item, name = uranium_oxide_IV_238, amount = 16},
            {type = fluid, name = hydrogen_fluoride_angels, amount = 480} -- 960
        },
        main_product = uranium_oxide_IV_238
    },
    {
        name = plutonium_oxide_IV_239,
        categories = {angels_blast_smelting_4},
        subgroup = is_uranium_isotopes,
        icons = THREE_I(plutonium_239_bob, oxygen_angels, plutonium_oxide_IV_239),
        order = d_b,
        allow_quality = true,
        energy_required = 8, -- Pu-239(s) + O₂(g) --> PuO₂-239(s)
        ingredients =
        {
            {type = item, name = plutonium_239_bob, amount = 16},
            {type = fluid, name = oxygen_angels, amount = 240}
        },
        results = {{type = item, name = plutonium_oxide_IV_239, amount = 16}},
        main_product = plutonium_oxide_IV_239
    },
    {
        name = americium_oxide_IV_241,
        categories = {angels_blast_smelting_4},
        subgroup = is_uranium_isotopes,
        icons = THREE_I(americium_241_angels, oxygen_angels, americium_oxide_IV_241),
        order = d_c,
        allow_quality = true,
        energy_required = 8, -- Am-241(s) + O₂(g) --> AmO₂-241(s)
        ingredients =
        {
            {type = item, name = americium_241_angels, amount = 16},
            {type = fluid, name = oxygen_angels, amount = 240}
        },
        results = {{type = item, name = americium_oxide_IV_241, amount = 16}},
        main_product = americium_oxide_IV_241
    },
    {
        name = curium_oxide_IV_245,
        categories = {angels_blast_smelting_4},
        subgroup = is_uranium_isotopes,
        icons = THREE_I(curium_245_angels, oxygen_angels, curium_oxide_IV_245),
        order = d_d,
        allow_quality = true,
        energy_required = 8, -- Cm-245(s) + O₂(g) --> CmO₂-245(s)
        ingredients =
        {
            {type = item, name = curium_245_angels, amount = 16},
            {type = fluid, name = oxygen_angels, amount = 240}
        },
        results = {{type = item, name = curium_oxide_IV_245, amount = 16}},
        main_product = curium_oxide_IV_245
    }
})