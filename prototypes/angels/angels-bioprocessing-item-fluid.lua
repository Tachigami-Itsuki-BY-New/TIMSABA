local graphics_bioprocessing = "__TIMSABA-graphics__/graphics/icons/angels/bioprocessing/"
-- ANGELS BIOPROCESSING NAUVIS
-- FLUID
iodine_gas = "iodine-gas"
hydrogen_iodide_gas = "hydrogen-iodide-gas"
TIMSABA.functions.create_fluids
({
    {
        localised_description = show_formula and {chemical_formula, "I[font=default-tiny-bold]2[/font]"} or nil,
        name = iodine_gas,
        subgroup = is_bio_processing_brown,
        icon = graphics_bioprocessing .. iodine_gas .. ".png",
        order = e,
        base_color = TIMSABA.functions.fluid_color("III"),
        flow_color = TIMSABA.functions.flow_color("III")
    },
    {
        localised_description = show_formula and {chemical_formula, "HI"} or nil,
        name = hydrogen_iodide_gas,
        subgroup = is_bio_processing_brown,
        icon = graphics_bioprocessing .. hydrogen_iodide_gas .. ".png",
        order = f,
        base_color = TIMSABA.functions.fluid_color("HI"),
        flow_color = TIMSABA.functions.flow_color("HI")
    }
})
TIMSABA.barreling.add_gas(iodine_gas)
TIMSABA.barreling.add_gas(hydrogen_iodide_gas)

-- ANGELS BIOPROCESSING VEGETABLES
-- ITEM
cellulose_triacetate = "cellulose-triacetate"
cellulose_diacetate = "cellulose-diacetate"
TIMSABA.functions.create_items
({
    {
        localised_description = show_formula and {chemical_formula, "(C[font=default-tiny-bold]12[/font]H[font=default-tiny-bold]16[/font]O[font=default-tiny-bold]8[/font])[font=default-tiny-bold]n[/font]"} or nil,
        name = cellulose_triacetate,
        subgroup = is_bio_plastic,
        icon = graphics_bioprocessing .. cellulose_triacetate .. ".png",
        icon_size = 32,
        order = a
    },
    {
        localised_description = show_formula and {chemical_formula, "(C[font=default-tiny-bold]10[/font]H[font=default-tiny-bold]14[/font]O[font=default-tiny-bold]7[/font])[font=default-tiny-bold]n[/font]"} or nil,
        name = cellulose_diacetate,
        subgroup = is_bio_plastic,
        icon = graphics_bioprocessing .. cellulose_diacetate .. ".png",
        icon_size = 32,
        order = b
    }
})

-- FLUID
acetyl_chloride_liquid = "acetyl-chloride-liquid"
TIMSABA.functions.create_fluids
({
    {
        localised_description = show_formula and {chemical_formula, "C[font=default-tiny-bold]2[/font]H[font=default-tiny-bold]3[/font]ClO"} or nil,
        name = acetyl_chloride_liquid,
        subgroup = is_bio_processor_fermentation,
        icon = graphics_bioprocessing .. acetyl_chloride_liquid .. ".png",
        order = f,
        base_color = TIMSABA.functions.fluid_color("C2H3ClO"),
        flow_color = TIMSABA.functions.flow_color("C2H3ClO")
    }
})
TIMSABA.barreling.add_dangerous_fluid(acetyl_chloride_liquid)