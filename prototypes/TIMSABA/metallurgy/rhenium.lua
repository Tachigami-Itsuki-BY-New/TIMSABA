local graphics_rhenium = "__TIMSABA-graphics__/graphics/icons/angels/metallurgy/rhenium/"

-- GROUPS
local is_rhenium = "is-rhenium"
local is_rhenium_chemistry = "is-rhenium-chemistry"
TIMSABA.functions.create_subgroups(ig_smelting,
{
    {name = is_rhenium,           order = u},
    {name = is_rhenium_chemistry, order = u_a}
})

-- ITEM
rhenium_ore = "rhenium-ore"
rhenium_processed = "rhenium-processed"
rhenium_pellet = "rhenium-pellet"
rhenium_powder = "rhenium-powder"
rhenium_oxide_VI = "rhenium-oxide-VI"
rhenium_chloride_V = "rhenium-chloride-V"
rhenium_oxide_IV = "rhenium-oxide-IV"
potassium_perrhenate = "potassium-perrhenate"
ammonium_perrhenate = "ammonium-perrhenate"
TIMSABA.functions.create_items
({
    {
        localised_description = show_formula and {chemical_formula, "Re"} or nil,
        name = rhenium_ore,
        subgroup = is_rhenium,
        icon = graphics_rhenium .. rhenium_ore .. ".png",
        pictures =
        {
            {filename = graphics_rhenium .. rhenium_ore .. "-1.png", width = 64, height = 64, scale = 0.5},
            {filename = graphics_rhenium .. rhenium_ore .. "-2.png", width = 64, height = 64, scale = 0.5},
            {filename = graphics_rhenium .. rhenium_ore .. "-3.png", width = 64, height = 64, scale = 0.5}
        },
        order = a
    },
    {
        localised_description = show_formula and {chemical_formula, "Re"} or nil,
        name = rhenium_processed,
        subgroup = is_rhenium,
        icon = graphics_rhenium .. rhenium_processed .. ".png",
        order = b
    },
    {
        localised_description = show_formula and {chemical_formula, "Re"} or nil,
        name = rhenium_pellet,
        subgroup = is_rhenium,
        icon = graphics_rhenium .. rhenium_pellet .. ".png",
        order = c
    },
    {
        localised_description = show_formula and {chemical_formula, "Re"} or nil,
        name = rhenium_powder,
        subgroup = is_rhenium,
        icon = graphics_rhenium .. rhenium_powder .. ".png",
        order = d
    },
    -- CHEMISTRY
    {
        localised_description = show_formula and {chemical_formula, "ReO[font=default-tiny-bold]3[/font]"} or nil,
        name = rhenium_oxide_VI,
        subgroup = is_rhenium_chemistry,
        icon = graphics_rhenium .. rhenium_oxide_VI .. ".png",
        order = a
    },
    {
        localised_description = show_formula and {chemical_formula, "ReCl[font=default-tiny-bold]5[/font]"} or nil,
        name = rhenium_chloride_V,
        subgroup = is_rhenium_chemistry,
        icon = graphics_rhenium .. rhenium_chloride_V .. ".png",
        order = b
    },
    {
        localised_description = show_formula and {chemical_formula, "ReO[font=default-tiny-bold]2[/font]"} or nil,
        name = rhenium_oxide_IV,
        subgroup = is_rhenium_chemistry,
        icon = graphics_rhenium .. rhenium_oxide_IV .. ".png",
        order = c
    },
    {
        localised_description = show_formula and {chemical_formula, "KReO[font=default-tiny-bold]4[/font]"} or nil,
        name = potassium_perrhenate,
        subgroup = is_rhenium_chemistry,
        icon = graphics_rhenium .. potassium_perrhenate .. ".png",
        order = e
    },
    {
        localised_description = show_formula and {chemical_formula, "NH[font=default-tiny-bold]4[/font]ReO[font=default-tiny-bold]4[/font]"} or nil,
        name = ammonium_perrhenate,
        subgroup = is_rhenium_chemistry,
        icon = graphics_rhenium .. ammonium_perrhenate .. ".png",
        order = g
    }
    -- CASTING
})

-- FLUID
potassium_perrhenate_solution = "potassium-perrhenate-solution"
rhenium_acid = "rhenium-acid-solution"
TIMSABA.functions.create_fluids
({
    {
        localised_description = show_formula and {chemical_formula, "KReO[font=default-tiny-bold]4(aq)[/font]"} or nil,
        name = potassium_perrhenate_solution,
        subgroup = is_rhenium_chemistry,
        icon = graphics_rhenium .. potassium_perrhenate_solution .. ".png",
        order = d,
        base_color = angelsmods.functions.fluid_color("KReO4Wp"),
        flow_color = angelsmods.functions.flow_color("KReO4Wp")
    },
    {
        localised_description = show_formula and {chemical_formula, "HReO[font=default-tiny-bold]4(aq)[/font]"} or nil,
        name = rhenium_acid,
        subgroup = is_rhenium_chemistry,
        icon = graphics_rhenium .. rhenium_acid .. ".png",
        order = f,
        base_color = angelsmods.functions.fluid_color("HReO4Wp"),
        flow_color = angelsmods.functions.flow_color("HReO4Wp")
    }
})
TIMSABA.barreling.add_dangerous_fluid(potassium_perrhenate_solution)
TIMSABA.barreling.add_dangerous_fluid(rhenium_acid)

-- RECIPE
rhenium_powder_2 = rhenium_powder .. "-2"
rhenium_powder_3 = rhenium_powder .. "-3"
rhenium_oxide_VI_2 = rhenium_oxide_VI .. "-2"
TIMSABA.functions.create_recipes
({
    {
        name = rhenium_processed,
        categories = {angels_processed_pressing_4},
        subgroup = is_rhenium,
        icons = TWO_I(rhenium_ore, rhenium_processed),
        order = b,
        ingredients = {{type = item, name = rhenium_ore, amount = 4}},
        results = {{type = item, name = rhenium_processed, amount = 4}},
        main_product = rhenium_processed,
        crafting_machine_tint = TIMSABA.functions.get_element_recipe_tint("Rh")
    },
    {
        name = rhenium_pellet,
        categories = {angels_pellet_pressing_4},
        subgroup = is_rhenium,
        icons = TWO_I(rhenium_processed, rhenium_pellet),
        order = c,
        ingredients = {{type = item, name = rhenium_processed, amount = 4}},
        results = {{type = item, name = rhenium_pellet, amount = 4}},
        main_product = rhenium_pellet
    },
    {
        name = rhenium_powder,
        categories = {angels_blast_smelting_4},
        subgroup = is_rhenium,
        icons = TWO_D_I(rhenium_oxide_VI, hydrogen_angels, rhenium_powder, steam),
        order = d,
        energy_required = 8, -- ReO₃(s) + 3H₂(g) --> Re(s) + 3H₂O(g)
        ingredients =
        {
            {type = item, name = rhenium_oxide_VI, amount = 16},
            {type = fluid, name = hydrogen_angels, amount = 720}
        },
        results =
        {
            {type = item, name = rhenium_powder, amount = 16},
            {type = fluid, name = steam, amount = 480} -- 720
        },
        main_product = rhenium_powder
    },
    {
        localised_name = {"item-name." .. rhenium_powder},
        name = rhenium_powder_2,
        categories = {angels_blast_smelting_4},
        subgroup = is_rhenium,
        icons = THREE_D_I(potassium_perrhenate, nil, hydrogen_angels, rhenium_powder, potassium_hydroxide, steam),
        order = d_a,
        energy_required = 8, -- 2KReO₄(s) + 7H₂(g) --> 2Re(s) + 2KOH(s) + 6H₂O(g)
        ingredients =
        {
            {type = item, name = potassium_perrhenate, amount = 16},
            {type = fluid, name = hydrogen_angels, amount = 840}
        },
        results =
        {
            {type = item, name = rhenium_powder, amount = 16},
            {type = item, name = potassium_hydroxide, amount = 8}, -- 16
            {type = fluid, name = steam, amount = 480} -- 720
        },
        main_product = rhenium_powder
    },
    {
        localised_name = {"item-name." .. rhenium_powder},
        name = rhenium_powder_3,
        categories = {angels_blast_smelting_4},
        subgroup = is_rhenium,
        icons = THREE_D_I(ammonium_perrhenate, nil, hydrogen_angels, rhenium_powder, nitrogen_angels, steam),
        order = d_b,
        energy_required = 8, -- 2NH₄ReO₄(s) + 4H₂(g) --> 2Re(s) + N₂(g) + 8H₂O(g)
        ingredients =
        {
            {type = item, name = ammonium_perrhenate, amount = 16},
            {type = fluid, name = hydrogen_angels, amount = 480}
        },
        results =
        {
            {type = item, name = rhenium_powder, amount = 16},
            {type = fluid, name = nitrogen_angels, amount = 60}, -- 120
            {type = fluid, name = steam, amount = 480} -- 960
        },
        main_product = rhenium_powder
    },
    -- CHEMISTRY
    {
        name = rhenium_oxide_VI,
        categories = {angels_blast_smelting_4},
        subgroup = is_rhenium_chemistry,
        icons = THREE_I(rhenium_ore, oxygen_angels, rhenium_oxide_VI),
        order = a,
        energy_required = 8, -- Re(s) + O₂(g) --> ReO₃(s)
        ingredients =
        {
            {type = item, name = rhenium_ore, amount = 32},
            {type = fluid, name = oxygen_angels, amount = 240}
        },
        results = {{type = item, name = rhenium_oxide_VI, amount = 16}},
        main_product = rhenium_oxide_VI
    },
    {
        localised_name = {"item-name." .. rhenium_oxide_VI},
        name = rhenium_oxide_VI_2,
        categories = {angels_blast_smelting_4},
        subgroup = is_rhenium_chemistry,
        icons = THREE_I(rhenium_oxide_IV, oxygen_angels, rhenium_oxide_VI),
        order = a_a,
        energy_required = 8, -- 2ReO₂(s) + O₂(g) --> 2ReO₃(s)
        ingredients =
        {
            {type = item, name = rhenium_oxide_IV, amount = 16},
            {type = fluid, name = oxygen_angels, amount = 120}
        },
        results = {{type = item, name = rhenium_oxide_VI, amount = 16}},
        main_product = rhenium_oxide_VI
    },
    {
        name = rhenium_chloride_V,
        categories = {angels_chemical_smelting_4},
        subgroup = is_rhenium_chemistry,
        icons = THREE_I(rhenium_processed, chlorine_angels, rhenium_oxide_VI),
        order = b,
        energy_required = 8, -- 2Re(s) + 5Cl₂(g) --> 2ReCl₅(s)
        ingredients =
        {
            {type = item, name = rhenium_processed, amount = 16},
            {type = fluid, name = chlorine_angels, amount = 600}
        },
        results = {{type = item, name = rhenium_chloride_V, amount = 16}},
        main_product = rhenium_chloride_V
    },
    {
        name = rhenium_oxide_IV,
        categories = {angels_advanced_chemistry},
        subgroup = is_rhenium_chemistry,
        icons = FOUR_THREE_R_I(rhenium_chloride_V, nil, potassium_hydroxide_solution, rhenium_oxide_IV, potassium_perrhenate_solution, potassium_chloride_solution, water_purified_angels),
        order = c,
        energy_required = 12, -- 3ReCl₅(s) + 16KOH(aq) --> 2ReO₂(s) + KReO₄(aq) + 15KCl(aq) + 8H₂O(l)
        ingredients =
        {
            {type = item, name = rhenium_chloride_V, amount = 24},
            {type = fluid, name = potassium_hydroxide_solution, amount = 1920}
        },
        results =
        {
            {type = item, name = rhenium_oxide_IV, amount = 16},
            {type = fluid, name = potassium_perrhenate_solution, amount = 120},
            {type = fluid, name = potassium_chloride_solution, amount = 960}, -- 1800
            {type = fluid, name = water_purified_angels, amount = 480} -- 840
        },
        main_product = rhenium_oxide_IV
    },
    {
        name = potassium_perrhenate,
        categories = {angels_chemical_smelting_4},
        subgroup = is_rhenium_chemistry,
        icons = TWO_D_I(potassium_perrhenate_solution, silica_gel, potassium_perrhenate, moist_silica_gel),
        order = e,
        energy_required = 8, -- KReO₄(aq) + SiO₂(s) --> KReO₄(s) + SiO₂*H₂O(s)
        ingredients =
        {
            {type = fluid, name = potassium_perrhenate_solution, amount = 240},
            {type = item, name = silica_gel, amount = 16}
        },
        results =
        {
            {type = item, name = potassium_perrhenate, amount = 16},
            {type = item, name = moist_silica_gel, amount = 8} -- 16
        },
        main_product = potassium_perrhenate
    },
    {
        name = rhenium_acid,
        categories = {angels_advanced_chemistry},
        subgroup = is_rhenium_chemistry,
        icons = THREE_D_I(rhenium_pellet, nil, nitric_acid_angels, rhenium_acid, nitrogen_oxide_IV_angels, water_purified_angels),
        order = f,
        energy_required = 8, -- Re(s) + 7HNO₃(l) --> HReO₄(aq) + 7NO₂(g) + 3H₂O(l)
        ingredients =
        {
            {type = item, name = rhenium_pellet, amount = 8},
            {type = fluid, name = nitric_acid_angels, amount = 1680}
        },
        results =
        {
            {type = fluid, name = rhenium_acid, amount = 240},
            {type = fluid, name = nitrogen_oxide_IV_angels, amount = 960}, -- 1680
            {type = fluid, name = water_purified_angels, amount = 480} -- 720
        },
        main_product = rhenium_acid
    },
    {
        name = ammonium_perrhenate,
        categories = {angels_chemical_smelting_4},
        subgroup = is_rhenium_chemistry,
        icons = TWO_D_I(rhenium_acid, ammonia_angels, ammonium_perrhenate, water_purified_angels),
        order = g,
        energy_required = 8, -- HReO₄(aq) + NH₃(g) --> NH₄ReO₄(s) + H₂O(l)
        ingredients =
        {
            {type = fluid, name = rhenium_acid, amount = 240},
            {type = fluid, name = ammonia_angels, amount = 240}
        },
        results =
        {
            {type = item, name = ammonium_perrhenate, amount = 16},
            {type = fluid, name = water_purified_angels, amount = 120} -- 240
        },
        main_product = ammonium_perrhenate
    }
})