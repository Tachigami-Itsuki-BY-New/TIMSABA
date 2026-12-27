local graphics_potassium = "__TIMSABA-graphics__/graphics/icons/angels/petrochem/potassium/"

-- GROUPS
is_potassium = "is-potassium"
is_potassium_fluid = "is-potassium-fluid"
TIMSABA.functions.create_subgroups(ig_petrochem_refining,
{
    {name = is_potassium,       order = k},
    {name = is_potassium_fluid, order = k_a}
})

-- ITEM
carnallite = "carnallite"
potassium_chloride = "potassium-chloride"
potassium_hydroxide = "potassium-hydroxide"
potassium_chlorate = "potassium-chlorate"
potassium = "potassium"
potassium_peroxide = "potassium-peroxide"
potassium_oxide = "potassium-oxide"
potassium_iodide = "potassium-iodide"
TIMSABA.functions.create_items
({
    {
        localised_description = show_formula and {chemical_formula, "KCl*MgCl[font=default-tiny-bold]2[/font]"} or nil,
        name = carnallite,
        subgroup = is_potassium,
        icon = graphics_potassium .. carnallite .. ".png",
        pictures =
        {
            {filename = graphics_potassium .. carnallite .. "-1.png", width = 64, height = 64, scale = 0.5},
            {filename = graphics_potassium .. carnallite .. "-2.png", width = 64, height = 64, scale = 0.5},
            {filename = graphics_potassium .. carnallite .. "-3.png", width = 64, height = 64, scale = 0.5}
        },
        order = a
    },
    {
        localised_description = show_formula and {chemical_formula, "KCl"} or nil,
        name = potassium_chloride,
        subgroup = is_potassium,
        icon = graphics_potassium .. potassium_chloride .. ".png",
        order = b
    },
    {
        localised_description = show_formula and {chemical_formula, "KOH"} or nil,
        name = potassium_hydroxide,
        subgroup = is_potassium,
        icon = graphics_potassium .. potassium_hydroxide .. ".png",
        order = c
    },
    -- d potassium_hypochlorite
    {
        localised_description = show_formula and {chemical_formula, "KClO[font=default-tiny-bold]3[/font]"} or nil,
        name = potassium_chlorate,
        subgroup = is_potassium,
        icon = graphics_potassium .. potassium_chlorate .. ".png",
        order = e
    },
    -- f potassium_perchlorate
    -- g potassium_sulfate
    -- h potassium_nitrate
    -- i potassium_fluoride
    {
        localised_description = show_formula and {chemical_formula, "K"} or nil,
        name = potassium,
        subgroup = is_potassium,
        icon = graphics_potassium .. potassium .. ".png",
        order = j
    },
    {
        localised_description = show_formula and {chemical_formula, "K[font=default-tiny-bold]2[/font]O[font=default-tiny-bold]2[/font]"} or nil,
        name = potassium_peroxide,
        subgroup = is_potassium,
        icon = graphics_potassium .. potassium_peroxide .. ".png",
        order = k
    },
    {
        localised_description = show_formula and {chemical_formula, "K[font=default-tiny-bold]2[/font]O"} or nil,
        name = potassium_oxide,
        subgroup = is_potassium,
        icon = graphics_potassium .. potassium_oxide .. ".png",
        order = l
    },
    {
        localised_description = show_formula and {chemical_formula, "KI"} or nil,
        name = potassium_iodide,
        subgroup = is_potassium,
        icon = graphics_potassium .. potassium_iodide .. ".png",
        order = l
    }
})

-- FLUID
potassium_chloride_solution = "potassium-chloride-solution"
potassium_hydroxide_solution = "potassium-hydroxide-solution"
potassium_hypochlorite_solution = "potassium-hypochlorite-solution"
potassium_chlorate_solution = "potassium-chlorate-solution"
potassium_sulfate_solution = "potassium-sulfate-solution"
TIMSABA.functions.create_fluids
({
    {
        localised_description = show_formula and {chemical_formula, "KCl[font=default-tiny-bold](aq)[/font]"} or nil,
        name = potassium_chloride_solution,
        subgroup = is_potassium_fluid,
        icon = graphics_potassium .. potassium_chloride_solution .. ".png",
        order = b,
        base_color = TIMSABA.functions.fluid_color("KClWp"),
        flow_color = TIMSABA.functions.flow_color("KClWp")
    },
    {
        localised_description = show_formula and {chemical_formula, "KOH[font=default-tiny-bold](aq)[/font]"} or nil,
        name = potassium_hydroxide_solution,
        subgroup = is_potassium_fluid,
        icon = graphics_potassium .. potassium_hydroxide_solution .. ".png",
        order = c,
        base_color = TIMSABA.functions.fluid_color("KOHWp"),
        flow_color = TIMSABA.functions.flow_color("KOHWp")
    },
    {
        localised_description = show_formula and {chemical_formula, "KClO[font=default-tiny-bold](aq)[/font]"} or nil,
        name = potassium_hypochlorite_solution,
        subgroup = is_potassium_fluid,
        icon = graphics_potassium .. potassium_hypochlorite_solution .. ".png",
        order = d,
        base_color = TIMSABA.functions.fluid_color("KClOWp"),
        flow_color = TIMSABA.functions.flow_color("KClOWp")
    },
    {
        localised_description = show_formula and {chemical_formula, "KClO[font=default-tiny-bold]3(aq)[/font]"} or nil,
        name = potassium_chlorate_solution,
        subgroup = is_potassium_fluid,
        icon = graphics_potassium .. potassium_chlorate_solution .. ".png",
        order = e,
        base_color = angelsmods.functions.fluid_color("KClO3Wp"),
        flow_color = angelsmods.functions.flow_color("KClO3Wp")
    },
    -- f potassium_perchlorate_solution
    {
        localised_description = show_formula and {chemical_formula, "K[font=default-tiny-bold]2[/font]SO[font=default-tiny-bold]4(aq)[/font]"} or nil,
        name = potassium_sulfate_solution,
        subgroup = is_potassium_fluid,
        icon = graphics_potassium .. potassium_sulfate_solution .. ".png",
        order = g,
        base_color = TIMSABA.functions.fluid_color("K2SO4Wp"),
        flow_color = TIMSABA.functions.flow_color("K2SO4Wp")
    }
})
TIMSABA.barreling.add_dangerous_fluid(potassium_chloride_solution)
TIMSABA.barreling.add_dangerous_fluid(potassium_hydroxide_solution)
TIMSABA.barreling.add_dangerous_fluid(potassium_hypochlorite_solution)
TIMSABA.barreling.add_dangerous_fluid(potassium_chlorate_solution)
TIMSABA.barreling.add_dangerous_fluid(potassium_sulfate_solution)

-- RECIPE
carnallite_reprocessing = "carnallite-reprocessing"
TIMSABA.functions.create_recipes
({
    {
        name = potassium_hydroxide,
        categories = {angels_electrolysis},
        subgroup = is_potassium,
        icons = FOUR_R_I(potassium_chloride_solution, hydrogen_angels, potassium_hydroxide, chlorine_angels),
        order = c,
        energy_required = 8, -- 2KCl(aq) --> 2KOH(s) + H₂(g) + Cl₂(g)
        ingredients =
        {
            {type = fluid, name = potassium_chloride_solution, amount = 240},
            {type = item, name = graphite_electrode, amount = 1}
        },
        results =
        {
            {type = item, name = potassium_hydroxide, amount = 16},
            {type = fluid, name = hydrogen_angels, amount = 120},
            {type = fluid, name = chlorine_angels, amount = 120},
            {type = item, name = graphite_electrode, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = graphite_chips, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = potassium_hydroxide,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"KOH", "KClWp", "H2Cl2"})
    },
    {
        name = potassium_chlorate,
        categories = {chemistry},
        subgroup = is_potassium,
        icons = TWO_D_I(potassium_chlorate_solution, silica_gel, potassium_chlorate, moist_silica_gel),
        order = e,
        -- KClO₃(aq) + SiO₂(s) --> KClO₃(s) + SiO₂*H₂O(s)
        ingredients =
        {
            {type = fluid, name = potassium_chlorate_solution, amount = 60},
            {type = item, name = silica_gel, amount = 4}
        },
        results =
        {
            {type = item, name = potassium_chlorate, amount = 4},
            {type = item, name = moist_silica_gel, amount = 2} -- 4
        },
        main_product = potassium_chlorate,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"KClO3", "KClO3Wp", "SiO2", "SiO2Wp"})
    },
    {
        name = potassium,
        categories = {angels_electrolysis},
        subgroup = is_potassium,
        icons = FOUR_R_I(potassium_chloride, hydrogen_angels, potassium, oxygen_angels),
        order = j,
        energy_required = 8, -- 2KCl(aq) --> 2K(s) + H₂(g) + O₂(g) + 2HCl(g)
        ingredients =
        {
            {type = fluid, name = potassium_chloride_solution, amount = 240},
            {type = item, name = electrode, amount = 1}
        },
        results =
        {
            {type = item, name = potassium, amount = 16},
            {type = fluid, name = hydrogen_angels, amount = 120},
            {type = fluid, name = oxygen_angels, amount = 120},
            {type = fluid, name = hydrogen_chloride_angels, amount = 240},
            {type = item, name = electrode, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = electrode_used, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = potassium
    },
    {
        name = potassium_peroxide,
        categories = {chemistry},
        subgroup = is_potassium,
        icons = THREE_I(potassium, oxygen_angels, potassium_peroxide),
        order = k,
        -- 2K(s) + O₂(g) -NH₃(g)-> K₂O₂(s)
        ingredients =
        {
            {type = item, name = potassium, amount = 8},
            {type = fluid, name = oxygen_angels, amount = 60},
            {type = fluid, name = ammonia_angels, amount = 60}
        },
        results =
        {
            {type = item, name = potassium_peroxide, amount = 4},
            {type = fluid, name = ammonia_angels, amount = 30} -- 60
        },
        main_product = potassium_peroxide,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"K2O2", "KKK", "OOO"})
    },
    {
        name = potassium_oxide,
        categories = {smelting_filtering},
        subgroup = is_potassium,
        icons = THREE_I(potassium_peroxide, potassium, potassium_oxide),
        order = l,
        -- K₂O₂(s) + 2K(s) --> 2K₂O(s)
        ingredients =
        {
            {type = item, name = potassium_peroxide, amount = 2},
            {type = item, name = potassium, amount = 4}
        },
        results = {{type = item, name = potassium_oxide, amount = 4}},
        main_product = potassium_oxide
    },
    {
        name = potassium_iodide,
        categories = {chemistry},
        subgroup = is_potassium,
        icons = TWO_D_I(potassium, hydrogen_iodide_gas, potassium_iodide, hydrogen_angels),
        order = m,
        -- 2K(s) + 2HI(g) --> 2KI(s) + H₂(g)
        ingredients =
        {
            {type = item, name = potassium, amount = 4},
            {type = fluid, name = hydrogen_iodide_gas, amount = 60}
        },
        results =
        {
            {type = item, name = potassium_iodide, amount = 4},
            {type = fluid, name = hydrogen_angels, amount = 15} -- 30
        },
        main_product = potassium_iodide,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"KI", "KKK", "HI", "HHH"})
    },
    -- FLUID
    {
        name = carnallite_reprocessing,
        categories = {chemistry},
        subgroup = is_potassium_fluid,
        icons = TWO_D_I(carnallite, water_purified_angels, potassium_chloride_solution, magnesium_chloride_solution),
        order = a,
        -- (KCl * MgCl₂)(s) + 2H₂O(l) --> KCl(aq) + MgCl₂(aq)
        ingredients =
        {
            {type = item, name = carnallite, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 120}
        },
        results =
        {
            {type = fluid, name = potassium_chloride_solution, amount = 60},
            {type = fluid, name = magnesium_chloride_solution, amount = 60}
        },
        main_product = potassium_chloride_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"KClWp", "KClMgCl2", "WpWpWp", "MgCl2Wp"})
    },
    {
        name = potassium_chloride_solution,
        categories = {angels_liquifying},
        subgroup = is_potassium_fluid,
        icons = THREE_I(potassium_chloride, water_purified_angels, potassium_chloride_solution),
        order = b,
        -- KCl(s) + H₂O(l) --> KCl(aq)
        ingredients =
        {
            {type = item, name = potassium_chloride, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results = {{type = fluid, name = potassium_chloride_solution, amount = 60}},
        main_product = potassium_chloride_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"KClWp", "WpWpWp", "KCl"})
    },
    {
        name = potassium_hydroxide_solution,
        categories = {angels_liquifying},
        subgroup = is_potassium_fluid,
        icons = THREE_I(potassium_hydroxide, water_purified_angels, potassium_hydroxide_solution),
        order = c,
        -- KOH(s) + H₂O(l) --> KOH(aq)
        ingredients =
        {
            {type = item, name = potassium_hydroxide, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results = {{type = fluid, name = potassium_hydroxide_solution, amount = 60}},
        main_product = potassium_hydroxide_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"KOHWp", "WpWpWp", "KOH"})
    },
    {
        name = potassium_hypochlorite_solution,
        categories = {angels_advanced_chemistry},
        subgroup = is_potassium_fluid,
        icons = TWO_D_I(potassium_hydroxide_solution, chlorine_angels, potassium_hypochlorite_solution, potassium_chloride_solution),
        order = d,
        energy_required = 8, -- 2KOH(aq) + Cl₂(g) --> KClO(aq) + KCl(aq) + H₂O(l)
        ingredients =
        {
            {type = fluid, name = potassium_hydroxide_solution, amount = 240},
            {type = fluid, name = chlorine_angels, amount = 120},
        },
        results =
        {
            {type = fluid, name = potassium_hypochlorite_solution, amount = 120},
            {type = fluid, name = potassium_chloride_solution, amount = 60}, -- 120
            {type = fluid, name = water_purified_angels, amount = 60} -- 120
        },
        main_product = potassium_hypochlorite_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"KClOWp", "KOHWpCl2", "KClWp", "WpWpWp"})
    },
    {
        name = potassium_chlorate_solution,
        categories = {chemistry},
        subgroup = is_potassium_fluid,
        icons = THREE_R_I(potassium_hypochlorite_solution, potassium_chlorate_solution, potassium_chloride_solution),
        order = e,
        -- 3KClO(aq) --> KClO₃(aq) + 2KCl(aq)
        ingredients = {{type = fluid, name = potassium_hypochlorite_solution, amount = 90}},
        results =
        {
            {type = fluid, name = potassium_chlorate_solution, amount = 30},
            {type = fluid, name = potassium_chloride_solution, amount = 30} -- 60
        },
        main_product = potassium_chlorate_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"KClO3Wp", "KClOWp", nil, "KClWp"})
    }
})