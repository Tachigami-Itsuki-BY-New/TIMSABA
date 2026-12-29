slag_sorting_1 = "slag-sorting-1"
slag_sorting_2 = "slag-sorting-2"
slag_sorting_3 = "slag-sorting-3"
slag_sorting_4 = "slag-sorting-4"
crushed_stone_sorting_1 = "crushed-stone-sorting-1"
crushed_stone_sorting_2 = "crushed-stone-sorting-2"
crushed_stone_sorting_3 = "crushed-stone-sorting-3"
crushed_stone_sorting_4 = "crushed-stone-sorting-4"
sand_sorting_1 = "sand-sorting-1"
sand_sorting_2 = "sand-sorting-2"
sand_sorting_3 = "sand-sorting-3"
sand_sorting_4 = "sand-sorting-4"
sand_from_crushed_stone = "sand-from-crushed-stone"
stone_dissolution = "stone-dissolution"
TIMSABA.functions.create_recipes
({
    -- SLAG SORTING
    {
        name = slag_sorting_1,
        categories = {hand_crafting, angels_ore_sorting_1},
        subgroup = is_ore_sorting_T1,
        icons = RECYCLING_I(recycling_png, slag_angels, number_1),
        order = i,
        allow_productivity = true,
        energy_required = 8, -- Slag --> (Na₂,K₂,Ca)(Fe₂,Mg,Al₂)[SiO₄]₂(s)
        ingredients = {{type = item, name = slag_angels, amount = 32}},
        results = {{type = item, name = stone, amount = 32, independent_probability = 0.5}},
        hide_from_signal_gui = false
    },
    {
        name = slag_sorting_2,
        categories = {angels_ore_sorting_2},
        subgroup = is_ore_sorting_T2,
        icons = RECYCLING_I(recycling_png, slag_angels, number_2),
        order = i,
        allow_productivity = true,
        energy_required = 8, -- Slag --> (Na₂,K₂,Ca)(Fe₂,Mg,Al₂)[SiO₄]₂(s) + CaSiO₃(s)
        ingredients = {{type = item, name = slag_angels, amount = 32}},
        results =
        {
            {type = item, name = stone, amount = 32, independent_probability = 0.5},
            {type = item, name = calcium_silicate, amount = 32, independent_probability = 0.25}
        },
        hide_from_signal_gui = false
    },
    {
        name = slag_sorting_3,
        categories = {angels_ore_sorting_3},
        subgroup = is_ore_sorting_T3,
        icons = RECYCLING_I(recycling_png, slag_angels, number_3),
        order = i,
        allow_productivity = true,
        energy_required = 8, -- Slag --> (Na₂,K₂,Ca)(Fe₂,Mg,Al₂)[SiO₄]₂(s) + CaSiO₃(s) + Ca[Al₂Si₂O₈](s)
        ingredients = {{type = item, name = slag_angels, amount = 32}},
        results =
        {
            {type = item, name = stone, amount = 32, independent_probability = 0.5},
            {type = item, name = calcium_silicate, amount = 32, independent_probability = 0.25},
            {type = item, name = calcium_aluminosilicate, amount = 32, independent_probability = 0.125}
        },
        hide_from_signal_gui = false
    },
    {
        name = slag_sorting_4,
        categories = {angels_ore_sorting_4},
        subgroup = is_ore_sorting_T4,
        icons = RECYCLING_I(recycling_png, slag_angels, number_4),
        order = i,
        allow_productivity = true,
        energy_required = 8, -- Slag --> (Na₂,K₂,Ca)(Fe₂,Mg,Al₂)[SiO₄]₂(s) + CaSiO₃(s) + Ca[Al₂Si₂O₈](s) + Mg₂Si(s)
        ingredients = {{type = item, name = slag_angels, amount = 32}},
        results =
        {
            {type = item, name = stone, amount = 32, independent_probability = 0.5},
            {type = item, name = calcium_silicate, amount = 32, independent_probability = 0.25},
            {type = item, name = calcium_aluminosilicate, amount = 32, independent_probability = 0.125},
            {type = item, name = magnesium_silicide, amount = 32, independent_probability = 0.125}
        },
        hide_from_signal_gui = false
    },
    -- CRUSHED STONE SORTING
    {
        name = crushed_stone_sorting_1,
        categories = {angels_ore_sorting_1},
        subgroup = is_ore_sorting_T1,
        icons = RECYCLING_I(recycling_png, stone_crushed_angels, number_1),
        order = j,
        allow_productivity = true,
        energy_required = 8, -- (Na₂,K₂,Ca)(Fe₂,Mg,Al₂)[SiO₄]₂ --> 50%SiO₂(s) + 6.25%MgO
        ingredients = {{type = item, name = stone_crushed_angels, amount = 32}},
        results =
        {
            {type = item, name = silicon_oxide_IV, amount = 32, independent_probability = 0.5},
            {type = item, name = magnesium_oxide, amount = 32, independent_probability = 0.0625}
        },
        hide_from_signal_gui = false
    },
    {
        name = crushed_stone_sorting_2,
        categories = {angels_ore_sorting_2},
        subgroup = is_ore_sorting_T2,
        icons = RECYCLING_I(recycling_png, stone_crushed_angels, number_2),
        order = j,
        allow_productivity = true,
        energy_required = 8, -- (Na₂,K₂,Ca)(Fe₂,Mg,Al₂)[SiO₄]₂ --> 50%SiO₂(s) + 6.25%MgO + 12.5%Al₂O₃(s) + 6.25%CaO(s)
        ingredients = {{type = item, name = stone_crushed_angels, amount = 32}},
        results =
        {
            {type = item, name = silicon_oxide_IV, amount = 32, independent_probability = 0.5},
            {type = item, name = magnesium_oxide, amount = 32, independent_probability = 0.0625},
            {type = item, name = aluminium_oxide, amount = 32, independent_probability = 0.125},
            {type = item, name = calcium_oxide, amount = 32, independent_probability = 0.0625}
        },
        hide_from_signal_gui = false
    },
    {
        name = crushed_stone_sorting_3,
        categories = {angels_ore_sorting_3},
        subgroup = is_ore_sorting_T3,
        icons = RECYCLING_I(recycling_png, stone_crushed_angels, number_3),
        order = j,
        allow_productivity = true,
        energy_required = 8, -- (Na₂,K₂,Ca)(Fe₂,Mg,Al₂)[SiO₄] --> 50%SiO₂(s) + 6.25%MgO + 12.5%Fe₂O₃(s) + 12.5%Al₂O₃(s) + 6.25%CaO(s)
        ingredients = {{type = item, name = stone_crushed_angels, amount = 32}},
        results =
        {
            {type = item, name = silicon_oxide_IV, amount = 32, independent_probability = 0.5},
            {type = item, name = magnesium_oxide, amount = 32, independent_probability = 0.0625},
            {type = item, name = iron_oxide_III, amount = 32, independent_probability = 0.125},
            {type = item, name = aluminium_oxide, amount = 32, independent_probability = 0.125},
            {type = item, name = calcium_oxide, amount = 32, independent_probability = 0.0625}
        },
        hide_from_signal_gui = false
    },
    {
        name = crushed_stone_sorting_4,
        categories = {angels_ore_sorting_4},
        subgroup = is_ore_sorting_T4,
        icons = RECYCLING_I(recycling_png, stone_crushed_angels, number_4),
        order = j,
        allow_productivity = true,
        energy_required = 8, -- (Na₂,K₂Ca)(Fe₂,Mg,Al₂)[SiO₄] --> 50%SiO₂(s) + 6.25%MgO + 12.5%Fe₂O₃(s) + 12.5%Al₂O₃(s) + 6.25%CaO(s) + 6.25%Na₂O(s) + 6.25%K₂O(s)
        ingredients = {{type = item, name = stone_crushed_angels, amount = 32}},
        results =
        {
            {type = item, name = silicon_oxide_IV, amount = 32, independent_probability = 0.5},
            {type = item, name = magnesium_oxide, amount = 32, independent_probability = 0.0625},
            {type = item, name = iron_oxide_III, amount = 32, independent_probability = 0.125},
            {type = item, name = aluminium_oxide, amount = 32, independent_probability = 0.125},
            {type = item, name = calcium_oxide, amount = 32, independent_probability = 0.0625},
            {type = item, name = sodium_oxide, amount = 32, independent_probability = 0.0625},
            {type = item, name = potassium_oxide, amount = 32, independent_probability = 0.0625}
        },
        hide_from_signal_gui = false
    },
    -- SAND SORTING
    {
        name = sand_sorting_1,
        categories = {angels_ore_sorting_1},
        subgroup = is_ore_sorting_T1,
        icons = RECYCLING_I(recycling_png, sand_angels, number_1),
        order = k,
        allow_productivity = true,
        energy_required = 8, -- (Na₂,K₂,Ca)(Fe₂,Mg,Al₂)[SiO₄]₂ --> 87.5%SiO₂(s) + 1.5625%MgO
        ingredients = {{type = item, name = sand_angels, amount = 32}},
        results =
        {
            {type = item, name = silicon_oxide_IV, amount = 32, independent_probability = 0.875},
            {type = item, name = magnesium_oxide, amount = 32, independent_probability = 0.015625}
        },
        hide_from_signal_gui = false
    },
    {
        name = sand_sorting_2,
        categories = {angels_ore_sorting_2},
        subgroup = is_ore_sorting_T2,
        icons = RECYCLING_I(recycling_png, sand_angels, number_2),
        order = k,
        allow_productivity = true,
        energy_required = 8, -- (Na₂,K₂,Ca)(Fe₂,Mg,Al₂)[SiO₄]₂ --> 87.5%SiO₂(s) + 1.5625%MgO + 3.125%Al₂O₃(s) + 1.5625%CaO(s)
        ingredients = {{type = item, name = sand_angels, amount = 32}},
        results =
        {
            {type = item, name = silicon_oxide_IV, amount = 32, independent_probability = 0.875},
            {type = item, name = magnesium_oxide, amount = 32, independent_probability = 0.015625},
            {type = item, name = aluminium_oxide, amount = 32, independent_probability = 0.03125},
            {type = item, name = calcium_oxide, amount = 32, independent_probability = 0.015625}
        },
        hide_from_signal_gui = false
    },
    {
        name = sand_sorting_3,
        categories = {angels_ore_sorting_3},
        subgroup = is_ore_sorting_T3,
        icons = RECYCLING_I(recycling_png, sand_angels, number_3),
        order = k,
        allow_productivity = true,
        energy_required = 8, -- (Na₂,K₂,Ca)(Fe₂,Mg,Al₂)[SiO₄] --> 87.5%SiO₂(s) + 1.5625%MgO + 3.125%Fe₂O₃(s) + 3.125%Al₂O₃(s) + 1.5625%CaO(s)
        ingredients = {{type = item, name = sand_angels, amount = 32}},
        results =
        {
            {type = item, name = silicon_oxide_IV, amount = 32, independent_probability = 0.875},
            {type = item, name = magnesium_oxide, amount = 32, independent_probability = 0.015625},
            {type = item, name = iron_oxide_III, amount = 32, independent_probability = 0.03125},
            {type = item, name = aluminium_oxide, amount = 32, independent_probability = 0.03125},
            {type = item, name = calcium_oxide, amount = 32, independent_probability = 0.015625}
        },
        hide_from_signal_gui = false
    },
    {
        name = sand_sorting_4,
        categories = {angels_ore_sorting_4},
        subgroup = is_ore_sorting_T4,
        icons = RECYCLING_I(recycling_png, sand_angels, number_4),
        order = k,
        allow_productivity = true,
        energy_required = 8, -- (Na₂,K₂Ca)(Fe₂,Mg,Al₂)[SiO₄] --> 87.5%SiO₂(s) + 1.5625%MgO + 3.125%Fe₂O₃(s) + 3.125%Al₂O₃(s) + 1.5625%CaO(s) + 1.5625%Na₂O(s) + 1.5625%K₂O(s)
        ingredients = {{type = item, name = sand_angels, amount = 32}},
        results =
        {
            {type = item, name = silicon_oxide_IV, amount = 32, independent_probability = 0.875},
            {type = item, name = magnesium_oxide, amount = 32, independent_probability = 0.015625},
            {type = item, name = iron_oxide_III, amount = 32, independent_probability = 0.03125},
            {type = item, name = aluminium_oxide, amount = 32, independent_probability = 0.03125},
            {type = item, name = calcium_oxide, amount = 32, independent_probability = 0.015625},
            {type = item, name = sodium_oxide, amount = 32, independent_probability = 0.015625},
            {type = item, name = potassium_oxide, amount = 32, independent_probability = 0.015625}
        },
        hide_from_signal_gui = false
    },
    -- OTHERS
    {
        localised_name = {"item-name." .. sand_angels},
        name = sand_from_crushed_stone,
        categories = {angels_ore_refining_T1, hand_crafting},
        subgroup = is_geode_processing_1,
        icons = TWO_I(stone_crushed_angels, sand_angels),
        order = k,
        energy_required = 4,
        ingredients = {{type = item, name = stone_crushed_angels, amount = 4}},
        results = {{type = item, name = sand_angels, amount = 4}},
        main_product = sand_angels
    },
    {
        name = stone_dissolution,
        categories = {angels_liquifying},
        subgroup = is_liquifying,
        icons = THREE_I(stone, sulfuric_acid_angels, slurry_slag),
        order = i,
        energy_required = 4,
        ingredients =
        {
            {type = item, name = stone, amount = 8},
            {type = fluid, name = sulfuric_acid_angels, amount = 15}
        },
        results = {{type = fluid, name = slurry_slag, amount = 60}},
        main_product = slurry_slag
    }
})

if mods[lignumis_mods] then
    data_recipe[slag_sorting_1].enabled = true
else
    data_recipe[sand_from_crushed_stone].enabled = true
end

liquid_chlorine_bleach_2 = liquid_chlorine_bleach .. "-2"
TIMSABA.functions.create_recipes
({
    {
        name = powdered_chlorine_bleach,
        categories = {chemistry},
        subgroup = is_ore_sorting_item,
        icons = THREE_D_I(calcium_hydroxide, calcium_chloride_solution, calcium_hypochlorite_solution, powdered_chlorine_bleach),
        order = a,
        -- Ca(OH)₂(s) + CaCl₂(aq) + Ca(ClO)₂(aq) = Ca(ClO)₂*CaCl₂*Ca(OH)₂*2H₂O(s)
        ingredients =
        {
            {type = item, name = calcium_hydroxide, amount = 4},
            {type = fluid, name = calcium_chloride_solution, amount = 60},
            {type = fluid, name = calcium_hypochlorite_solution, amount = 60}
        },
        results = {{type = item, name = powdered_chlorine_bleach, amount = 4}},
        main_product = powdered_chlorine_bleach,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({tint_green, tint_green, "CaO2H2", "Ca2Cl4O2Wp2"})
    },
    {
        name = powdered_oxygen_bleach,
        categories = {chemistry},
        subgroup = is_ore_sorting_item,
        icons = THREE_I(sodium_carbonate_angels, hydrogen_peroxide, powdered_oxygen_bleach),
        order = b,
        -- 2Na₂CO₃(s) + 3H₂O₂(l) --> 2Na₂CO₃*1.5H₂O₂(s)
        ingredients =
        {
            {type = item, name = sodium_carbonate_angels, amount = 4},
            {type = fluid, name = hydrogen_peroxide, amount = 90}
        },
        results = {{type = item, name = powdered_oxygen_bleach, amount = 4}},
        main_product = powdered_oxygen_bleach,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({tint_red, tint_red, "Na2CO3", "H2O2"})
    },
    {
        name = liquid_chlorine_bleach,
        categories = {chemistry},
        subgroup = is_ore_sorting_fluid,
        icons = THREE_D_I(sodium_hydroxide_angels, sodium_hypochlorite_angels, lauryl_dimethylamine_oxide_solution, liquid_chlorine_bleach),
        order = e,
        -- NaOH(s) + NaOCl(s) + С₁₄H₃₁NO(aq) --> NaOCl*NaOH*SAC(aq)
        ingredients =
        {
            {type = item, name = sodium_hydroxide_angels, amount = 4},
            {type = item, name = sodium_hypochlorite_angels, amount = 4},
            {type = fluid, name = lauryl_dimethylamine_oxide_solution, amount = 60}
        },
        results = {{type = fluid, name = liquid_chlorine_bleach, amount = 60}},
        main_product = liquid_chlorine_bleach,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({liquid_chlorine_bleach, liquid_chlorine_bleach, "Na2O2HCl", "C14H31NOWp"})
    },
    {
        localised_name = {"fluid-name." .. liquid_chlorine_bleach},
        name = liquid_chlorine_bleach_2,
        categories = {chemistry},
        subgroup = is_ore_sorting_fluid,
        icons = THREE_D_I(sodium_hydroxide_angels, sodium_hypochlorite_angels, sodium_lauryl_sulfate_solution, liquid_chlorine_bleach),
        order = e_a,
        -- NaOH(s) + NaOCl(s) + NaC₁₂H₂₅SO₄(aq) --> NaOCl*NaOH*SAC(aq)
        ingredients =
        {
            {type = item, name = sodium_hydroxide_angels, amount = 4},
            {type = item, name = sodium_hypochlorite_angels, amount = 4},
            {type = fluid, name = sodium_lauryl_sulfate_solution, amount = 60}
        },
        results = {{type = fluid, name = liquid_chlorine_bleach, amount = 240}},
        main_product = liquid_chlorine_bleach,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({liquid_chlorine_bleach, liquid_chlorine_bleach, "Na2O2HCl", "NaC12H25SO4Wp"})
    }
})