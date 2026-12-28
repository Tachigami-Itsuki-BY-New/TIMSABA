local graphics_water = "__TIMSABA-graphics__/graphics/icons/angels/water/"

steam_superheavy = "superheavy-steam"
water_superheavy = "superheavy-water"
TIMSABA.functions.create_fluids
({
    {
        localised_description = show_formula and {chemical_formula, "T[font=default-tiny-bold]2[/font]O"} or nil,
        name = steam_superheavy,
        subgroup = is_water_enrichment,
        icon = graphics_water .. steam_superheavy .. ".png",
        order = f,
        default_temperature = 100,
        max_temperature = 1000,
        heat_capacity = 0.32 .. kJ,
        base_color = TIMSABA.functions.fluid_color("T2O"),
        flow_color = TIMSABA.functions.flow_color("T2O")
    },
    {
        localised_description = show_formula and {chemical_formula, "T[font=default-tiny-bold]2[/font]O"} or nil,
        name = water_superheavy,
        subgroup = is_water_enrichment,
        icon = graphics_water .. water_superheavy .. ".png",
        order = g,
        base_color = TIMSABA.functions.fluid_color("T2O"),
        flow_color = TIMSABA.functions.flow_color("T2O")
    }
})