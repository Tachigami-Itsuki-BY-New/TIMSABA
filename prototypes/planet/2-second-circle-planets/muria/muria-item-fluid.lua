if mods[muria_mods] then
    local graphics_muria = "__TIMSABA-graphics__/graphics/icons/muria/"
    -- MRUIA AIR
    muria_air = "muria-air"
    TIMSABA.functions.create_fluids
    ({
        {
            name = muria_air,
            subgroup = is_muria_air,
            icon = graphics_muria .. muria_air .. ".png",
            order = a,
            base_color = {r = 081 / 255, g = 179 / 255, b = 055 / 255},
            flow_color = {r = 090 / 255, g = 190 / 255, b = 065 / 255}
        }
    })
    TIMSABA.barreling.add_gas(muria_air)

    -- COPPER
    copper_chloride_II = "copper-chloride-II"
    TIMSABA.functions.create_items
    ({
        {
            localised_description = show_formula and {chemical_formula, "CuCl[font=default-tiny-bold]2[/font]"} or nil,
            name = copper_chloride_II,
            subgroup = is_copper_chemistry,
            icon = graphics_muria .. copper_chloride_II .. ".png",
            order = j
        }
    })
end