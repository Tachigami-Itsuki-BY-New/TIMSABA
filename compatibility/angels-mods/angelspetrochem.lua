TIMSABA.functions.create_fluids
({
    {
        localised_name = {"fluid-name.sulfuric-acid"},
        localised_description = show_formula and {chemical_formula, "H[font=default-tiny-bold]2[/font]SO[font=default-tiny-bold]4[/font]"} or nil,
        name = sulfuric_acid_angels,
        subgroup = is_sulfur_fluids,
        icon = "__TIMSABA-graphics__/graphics/icons/angels/petrochem/sulfur/angels-liquid-sulfuric-acid.png",
        order = f,
        base_color = TIMSABA.functions.fluid_color("H2SO4"),
        flow_color = TIMSABA.functions.flow_color("H2SO4")
    }
})