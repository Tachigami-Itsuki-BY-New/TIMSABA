-- AQUILO AIR
aquilo_air_separation = "aquilo-air-separation"
nitrogen_trifluoride_liquefied_elecrolysis = "nitrogen-trifluoride-liquefied-elecrolysis"
TIMSABA.functions.create_recipes
({
    {
        name = aquilo_air,
        categories = {angels_air_filtering},
        subgroup = is_aquilo_air,
        order = a,
        energy_required = 8,
        ingredients = {},
        results = {{type = fluid, name = aquilo_air, amount = 240}},
        main_product = aquilo_air,
        surface_conditions = {{property = pressure, min = 300, max = 300}}
    },
    {
        name = aquilo_air_separation,
        categories = {angels_gas_refining},
        subgroup = is_aquilo_air,
        icons = FOUR_R_I(aquilo_air, nitrogen_angels, ammonia_angels, tetrafluorohydrazine_gas),
        order = a_a,
        energy_required = 8,
        ingredients = {{type = fluid, name = aquilo_air, amount = 240}},
        results =
        {
            {type = fluid, name = nitrogen_angels, amount = 240},
            {type = fluid, name = ammonia_angels, amount = 120},
            {type = fluid, name = tetrafluorohydrazine_gas, amount = 120}
        },
        main_product = nitrogen_angels
    },
    {
        name = nitrogen_trifluoride_gas,
        categories = {chemistry},
        subgroup = is_aquilo_air,
        icons = THREE_R_I(tetrafluorohydrazine_gas, nitrogen_trifluoride_gas, nitrogen_angels),
        order = c,
        -- 3N₂F₄(g) --> 4NF₃(g) + N₂(g)
        ingredients = {{type = fluid, name = tetrafluorohydrazine_gas, amount = 45}},
        results =
        {
            {type = fluid, name = nitrogen_trifluoride_gas, amount = 60},
            {type = fluid, name = nitrogen_angels, amount = 15}
        },
        main_product = nitrogen_trifluoride_gas
    },
    {
        name = nitrogen_trifluoride_liquefied,
        categories = {angels_cooling},
        subgroup = is_aquilo_air,
        icons = TWO_I(nitrogen_trifluoride_gas, nitrogen_trifluoride_liquefied),
        order = d,
        -- NF₃(g) --> NF₃(l)
        ingredients =
        {
            {type = fluid, name = nitrogen_trifluoride_gas, amount = 60},
            {type = fluid, name = coolant, amount = 60}
        },
        results =
        {
            {type = fluid, name = nitrogen_trifluoride_liquefied, amount = 60},
            {type = fluid, name = coolant_hot, amount = 30, temperature = 300} -- 60
        },
        main_product = nitrogen_trifluoride_liquefied
    },
    {
        name = nitrogen_trifluoride_liquefied_elecrolysis,
        categories = {angels_electrolysis},
        subgroup = is_aquilo_air,
        icons = FOUR_R_I(nitrogen_trifluoride_liquefied, fluorine, nil, nitrogen_angels),
        order = d_a,
        energy_required = 8, -- 2NF₃(l) --> 3F₂(g) + N₂(g)
        ingredients =
        {
            {type = fluid, name = nitrogen_trifluoride_liquefied, amount = 240},
            {type = item, name = electrode, amount = 1}
        },
        results =
        {
            {type = fluid, name = fluorine, amount = 360},
            {type = fluid, name = nitrogen_angels, amount = 120},
            {type = item, name = electrode, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = electrode_used, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = fluorine
    }
})

-- FLUORINE
hydrogen_fluoride_gas = "hydrogen-fluoride-gas"
fluoroketone_2 = fluoroketone .. "-2"
fluoroketone_3 = fluoroketone .. "-3"
TIMSABA.functions.create_recipes
({
    {
        localised_name = {"fluid-name." .. hydrogen_fluoride_angels},
        name = hydrogen_fluoride_gas,
        categories = {chemistry},
        subgroup = is_aquilo_fluorine,
        icons = THREE_I(fluorine, hydrogen_angels, hydrogen_fluoride_angels),
        order = b_a,
        -- H₂(g) + F₂(g) --> 2HF(g)
        ingredients =
        {
            {type = fluid, name = fluorine, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 60}
        },
        results = {{type = fluid, name = hydrogen_fluoride_angels, amount = 120}},
        main_product = hydrogen_fluoride_angels
    },
    {
        name = chloroform_liquid,
        categories = {chemistry},
        subgroup = is_aquilo_fluorine,
        icons = TWO_D_I(methane_angels, chlorine_angels, chloroform_liquid, hydrogen_chloride_angels),
        order = c,
        -- CH₄(g) + 3Cl₂(g) --> CHCl₃(l) + 3HCl(g)
        ingredients =
        {
            {type = fluid, name = methane_angels, amount = 60},
            {type = fluid, name = chlorine_angels, amount = 180}
        },
        results =
        {
            {type = fluid, name = chloroform_liquid, amount = 60},
            {type = fluid, name = hydrogen_chloride_angels, amount = 120} -- 180
        },
        main_product = chloroform_liquid
    },
    {
        name = difluorochloromethane_gas,
        categories = {angels_advanced_chemistry},
        subgroup = is_aquilo_fluorine,
        icons = TWO_D_I(chloroform_liquid, hydrogen_fluoride_angels, difluorochloromethane_gas, hydrogen_chloride_angels),
        order = d,
        energy_required = 8, -- CHCl₃(l) + 2HF(g) -SbCl₅(l)-> CHClF₂(g) + 2HCl(g)
        ingredients =
        {
            {type = fluid, name = chloroform_liquid, amount = 240},
            {type = fluid, name = hydrogen_fluoride_angels, amount = 480},
            {type = fluid, name = antimony_chloride_V_liquid, amount = 240}
        },
        results =
        {
            {type = fluid, name = difluorochloromethane_gas, amount = 240},
            {type = fluid, name = hydrogen_chloride_angels, amount = 240}, -- 480
            {type = fluid, name = antimony_chloride_V_liquid, amount = 120} -- 240
        },
        main_product = difluorochloromethane_gas
    },
    {
        name = tetrafluoroethylene_gas,
        categories = {chemistry},
        subgroup = is_aquilo_fluorine,
        icons = THREE_R_I(difluorochloromethane_gas, tetrafluoroethylene_gas, hydrogen_chloride_angels),
        order = e,
        -- 2CHClF₂(g) --> C₂F₄(g) + 2HCl(g)
        ingredients = {{type = fluid, name = difluorochloromethane_gas, amount = 60}},
        results =
        {
            {type = fluid, name = tetrafluoroethylene_gas, amount = 30},
            {type = fluid, name = hydrogen_chloride_angels, amount = 30} -- 60
        },
        main_product = tetrafluoroethylene_gas
    },
    {
        name = hexafluoropropylene_gas,
        categories = {chemistry},
        subgroup = is_aquilo_fluorine,
        icons = TWO_I(tetrafluoroethylene_gas, hexafluoropropylene_gas),
        order = f,
        -- 3C₂F₄(g) --> 2C₃F₆(g)
        ingredients = {{type = fluid, name = tetrafluoroethylene_gas, amount = 90}},
        results = {{type = fluid, name = hexafluoropropylene_gas, amount = 60}},
        main_product = hexafluoropropylene_gas
    },
    {
        name = hexafluoropropylene_oxide_gas,
        categories = {chemistry},
        subgroup = is_aquilo_fluorine,
        icons = THREE_I(hexafluoropropylene_gas, oxygen_angels, hexafluoropropylene_oxide_gas),
        order = g,
        -- 2C₃F₆(g) + O₂(g) -cat-> 2C₃F₆O(g)
        ingredients =
        {
            {type = fluid, name = hexafluoropropylene_gas, amount = 60},
            {type = fluid, name = oxygen_angels, amount = 30},
            {type = item, name = s_steel_catalyst_silver, amount = 1}
        },
        results =
        {
            {type = fluid, name = hexafluoropropylene_oxide_gas, amount = 60},
            {type = item, name = s_steel_catalyst_silver, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = hexafluoropropylene_oxide_gas
    },
    {
        name = fluoroketone,
        categories = {chemistry},
        subgroup = is_aquilo_fluorine,
        icons = THREE_I(hexafluoropropylene_oxide_gas, hexafluoropropylene_gas, fluoroketone),
        order = h,
        -- C₃F₆O(g) + C₃F₆(g) --> C₆F₁₂O(l)
        ingredients =
        {
            {type = fluid, name = hexafluoropropylene_oxide_gas, amount = 60},
            {type = fluid, name = hexafluoropropylene_gas, amount = 60}
        },
        results = {{type = fluid, name = fluoroketone, amount = 60}},
        main_product = fluoroketone
    },
    {
        localised_name = {"fluid-name." .. fluoroketone},
        name = fluoroketone_2,
        categories = {cryogenics},
        subgroup = is_aquilo_fluorine,
        icons = TWO_I(fluoroketone_hot, fluoroketone, number_1),
        order = i_a,
        energy_required = 8, -- C₆F₁₂O(l) --> C₆F₁₂O(l)
        ingredients =
        {
            {type = fluid, name = fluoroketone_hot, amount = 240},
            {type = item, name = filter_coal, amount = 1}
        },
        results =
        {
            {type = fluid, name = fluoroketone, amount = 240},
            {type = item, name = filter_coal, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = filter_frame, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = fluoroketone
    },
    {
        localised_name = {"fluid-name." .. fluoroketone},
        name = fluoroketone_3,
        categories = {cryogenics},
        subgroup = is_aquilo_fluorine,
        icons = TWO_I(fluoroketone_hot, fluoroketone, number_2),
        order = i_b,
        energy_required = 8, -- C₆F₁₂O(l) --> C₆F₁₂O(l)
        ingredients =
        {
            {type = fluid, name = fluoroketone_hot, amount = 240},
            {type = item, name = filter_ceramic, amount = 1}
        },
        results =
        {
            {type = fluid, name = fluoroketone, amount = 240},
            {type = item, name = filter_ceramic, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = filter_ceramic_used, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = fluoroketone
    }
})

-- SEMICONDUCTOR BRANCH
semiconductor_2 = "semiconductor-2"
TIMSABA.functions.create_recipes
({
    {
        name = nitrobenzene_liquid,
        categories = {angels_advanced_chemistry},
        subgroup = is_aquilo_recipe,
        icons = TWO_D_I(benzene_angels, nitric_acid_angels, nitrobenzene_liquid, water_purified_angels),
        order = g,
        energy_required = 8, -- C₆H₆(l) + HNO₃(l) -H₂SO₄-> C₆H₅NO₂(l) + H₂O(l)
        ingredients =
        {
            {type = fluid, name = benzene_angels, amount = 240},
            {type = fluid, name = nitric_acid_angels, amount = 240},
            {type = fluid, name = sulfuric_acid_angels, amount = 240}
        },
        results =
        {
            {type = fluid, name = nitrobenzene_liquid, amount = 240},
            {type = fluid, name = water_purified_angels, amount = 120}, -- 240
            {type = fluid, name = sulfuric_acid_angels, amount = 120} -- 240
        },
        main_product = nitrobenzene_liquid
    },
    {
        name = aniline_liquid,
        categories = {chemistry},
        subgroup = is_aquilo_recipe,
        icons = TWO_D_I(nitrobenzene_liquid, hydrogen_angels, aniline_liquid, water_purified_angels),
        order = h,
        -- C₆H₅NO₂(l) + 3H₂(g) -cat-> C₆H₇N(l) + 2H₂O(l)
        ingredients =
        {
            {type = fluid, name = nitrobenzene_liquid, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 180},
            {type = item, name = s_steel_catalyst_platinum, amount = 1}
        },
        results =
        {
            {type = fluid, name = aniline_liquid, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 60}, -- 120
            {type = item, name = s_steel_catalyst_platinum, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = aniline_liquid
    },
    {
        name = sodium_nitrite,
        categories = {angels_advanced_chemistry},
        subgroup = is_aquilo_recipe,
        icons = THREE_D_I(sodium_carbonate_solution, nitrogen_oxide_II_angels, nitrogen_oxide_IV_angels, sodium_nitrite, carbon_dioxide_angels, water_purified_angels),
        order = i,
        energy_required = 8, -- Na₂CO₃(aq) + NO(g) + NO₂(g) --> 2NaNO₂(s) + CO₂(g) + H₂O(l)
        ingredients =
        {
            {type = fluid, name = sodium_carbonate_solution, amount = 240},
            {type = fluid, name = nitrogen_oxide_II_angels, amount = 240},
            {type = fluid, name = nitrogen_oxide_IV_angels, amount = 240}
        },
        results =
        {
            {type = item, name = sodium_nitrite, amount = 32},
            {type = fluid, name = carbon_dioxide_angels, amount = 120}, -- 240
            {type = fluid, name = water_purified_angels, amount = 120} -- 240
        },
        main_product = sodium_nitrite
    },
    {
        name = benzenediazonium_chloride_solution,
        categories = {angels_advanced_chemistry},
        subgroup = is_aquilo_recipe,
        icons = THREE_D_I(aniline_liquid, sodium_nitrite, hydrochloric_acid_angels, benzenediazonium_chloride_solution, sodium_chloride_solution, water_purified_angels),
        order = j,
        -- C₆H₇N(l) + NaNO₂(s) + 2HCl(aq) --> C₆H₅N₂Cl(aq) + NaCl(aq) + 2H₂O(l)
        ingredients =
        {
            {type = fluid, name = aniline_liquid, amount = 120},
            {type = item, name = sodium_nitrite, amount = 8},
            {type = fluid, name = hydrochloric_acid_angels, amount = 240}
        },
        results =
        {
            {type = fluid, name = benzenediazonium_chloride_solution, amount = 120},
            {type = fluid, name = sodium_chloride_solution, amount = 60}, -- 120
            {type = fluid, name = water_purified_angels, amount = 120} -- 240
        },
        main_product = benzenediazonium_chloride_solution
    },
    {
        name = lactic_acid,
        categories = {angels_advanced_chemistry},
        subgroup = is_aquilo_recipe,
        icons = THREE_D_I(acetaldehyde, hydrogen_cyanide_gas, water_purified_angels, lactic_acid, nil, ammonia_angels),
        order = k,
        -- C₂H₄O(l) + HCN(g) + H₂O(l) --> C₃H₆O₃(l) + NH₃(g)
        ingredients =
        {
            {type = fluid, name = acetaldehyde, amount = 120},
            {type = fluid, name = hydrogen_cyanide_gas, amount = 120},
            {type = fluid, name = water_purified_angels, amount = 240}
        },
        results =
        {
            {type = fluid, name = lactic_acid, amount = 120},
            {type = fluid, name = ammonia_angels, amount = 60} -- 120
        },
        main_product = lactic_acid
    },
    {
        name = ethyl_lactate_liquid,
        categories = {chemistry},
        subgroup = is_aquilo_recipe,
        icons = TWO_D_I(lactic_acid, ethanol_angels, ethyl_lactate_liquid, water_purified_angels),
        order = l,
        -- C₃H₆O₃(l) + C₂H₆O(l) --> C₅H₁₀O₃(l) + H₂O(l)
        ingredients =
        {
            {type = fluid, name = lactic_acid, amount = 60},
            {type = fluid, name = ethanol_angels, amount = 60}
        },
        results =
        {
            {type = fluid, name = ethyl_lactate_liquid, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 30} -- 60
        },
        main_product = ethyl_lactate_liquid
    },
    {
        type = recipe,
        name = photoresist_liquid,
        categories = {angels_advanced_chemistry},
        subgroup = is_aquilo_recipe,
        icons = FOUR_I(liquid_plastic_angels, benzenediazonium_chloride_solution, ethyl_lactate_liquid, photoresist_liquid),
        order = m,
        -- Liquid Plastic + C₆H₅N₂Cl(aq) + C₅H₁₀O₃(l) --> Photoresist liquid
        ingredients =
        {
            {type = fluid, name = liquid_plastic_angels, amount = 120},
            {type = fluid, name = benzenediazonium_chloride_solution, amount = 120},
            {type = fluid, name = ethyl_lactate_liquid, amount = 120}
        },
        results = {{type = fluid, name = photoresist_liquid, amount = 120}},
        main_product = photoresist_liquid
    },
    {
        name = semiconductor,
        categories = {electromagnetics},
        subgroup = is_aquilo_recipe,
        icons = R_P_I(semiconductor, nil, nil, number_1),
        order = n,
        allow_productivity = true,
        allow_quality = true,
        -- Plastic + Germanium plate + Antimony plate + Platinum wire + Photoresist liquid --> Semiconductor
        ingredients =
        {
            {type = item, name = plastic, amount = 4},
            {type = item, name = antimony_plate, amount = 4},
            {type = item, name = germanium_plate, amount = 4},
            {type = item, name = platinum_cable, amount = 4},
            {type = fluid, name = photoresist_liquid, amount = 60}
        },
        results = {{type = item, name = semiconductor, amount = 2}},
        main_product = semiconductor
    },
    {
        name = semiconductor_2,
        categories = {electromagnetics},
        subgroup = is_aquilo_recipe,
        icons = R_P_I(semiconductor, nil, nil, number_2),
        order = n_a,
        allow_productivity = true,
        allow_quality = true,
        -- LDS + Gallium arsenide + Gallium nitride + Niobium-titanium wire + Photoresist --> Semiconductor T2
        ingredients =
        {
            {type = item, name = low_density_structure, amount = 4},
            {type = item, name = gallium_arsenide, amount = 4},
            {type = item, name = gallium_nitride, amount = 4},
            {type = item, name = niobium_titanium_cable, amount = 4},
            {type = fluid, name = photoresist_liquid, amount = 60}
        },
        results = {{type = item, name = semiconductor, amount = 4}},
        main_product = semiconductor
    }
})

-- SLAG PROCESSING
aquilo_slag_processing = "aquilo-slag-processing"
TIMSABA.functions.create_recipes
({
    {
        localised_name = {"recipe-name.angels-slag_processing_2", {"item-name." .. antimonite_ore}, {"item-name." .. germanite_ore}},
        name = aquilo_slag_processing,
        categories = {crystallizing_4},
        subgroup = is_slag_processing_2,
        icons = THREE_R_I(sludge_mineral, antimonite_ore, germanite_ore),
        order = c .. "-" .. data_planet[planet_aquilo].order,
        allow_productivity = true,
        energy_required = 8,
        ingredients = {{type = fluid, name = sludge_mineral, amount = 240}},
        results =
        {
            {type = item, name = antimonite_ore, amount = 8, independent_probability = 0.5},
            {type = item, name = germanite_ore, amount = 8, independent_probability = 0.5}
        },
        surface_conditions = {{property = pressure, min = 300, max = 300}},
        hide_from_signal_gui = false
    }
})