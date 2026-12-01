local graphics_phosphorus = "__TIMSABA__/graphics/icons/angels/petrochem/phosphorus/"
local graphics_silicon = "__TIMSABA__/graphics/icons/angels/metallurgy/silicon/"

-- GROUPS
is_phosphorus = "is-phosphorus"
is_phosphorus_fluid = "is-phosphorus-fluid"
TIMSABA.functions.create_subgroups(ig_petrochem_refining,
{
    {name = is_phosphorus, order = l},
    {name = is_phosphorus_fluid, order = l_a}
})

-- ITEM
fluorapatite = "fluorapatite"
white_phosphorus = "white-phosphorus"
phosphorus_chloride_V = "phosphorus-chloride-V"
TIMSABA.functions.create_items
({
    {
        localised_description = show_formula and {chemical_formula, "Ca[font=default-tiny-bold]5[/font](PO[font=default-tiny-bold]4[/font])[font=default-tiny-bold]3[/font]F"} or nil,
        name = fluorapatite,
        subgroup = is_phosphorus,
        icon = graphics_phosphorus .. fluorapatite .. ".png",
        pictures =
        {
            {filename = graphics_phosphorus .. fluorapatite .. "-1.png", width = 64, height = 64, scale = 0.5},
            {filename = graphics_phosphorus .. fluorapatite .. "-2.png", width = 64, height = 64, scale = 0.5},
            {filename = graphics_phosphorus .. fluorapatite .. "-3.png", width = 64, height = 64, scale = 0.5}
        },
        order = a
    },
    {
        localised_description = show_formula and {chemical_formula, "P[font=default-tiny-bold]4[/font]"} or nil,
        name = white_phosphorus,
        subgroup = is_phosphorus,
        icon = graphics_phosphorus .. white_phosphorus .. ".png",
        order = b
    },
    {
        localised_description = show_formula and {chemical_formula, "PCl[font=default-tiny-bold]5[/font]"} or nil,
        name = phosphorus_chloride_V,
        subgroup = is_phosphorus,
        icon = graphics_phosphorus .. phosphorus_chloride_V .. ".png",
        order = c
    }
})

-- FLUID
white_phosphorus_gas = "white-phosphorus-gas"
phosphorus_chloride_III_liquid = "phosphorus-chloride-III-liquid"
phosphorus_fluoride_V_gas = "phosphorus-fluoride-V-gas"
phosphorus_oxychloride_liquid = "phosphorus-oxychloride-liquid"
orthophosphoric_acid = "orthophosphoric-acid-solution"
hexafluorophosphoric_acid = "hexafluorophosphoric-acid-solution"
TIMSABA.functions.create_fluids
({
    {
        localised_description = show_formula and {chemical_formula, "P[font=default-tiny-bold]4[/font]"} or nil,
        name = white_phosphorus_gas,
        subgroup = is_phosphorus_fluid,
        icon = graphics_phosphorus .. white_phosphorus_gas .. ".png",
        order = a,
        base_color = TIMSABA.functions.fluid_color("PPP"),
        flow_color = TIMSABA.functions.flow_color("PPP")
    },
    {
        localised_description = show_formula and {chemical_formula, "PCl[font=default-tiny-bold]3[/font]"} or nil,
        name = phosphorus_chloride_III_liquid,
        subgroup = is_phosphorus_fluid,
        icon = graphics_phosphorus .. phosphorus_chloride_III_liquid .. ".png",
        order = b,
        base_color = TIMSABA.functions.fluid_color("PCl3"),
        flow_color = TIMSABA.functions.flow_color("PCl3")
    },
    {
        localised_description = show_formula and {chemical_formula, "PF[font=default-tiny-bold]5[/font]"} or nil,
        name = phosphorus_fluoride_V_gas,
        subgroup = is_phosphorus_fluid,
        icon = graphics_phosphorus .. phosphorus_fluoride_V_gas .. ".png",
        order = c,
        base_color = TIMSABA.functions.fluid_color("PF5"),
        flow_color = TIMSABA.functions.flow_color("PF5")
    },
    {
        localised_description = show_formula and {chemical_formula, "POCl[font=default-tiny-bold]3[/font]"} or nil,
        name = phosphorus_oxychloride_liquid,
        subgroup = is_phosphorus_fluid,
        icon = graphics_phosphorus .. phosphorus_oxychloride_liquid .. ".png",
        order = d,
        base_color = TIMSABA.functions.fluid_color("POCl3"),
        flow_color = TIMSABA.functions.flow_color("POCl3")
    },
    {
        localised_description = show_formula and {chemical_formula, "H[font=default-tiny-bold]3[/font]PO[font=default-tiny-bold]4(aq)[/font]"} or nil,
        name = orthophosphoric_acid,
        subgroup = is_phosphorus_fluid,
        icon = graphics_phosphorus .. orthophosphoric_acid .. ".png",
        order = e,
        base_color = TIMSABA.functions.fluid_color("H3PO4Wp"),
        flow_color = TIMSABA.functions.flow_color("H3PO4Wp")
    },
    {
        localised_description = show_formula and {chemical_formula, "HPF[font=default-tiny-bold]6(aq)[/font]"} or nil,
        name = hexafluorophosphoric_acid,
        subgroup = is_phosphorus_fluid,
        icon = graphics_phosphorus .. hexafluorophosphoric_acid .. ".png",
        order = f,
        base_color = angelsmods.functions.fluid_color("HPF6Wp"),
        flow_color = angelsmods.functions.flow_color("HPF6Wp")
    }
})
TIMSABA.barreling.add_dangerous_fluid(phosphorus_chloride_III_liquid)
TIMSABA.barreling.add_gas(phosphorus_fluoride_V_gas)
TIMSABA.barreling.add_dangerous_fluid(phosphorus_oxychloride_liquid)
TIMSABA.barreling.add_dangerous_fluid(orthophosphoric_acid)
TIMSABA.barreling.add_dangerous_fluid(hexafluorophosphoric_acid)

-- RECIPE
TIMSABA.functions.create_recipes
({
    -- SMELTING
    {
        name = white_phosphorus_gas,
        categories = {chemistry},
        subgroup = is_phosphorus_fluid,
        icons = FOUR_THREE_R_I(fluorapatite, sand_angels, coke_angels, white_phosphorus_gas, slag_angels, calcium_silicate, carbon_dioxide_angels),
        order = a,
        -- 4Ca₅(PO₄)₃F(ore) + 18SiO₂(sand) + 30C(coke) --> 3P₄(g) + 18CaSiO₃(s) + 2CaF₂(s) + 30CO(g)
        ingredients =
        {
            {type = item, name = fluorapatite, amount = 4},
            {type = item, name = sand_angels, amount = 18},
            {type = item, name = coke_angels, amount = 30}
        },
        results =
        {
            {type = fluid, name = white_phosphorus_gas, amount = 45},
            {type = item, name = calcium_silicate, amount = 18},
            {type = item, name = calcium_fluoride, amount = 2},
            {type = fluid, name = carbon_dioxide_angels, amount = 450}
        },
        main_product = white_phosphorus_gas
    },
    {
        name = white_phosphorus,
        categories = {chemistry},
        subgroup = is_phosphorus,
        icons = TWO_I(white_phosphorus_gas, white_phosphorus),
        order = b,
        -- P₄(g) -H₂O-> P₄(s)
        ingredients =
        {
            {type = fluid, name = white_phosphorus_gas, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results =
        {
            {type = item, name = white_phosphorus, amount = 4},
            {type = fluid, name = steam, amount = 30} -- 60
        },
        main_product = white_phosphorus
    },
    {
        name = phosphorus_chloride_III_liquid,
        categories = {chemistry},
        subgroup = is_phosphorus_fluid,
        icons = THREE_I(white_phosphorus, chlorine_angels, phosphorus_chloride_III_liquid),
        order = b,
        -- P₄(s) + 6Cl₂(g) --> 4PCl₃(l)
        ingredients =
        {
            {type = item, name = white_phosphorus, amount = 1},
            {type = fluid, name = chlorine_angels, amount = 90}
        },
        results = {{type = fluid, name = phosphorus_chloride_III_liquid, amount = 60}},
        main_product = phosphorus_chloride_III_liquid
    },
    {
        name = phosphorus_chloride_V,
        categories = {chemistry},
        subgroup = is_phosphorus,
        icons = THREE_I(phosphorus_chloride_III_liquid, chlorine_angels, phosphorus_chloride_V),
        order = c,
        -- PCl₃(l) + Cl₂(g) --> PCl₅(s)
        ingredients =
        {
            {type = fluid, name = phosphorus_chloride_III_liquid, amount = 60},
            {type = fluid, name = chlorine_angels, amount = 60}
        },
        results = {{type = item, name = phosphorus_chloride_V, amount = 4}},
        main_product = phosphorus_chloride_V
    },
    {
        name = phosphorus_fluoride_V_gas,
        categories = {chemistry},
        subgroup = is_phosphorus_fluid,
        icons = TWO_D_I(phosphorus_chloride_V, hydrogen_fluoride_angels, phosphorus_fluoride_V_gas, hydrogen_chloride_angels),
        order = c,
        -- PCl₅(s) + 5HF(g) --> PF(g)₅ + 5HCl(g)
        ingredients =
        {
            {type = item, name = phosphorus_chloride_V, amount = 4},
            {type = fluid, name = hydrogen_fluoride_angels, amount = 300}
        },
        results =
        {
            {type = fluid, name = phosphorus_fluoride_V_gas, amount = 60},
            {type = fluid, name = hydrogen_chloride_angels, amount = 180} -- 300
        },
        main_product = phosphorus_fluoride_V_gas
    },
    {
        name = orthophosphoric_acid,
        categories = {chemistry},
        subgroup = is_phosphorus,
        icons = TWO_D_I(phosphorus_oxychloride_liquid, water_purified_angels, orthophosphoric_acid, hydrogen_chloride_angels),
        order = e,
        -- POCl₃(l) + 4H₂O(g) --> H₃PO₄(aq) + 3HCl(g)
        ingredients =
        {
            {type = fluid, name = phosphorus_oxychloride_liquid, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 240}
        },
        results =
        {
            {type = fluid, name = orthophosphoric_acid, amount = 60},
            {type = fluid, name = hydrogen_chloride_angels, amount = 120} -- 180
        },
        main_product = orthophosphoric_acid
    },
    {
        name = hexafluorophosphoric_acid,
        categories = {chemistry},
        subgroup = is_phosphorus,
        icons = THREE_I(phosphorus_fluoride_V_gas, hydrofluoric_acid_angels, hexafluorophosphoric_acid),
        order = f,
        -- PF₅(g) + HF(aq) --> HPF₆(aq)
        ingredients =
        {
            {type = fluid, name = phosphorus_fluoride_V_gas, amount = 60},
            {type = fluid, name = hydrofluoric_acid_angels, amount = 60}
        },
        results = {{type = fluid, name = hexafluorophosphoric_acid, amount = 60}},
        main_product = hexafluorophosphoric_acid
    }
})