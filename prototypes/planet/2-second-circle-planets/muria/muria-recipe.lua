if mods[muria_mods] then
    -- MRUIA AIR
    muria_air_separation = "muria-air-separation"
    TIMSABA.functions.create_recipes
    ({
        {
            name = muria_air,
            categories = {angels_air_filtering},
            subgroup = is_muria_air,
            order = a,
            energy_required = 8,
            ingredients = {},
            results = {{type = fluid, name = muria_air, amount = 240}},
            main_product = muria_air,
            surface_conditions = {{property = pressure, min = 2180, max = 2180}}
        },
        {
            name = muria_air_separation,
            categories = {angels_gas_refining},
            subgroup = is_muria_air,
            icons = FOUR_R_I(muria_air, nitrogen_angels, hydrogen_chloride_angels, hydrogen_sulfide_angels),
            order = a_a,
            energy_required = 2,
            ingredients = {{type = fluid, name = muria_air, amount = 120}},
            results =
            {
                {type = fluid, name = nitrogen_angels, amount = 60},
                {type = fluid, name = hydrogen_chloride_angels, amount = 30},
                {type = fluid, name = hydrogen_sulfide_angels, amount = 30}
            },
            main_product = nitrogen_angels
        }
    })

    -- COPPER
    copper_hydroxide_II_2 = copper_hydroxide_II .. "-2"
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"item-name." .. copper_hydroxide_II},
            name = copper_hydroxide_II_2,
            categories = {angels_chemical_smelting_4},
            subgroup = is_copper_chemistry,
            icons = TWO_D_I(copper_chloride_II, sodium_hydroxide_solution_angels, copper_hydroxide_II, sodium_chloride_solution),
            order = a_b,
            energy_required = 8, -- CuCl₂(s) + 2NaOH(aq) --> Cu(OH)₂(s) + 2NaCl(aq)
            ingredients =
            {
                {type = item, name = copper_chloride_II, amount = 16},
                {type = fluid, name = sodium_hydroxide_solution_angels, amount = 480}
            },
            results =
            {
                {type = item, name = copper_hydroxide_II, amount = 16},
                {type = fluid, name = sodium_chloride_solution, amount = 240} -- 480
            },
            main_product = copper_hydroxide_II
        }
    })

    -- LEAD
    lead_powder_muria = "lead-powder-muria"
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"item-name." .. lead_powder},
            name = lead_powder_muria,
            categories = {powderizing_4},
            subgroup = is_muria_lead,
            icons = TWO_I(lead_ore_bob, lead_powder),
            order = b,
            ingredients = {{type = item, name = lead_ore_bob, amount = 8}},
            results = {{type = item, name = lead_powder, amount = 8}},
            main_product = lead_powder,
            surface_conditions = {{property = pressure, min = 2180, max = 2180}}
        },
        {
            name = acidworking_science_pack,
            categories = {chemistry},
            subgroup = is_muria_lead,
            order = f,
            energy_required = 1,
            ingredients =
            {
                {type = item, name = inert_acidworking_science_pack, amount = 1},
                {type = fluid, name = hydrogen_chloride_angels, amount = (15/4)}
            },
            results = {{type = item, name = acidworking_science_pack, amount = 1}},
            main_product = acidworking_science_pack,
            surface_conditions = table.deepcopy(data_recipe[inert_acidworking_science_pack].surface_conditions)
        }
    })
end