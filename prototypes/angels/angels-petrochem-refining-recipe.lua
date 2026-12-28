-- BASIC PETROCHEN
water_saline_electrolysis_2 = "water-saline-electrolysis-2"
water_thermal_electrolysis = "water-thermal-electrolysis"
water_thermal_electrolysis_2 = water_thermal_electrolysis .. "-2"
water_superheavy_electrolysis = "water-superheavy-electrolysis"
water_superheavy_electrolysis_2 = water_superheavy_electrolysis .. "-2"
TIMSABA.functions.create_recipes
({
    {
        localised_name = {"recipe-name." .. water_saline_electrolysis_2},
        name = water_saline_electrolysis_2,
        categories = {angels_electrolysis},
        subgroup = is_basics,
        icons = FOUR_R_I(water_saline_angels, hydrogen_angels, chlorine_angels, oxygen_angels, number_2),
        order = c_b,
        energy_required = 8, -- 4H₂O(2NaCl)(l) --> Cl₂(g) + 4H₂(g) + 2O₂(g)
        ingredients =
        {
            {type = fluid, name = water_saline_angels, amount = 240},
            {type = item, name = electrode, amount = 1}
        },
        results =
        {
            {type = fluid, name = chlorine_angels, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 240},
            {type = fluid, name = oxygen_angels, amount = 120},
            {type = item, name = electrode, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = electrode_used, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"HHH", water_saline_angels, "OOO"})
    },
    {
        name = water_thermal_electrolysis,
        categories = {angels_electrolysis},
        subgroup = is_basics,
        icons = FOUR_R_I(water_thermal_angels, hydrogen_angels, chlorine_angels, oxygen_angels, number_1),
        order = d_a,
        energy_required = 16, -- 4H₂O(MeCln)(l) --> 4Cl₂(g) + 4H₂(g) + 2O₂(g)
        ingredients =
        {
            {type = fluid, name = water_thermal_angels, amount = 240}
        },
        results =
        {
            {type = fluid, name = chlorine_angels, amount = 240},
            {type = fluid, name = hydrogen_angels, amount = 240},
            {type = fluid, name = oxygen_angels, amount = 120}
        },
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"ClClCl", water_thermal_angels, "HHH"})
    },
    {
        localised_name = {"recipe-name." .. water_thermal_electrolysis_2},
        name = water_thermal_electrolysis_2,
        categories = {angels_electrolysis},
        subgroup = is_basics,
        icons = FOUR_R_I(water_thermal_angels, hydrogen_angels, chlorine_angels, oxygen_angels, number_2),
        order = d_b,
        energy_required = 8, -- 4H₂O(MeCln)(l) --> 4Cl₂(g) + 4H₂(g) + 2O₂(g)
        ingredients =
        {
            {type = fluid, name = water_thermal_angels, amount = 240},
            {type = item, name = electrode, amount = 1}
        },
        results =
        {
            {type = fluid, name = chlorine_angels, amount = 240},
            {type = fluid, name = hydrogen_angels, amount = 240},
            {type = fluid, name = oxygen_angels, amount = 120},
            {type = item, name = electrode, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = electrode_used, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"ClClCl", water_thermal_angels, "HHH"})
    },
    {
        name = water_superheavy_electrolysis,
        categories = {angels_electrolysis},
        subgroup = is_basics,
        icons = FOUR_R_I(water_superheavy, tritium_gas, nil, oxygen_angels, number_1),
        order = f_a,
        energy_required = 16, -- 2T₂O(l) --> 2T₂(g) + O₂(g)
        ingredients =
        {
            {type = fluid, name = water_superheavy, amount = 240}
        },
        results =
        {
            {type = fluid, name = tritium_gas, amount = 240},
            {type = fluid, name = oxygen_angels, amount = 120}
        }
    },
    {
        localised_name = {"recipe-name." .. water_superheavy_electrolysis_2},
        name = water_superheavy_electrolysis_2,
        categories = {angels_electrolysis},
        subgroup = is_basics,
        icons = FOUR_R_I(water_superheavy, tritium_gas, nil, oxygen_angels, number_2),
        order = f_b,
        energy_required = 8, -- 2T₂O(l) --> 2T₂(g) + O₂(g)
        ingredients =
        {
            {type = fluid, name = water_superheavy, amount = 240},
            {type = item, name = electrode, amount = 1}
        },
        results =
        {
            {type = fluid, name = tritium_gas, amount = 240},
            {type = fluid, name = oxygen_angels, amount = 120},
            {type = item, name = electrode, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = electrode_used, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        }
    }
})

-- BASIC PETROCHEN FLUIDS
TIMSABA.functions.create_recipes
({
    {
        name = argon_gas,
        categories = {angels_gas_refining},
        subgroup = is_basic_fluids,
        icons = FOUR_R_I(compressed_air, nitrogen_angels, oxygen_angels, argon_gas),
        order = h,
        energy_required = 8,
        ingredients = {{type = fluid, name = compressed_air, amount = 240}},
        results =
        {
            {type = fluid, name = nitrogen_angels, amount = 240},
            {type = fluid, name = oxygen_angels, amount = 120},
            {type = fluid, name = argon_gas, amount = 7.5}
        },
        main_product = argon_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NNN", compressed_air, "OOO"})
    },
    {
        name = hydrogen_liquid,
        categories = {cryogenics},
        subgroup = is_basic_fluids,
        icons = TWO_I(hydrogen_angels, hydrogen_liquid),
        order = i,
        energy_required = 8,
        ingredients =
        {
            {type = fluid, name = hydrogen_angels, amount = 240},
            {type = fluid, name = fluoroketone, amount = 240}
        },
        results =
        {
            {type = fluid, name = hydrogen_liquid, amount = 240},
            {type = fluid, name = fluoroketone_hot, amount = 120} -- 240
        },
        main_product = hydrogen_liquid
    },
    {
        name = oxygen_liquid,
        categories = {cryogenics},
        subgroup = is_basic_fluids,
        icons = TWO_I(oxygen_angels, oxygen_liquid),
        order = j,
        energy_required = 8,
        ingredients =
        {
            {type = fluid, name = oxygen_angels, amount = 240},
            {type = fluid, name = fluoroketone, amount = 240}
        },
        results =
        {
            {type = fluid, name = oxygen_liquid, amount = 240},
            {type = fluid, name = fluoroketone_hot, amount = 120} -- 240
        },
        main_product = oxygen_liquid
    }
})

-- COAL
activated_carbon_2 = activated_carbon .. "-2"
raw_graphite_block_2 = raw_graphite_block .. "-2"
TIMSABA.functions.create_recipes
({
    {
        name = activated_carbon,
        categories = {chemistry},
        subgroup = is_coal,
        icons = TWO_D_I(coke_angels, steam, activated_carbon, synthesis_angels),
        order = e,
        -- Coke(s) + H₂O(g) --> Activated carbon(s) + (CO + H₂)(g)
        ingredients =
        {
            {type = item, name = coke_angels, amount = 4},
            {type = fluid, name = steam, amount = 60}
        },
        results =
        {
            {type = item, name = activated_carbon, amount = 4},
            {type = fluid, name = synthesis_angels, amount = 60}
        },
        main_product = activated_carbon,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CCC", "CCC", steam, synthesis_angels})
    },
    {
        localised_name = {"item-name." .. activated_carbon},
        name = activated_carbon_2,
        categories = {chemistry},
        subgroup = is_coal,
        icons = TWO_I(wood_charcoal, activated_carbon),
        order = e_a,
        -- Charcoal(s) -KOH(aq)-> Activated carbon(s)
        ingredients =
        {
            {type = item, name = wood_charcoal, amount = 4},
            {type = fluid, name = potassium_hydroxide_solution, amount = 60}
        },
        results =
        {
            {type = item, name = activated_carbon, amount = 4},
            {type = fluid, name = potassium_hydroxide_solution, amount = 30} -- 60
        },
        main_product = activated_carbon,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CCC", "CCC"})
    },
    {
        name = pitch,
        categories = {chemistry},
        subgroup = is_coal,
        icons = FOUR_THREE_R_I(coal_tar_liquid, nil, steam, pitch, phenol, benzene_angels, hydrogen_angels),
        order = f,
        -- 2C₁₀H₈(l) + 2H₂O(g) --> 2C(s) + 2C₆H₆O(s) + C₆H₆(l) + H₂(g)
        ingredients =
        {
            {type = fluid, name = coal_tar_liquid, amount = 60},
            {type = fluid, name = steam, amount = 60}
        },
        results =
        {
            {type = item, name = pitch, amount = 4},
            {type = item, name = phenol, amount = 4},
            {type = fluid, name = benzene_angels, amount = 30},
            {type = fluid, name = hydrogen_angels, amount = 30}
        },
        main_product = pitch,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CCC", "C10H8", steam, "C6H6OC6H6H2"})
    },
    {
        name = raw_graphite_block,
        categories = {advanced_crafting},
        subgroup = is_coal,
        icons = THREE_I(coke_angels, pitch, raw_graphite_block),
        order = g,
        -- Coke + Pitch --> Raw graphite block
        ingredients =
        {
            {type = item, name = coke_angels, amount = 4},
            {type = item, name = pitch, amount = 4}
        },
        results = {{type = item, name = raw_graphite_block, amount = 1}},
        main_product = raw_graphite_block
    },
    {
        localised_name = {"item-name." .. raw_graphite_block},
        name = raw_graphite_block_2,
        categories = {advanced_crafting},
        subgroup = is_coal,
        icons = THREE_I(graphite_chips, pitch, raw_graphite_block),
        order = g_a,
        -- Graphite chips + Pitch --> Raw graphite block
        ingredients =
        {
            {type = item, name = graphite_chips, amount = 4},
            {type = item, name = pitch, amount = 4}
        },
        results = {{type = item, name = raw_graphite_block, amount = 1}},
        main_product = raw_graphite_block
    },
    {
        name = graphite_block,
        categories = {smelting},
        subgroup = is_coal,
        icons = TWO_I(raw_graphite_block, graphite_block),
        order = h,
        -- Raw graphite block --> Graphite block
        ingredients = {{type = item, name = raw_graphite_block, amount = 4}},
        results = {{type = item, name = graphite_block, amount = 4}},
        main_product = graphite_block
    },
    {
        name = graphite_plate,
        categories = {advanced_crafting},
        subgroup = is_coal,
        icons = THREE_R_I(graphite_block, graphite_plate, graphite_chips),
        order = i,
        allow_productivity = true,
        allow_quality = true,
        -- Graphite block --> Graphite plate + Graphite chips
        ingredients = {{type = item, name = graphite_block, amount = 1}},
        results =
        {
            {type = item, name = graphite_plate, amount = 4, shared_probability = {min = 0.0, max = 0.5}},
            {type = item, name = graphite_chips, amount = 4, shared_probability = {min = 0.5, max = 1.0}, ignored_by_productivity = 4}
        },
        main_product = graphite_plate
    },
    {
        name = graphite_electrode,
        categories = {smelting},
        subgroup = is_coal,
        icons = THREE_I(graphite_block, pitch, graphite_electrode),
        order = k,
        -- Graphite block + Pitch --> Graphite electrode
        ingredients =
        {
            {type = item, name = graphite_block, amount = 1},
            {type = item, name = pitch, amount = 4}
        },
        results = {{type = item, name = graphite_electrode, amount = 4}},
        main_product = graphite_electrode
    },
    {
        name = carbon_nanotube,
        categories = {angels_electrolysis},
        subgroup = is_coal,
        icons = FOUR_R_I(graphite_electrode, carbon_nanotube, nil, graphite_chips),
        order = l,
        allow_quality = true,
        energy_required = 8, -- Graphite electrode -cat/Ar(g)-> Carbon nanotube + Graphite chips
        ingredients =
        {
            {type = item, name = graphite_electrode, amount = 16},
            {type = fluid, name = argon_gas, amount = 240},
            {type = item, name = s_steel_catalyst_Co_Ni, amount = 1}
        },
        results =
        {
            {type = item, name = carbon_nanotube, amount = 8},
            {type = item, name = graphite_chips, amount = 8},
            {type = fluid, name = argon_gas, amount = 120}, -- 240
            {type = item, name = s_steel_catalyst_Co_Ni, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = carbon_nanotube,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CCC", "CCC", "CCC"})
    },
    {
        name = graphene_oxide,
        categories = {chemistry},
        subgroup = is_coal,
        icons = THREE_D_I(graphite_plate, potassium_permanganate, sulfuric_acid_angels, graphene_oxide, manganese_sulfate_II_solution, potassium_sulfate_solution),
        order = m,
        allow_quality = true,
        -- Graphite plate + 2KMnO₄(s) + 3H₂SO₄(l) --> Graphene oxide + 2MnSO₄(aq) + K₂SO₄(aq)
        ingredients =
        {
            {type = item, name = graphite_plate, amount = 4},
            {type = item, name = potassium_permanganate, amount = 8},
            {type = fluid, name = sulfuric_acid_angels, amount = 180}
        },
        results =
        {
            {type = item, name = graphene_oxide, amount = 4},
            {type = fluid, name = manganese_sulfate_II_solution, amount = 60}, -- 120
            {type = fluid, name = potassium_sulfate_solution, amount = 30} -- 60
        },
        main_product = graphene_oxide,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CCO", "CCC", "KMnO4H2SO4", "MnSO4WpK2SO4Wp"})
    },
    {
        name = graphene,
        categories = {chemistry},
        subgroup = is_coal,
        icons = THREE_D_I(graphene_oxide, nil, dinitrogen_tetroxide_angels, graphene, nitrogen_angels, steam),
        order = n,
        allow_quality = true,
        -- Graphene oxide + N₂H₄(l) --> Graphene + N₂(g) + H₂O(g)
        ingredients =
        {
            {type = item, name = graphene_oxide, amount = 4},
            {type = fluid, name = dinitrogen_tetroxide_angels, amount = 60}
        },
        results =
        {
            {type = item, name = graphene, amount = 4},
            {type = fluid, name = nitrogen_angels, amount = 30}, -- 60
            {type = fluid, name = steam, amount = 30}, -- 60
        },
        main_product = graphene,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CCC", "CCO", "N2H4", "N2"})
    },
    -- COAL FLUID
    {
        name = coal_tar_liquid,
        categories = {angels_liquifying},
        subgroup = is_carbon_fluid_1,
        icons = TWO_I(coal, coal_tar_liquid),
        order = d,
        -- Coal crushed --> Coal tar liquid
        ingredients = {{type = item, name = coal, amount = 4}},
        results = {{type = fluid, name = coal_tar_liquid, amount = 60}},
        main_product = coal_tar_liquid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CCC", nil, "CCC"})
    }
})

-- CARBON FLUIDS 1
carbonic_acid_reversed = "carbonic-acid-reversed"
TIMSABA.functions.create_recipes
({
    {
        name = carbonic_acid_reversed,
        categories = {chemistry},
        subgroup = is_carbon_fluid_1,
        icons = THREE_R_I(carbonic_acid, water_purified_angels, carbon_dioxide_angels),
        order = c_a,
        -- H₂CO₃(aq) --> 2H₂O(l) + CO₂(g)
        ingredients = {{type = fluid, name = carbonic_acid, amount = 60}},
        results =
        {
            {type = fluid, name = water_purified_angels, amount = 120},
            {type = fluid, name = carbon_dioxide_angels, amount = 60}
        },
        main_product = water_purified_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"WpWpWp", "H2CO3Wp", nil, "CO2"})
    }
})

-- NITROGEN
ammonium_nitrate_2 = "ammonium-nitrate-2"
ammonium_chloride_reprocess = "ammonium-chloride-reprocess"
ammonium_hydrosulfate_reprocess = "ammonium-hydrosulfate-reprocess"
ammonia_gas_2 = "ammonia-gas-2"
nitrogen_monoxide_2 = "nitrogen-monoxide-2"
gaseous_nitric_acid_cooling = "gaseous-nitric-acid-cooling"
nitric_acid_2 = "nitric-acid-liquid-2"
nitric_acid_3 = "nitric-acid-liquid-3"
melamine_solution_2 = "melamine-solution-2"
ammonium_chloride_solution_2 = "ammonium-chloride-solution-2"
ammonium_sulfate_solution_2 = "ammonium-sulfate-solution-2"
TIMSABA.functions.create_recipes
({
    {
        localised_name = {"item-name." .. ammonium_nitrate_angels},
        name = ammonium_nitrate_2,
        categories = {chemistry},
        subgroup = is_nitrogen,
        icons = TWO_D_I(ammonium_nitrate_solution, silica_gel, ammonium_nitrate_angels, moist_silica_gel),
        order = a_a,
        -- NH₄NO₃(aq) + SiO₂(s) --> NH₄NO₃(s) + SiO₂*H₂O(s)
        ingredients =
        {
            {type = fluid, name = ammonium_nitrate_solution, amount = 60},
            {type = item, name = silica_gel, amount = 4}
        },
        results =
        {
            {type = item, name = ammonium_nitrate_angels, amount = 4},
            {type = item, name = moist_silica_gel, amount = 2} -- 4
        },
        main_product = ammonium_nitrate_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NH4NO3", "NH4NO3Wp", "SiO2", "SiO2Wp"})
    },
    {
        name = ammonium_sulfate,
        categories = {chemistry},
        subgroup = is_nitrogen,
        icons = THREE_I(ammonia_angels, sulfuric_acid_angels, ammonium_sulfate),
        order = d,
        -- 2NH₃(g) + H₂SO₄(l) --> (NH₄)₂SO₄(s)
        ingredients =
        {
            {type = fluid, name = ammonia_angels, amount = 120},
            {type = fluid, name = sulfuric_acid_angels, amount = 60}
        },
        results = {{type = item, name = ammonium_sulfate, amount = 4}},
        main_product = ammonium_sulfate,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"N2H8SO4", "NH3", "H2SO4"})
    },
    {
        name = ammonium_chloride,
        categories = {chemistry},
        subgroup = is_nitrogen,
        icons = THREE_I(ammonia_angels, hydrogen_chloride_angels, ammonium_chloride),
        order = e,
        -- NH₃(g) + HCl(g) --> NH₄Cl(s)
        ingredients =
        {
            {type = fluid, name = ammonia_angels, amount = 60},
            {type = fluid, name = hydrogen_chloride_angels, amount = 60}
        },
        results = {{type = item, name = ammonium_chloride, amount = 4}},
        main_product = ammonium_chloride,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NH4Cl", "NH3", "HCl"})
    },
    {
        name = ammonium_chloride_reprocess,
        categories = {chemistry},
        subgroup = is_nitrogen,
        icons = TWO_D_I(ammonium_chloride, sodium_hydroxide_solution_angels, ammonia_solution, sodium_chloride_solution),
        order = e_a,
        -- NH₄Cl(s) + NaOH(aq) --> NH₃(aq) + NaCl(aq)
        ingredients =
        {
            {type = item, name = ammonium_chloride, amount = 4},
            {type = fluid, name = sodium_hydroxide_solution_angels, amount = 60},
        },
        results =
        {
            {type = fluid, name = ammonia_solution, amount = 60},
            {type = fluid, name = sodium_chloride_solution, amount = 60}
        },
        main_product = ammonia_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NH3Wp", "NH4Cl", "NaOHWp", "NaClWp"})
    },
    {
        name = ammonium_hydrosulfate_reprocess,
        categories = {angels_advanced_chemistry},
        subgroup = is_nitrogen,
        icons = FOUR_R_I(ammonium_hydrosulfate, ammonia_angels, sulfur_trioxide_gas, steam),
        order = f_a,
        energy_required = 8, -- NH₄HSO₄(s) --> NH₃(g) + SO₃(g) + H₂O(g)
        ingredients = {{type = item, name = ammonium_hydrosulfate, amount = 16}},
        results =
        {
            {type = fluid, name = ammonia_angels, amount = 240},
            {type = fluid, name = sulfur_trioxide_gas, amount = 240},
            {type = fluid, name = steam, amount = 240}
        },
        main_product = ammonia_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NH3", "NH4HSO4", "SO3", "StStSt"})
    },
    {
        name = hexamethylenediamine,
        categories = {chemistry},
        subgroup = is_nitrogen,
        icons = THREE_I(adiponitrile_liquid, hydrogen_angels, hexamethylenediamine),
        order = g,
        -- C₆H₈N₂(l) + 4H₂(g) --> С₆H₁₆N₂(s)
        ingredients =
        {
            {type = fluid, name = adiponitrile_liquid, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 240}
        },
        results = {{type = item, name = hexamethylenediamine, amount = 4}},
        main_product = hexamethylenediamine,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"С6H16N2", "C6H8N2", "H2"})
    },
    {
        name = imidazole,
        categories = {chemistry},
        subgroup = is_nitrogen,
        icons = TWO_D_I(imidazole_solution, silica_gel, imidazole, moist_silica_gel),
        order = h,
        -- C₃H₄N₂(aq) + SiO₂(s) --> C₃H₄N₂(s) + SiO₂*H₂O(s)
        ingredients =
        {
            {type = fluid, name = imidazole_solution, amount = 60},
            {type = item, name = silica_gel, amount = 4}
        },
        results =
        {
            {type = item, name = imidazole, amount = 4},
            {type = item, name = moist_silica_gel, amount = 2} -- 4
        },
        main_product = imidazole,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C3H4N2", "C3H4N2Wp", "SiO2", "SiO2Wp"})
    },
    {
        name = imidazolium_salt,
        categories = {chemistry},
        subgroup = is_nitrogen,
        icons = THREE_I(imidazole, chlorobutane_liquid, imidazolium_salt),
        order = i,
        -- C₃H₄N₂(s) + C₄H₉Cl(l) -Ar-> [C₇H₁₃N₂]Cl(s)
        ingredients =
        {
            {type = item, name = imidazole, amount = 4},
            {type = fluid, name = chlorobutane_liquid, amount = 60},
            {type = fluid, name = argon_gas, amount = 60}
        },
        results =
        {
            {type = item, name = imidazolium_salt, amount = 4},
            {type = fluid, name = argon_gas, amount = 30} -- 60
        },
        main_product = imidazolium_salt,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C7H13N2Cl", "C3H4N2", "C4H9Cl"})
    },
    {
        name = hydrazobisisobutyronitrile,
        categories = {angels_advanced_chemistry},
        subgroup = is_nitrogen,
        icons = THREE_D_I(acetone_angels, hydrazine_angels, hydrogen_cyanide_gas, hydrazobisisobutyronitrile, nil, water_purified_angels),
        order = k,
        -- 2C₃H₆O(l) + N₂H₄(l) + 2HCN(g) --> C₈H₁₄N₄(s) + 2H₂O(l)
        ingredients =
        {
            {type = fluid, name = acetone_angels, amount = 480},
            {type = fluid, name = hydrazine_angels, amount = 240},
            {type = fluid, name = hydrogen_cyanide_gas, amount = 480}
        },
        results =
        {
            {type = item, name = hydrazobisisobutyronitrile, amount = 16},
            {type = fluid, name = water_purified_angels, amount = 240} -- 480
        },
        main_product = hydrazobisisobutyronitrile
    },
    {
        name = azobisisobutyronitrile,
        categories = {chemistry},
        subgroup = is_nitrogen,
        icons = TWO_D_I(hydrazobisisobutyronitrile, chlorine_angels, azobisisobutyronitrile, hydrogen_chloride_angels),
        order = l,
        -- C₈H₁₄N₄(s) + Cl₂(g) --> C₈H₁₂N₄(s) + 2HCl(g)
        ingredients =
        {
            {type = item, name = hydrazobisisobutyronitrile, amount = 4},
            {type = fluid, name = chlorine_angels, amount = 60}
        },
        results =
        {
            {type = item, name = azobisisobutyronitrile, amount = 4},
            {type = fluid, name = hydrogen_chloride_angels, amount = 60} -- 120
        },
        main_product = azobisisobutyronitrile,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C8H12N4", "C8H14N4", "ClClCl", "HCl"})
    },
    -- FLUID
    {
        localised_name = {"fluid-name." .. ammonia_angels},
        name = ammonia_gas_2,
        categories = {chemistry},
        subgroup = is_nitrogen_fluids,
        -- 3H₂(g) + N₂(g) -cat-> 2NH₃(g)
        icons = THREE_I(hydrogen_angels, nitrogen_angels, ammonia_angels, number_2),
        order = b_a,
        ingredients =
        {
            {type = fluid, name = hydrogen_angels, amount = 90},
            {type = fluid, name = nitrogen_angels, amount = 30},
            {type = item, name = s_steel_catalyst_iron, amount = 1}
        },
        results =
        {
            {type = fluid, name = ammonia_angels, amount = 60},
            {type = item, name = s_steel_catalyst_iron, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = ammonia_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NH3", "HHH", "NNN"})
    },
    {
        localised_name = {"fluid-name." .. nitrogen_oxide_II_angels},
        name = nitrogen_monoxide_2,
        categories = {chemistry},
        subgroup = is_nitrogen_fluids,
        -- 4NH₃(g) + 5O₂(g) -cat-> 4NO(g) + 6H₂O(g)
        icons = TWO_D_I(ammonia_angels, oxygen_angels, nitrogen_oxide_II_angels, steam),
        order = c_a,
        ingredients =
        {
            {type = fluid, name = ammonia_angels, amount = 60},
            {type = fluid, name = oxygen_angels, amount = 30},
            {type = item, name = s_steel_catalyst_platinum, amount = 1}
        },
        results =
        {
            {type = fluid, name = nitrogen_oxide_II_angels, amount = 60},
            {type = fluid, name = steam, amount = 60},
            {type = item, name = s_steel_catalyst_platinum, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = nitrogen_oxide_II_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NO", "NH3", "OOO", "StStSt"})
    },
    {
        name = gaseous_nitric_acid_cooling,
        categories = {angels_cooling},
        subgroup = is_nitrogen_fluids,
        -- HNO₃(g) -H₂O-> HNO₃(l)
        icons = TWO_I(gaseous_nitric_acid, nitric_acid_angels),
        order = f_b,
        ingredients =
        {
            {type = fluid, name = gaseous_nitric_acid, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results =
        {
            {type = fluid, name = nitric_acid_angels, amount = 60},
            {type = fluid, name = steam, amount = 30} -- 60
        },
        main_product = nitric_acid_angels
    },
    {
        localised_name = {"fluid-name." .. nitric_acid_angels},
        name = nitric_acid_2,
        categories = {angels_advanced_chemistry},
        subgroup = is_nitrogen_fluids,
        icons = THREE_D_I(nitrous_acid, chlorine_angels, water_purified_angels, nitric_acid_angels, nil, hydrogen_chloride_angels),
        order = f_c,
        energy_required = 8, -- HNO₂(l) + Cl₂(g) + H₂O(l) --> HNO₃(l) + 2HCl(g)
        ingredients =
        {
            {type = fluid, name = nitrogen_oxide_III_liquid, amount = 240},
            {type = fluid, name = chlorine_angels, amount = 240},
            {type = fluid, name = water_purified_angels, amount = 240}
        },
        results =
        {
            {type = fluid, name = nitric_acid_angels, amount = 240},
            {type = fluid, name = hydrogen_chloride_angels, amount = 480}
        },
        main_product = nitric_acid_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"HNO3", "HNO2Cl2Wp", "HCl"})
    },
    {
        localised_name = {"fluid-name." .. nitric_acid_angels},
        name = nitric_acid_3,
        categories = {chemistry},
        subgroup = is_nitrogen_fluids,
        icons = TWO_D_I(nitrous_acid, hydrogen_peroxide, nitric_acid_angels, water_purified_angels),
        order = f_d,
        -- HNO₂(l) + H₂O₂(l) --> HNO₃(l) + H₂O(l)
        ingredients =
        {
            {type = fluid, name = nitrous_acid, amount = 60},
            {type = fluid, name = hydrogen_peroxide, amount = 60}
        },
        results =
        {
            {type = fluid, name = nitric_acid_angels, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 30} -- 60
        },
        main_product = nitric_acid_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"HNO3", "HNO2", "H2O2", "WpWpWp"})
    },
    {
        localised_name = {"fluid-name." .. melamine_solution_angels},
        name = melamine_solution_2,
        categories = {chemistry},
        subgroup = is_nitrogen_fluids,
        icons = TWO_D_I(dicyandiamide_solution, ammonia_angels, melamine_solution_angels, ammonia_solution),
        order = g_a,
        -- 3(NH₂)₂(CN)₂(aq) + NH₃(g) --> 2C₃H₆N₆(aq) + NH₃(aq)
        ingredients =
        {
            {type = fluid, name = dicyandiamide_solution, amount = 90},
            {type = fluid, name = ammonia_angels, amount = 30}
        },
        results =
        {
            {type = fluid, name = melamine_solution_angels, amount = 60},
            {type = fluid, name = ammonia_solution, amount = 15} -- 30
        },
        main_product = melamine_solution_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C3H6N6Wp", "N2H4C2N2", "NH3", "NH3Wp"})
    },
    {
        localised_name = {"fluid-name." .. ammonium_chloride_solution_angels},
        name = ammonium_chloride_solution_2,
        categories = {angels_liquifying},
        subgroup = is_nitrogen_fluids,
        icons = THREE_I(ammonium_chloride, water_purified_angels, ammonium_chloride_solution_angels),
        order = o_a,
        -- NH₄Cl(s) + H₂O(l) --> NH₄Cl(aq)
        ingredients =
        {
            {type = item, name = ammonium_chloride, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results = {{type = fluid, name = ammonium_chloride_solution_angels, amount = 60}},
        main_product = ammonium_chloride_solution_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NH4ClWp", "WpWpWp", "NH4Cl"})
    },
    {
        name = dicyandiamide_solution,
        categories = {chemistry},
        subgroup = is_nitrogen_fluids,
        icons = THREE_R_I(cyanamide_solution, dicyandiamide_solution, water_purified_angels),
        order = q,
        -- 2NH₂CN(aq) --> (NH₂)₂(CN)₂(aq) + H₂O(l)
        ingredients = {{type = fluid, name = cyanamide_solution, amount = 60}},
        results =
        {
            {type = fluid, name = dicyandiamide_solution, amount = 30},
            {type = fluid, name = water_purified_angels, amount = 15} -- 30
        },
        main_product = dicyandiamide_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"N2H4C2N2", "NH2CNWp", nil, "WpWpWp"})
    },
    {
        name = ammonium_sulfate_solution,
        categories = {angels_liquifying},
        subgroup = is_nitrogen_fluids,
        icons = THREE_I(ammonium_sulfate, water_purified_angels, ammonium_sulfate_solution),
        order = r,
        -- (NH₄)₂SO₄(s) + H₂O(l) --> (NH₄)₂SO₄(aq)
        ingredients =
        {
            {type = item, name = ammonium_sulfate, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results = {{type = fluid, name = ammonium_sulfate_solution, amount = 60}},
        main_product = ammonium_sulfate_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"N2H8SO4Wp", "N2H8SO4", "WpWpWp"})
    },
    {
        localised_name = {"fluid-name." .. ammonium_sulfate_solution},
        name = ammonium_sulfate_solution_2,
        categories = {chemistry},
        subgroup = is_nitrogen_fluids,
        icons = THREE_I(ammonium_hydrosulfate, ammonia_solution, ammonium_sulfate_solution),
        order = r_a,
        -- NH₄HSO₄(s) + NH₃(aq) --> (NH₄)₂SO₄(aq)
        ingredients =
        {
            {type = item, name = ammonium_hydrosulfate, amount = 4},
            {type = fluid, name = ammonia_solution, amount = 60}
        },
        results = {{type = fluid, name = ammonium_sulfate_solution, amount = 60}},
        main_product = ammonium_sulfate_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"N2H8SO4Wp", "NH4HSO4", "NH3Wp"})
    },
    {
        name = acrylonitrile,
        categories = {angels_advanced_chemistry},
        subgroup = is_nitrogen_fluids,
        icons = TWO_D_I(acetylene_gas, hydrogen_cyanide_gas, acrylonitrile, water_purified_angels),
        order = s,
        energy_required = 8, -- C₂H₂(g) + HCN(g) -NH₄CuCl₂(aq)-> C₃H₃N(l)
        ingredients =
        {
            {type = fluid, name = acetylene_gas, amount = 240},
            {type = fluid, name = hydrogen_cyanide_gas, amount = 240},
            {type = fluid, name = ammonium_dichlorocuprate_I_solution, amount = 240}
        },
        results =
        {
            {type = fluid, name = acrylonitrile, amount = 240},
            {type = fluid, name = water_purified_angels, amount = 120}, -- 240
            {type = fluid, name = ammonium_dichlorocuprate_I_solution, amount = 120} -- 240
        },
        main_product = acrylonitrile,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C3H3N", "C2H2HCN", "WpWpWp"})
    },
    {
        name = acetone_cyanohydrin,
        categories = {angels_advanced_chemistry},
        subgroup = is_nitrogen_fluids,
        icons = THREE_I(methanol_angels, hydrogen_cyanide_gas, acetone_cyanohydrin),
        order = t,
        energy_required = 8, -- C₃H₆O(l) + HCN(g) -NaOH(aq)-> C₄H₇NO(l)
        ingredients =
        {
            {type = fluid, name = methanol_angels, amount = 240},
            {type = fluid, name = hydrogen_cyanide_gas, amount = 240},
            {type = fluid, name = sodium_hydroxide_solution_angels, amount = 3.75}
        },
        results =
        {
            {type = fluid, name = acetone_cyanohydrin, amount = 240}
        },
        main_product = acetone_cyanohydrin
    },
    {
        name = nitrogen_oxide_I_gas,
        categories = {chemistry},
        subgroup = is_nitrogen_fluids,
        icons = THREE_R_I(ammonium_nitrate_angels, nitrogen_oxide_I_gas, steam),
        order = u,
        -- NH₄NO₃(s) --> N₂O(g) + 2H₂O(g)
        ingredients = {{type = item, name = ammonium_nitrate_angels, amount = 4}},
        results =
        {
            {type = fluid, name = nitrogen_oxide_I_gas, amount = 60},
            {type = fluid, name = steam, amount = 60} -- 120
        },
        main_product = nitrogen_oxide_I_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"N2O", "NH4NO3", nil, "StStSt"})
    },
    {
        name = adiponitrile_liquid,
        categories = {chemistry},
        subgroup = is_nitrogen_fluids,
        icons = THREE_I(butadiene_angels, hydrogen_cyanide_gas, adiponitrile_liquid),
        order = w,
        -- C₄H₆(g) + 2HCN(g) --> C₆H₈N₂(l)
        ingredients =
        {
            {type = fluid, name = butadiene_angels, amount = 60},
            {type = fluid, name = hydrogen_cyanide_gas, amount = 120}
        },
        results = {{type = fluid, name = adiponitrile_liquid, amount = 60}},
        main_product = adiponitrile_liquid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C6H8N2", "C4H6", "HCN"})
    },
    {
        name = imidazole_solution,
        categories = {angels_advanced_chemistry},
        subgroup = is_nitrogen_fluids,
        icons = THREE_D_I(glyoxal_liquid, formaldehyde_angels, ammonia_angels, imidazole_solution, nil, water_purified_angels),
        order = x,
        energy_required = 8, -- C₂H₂O₂(l) + CH₂O(l) + 2NH₃(g) --> C₃H₄N₂(aq) + 2H₂O(l)
        ingredients =
        {
            {type = fluid, name = glyoxal_liquid, amount = 240},
            {type = fluid, name = formaldehyde_angels, amount = 240},
            {type = fluid, name = ammonia_angels, amount = 480}
        },
        results =
        {
            {type = fluid, name = imidazole_solution, amount = 240},
            {type = fluid, name = water_purified_angels, amount = 240} -- 480
        },
        main_product = imidazole_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C3H4N2Wp", "C2H2O2CH2ONH3", "WpWpWp"})
    }
})

-- NITROGEN 2
nitrous_acid_decomposition = "nitrous-acid-decomposition"
TIMSABA.functions.create_recipes
({
    {
        name = gaseous_nitric_acid,
        categories = {chemistry},
        subgroup = is_nitrogen_fluids_2,
        icons = THREE_R_I(ammonium_nitrate_angels, gaseous_nitric_acid, ammonia_angels),
        order = b,
        -- NH₄NO₃(s) --> HNO₃(g) + NH₃(g)
        ingredients = {{type = item, name = ammonium_nitrate_angels, amount = 4}},
        results =
        {
            {type = fluid, name = gaseous_nitric_acid, amount = 60},
            {type = fluid, name = ammonia_angels, amount = 60}
        },
        main_product = gaseous_nitric_acid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"HNO3", "HN4NO3", nil, "NH3"})
    },
    {
        name = lauryl_dimethylamine_solution,
        categories = {chemistry},
        subgroup = is_nitrogen_fluids_2,
        icons = THREE_I(dodecanol, dimethylamine_angels, lauryl_dimethylamine_solution),
        order = c,
        -- C₁₂H₂₆O(s) + C₂H₇N(l) --> С₁₄H₃₁N(aq)
        ingredients =
        {
            {type = item, name = dodecanol, amount = 4},
            {type = fluid, name = dimethylamine_angels, amount = 60}
        },
        results = {{type = fluid, name = lauryl_dimethylamine_solution, amount = 60}},
        main_product = lauryl_dimethylamine_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C14H31NWp", "C12H26O", "C2H7N"})
    },
    {
        name = lauryl_dimethylamine_oxide_solution,
        categories = {chemistry},
        subgroup = is_nitrogen_fluids_2,
        icons = TWO_D_I(lauryl_dimethylamine_solution, hydrogen_peroxide, lauryl_dimethylamine_oxide_solution, water_purified_angels),
        order = d,
        -- С₁₄H₃₁N(aq) + H₂O₂(l) --> С₁₄H₃₁NO(aq) + H₂O(l)
        ingredients =
        {
            {type = fluid, name = lauryl_dimethylamine_solution, amount = 60},
            {type = fluid, name = hydrogen_peroxide, amount = 60}
        },
        results =
        {
            {type = fluid, name = lauryl_dimethylamine_oxide_solution, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 30} -- 60
        },
        main_product = lauryl_dimethylamine_oxide_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C14H31NOWp", "C14H31NWp", "H2O2", "WpWpWp"})
    },
    {
        name = nitrogen_oxide_III_liquid,
        categories = {angels_cooling},
        subgroup = is_nitrogen_fluids_2,
        icons = THREE_I(nitrogen_oxide_II_angels, nitrogen_oxide_IV_angels, nitrogen_oxide_III_liquid),
        order = e,
        -- NO(g) + NO₂(g) --> N₂O₃(l)
        ingredients =
        {
            {type = fluid, name = nitrogen_oxide_II_angels, amount = 60},
            {type = fluid, name = nitrogen_oxide_IV_angels, amount = 60}
        },
        results = {{type = fluid, name = nitrogen_oxide_III_liquid, amount = 60}},
        main_product = nitrogen_oxide_III_liquid
    },
    {
        name = nitrous_acid,
        categories = {chemistry},
        subgroup = is_nitrogen_fluids_2,
        icons = THREE_I(nitrogen_oxide_III_liquid, water_purified_angels, nitrous_acid),
        order = f,
        -- N₂O₃(l) + H₂O(l) --> 2HNO₂(l)
        ingredients =
        {
            {type = fluid, name = nitrogen_oxide_III_liquid, amount = 30},
            {type = fluid, name = water_purified_angels, amount = 30}
        },
        results = {{type = fluid, name = nitrous_acid, amount = 60}},
        main_product = nitrous_acid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"HNO2", "N2O3", "WpWpWp"})
    },
    {
        name = nitrous_acid_decomposition,
        categories = {angels_advanced_chemistry},
        subgroup = is_nitrogen_fluids_2,
        icons = FIVE_R_I(nitrous_acid, hydrogen_chloride_angels, nitrogen_oxide_II_angels, chlorine_angels, steam),
        order = f_a,
        energy_required = 8, -- 2HNO₂(l) + 2HCl(g) --> 2NO(g) + Cl₂(g) + 2H₂O(g)
        ingredients =
        {
            {type = fluid, name = nitrous_acid, amount = 240},
            {type = fluid, name = hydrogen_chloride_angels, amount = 240}
        },
        results =
        {
            {type = fluid, name = nitrogen_oxide_II_angels, amount = 240},
            {type = fluid, name = chlorine_angels, amount = 120},
            {type = fluid, name = steam, amount = 240}
        },
        main_product = nitrogen_oxide_II_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NO", "HNO2HCl", "ClClCl", "StStSt"})
    }
})

-- FLUORINE
hydrogen_fluoride_2 = "hydrogen-fluoride-2"
TIMSABA.functions.create_recipes
({
    {
        localised_name = {"fluid-name." .. hydrogen_fluoride_angels},
        name = hydrogen_fluoride_2,
        categories = {chemistry},
        subgroup = is_fluorine_fluid,
        icons = TWO_D_I(calcium_fluoride, sulfuric_acid_angels, hydrogen_fluoride_angels, calcium_sulfate_angels),
        order = a_a,
        -- CaF₂(s) + H₂SO₄(l) --> 2HF(g) + CaSO₄(s)
        ingredients =
        {
            {type = item, name = calcium_fluoride, amount = 4},
            {type = fluid, name = sulfuric_acid_angels, amount = 60}
        },
        results =
        {
            {type = fluid, name = hydrogen_fluoride_angels, amount = 120},
            {type = item, name = calcium_sulfate_angels, amount = 4}
        },
        main_product = hydrogen_fluoride_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"HF", "CaF2", "H2SO4", "CaSO4"})
    },
    {
        name = hydrogen_fluoride_liquefied,
        categories = {angels_cooling},
        subgroup = is_fluorine_fluid,
        icons = TWO_I(hydrogen_fluoride_angels, hydrogen_fluoride_liquefied),
        order = c,
        energy_required = 4, -- HF(g) -Coolant-> HF(liquefied)
        ingredients =
        {
            {type = fluid, name = hydrogen_fluoride_angels, amount = 60},
            {type = fluid, name = coolant, amount = 60}
        },
        results =
        {
            {type = fluid, name = hydrogen_fluoride_liquefied, amount = 60},
            {type = fluid, name = coolant_hot, amount = 30, temperature = 300} -- 60
        },
        main_product = hydrogen_fluoride_liquefied
    }
})

-- SODIUM
sodium_nitrate_solution_electrolysis = "sodium-nitrate-solution-electrolysis"
sodium_hydroxide_3 = "sodium-hydroxide-3"
--sodium_chloride = "sodium-chloride"
--sodium_sulfate = "sodium-sulfate"
sodium_sulfate_from_sodium_bicarbonate_solution = "sodium-sulfate-from-sodium-bicarbonate-solution"
sodium_carbonate = "sodium-carbonate"
sodium_cyanide_2 = "sodium-cyanide-2"
--sodium_nitrate = "sodium-nitrate"
sodium_sulfate_solution_3 = sodium_sulfate_solution .. "-3"
sodium_chloride_solution_from_sodium_bicarbonate_solution = "sodium-chloride-solution-from-sodium-bicarbonate-solution"
sodium_cyanide_solution_2 = sodium_cyanide_solution .. "-2"
TIMSABA.functions.create_recipes
({
    {
        name = sodium_nitrate_solution_electrolysis,
        categories = {angels_electrolysis},
        subgroup = is_sodium,
        icons = FOUR_R_I(sodium_nitrate_solution, hydrogen_angels, sodium_angels, oxygen_angels),
        order = a_d,
        -- NaNO₃(aq) --> Na(s) + H₂(g) + O₂(g) + NO₂(g)
        ingredients =
        {
            {type = fluid, name = sodium_nitrate_solution, amount = 240},
            {type = item, name = electrode, amount = 1}
        },
        results =
        {
            {type = item, name = sodium_angels, amount = 16},
            {type = fluid, name = hydrogen_angels, amount = 240},
            {type = fluid, name = oxygen_angels, amount = 240},
            {type = fluid, name = nitrogen_oxide_IV_angels, amount = 240},
            {type = item, name = electrode, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = electrode_used, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = sodium_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NaNaNa", "NaNO3Wp", "H2O2NO2"})
    },
    {
        localised_name = {"item-name." .. sodium_hydroxide_angels},
        name = sodium_hydroxide_3,
        categories = {chemistry},
        subgroup = is_sodium,
        icons = THREE_I(sodium_angels, hydrogen_peroxide, sodium_hydroxide_angels),
        order = b_b,
        -- 2Na(s) + H₂O₂(l) --> 2NaOH(s)
        ingredients =
        {
            {type = item, name = sodium_angels, amount = 4},
            {type = fluid, name = hydrogen_peroxide, amount = 30}
        },
        results = {{type = item, name = sodium_hydroxide_angels, amount = 4}},
        main_product = sodium_hydroxide_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NaOH", "NaNaNa", "H2O2"})
    },
    --[[{
        name = sodium_chloride,
        categories = {chemistry},
        subgroup = is_sodium,
        icons = ,
        order = c_a,
        -- 2Na(s) + Cl₂(g) --> 2NaCl(s)
        ingredients = {{type = , name = , amount = }},
        results = {{type = , name = , amount = }},
        main_product = salt_angels
    },
    {
        name = sodium_sulfate,
        categories = {chemistry},
        subgroup = is_sodium,
        icons = ,
        order = d_a,
        -- 
        ingredients = {{type = , name = , amount = }},
        results = {{type = , name = , amount = }},
        main_product = sodium_sulfate_angels
    },]]
    {
        name = sodium_sulfate_from_sodium_bicarbonate_solution,
        categories = {chemistry},
        subgroup = is_sodium,
        icons = TWO_D_I(sodium_bicarbonate_solution, sulfuric_acid_angels, sodium_sulfate_angels, carbonic_acid),
        order = d_a,
        -- 4NaHCO₃(aq) + 2H₂SO₄(l) --> 2Na₂SO₄(s) + 4H₂CO₃(aq)
        ingredients =
        {
            {type = fluid, name = sodium_bicarbonate_solution, amount = 60},
            {type = fluid, name = sulfuric_acid_angels, amount = 30}
        },
        results =
        {
            {type = item, name = sodium_sulfate_angels, amount = 2},
            {type = fluid, name = carbonic_acid, amount = 30} -- 60
        },
        main_product = sodium_sulfate_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"Na2SO4", "NaHCO3Wp", "H2SO4", "H2CO3Wp"})
    },
    {
        localised_name = {"item-name." .. sodium_carbonate_angels},
        name = sodium_carbonate,
        categories = {chemistry},
        subgroup = is_sodium,
        icons = THREE_I(sodium_oxide, carbon_dioxide_angels, sodium_carbonate_angels),
        order = e_a,
        -- Na₂O(s) + CO₂(g) --> Na₂CO₃(s)
        ingredients =
        {
            {type = item, name = sodium_oxide, amount = 4},
            {type = fluid, name = carbon_dioxide_angels, amount = 60}
        },
        results = {{type = item, name = sodium_carbonate_angels, amount = 4}},
        main_product = sodium_carbonate_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"Na2CO3", "Na2O", "CO2"})
    },
    {
        localised_name = {"item-name." .. sodium_cyanide_angels},
        name = sodium_cyanide_2,
        categories = {chemistry},
        subgroup = is_sodium,
        icons = TWO_D_I(sodium_hydroxide_angels, hydrogen_cyanide_gas, sodium_cyanide_angels, steam),
        order = f_a,
        -- NaOH(s) + HCN(g) --> NaCN(s) + H₂O(g)
        ingredients =
        {
            {type = item, name = sodium_hydroxide_angels, amount = 4},
            {type = fluid, name = hydrogen_cyanide_gas, amount = 60}
        },
        results =
        {
            {type = item, name = sodium_cyanide_angels, amount = 4},
            {type = fluid, name = steam, amount = 30} -- 60
        },
        main_product = sodium_cyanide_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NaCN", "NaOH", "HCN", "StStSt"})
    },
    --[[{
        name = sodium_nitrate,
        categories = {chemistry},
        subgroup = is_sodium,
        icons = THREE_R_I(sodium_nitrate_solution, sodium_nitrate_angels, steam),
        order = g_a,
        -- 
        ingredients = {{type = , name = , amount = }},
        results = {{type = , name = , amount = }},
        main_product = sodium_nitrate_angels
    },]]
    {
        name = sodium_peroxide,
        categories = {chemistry},
        subgroup = is_sodium,
        icons = THREE_I(sodium_angels, oxygen_angels, sodium_peroxide),
        order = l,
        -- 2Na(s) + O₂(g) --> Na₂O₂(s)
        ingredients =
        {
            {type = item, name = sodium_angels, amount = 8},
            {type = fluid, name = oxygen_angels, amount = 60}
        },
        results = {{type = item, name = sodium_peroxide, amount = 4}},
        main_product = sodium_peroxide,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"Na2O2", "NaNaNa", "OOO"})
    },
    {
        name = sodium_oxide,
        categories = {smelting_filtering},
        subgroup = is_sodium,
        icons = THREE_I(sodium_peroxide, sodium_angels, sodium_oxide),
        order = m,
        -- Na₂O₂(s) + 2Na(s) --> 2Na₂O
        ingredients =
        {
            {type = item, name = sodium_peroxide, amount = 2},
            {type = item, name = sodium_angels, amount = 4}
        },
        results = {{type = item, name = sodium_oxide, amount = 4}},
        main_product = sodium_oxide
    },
    {
        name = sodium_hydride,
        categories = {chemistry},
        subgroup = is_sodium,
        icons = THREE_I(sodium_angels, hydrogen_angels, sodium_hydride),
        order = o,
        -- 2Na(s) + H₂(g) --> 2NaH(s)
        ingredients =
        {
            {type = item, name = sodium_angels, amount = 4},
            {type = fluid, name = hydrogen_angels, amount = 30}
        },
        results = {{type = item, name = sodium_hydride, amount = 4}},
        main_product = sodium_hydride,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NaH", "NaNaNa", "HHH"})
    },
    {
        name = sodium_acetate,
        categories = {chemistry},
        subgroup = is_sodium,
        icons = TWO_D_I(sodium_angels, acetic_acid, sodium_acetate, hydrogen_angels),
        order = q,
        -- 2Na(s) + 2C₂H₄O₂(l) --> 2NaC₂H₃O₂(s) + H₂(g)
        ingredients =
        {
            {type = item, name = sodium_angels, amount = 4},
            {type = fluid, name = acetic_acid, amount = 60}
        },
        results =
        {
            {type = item, name = sodium_acetate, amount = 4},
            {type = fluid, name = hydrogen_angels, amount = 30}
        },
        main_product = sodium_acetate,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H3O2Na", "NaNaNa", "C2H4O2", "HHH"})
    },
    -- FLUID
    {
        name = sodium_chloride_solution,
        categories = {angels_liquifying},
        subgroup = is_sodium_fluid,
        icons = THREE_I(salt_angels, water_purified_angels, sodium_chloride_solution),
        order = b,
        -- NaCl(s) + H₂O(l) --> NaCl(aq)
        ingredients =
        {
            {type = item, name = salt_angels, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results = {{type = fluid, name = sodium_chloride_solution, amount = 60}},
        main_product = sodium_chloride_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NaClWp", "NaCl", "WpWpWp"})
    },
    {
        name = sodium_chloride_solution_from_sodium_bicarbonate_solution,
        categories = {chemistry},
        subgroup = is_sodium_fluid,
        icons = TWO_D_I(sodium_bicarbonate_solution, hydrochloric_acid_angels, sodium_chloride_solution, carbonic_acid),
        order = b_a,
        -- NaHCO₃(aq) + HCl(aq) --> NaCl(aq) + H₂CO₃(aq)
        ingredients =
        {
            {type = fluid, name = sodium_bicarbonate_solution, amount = 60},
            {type = fluid, name = hydrochloric_acid_angels, amount = 60}
        },
        results =
        {
            {type = fluid, name = sodium_chloride_solution, amount = 60},
            {type = fluid, name = carbonic_acid, amount = 30} -- 60
        },
        main_product = sodium_chloride_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NaClWp", "NaHCO3Wp", "HClWp", "H2CO3Wp"})
    },
    {
        name = sodium_sulfate_solution,
        categories = {angels_liquifying},
        subgroup = is_sodium_fluid,
        icons = THREE_I(sodium_sulfate_angels, water_purified_angels, sodium_sulfate_solution),
        order = c,
        -- Na₂SO₄(s) + H₂O(l) --> Na₂SO₄(aq)
        ingredients =
        {
            {type = item, name = sodium_sulfate_angels, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results = {{type = fluid, name = sodium_sulfate_solution, amount = 60}},
        main_product = sodium_sulfate_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"result_1", "ingredient_1", "ingredient_2", "result_2"})
    },
    {
        localised_name = {"fluid-name." .. sodium_sulfate_solution},
        name = sodium_sulfate_solution_3,
        categories = {chemistry},
        subgroup = is_sodium_fluid,
        icons = TWO_D_I(sodium_hydrosulfate, sodium_hydroxide_solution_angels, sodium_sulfate_solution, water_purified_angels),
        order = c_b,
        -- NaHSO₄(s) + NaOH(aq) --> Na₂SO₄(aq) + H₂O(l)
        ingredients =
        {
            {type = item, name = sodium_hydrosulfate, amount = 4},
            {type = fluid, name = sodium_hydroxide_solution_angels, amount = 60}
        },
        results =
        {
            {type = fluid, name = sodium_sulfate_solution, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 30} -- 60
        },
        main_product = sodium_sulfate_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"Na2SO4Wp", "NaHSO4", "NaOHWp", "WpWpWp"})
    },
    {
        name = sodium_carbonate_solution,
        categories = {angels_liquifying},
        subgroup = is_sodium_fluid,
        icons = THREE_I(sodium_carbonate_angels, water_purified_angels, sodium_carbonate_solution),
        order = d,
        -- Na₂CO₃(s) + H₂O(l) --> Na₂CO₃(aq)
        ingredients =
        {
            {type = item, name = sodium_carbonate_angels, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results = {{type = fluid, name = sodium_carbonate_solution, amount = 60}},
        main_product = sodium_carbonate_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"Na2CO3Wp", "WpWpWp", "Na2CO3"})
    },
    {
        name = sodium_nitrate_solution,
        categories = {angels_liquifying},
        subgroup = is_sodium_fluid,
        icons = THREE_I(sodium_nitrate_angels, water_purified_angels, sodium_nitrate_solution),
        order = e,
        -- NaNO₃(s) + H₂O(l) --> NaNO₃(aq)
        ingredients =
        {
            {type = item, name = sodium_nitrate_angels, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results = {{type = fluid, name = sodium_nitrate_solution, amount = 60}},
        main_product = sodium_nitrate_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NaNO3Wp", "WpWpWp", "NaNO3"})
    },
    {
        name = sodium_hypochlorite_solution,
        categories = {angels_advanced_chemistry},
        subgroup = is_sodium_fluid,
        icons = THREE_D_I(sodium_hydroxide_solution_angels, nil, chlorine_angels, sodium_hypochlorite_solution, sodium_chloride_solution, water_purified_angels),
        order = f,
        energy_required = 8, -- 2NaOH(aq) + Cl₂(g) --> NaClO(aq) + NaCl(aq) + H₂O(l)
        ingredients =
        {
            {type = fluid, name = sodium_hydroxide_solution_angels, amount = 480},
            {type = fluid, name = chlorine_angels, amount = 240},
        },
        results =
        {
            {type = fluid, name = sodium_hypochlorite_solution, amount = 240},
            {type = fluid, name = sodium_chloride_solution, amount = 120}, -- 240
            {type = fluid, name = water_purified_angels, amount = 120} -- 240
        },
        main_product = sodium_hypochlorite_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NaClOWp", "NaOHWpCl2", "NaClWp", "WpWpWp"})
    },
    {
        name = sodium_chlorate_solution,
        categories = {chemistry},
        subgroup = is_sodium_fluid,
        icons = THREE_R_I(sodium_hypochlorite_solution, sodium_chlorate_solution, sodium_chloride_solution),
        order = g,
        -- 3NaClO(aq) --> NaClO₃(aq) + 2NaCl(aq)
        ingredients = {{type = fluid, name = sodium_hypochlorite_solution, amount = 90}},
        results =
        {
            {type = fluid, name = sodium_chlorate_solution, amount = 30},
            {type = fluid, name = sodium_chloride_solution, amount = 30} -- 60
        },
        main_product = sodium_chlorate_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NaClO3Wp", "NaClOWp", nil, "NaClWp"})
    },
    {
        name = sodium_perchlorate_solution,
        categories = {angels_electrolysis},
        subgroup = is_sodium_fluid,
        icons = FOUR_R_I(sodium_chlorate_solution, sodium_perchlorate_solution, nil, hydrogen_angels),
        order = h,
        -- NaClO₃(aq) + H₂O(l) -cat-> NaClO₄(aq) + H₂(g)
        ingredients =
        {
            {type = fluid, name = sodium_chlorate_solution, amount = 240},
            {type = fluid, name = water_purified_angels, amount = 240},
            {type = item, name = electrode, amount = 1}
        },
        results =
        {
            {type = fluid, name = sodium_perchlorate_solution, amount = 240},
            {type = fluid, name = hydrogen_angels, amount = 120}, -- 240
            {type = item, name = electrode, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = electrode_used, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = sodium_perchlorate_solution
    },
    {
        name = sodium_cyanide_solution,
        categories = {chemistry},
        subgroup = is_sodium_fluid,
        icons = THREE_I(sodium_cyanide_angels, water_purified_angels, sodium_cyanide_solution),
        order = j,
        -- NaCN(s) + H₂O(l) --> NaCN(aq)
        ingredients =
        {
            {type = item, name = sodium_cyanide_angels, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results = {{type = fluid, name = sodium_cyanide_solution, amount = 60}},
        main_product = sodium_cyanide_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NaCNWp", "NaCN", "WpWpWp"})
    },
    {
        localised_name = {"fluid-name." .. sodium_cyanide_solution},
        name = sodium_cyanide_solution_2,
        categories = {chemistry},
        subgroup = is_sodium_fluid,
        icons = TWO_D_I(sodium_hydroxide_solution_angels, hydrogen_cyanide_gas, sodium_cyanide_solution, water_purified_angels),
        order = j_a,
        -- NaOH(aq) + HCN(g) --> NaCN(aq) + H₂O(l)
        ingredients =
        {
            {type = fluid, name = sodium_hydroxide_solution_angels, amount = 60},
            {type = fluid, name = hydrogen_cyanide_gas, amount = 60}
        },
        results =
        {
            {type = fluid, name = sodium_cyanide_solution, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 30} -- 60
        },
        main_product = sodium_cyanide_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NaCNWp", "NaOHWp", "HCN", "WpWpWp"})
    },
    {
        name = sodium_lauryl_sulfate_solution,
        categories = {chemistry},
        subgroup = is_sodium_fluid,
        icons = TWO_D_I(lauryl_sulfate, sodium_hydroxide_solution_angels, sodium_lauryl_sulfate_solution, water_purified_angels),
        order = l,
        -- C₁₂H₂₆SO₄(s) + NaOH(aq) --> NaC₁₂H₂₅SO₄(aq) + H₂O(l)
        ingredients =
        {
            {type = item, name = lauryl_sulfate, amount = 4},
            {type = fluid, name = sodium_hydroxide_solution_angels, amount = 60}
        },
        results =
        {
            {type = fluid, name = sodium_lauryl_sulfate_solution, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 30} -- 60
        },
        main_product = sodium_lauryl_sulfate_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NaC12H25SO4Wp", "C12H26SO4", "NaOHWp", "WpWpWp"})
    }
})

-- SULFUR
sulfuric_acid_decomposition = "sulfuric-acid-decomposition"
TIMSABA.functions.create_recipes
({
    -- ITEM
    {
        name = peroxydisulfuric_acid,
        categories = {angels_electrolysis},
        subgroup = is_sulfur,
        icons = FOUR_R_I(sulfuric_acid_angels, hydrogen_angels, peroxydisulfuric_acid, oxygen_angels),
        order = b,
        energy_required = 8, -- 2H₂SO₄(l) + 2H₂O(l) -electrode/electrolyser-> H₂S₂O₈(s) + 3H₂(g) + O₂(g)
        ingredients =
        {
            {type = fluid, name = sulfuric_acid_angels, amount = 240},
            {type = fluid, name = water_purified_angels, amount = 240},
            {type = item, name = electrode, amount = 1}
        },
        results =
        {
            {type = item, name = peroxydisulfuric_acid, amount = 8},
            {type = fluid, name = hydrogen_angels, amount = 360},
            {type = fluid, name = oxygen_angels, amount = 120},
            {type = item, name = electrode, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = electrode_used, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = peroxydisulfuric_acid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"H2S2O8", "H2SO4Wp", "H2O2"})
    },
    -- FLUID
    {
        name = hydrogen_sulfide_angels,
        categories = {chemistry},
        subgroup = is_sulfur_fluids,
        icons = TWO_I(water_thermal_angels, hydrogen_sulfide_angels),
        order = b,
        ingredients =
        {
            {type = fluid, name = water_thermal_angels, amount = 60},
            {type = item, name = filter_lime, amount = 1}
        },
        results =
        {
            {type = fluid, name = hydrogen_sulfide_angels, amount = 30},
            {type = item, name = filter_lime, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = filter_lime_used, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = hydrogen_sulfide_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"H2S", water_thermal_angels})
    },
    {
        name = sulfur_trioxide_gas,
        categories = {chemistry},
        subgroup = is_sulfur_fluids,
        icons = THREE_I(sulfur_dioxide_angels, oxygen_angels, sulfur_trioxide_gas),
        order = e,
        -- 2SO₂(g) + O₂(g) --> 2SO₃(g)
        ingredients =
        {
            {type = fluid, name = sulfur_dioxide_angels, amount = 60},
            {type = fluid, name = oxygen_angels, amount = 30}
        },
        results = {{type = fluid, name = sulfur_trioxide_gas, amount = 60}},
        main_product = sulfur_trioxide_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"SO3", "SO2", "O2"})
    },
    {
        name = sulfuric_acid_decomposition,
        categories = {chemistry},
        subgroup = is_sulfur_fluids,
        icons = THREE_R_I(sulfuric_acid_angels, sulfur_trioxide_gas, steam),
        order = f_a,
        -- H₂SO₄(l) --> SO₃(g) + H₂O(g)
        ingredients = {{type = fluid, name = sulfuric_acid_angels, amount = 60}},
        results =
        {
            {type = fluid, name = sulfur_trioxide_gas, amount = 60},
            {type = fluid, name = steam, amount = 30} -- 60
        },
        main_product = sulfur_trioxide_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"SO3", "H2SO4", nil, "StStSt"})
    },
    {
        name = sulfur_dichloride_liquid,
        categories = {chemistry},
        subgroup = is_sulfur_fluids,
        icons = THREE_I(sulfur, chlorine_angels, sulfur_dichloride_liquid),
        order = g,
        -- S(s) + Cl₂(g) --> SCl₂(l)
        ingredients =
        {
            {type = item, name = sulfur, amount = 4},
            {type = fluid, name = chlorine_angels, amount = 60}
        },
        results = {{type = fluid, name = sulfur_dichloride_liquid, amount = 60}},
        main_product = sulfur_dichloride_liquid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"SCl2", "SSS", "ClClCl"})
    },
    {
        name = thionyl_chloride_liquid,
        categories = {angels_advanced_chemistry},
        subgroup = is_sulfur_fluids,
        icons = THREE_D_I(sulfur_dichloride_liquid, sulfur_dioxide_angels, chlorine_angels, thionyl_chloride_liquid),
        order = h,
        -- SCl₂(l) + SO₂(g) + Cl₂(g) --> 2SOCl₂(l)
        ingredients =
        {
            {type = fluid, name = sulfur_dichloride_liquid, amount = 240},
            {type = fluid, name = sulfur_dioxide_angels, amount = 240},
            {type = fluid, name = chlorine_angels, amount = 240}
        },
        results = {{type = fluid, name = thionyl_chloride_liquid, amount = 480}},
        main_product = thionyl_chloride_liquid
    }
})

-- CHLORINE
chloroethane_from_acetylene_gas = "chloroethane-from-acetylene-gas"
TIMSABA.functions.create_recipes
({
    {
        name = phosgene_gas,
        categories = {chemistry},
        subgroup = is_chlorine_fluids,
        icons = THREE_I(carbon_monoxide_angels, chlorine_angels, phosgene_gas),
        order = g,
        -- CO(g) + Cl₂(g) --> COCl₂(g)
        ingredients =
        {
            {type = fluid, name = carbon_monoxide_angels, amount = 60},
            {type = fluid, name = chlorine_angels, amount = 60}
        },
        results = {{type = fluid, name = phosgene_gas, amount = 60}},
        main_product = phosgene_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"COCl2", "CO", "ClClCl"})
    },
    {
        name = chlorine_oxide_I_gas,
        categories = {angels_advanced_chemistry},
        subgroup = is_chlorine_fluids,
        icons = THREE_D_I(chlorine_angels, sodium_carbonate_solution, water_purified_angels, chlorine_oxide_I_gas, sodium_chlorate_solution, sodium_bicarbonate_solution),
        order = h,
        energy_required = 8, -- 4Cl₂(g) + 4Na₂CO₃(aq) + 6H₂O(l) --> 2Cl₂O(g) + 4NaCl(aq) + 4NaHCO₃(aq)
        ingredients =
        {
            {type = fluid, name = chlorine_angels, amount = 240},
            {type = fluid, name = sodium_carbonate_solution, amount = 240},
            {type = fluid, name = water_purified_angels, amount = 360}
        },
        results =
        {
            {type = fluid, name = chlorine_oxide_I_gas, amount = 120},
            {type = fluid, name = sodium_chlorate_solution, amount = 120}, -- 240
            {type = fluid, name = sodium_bicarbonate_solution, amount = 120} -- 240
        },
        main_product = chlorine_oxide_I_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"Cl2O", "Cl2Na2CO3Wp", "NaClWp", "NaHCO3Wp"})
    },
    {
        name = hypochlorous_acid,
        categories = {chemistry},
        subgroup = is_chlorine_fluids,
        icons = THREE_I(chlorine_oxide_I_gas, water_purified_angels, hypochlorous_acid),
        order = i,
        -- Cl₂O(g) + 3H₂O(l) --> 2HClO(aq)
        ingredients =
        {
            {type = fluid, name = chlorine_oxide_I_gas, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 180}
        },
        results = {{type = fluid, name = hypochlorous_acid, amount = 120}},
        main_product = hypochlorous_acid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"HClOWp", "Cl2O", "WpWpWp"})
    },
    {
        name = chloroethane_gas,
        categories = {chemistry},
        subgroup = is_chlorine_fluids,
        icons = THREE_I(ethylene_angels, hydrogen_chloride_angels, chloroethane_gas),
        order = j,
        -- C₂H₄(g) + HCl(g) --> C₂H₅Cl(g)
        ingredients =
        {
            {type = fluid, name = ethylene_angels, amount = 60},
            {type = fluid, name = hydrogen_chloride_angels, amount = 60},
        },
        results = {{type = fluid, name = chloroethane_gas, amount = 60}},
        main_product = chloroethane_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H5Cl", "C2H4", "HCl"})
    },
    {
        name = chloroethane_from_acetylene_gas,
        categories = {chemistry},
        subgroup = is_chlorine_fluids,
        icons = THREE_I(acetylene_gas, hydrogen_chloride_angels, chloroethane_gas),
        order = j_a,
        -- C₂H₂(g) + HCl(g) -cat-> C₂H₃Cl(g)
        ingredients =
        {
            {type = fluid, name = acetylene_gas, amount = 60},
            {type = fluid, name = hydrogen_chloride_angels, amount = 60},
            {type = item, name = s_steel_catalyst_Au_C, amount = 1}
        },
        results =
        {
            {type = fluid, name = chloroethane_gas, amount = 60},
            {type = item, name = s_steel_catalyst_Au_C, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = chloroethane_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H3Cl", "C2H2", "HCl"})
    },
    {
        name = chlorobutane_liquid,
        categories = {chemistry},
        subgroup = is_chlorine_fluids,
        icons = TWO_D_I(butane_angels, chlorine_angels, chlorobutane_liquid, hydrogen_chloride_angels),
        order = k,
        -- C₄H₁₀(g) + Cl₂(g) --> C₄H₉Cl(l) + HCl(g)
        ingredients =
        {
            {type = fluid, name = butane_angels, amount = 60},
            {type = fluid, name = chlorine_angels, amount = 60}
        },
        results =
        {
            {type = fluid, name = chlorobutane_liquid, amount = 60},
            {type = fluid, name = hydrogen_chloride_angels, amount = 30} -- 60
        },
        main_product = chlorobutane_liquid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C4H9Cl", "C4H10", "ClClCl", "HCl"})
    },
    {
        name = chlorosulfonic_acid,
        categories = {angels_advanced_chemistry},
        subgroup = is_chlorine_fluids,
        icons = THREE_D_I(phosphorus_chloride_V, nil, sulfuric_acid_angels, chlorosulfonic_acid, phosphorus_oxychloride_liquid, hydrogen_chloride_angels),
        order = l,
        energy_required = 8, -- PCl₅(s) + H₂SO₄(l) --> HSO₃Cl(l) + POCl₃(l) + HCl(g)
        ingredients =
        {
            {type = item, name = phosphorus_chloride_V, amount = 16},
            {type = fluid, name = sulfuric_acid_angels, amount = 240}
        },
        results =
        {
            {type = fluid, name = chlorosulfonic_acid, amount = 240},
            {type = fluid, name = phosphorus_oxychloride_liquid, amount = 120}, -- 240
            {type = fluid, name = hydrogen_chloride_angels, amount = 120} -- 240
        },
        main_product = chlorosulfonic_acid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"HSO3Cl", "PCl5H2SO4", "POCl3", "HCl"})
    }
})

-- CALCIUM
calcium_sulfate_from_ammonium_sulfate_solution = "calcium-sulfate-from-ammonium-sulfate-solution"
calcium_oxide_from_calcium_hydroxide = "calcium-oxide-from-calcium-hydroxide"
calcium_hydroxide_from_calcium_cyanamide = "calcium-hydroxide-from-calcium-cyanamide"
calcium_carbonate_from_calcium_cyanamide = "calcium-carbonate-from-calcium-cyanamide"
calcium_carbonate_from_calcium_hydroxide_solution = "calcium-carbonate-from-calcium-hydroxide-solution"
calcium_chloride_solution_from_calcium_oxide = "calcium-chloride-solution-from-calcium-oxide"
TIMSABA.functions.create_recipes
({
    {
        name = calcium_sulfate_angels,
        categories = {chemistry},
        subgroup = is_calcium,
        icons = TWO_D_I(calcium_hydroxide, sulfuric_acid_angels, calcium_sulfate_angels, water_purified_angels),
        order = b,
        -- Ca(OH)₂(s) + H₂SO₄(l) --> CaSO₄(s) + 2H₂O(l)
        ingredients =
        {
            {type = item, name = calcium_hydroxide, amount = 4},
            {type = fluid, name = sulfuric_acid_angels, amount = 60}
        },
        results =
        {
            {type = item, name = calcium_sulfate_angels, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60} -- 120
        },
        main_product = calcium_sulfate_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaSO4", "CaO2H2", "H2SO4", "WpWpWp"})
    },
    {
        name = calcium_sulfate_from_ammonium_sulfate_solution,
        categories = {chemistry},
        subgroup = is_calcium,
        icons = THREE_D_I(ammonium_sulfate_solution, nil, calcium_hydroxide, calcium_sulfate_angels, ammonia_angels, steam),
        order = b_a,
        -- (NH₄)₂SO₄(aq) + Ca(OH)₂(s) --> CaSO₄(s) + 2NH₃(g) + 2H₂O(g)
        ingredients =
        {
            {type = fluid, name = ammonium_sulfate_solution, amount = 60},
            {type = item, name = calcium_hydroxide, amount = 4}
        },
        results =
        {
            {type = item, name = calcium_sulfate_angels, amount = 4},
            {type = fluid, name = ammonia_angels, amount = 60}, -- 120
            {type = fluid, name = steam, amount = 60} -- 120
        },
        main_product = calcium_sulfate_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaSO4", "N2H8SO4Wp", "CaO2H2", "NH3Wp"})
    },
    {
        name = calcium,
        categories = {angels_electrolysis},
        subgroup = is_calcium,
        icons = FOUR_R_I(calcium_chloride_solution, hydrogen_angels, calcium, chlorine_angels),
        order = d,
        energy_required = 8, -- 2CaCl₂(aq) -electrode/electrolyser-> 2Ca(s) + 2H₂(g) + 2Cl₂(g) + O₂(g)
        ingredients =
        {
            {type = fluid, name = calcium_chloride_solution, amount = 240},
            {type = item, name = electrode, amount = 1}
        },
        results =
        {
            {type = item, name = calcium, amount = 16},
            {type = fluid, name = hydrogen_angels, amount = 240},
            {type = fluid, name = chlorine_angels, amount = 240},
            {type = fluid, name = oxygen_angels, amount = 120},
            {type = item, name = electrode, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = electrode_used, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = calcium,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaCaCa", "CaCl2Wp", "H2Cl2O2"})
    },
    {
        name = calcium_oxide,
        categories = {chemistry},
        subgroup = is_calcium,
        icons = THREE_R_I(calcium_carbonate_angels, calcium_oxide, carbon_dioxide_angels),
        order = e,
        -- CaCO₃(s) --> CaO(s) + CO₂(g)
        ingredients = {{type = item, name = calcium_carbonate_angels, amount = 4}},
        results =
        {
            {type = item, name = calcium_oxide, amount = 4},
            {type = fluid, name = carbon_dioxide_angels, amount = 30} -- 60
        },
        main_product = calcium_oxide,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaO", "CaCO3", nil, "CO2"})
    },
    {
        name = calcium_oxide_from_calcium_hydroxide,
        categories = {chemistry},
        subgroup = is_calcium,
        icons = THREE_R_I(calcium_hydroxide, calcium_oxide, steam),
        order = e_a,
        -- Ca(OH)₂(s) --> CaO(s) + H₂O(g)
        ingredients = {{type = item, name = calcium_hydroxide, amount = 4}},
        results =
        {
            {type = item, name = calcium_oxide, amount = 4},
            {type = fluid, name = steam, amount = 30} -- 60
        },
        main_product = calcium_oxide,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaO", "CaO2H2", nil, "StStSt"})
    },
    {
        name = calcium_carbide,
        categories = {chemistry},
        subgroup = is_calcium,
        icons = TWO_D_I(calcium_oxide, coke_angels, calcium_carbide, carbon_monoxide_angels),
        order = f,
        -- CaO(s) + 3C(s) --> CaC₂(s) + CO(g)
        ingredients =
        {
            {type = item, name = calcium_oxide, amount = 4},
            {type = item, name = carbon_angels, amount = 12}
        },
        results =
        {
            {type = item, name = calcium_carbide, amount = 4},
            {type = fluid, name = carbon_monoxide_angels, amount = 60}
        },
        main_product = calcium_carbide,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaC2", "CaO", "CCC", "CO"})
    },
    {
        name = calcium_cyanamide,
        categories = {chemistry},
        subgroup = is_calcium,
        icons = TWO_D_I(calcium_carbide, nitrogen_angels, calcium_cyanamide, carbon_angels),
        order = g,
        -- CaC₂(s) + N₂(g) --> CaCN₂(s) + C(s)
        ingredients =
        {
            {type = item, name = calcium_carbide, amount = 4},
            {type = fluid, name = nitrogen_angels, amount = 60}
        },
        results =
        {
            {type = item, name = calcium_cyanamide, amount = 4},
            {type = item, name = carbon_angels, amount = 4}
        },
        main_product = calcium_cyanamide,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaCN2", "CaC2", "NNN", "CCC"})
    },
    {
        name = calcium_hydroxide,
        categories = {chemistry},
        subgroup = is_calcium,
        icons = TWO_D_I(calcium_carbide, water_purified_angels, calcium_hydroxide, acetylene_gas),
        order = h,
        -- CaC₂(s) + 2H₂O(l) --> Ca(OH)₂(s) + C₂H₂(g)
        ingredients =
        {
            {type = item, name = calcium_carbide, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 120}
        },
        results =
        {
            {type = item, name = calcium_hydroxide, amount = 4},
            {type = fluid, name = acetylene_gas, amount = 60}
        },
        main_product = calcium_hydroxide,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaO2H2", "CaC2", "WpWpWp", "C2H2"})
    },
    {
        name = calcium_hydroxide_from_calcium_cyanamide,
        categories = {chemistry},
        subgroup = is_calcium,
        icons = TWO_D_I(calcium_cyanamide, water_purified_angels, calcium_hydroxide, urea_solution_angels),
        order = h_a,
        -- CaCN₂(s) + 4H₂O(l) --> Ca(OH)₂(s) + (NH₂)₂CO(aq)
        ingredients =
        {
            {type = item, name = calcium_cyanamide, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 240}
        },
        results =
        {
            {type = item, name = calcium_hydroxide, amount = 4},
            {type = fluid, name = urea_solution_angels, amount = 60}
        },
        main_product = calcium_hydroxide,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaO2H2", "CaCN2", "WpWpWp", "N2H4COWp"})
    },
    {
        name = calcium_carbonate_from_calcium_cyanamide,
        categories = {chemistry},
        subgroup = is_calcium,
        icons = TWO_D_I(calcium_cyanamide, carbonic_acid, calcium_carbonate_angels, cyanamide_solution),
        order = i_a,
        -- CaCN₂(s) + H₂CO₃(aq) --> CaCO₃(s) + NH₂CN(aq)
        ingredients =
        {
            {type = item, name = calcium_cyanamide, amount = 4},
            {type = fluid, name = carbonic_acid, amount = 60}
        },
        results =
        {
            {type = item, name = calcium_carbonate_angels, amount = 4},
            {type = fluid, name = cyanamide_solution, amount = 60}
        },
        main_product = calcium_carbonate_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaCO3", "CaCN2", "H2CO3Wp", "NH2CNWp"})
    },
    {
        name = calcium_carbonate_from_calcium_hydroxide_solution,
        categories = {chemistry},
        subgroup = is_calcium,
        icons = TWO_D_I(calcium_hydroxide_solution, carbon_dioxide_angels, calcium_carbonate_angels, water_purified_angels),
        order = i_b,
        -- Ca(OH)₂(aq) + CO₂(g) --> CaCO₃(s) + 2H₂O(l)
        ingredients =
        {
            {type = fluid, name = calcium_hydroxide_solution, amount = 60},
            {type = fluid, name = carbon_dioxide_angels, amount = 60}
        },
        results =
        {
            {type = item, name = calcium_carbonate_angels, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60} -- 120
        },
        main_product = calcium_carbonate_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaCO3", "CaO2H2Wp", "CO2", "WpWpWp"})
    },
    {
        name = calcium_fluoride,
        categories = {chemistry},
        subgroup = is_calcium,
        icons = THREE_D_I(calcium_hydroxide, nil, ammonium_fluoride_solution, calcium_fluoride, ammonia_solution, water_purified_angels),
        order = j,
        -- Ca(OH)₂(s) + 2NH₄F(aq) --> CaF₂(s) + 2NH₃(aq) + 2H₂O(l)
        ingredients =
        {
            {type = item, name = calcium_hydroxide, amount = 4},
            {type = fluid, name = ammonium_fluoride_solution, amount = 120}
        },
        results =
        {
            {type = item, name = calcium_fluoride, amount = 4},
            {type = fluid, name = ammonia_solution, amount = 60}, -- 120
            {type = fluid, name = water_purified_angels, amount = 60} -- 120
        },
        main_product = calcium_fluoride,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaF2", "CaO2H2", "NH4FWp", "NH3WpWp"})
    },
    {
        name = calcium_phosphate,
        categories = {chemistry},
        subgroup = is_calcium,
        icons = THREE_D_I(fluorapatite, nil, steam, calcium_phosphate, calcium_oxide, hydrogen_fluoride_angels),
        order = k,
        -- 2Ca₅(PO₄)₃F(s) + H₂O(g) --> 3Ca₃(PO₄)₂(s) + CaO(s) + 2HF(g)
        ingredients =
        {
            {type = item, name = fluorapatite, amount = 4},
            {type = fluid, name = steam, amount = 30}
        },
        results =
        {
            {type = item, name = calcium_phosphate, amount = 6},
            {type = item, name = calcium_oxide, amount = 2},
            {type = fluid, name = hydrogen_fluoride_angels, amount = 60}
        },
        main_product = calcium_phosphate,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"Ca3P2O8", "Ca5P3O12F", "StStSt", "CaOHF"})
    },
    {
        name = calcium_acetate,
        categories = {chemistry},
        subgroup = is_calcium,
        icons = THREE_D_I(limestone_angels, nil, acetic_acid, calcium_acetate, water_purified_angels, carbon_dioxide_angels),
        order = k,
        -- CaCO₃(s) + 2C₂H₄O₂(l) --> CaC₄H₆O₄(s) + H₂O(l) + CO₂(g)
        ingredients =
        {
            {type = item, name = limestone_angels, amount = 4},
            {type = fluid, name = acetic_acid, amount = 120}
        },
        results =
        {
            {type = item, name = calcium_acetate, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 2},
            {type = fluid, name = carbon_dioxide_angels, amount = 60}
        },
        main_product = calcium_acetate,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C4H6O4Ca", "CaCO3", "WpWpWp", "H2CO3"})
    },
    -- FLUID
    {
        name = calcium_chloride_solution,
        categories = {chemistry},
        subgroup = is_calcium_fluid,
        icons = TWO_D_I(calcium_hydroxide, hydrochloric_acid_angels, calcium_chloride_solution, water_purified_angels),
        order = b,
        -- Ca(OH)₂(s) + 2HCl(aq) --> CaCl₂(aq) + 3H₂O(l)
        ingredients =
        {
            {type = item, name = calcium_hydroxide, amount = 4},
            {type = fluid, name = hydrochloric_acid_angels, amount = 120}
        },
        results =
        {
            {type = fluid, name = calcium_chloride_solution, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 120} -- 180
        },
        main_product = calcium_chloride_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaCl2Wp", "CaO2H2", "HClWp", "WpWpWp"})
    },
    {
        name = calcium_chloride_solution_from_calcium_oxide,
        categories = {chemistry},
        subgroup = is_calcium_fluid,
        icons = TWO_D_I(calcium_oxide, hydrochloric_acid_angels, calcium_chloride_solution, water_purified_angels),
        order = b_a,
        -- CaO(s) + 2HCl(aq) --> CaCl₂(aq) + 2H₂O(l)
        ingredients =
        {
            {type = item, name = calcium_oxide, amount = 4},
            {type = fluid, name = hydrochloric_acid_angels, amount = 120}
        },
        results =
        {
            {type = fluid, name = calcium_chloride_solution, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 60} -- 120
        },
        main_product = calcium_chloride_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaCl2Wp", "CaO", "HClWp", "WpWpWp"})
    },
    {
        name = calcium_hydroxide_solution,
        categories = {chemistry},
        subgroup = is_calcium_fluid,
        icons = THREE_I(calcium_hydroxide, water_purified_angels, calcium_hydroxide_solution),
        order = c,
        -- Ca(OH)₂(s) + H₂O(l) --> Ca(OH)₂(aq)
        ingredients =
        {
            {type = item, name = calcium_hydroxide, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results = {{type = fluid, name = calcium_hydroxide_solution, amount = 60}},
        main_product = calcium_hydroxide_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaO2H2Wp", "CaO2H2", "WpWpWp"})
    },
    {
        name = calcium_hypochlorite_solution,
        categories = {angels_advanced_chemistry},
        subgroup = is_calcium_fluid,
        icons = THREE_D_I(calcium_hydroxide_solution, nil, chlorine_angels, calcium_hypochlorite_solution, calcium_chloride_solution, water_purified_angels),
        order = d,
        energy_required = 8, -- 2Ca(OH)₂(aq) + 2Cl₂(g) --> Ca(ClO)₂(aq) + CaCl₂(aq) + 2H₂O(l)
        ingredients =
        {
            {type = fluid, name = calcium_hydroxide_solution, amount = 480},
            {type = fluid, name = chlorine_angels, amount = 480}
        },
        results =
        {
            {type = fluid, name = calcium_hypochlorite_solution, amount = 240},
            {type = fluid, name = calcium_chloride_solution, amount = 120}, -- 240
            {type = fluid, name = water_purified_angels, amount = 240} -- 480
        },
        main_product = calcium_hypochlorite_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CaCl2O2Wp", "CaO2H2WpCl2", "CaCl2Wp", "WpWpWp"})
    }
})

-- LITHIUM
lithium_chloride_solution_from_lithium_hydroxide = "lithium-chloride-solution-from-lithium-hydroxide"
TIMSABA.functions.create_recipes
({
    {
        name = lithium_chloride_solution,
        categories = {angels_liquifying},
        subgroup = is_lithium_fluid,
        icons = THREE_I(lithium_chloride_angels, water_purified_angels, lithium_chloride_solution),
        order = a,
        -- LiCl(s) + H₂O(l) --> LiCl(aq)
        ingredients =
        {
            {type = item, name = lithium_chloride_angels, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results = {{type = fluid, name = lithium_chloride_solution, amount = 60}},
        main_product = lithium_chloride_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"LiClWp", "LiCl", "WpWpWp"})
    },
    {
        name = lithium_chloride_solution_from_lithium_hydroxide,
        categories = {chemistry},
        subgroup = is_lithium_fluid,
        icons = TWO_D_I(lithium_hydroxide, hydrochloric_acid_angels, lithium_chloride_solution, water_purified_angels),
        order = a_a,
        -- LiOH(s) + HCl(aq) --> LiCl(aq) + H₂O(l)
        ingredients =
        {
            {type = item, name = lithium_hydroxide, amount = 4},
            {type = fluid, name = hydrochloric_acid_angels, amount = 60}
        },
        results =
        {
            {type = fluid, name = lithium_chloride_solution, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 30} -- 60
        },
        main_product = lithium_chloride_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"LiClWp", "LiOH", "HClWp", "WpWpWp"})
    },
    {
        name = lithium_perchlorate_solution,
        categories = {chemistry},
        subgroup = is_lithium_fluid,
        icons = TWO_D_I(sodium_perchlorate_solution, lithium_chloride_solution, lithium_perchlorate_solution, sodium_chloride_solution),
        order = b,
        -- NaClO₄(aq) + LiCl(aq) --> LiClO₄(aq) + NaCl(aq)
        ingredients =
        {
            {type = fluid, name = sodium_perchlorate_solution, amount = 60},
            {type = fluid, name = lithium_chloride_solution, amount = 60},
        },
        results =
        {
            {type = fluid, name = lithium_perchlorate_solution, amount = 60},
            {type = fluid, name = sodium_chloride_solution, amount = 60},
        },
        main_product = lithium_perchlorate_solution,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"LiClO4Wp", "NaClO4Wp", "LiClWp", "NaClWp"})
    },
    {
        name = lithium_hydride,
        categories = {chemistry},
        subgroup = is_lithium,
        icons = THREE_I(lithium_bob, hydrogen_angels, lithium_hydride),
        order = e,
        -- 2Li(s) + H₂(g) --> 2LiH(s)
        ingredients =
        {
            {type = item, name = lithium_bob, amount = 4},
            {type = fluid, name = hydrogen_angels, amount = 30}
        },
        results = {{type = item, name = lithium_hydride, amount = 4}},
        main_product = lithium_hydride,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"LiH", "LiLiLi", "HHH"})
    },
    {
        name = lithium_hydroxide,
        categories = {angels_electrolysis},
        subgroup = is_lithium,
        icons = FOUR_R_I(lithium_chloride_solution, hydrogen_angels, lithium_hydroxide, chlorine_angels),
        order = f,
        energy_required = 8, -- 2LiCl(aq) --> 2LiOH(s) + H₂(g) + Cl₂(g)
        ingredients =
        {
            {type = fluid, name = lithium_chloride_solution, amount = 240},
            {type = item, name = graphite_electrode, amount = 1}
        },
        results =
        {
            {type = item, name = lithium_hydroxide, amount = 16},
            {type = fluid, name = hydrogen_angels, amount = 120},
            {type = fluid, name = chlorine_angels, amount = 120},
            {type = item, name = graphite_electrode, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = graphite_chips, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = lithium_hydroxide,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"LiLiLi", "LiClWp", "H2Cl2"})
    },
    {
        name = lithium_fluoride,
        categories = {chemistry},
        subgroup = is_lithium,
        icons = TWO_D_I(lithium_hydroxide, hydrofluoric_acid_angels, lithium_fluoride, water_purified_angels),
        order = h,
        -- LiOH(s) + HF(aq) --> LiF(s) + 2H₂O(l)
        ingredients =
        {
            {type = item, name = lithium_hydroxide, amount = 4},
            {type = fluid, name = hydrofluoric_acid_angels, amount = 60}
        },
        results =
        {
            {type = item, name = lithium_fluoride, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60} -- 120
        },
        main_product = lithium_fluoride,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"LiF", "LiOH", "HFWp", "WpWpWp"})
    },
    {
        name = lithium_hexafluorophosphate,
        categories = {chemistry},
        subgroup = is_lithium,
        icons = THREE_I(lithium_fluoride, phosphorus_fluoride_V_gas, lithium_hexafluorophosphate),
        order = i,
        -- LiF(s) + PF₅(g) -HF(liquefied)-> LiPF₆(s)
        ingredients =
        {
            {type = item, name = lithium_fluoride, amount = 4},
            {type = fluid, name = phosphorus_fluoride_V_gas, amount = 60},
            {type = fluid, name = hydrogen_fluoride_liquefied, amount = 60}
        },
        results =
        {
            {type = item, name = lithium_hexafluorophosphate, amount = 4},
            {type = fluid, name = hydrogen_fluoride_angels, amount = 30}
        },
        main_product = lithium_hexafluorophosphate,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"LiPF6", "LiF", "PF5"})
    },
    {
        name = lithium_hexafluorophosphate_solution_carbonate,
        categories = {angels_liquifying},
        subgroup = is_lithium_fluid,
        icons = THREE_I(lithium_hexafluorophosphate, ethylene_carbonate_liquid, lithium_hexafluorophosphate_solution_carbonate),
        order = i,
        -- LiPF₆(s) + C₃H₄O₃(l) --> LiPF₆(carbonate)
        ingredients =
        {
            {type = item, name = lithium_hexafluorophosphate, amount = 4},
            {type = fluid, name = ethylene_carbonate_liquid, amount = 60}
        },
        results = {{type = fluid, name = lithium_hexafluorophosphate_solution_carbonate, amount = 60}},
        main_product = lithium_hexafluorophosphate_solution_carbonate,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"LiPF6Ec", "C3H4O3", "LiPF6"})
    }
})

-- OTHERS
hydrogen_peroxide_2 = hydrogen_peroxide .. "-2"
TIMSABA.functions.create_recipes
({
    -- ITEM
    {
        name = dodecanol,
        categories = {chemistry},
        subgroup = is_others,
        icons = TWO_D_I(tridodecylaluminium_oxide, water_purified_angels, dodecanol, aluminium_hydroxide),
        order = a,
        -- Al(C₁₂H₂₅O)₃(s) + 3H₂O(l) --> 3C₁₂H₂₆O(s) + Al(OH)₃(s)
        ingredients =
        {
            {type = item, name = tridodecylaluminium_oxide, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 180}
        },
        results =
        {
            {type = item, name = dodecanol, amount = 12},
            {type = item, name = aluminium_hydroxide, amount = 2} -- 4
        },
        main_product = dodecanol,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C12H26O", "AlC36H75O3", "WpWpWp", "AlO3H3"})
    },
    {
        name = lauryl_sulfate,
        categories = {chemistry},
        subgroup = is_others,
        icons = TWO_D_I(dodecanol, chlorosulfonic_acid, lauryl_sulfate, hydrogen_chloride_angels),
        order = b,
        -- C₁₂H₂₆O(s) + HSO₃Cl(l) --> C₁₂H₂₆SO₄(s) + HCl(g)
        ingredients =
        {
            {type = item, name = dodecanol, amount = 4},
            {type = fluid, name = chlorosulfonic_acid, amount = 60}
        },
        results =
        {
            {type = item, name = lauryl_sulfate, amount = 4},
            {type = fluid, name = hydrogen_chloride_angels, amount = 30} -- 60
        },
        main_product = lauryl_sulfate,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C12H26SO4", "C12H26O", "HSO3Cl", "HCl"})
    },
    -- FLUID
    {
        name = hydrogen_peroxide,
        categories = {chemistry},
        subgroup = is_others_fluid,
        icons = TWO_D_I(peroxydisulfuric_acid, water_purified_angels, hydrogen_peroxide, sulfuric_acid_angels),
        order = a,
        -- H₂S₂O₈(s) + 2H₂O(l) --> H₂O₂(l) + 2H₂SO₄(l)
        ingredients =
        {
            {type = item, name = peroxydisulfuric_acid, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 120}
        },
        results =
        {
            {type = fluid, name = hydrogen_peroxide, amount = 60},
            {type = fluid, name = sulfuric_acid_angels, amount = 60} -- 120
        },
        main_product = hydrogen_peroxide,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"H2O2", "H2S2O8", "WpWpWp", "H2SO4"})
    },
    {
        localised_name = {"fluid-name." .. hydrogen_peroxide},
        name = hydrogen_peroxide_2,
        categories = {chemistry},
        subgroup = is_others_fluid,
        icons = THREE_D_I(sodium_peroxide, sulfuric_acid_angels, water_purified_angels, hydrogen_peroxide, nil, sodium_sulfate_solution),
        order = a_a,
        -- Na₂O₂(s) + H₂SO₄(l) + H₂O(l) --> H₂O₂(l) + Na₂SO₄(aq)
        ingredients =
        {
            {type = item, name = sodium_peroxide, amount = 4},
            {type = fluid, name = sulfuric_acid_angels, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results =
        {
            {type = fluid, name = hydrogen_peroxide, amount = 60},
            {type = fluid, name = sodium_sulfate_solution, amount = 30} -- 60
        },
        main_product = hydrogen_peroxide,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"H2O2", "Na2O2", "H2SO4Wp", "Na2SO4Wp"})
    },
    {
        name = hydrogen_cyanide_gas,
        categories = {angels_advanced_chemistry},
        subgroup = is_others_fluid,
        icons = THREE_D_I(methane_angels, ammonia_angels, oxygen_angels, hydrogen_cyanide_gas, nil, steam),
        order = b,
        energy_required = 8, -- 2CH₄(g) + 2NH₃(g) + 3O₂(g) -cat-> 2HCN(g) + 6H₂O(g)
        ingredients =
        {
            {type = fluid, name = methane_angels, amount = 240},
            {type = fluid, name = ammonia_angels, amount = 240},
            {type = fluid, name = oxygen_angels, amount = 360},
            {type = item, name = s_steel_catalyst_platinum, amount = 1}
        },
        results =
        {
            {type = fluid, name = hydrogen_cyanide_gas, amount = 240},
            {type = fluid, name = steam, amount = 480}, -- 720
            {type = item, name = s_steel_catalyst_platinum, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = hydrogen_cyanide_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"HCN", "CH4NH3O2", "StStSt"})
    },
    {
        name = hydrocyanic_acid,
        categories = {chemistry},
        subgroup = is_others_fluid,
        icons = THREE_I(hydrogen_cyanide_gas, water_purified_angels, hydrocyanic_acid),
        order = c,
        -- HCN(g) + H₂O(l) --> HCN(aq)
        ingredients =
        {
            {type = fluid, name = hydrogen_cyanide_gas, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results = {{type = fluid, name = hydrocyanic_acid, amount = 60}},
        main_product = hydrocyanic_acid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"HCNWp", "HCN", "WpWpWp"})
    },
    {
        name = ionic_liquid,
        categories = {chemistry},
        subgroup = is_others_fluid,
        icons = TWO_D_I(imidazolium_salt, hexafluorophosphoric_acid, ionic_liquid, hydrochloric_acid_angels),
        order = d,
        -- [C₇H₁₃N₂]Cl(s) + HPF₆(aq) --> [C₇H₁₃N₂]PF₆(l) + HCl(aq)
        ingredients =
        {
            {type = item, name = imidazolium_salt, amount = 4},
            {type = fluid, name = hexafluorophosphoric_acid, amount = 60}
        },
        results =
        {
            {type = fluid, name = ionic_liquid, amount = 60},
            {type = fluid, name = hydrochloric_acid_angels, amount = 30} -- 60
        },
        main_product = ionic_liquid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C7H13N2PF6", "C7H13N2Cl", "HPF6Wp", "HClWp"})
    }
})

-- MULTI-PHASE OIL
lubricant_2 = lubricant .. "-2"
lubricant_from_naphtha = "lubricant-from-naphtha"
liquid_fuel_2 = "liquid-fuel-2"
TIMSABA.functions.create_recipes
({
    {
        name = residual_angels,
        categories = {chemistry},
        subgroup = is_multi_phase_oil,
        icons = THREE_I(methane_angels, carbon_dioxide_angels, residual_angels),
        order = d,-- CH₄(g) + CO₂(g) --> (CH₄ + CO₂)(g)
        ingredients =
        {
            {type = fluid, name = methane_angels, amount = 60},
            {type = fluid, name = carbon_dioxide_angels, amount = 60}
        },
        results = {{type = fluid, name = residual_angels, amount = 60}},
        main_product = residual_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({residual_angels, "CH4", "CO2"})
    },
    {
        localised_name = {"fluid-name." .. lubricant},
        name = lubricant_2,
        categories = {angels_advanced_chemistry},
        subgroup = is_multi_phase_oil,
        icons = THREE_D_I(mineral_oil_angels, residual_angels, hydrogen_angels, lubricant, nil, steam, number_2),
        order = f_b,
        energy_required = 8, -- C₃₂H₆₆(l) + 8(CH₄ + CO₂)(g) + 32H₂(g) -cat-> C₄₈H₉₈(l) + 8H₂O(g)
        ingredients =
        {
            {type = fluid, name = mineral_oil_angels, amount = 60},
            {type = fluid, name = residual_angels, amount = 480},
            {type = fluid, name = hydrogen_angels, amount = 1920},
            {type = item, name = s_steel_catalyst_zeolite, amount = 1},
        },
        results =
        {
            {type = fluid, name = lubricant, amount = 60},
            {type = fluid, name = steam, amount = 480},
            {type = item, name = s_steel_catalyst_zeolite, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = lubricant
    },
    {
        name = lubricant_from_naphtha,
        categories = {angels_advanced_chemistry},
        subgroup = is_multi_phase_oil,
        icons = THREE_D_I(naphtha_angels, residual_angels, hydrogen_angels, lubricant, nil, steam),
        order = f_c,
        energy_required = 8, -- 4C₈H₁₈(l) + 4(CH₄ + CO₂)(g) + 13H₂(g) -cat-> C₄₀H₈₂(l) + 8H₂O(g)
        ingredients =
        {
            {type = fluid, name = naphtha_angels, amount = 60},
            {type = fluid, name = residual_angels, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 195},
            {type = item, name = titanium_catalyst_cobalt, amount = 1}
        },
        results =
        {
            {type = fluid, name = lubricant, amount = 15},
            {type = fluid, name = steam, amount = 120},
            {type = item, name = titanium_catalyst_cobalt, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = titanium_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = lubricant
    },
    {
        localised_name = {"fluid-name." ..  liquid_fuel_bob},
        name = liquid_fuel_2,
        categories = {chemistry},
        subgroup = is_multi_phase_oil,
        icons = THREE_I(fuel_oil_angels, hydrogen_angels, liquid_fuel_bob, number_2),
        order = h_a,
         -- C₄₈H₉₈(l) + H₂(g) -cat-> 2C₂₄H₅₀(l)
        ingredients =
        {
            {type = fluid, name = fuel_oil_angels, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 60},
            {type = item, name = s_steel_catalyst_nickel, amount = 1},
        },
        results =
        {
            {type = fluid, name = liquid_fuel_bob, amount = 120},
            {type = item, name = s_steel_catalyst_nickel, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = liquid_fuel_bob,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({liquid_fuel_bob, fuel_oil_angels, "HHH"})
    }
})

-- SYNTHESIS
steam_cracking_gas_residual_2 = "steam-cracking-gas-residual-2"
synthesis_gas_methanation_2 = "synthesis-gas-methanation-2"
synthesis_gas_methanol_2 = "synthesis-gas-methanol-2"
naphtha_catalyst_2 = "naphtha-catalyst-2"
TIMSABA.functions.create_recipes
({
    {
        localised_name = {"fluid-name." .. synthesis_angels},
        name = steam_cracking_gas_residual_2,
        categories = {chemistry},
        subgroup = is_synthesis_gas,
        icons = TWO_I(residual_angels, synthesis_angels, number_2),
        order = a_d .. "-" .. a,
        -- (CH₄ + CO₂)(g) -cat-> 2(H₂ + CO)(g)
        ingredients =
        {
            {type = fluid, name = residual_angels, amount = 60},
            {type = item, name = s_steel_catalyst_Ni_zeolite, amount = 1}
        },
        results =
        {
            {type = fluid, name = synthesis_angels, amount = 60},
            {type = item, name = s_steel_catalyst_Ni_zeolite, amount = 1},
            {type = item, name = s_steel_catalyst_carrier, amount = 1}
        },
        main_product = synthesis_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({synthesis_angels, residual_angels})
    },
    {
        localised_name = {"recipe-name." .. synthesis_gas_methanation},
        name = synthesis_gas_methanation_2,
        categories = {angels_advanced_gas_refining},
        subgroup = is_synthesis_gas,
        icons = FOUR_R_I(synthesis_angels, methane_angels, ethane_angels, butane_angels, number_2),
        order = a_g .. "-" .. a,
        energy_required = 8, -- 16(H₂ + CO)(g) + 27H₂(g) -cat-> 8CH₄(g) + 2C₂H₆(g) + C₄H₁₀(g) + 16H₂O(g)
        ingredients =
        {
            {type = fluid, name = synthesis_angels, amount = 240},
            {type = fluid, name = hydrogen_angels, amount = 405},
            {type = item, name = s_steel_catalyst_Fe_K_Cu, amount = 1}
        },
        results =
        {
            {type = fluid, name = methane_angels, amount = 120},
            {type = fluid, name = ethane_angels, amount = 30},
            {type = fluid, name = butane_angels, amount = 15},
            {type = fluid, name = steam, amount = 240},
            {type = item, name = s_steel_catalyst_Fe_K_Cu, amount = 1},
            {type = item, name = s_steel_catalyst_carrier, amount = 1}
        },
        main_product = methane_angels
    },
    {
        localised_name = {"recipe-name." .. synthesis_gas_methanol},
        name = synthesis_gas_methanol_2,
        categories = {angels_advanced_chemistry},
        subgroup = is_synthesis_gas,
        icons = THREE_D_I(synthesis_angels, carbon_dioxide_angels, hydrogen_angels, methanol_angels, nil, steam, number_2),
        order = a_h .. "-" .. a,
        energy_required = 8, -- (H₂ + CO)(g) + CO₂(g) + 4H₂(g) -cat-> 2CH₄O(l) + H₂O(g)
        ingredients =
        {
            {type = fluid, name = synthesis_angels, amount = 120},
            {type = fluid, name = carbon_dioxide_angels, amount = 120},
            {type = fluid, name = hydrogen_angels, amount = 480},
            {type = item, name = s_steel_catalyst_Cu_Zn_Al, amount = 1}
        },
        results =
        {
            {type = fluid, name = methanol_angels, amount = 240},
            {type = fluid, name = steam, amount = 120},
            {type = item, name = s_steel_catalyst_Cu_Zn_Al, amount = 1},
            {type = item, name = s_steel_catalyst_carrier, amount = 1}
        },
        main_product = methanol_angels
    },
    {
        localised_name = {"recipe-name." .. naphtha_catalyst},
        name = naphtha_catalyst_2,
        categories = {angels_advanced_chemistry},
        subgroup = is_synthesis_gas,
        icons = THREE_D_I(synthesis_angels, carbon_dioxide_angels, hydrogen_angels, naphtha_angels, nil, steam, number_2),
        order = a_i .. "-" .. a,
        energy_required = 8, -- 4(H₂ + CO)(synthesis gas) + 4CO₂(g) + 17H₂(g) -cat-> C₈H₁₈(l) + 12H₂O(g)
        ingredients =
        {
            {type = fluid, name = synthesis_angels, amount = 120},
            {type = fluid, name = carbon_dioxide_angels, amount = 120},
            {type = fluid, name = hydrogen_angels, amount = 510},
            {type = item, name = s_steel_catalyst_Fe_K_Cu, amount = 1}
        },
        results =
        {
            {type = fluid, name = naphtha_angels, amount = 30},
            {type = fluid, name = steam, amount = 360},
            {type = item, name = s_steel_catalyst_Fe_K_Cu, amount = 1},
            {type = item, name = s_steel_catalyst_carrier, amount = 1}
        },
        main_product = naphtha_angels
    }
})

-- METHANE
methane_from_ethane = "methane-from-ethane"
methane_from_ethane_2 = methane_from_ethane .. "-2"
methane_and_propene_from_butane = "methane-and-propene-from-butane"
methane_and_propene_from_butane_2 = methane_and_propene_from_butane .. "-2"
methane_from_acetylene_gas = "methane-from-acetylene-gas"
methanol_liquid_2 = "methanol-liquid-2"
formaldehyde_gas_2 = "formaldehyde-gas-2"
TIMSABA.functions.create_recipes
({
    {
        name = methane_angels,
        categories = {chemistry},
        subgroup = is_methane,
        icons = TWO_I(acid_angels, methane_angels),
        order = a,
        -- Acid Gas -Filter Lime-> CH₄(g)
        ingredients =
        {
            {type = fluid, name = acid_angels, amount = 60},
            {type = item, name = filter_lime, amount = 1},
        },
        results =
        {
            {type = fluid, name = methane_angels, amount = 60},
            {type = item, name = filter_lime, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = filter_lime_used, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = methane_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CH4", "SSF"})
    },
    {
        name = methane_from_ethane,
        categories = {chemistry},
        subgroup = is_methane,
        icons = TWO_I(ethane_angels, methane_angels, number_1),
        order = a_a,
        -- C₂H₆(g) + H₂(g) -cat-> 2CH₄(g)
        ingredients =
        {
            {type = fluid, name = ethane_angels, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 60},
            {type = item, name = catalyst_nickel, amount = 1}
        },
        results = {{type = fluid, name = methane_angels, amount = 120}},
        main_product = methane_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CH4", "C2H6", "HHH"})
    },
    {
        localised_name = {"recipe-name." .. methane_from_ethane},
        name = methane_from_ethane_2,
        categories = {chemistry},
        subgroup = is_methane,
        icons = TWO_I(ethane_angels, methane_angels, number_2),
        order = a_a .. "-" .. a,
        -- C₂H₆(g) + H₂(g) -cat-> 2CH₄(g)
        ingredients =
        {
            {type = fluid, name = ethane_angels, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 60},
            {type = item, name = s_steel_catalyst_nickel, amount = 1}
        },
        results =
        {
            {type = fluid, name = methane_angels, amount = 120},
            {type = item, name = s_steel_catalyst_nickel, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = methane_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CH4", "C2H6", "HHH"})
    },
    {
        name = methane_and_propene_from_butane,
        categories = {chemistry},
        subgroup = is_methane,
        icons = THREE_R_I(butane_angels, methane_angels, propene_angels, number_1),
        order = a_b,
        -- C₄H₁₀(g) -cat-> CH₄(g) + C₃H₆(g)
        ingredients =
        {
            {type = fluid, name = butane_angels, amount = 60},
            {type = item, name = catalyst_zeolite, amount = 1}
        },
        results =
        {
            {type = fluid, name = methane_angels, amount = 60},
            {type = fluid, name = propene_angels, amount = 60}
        },
        main_product = methane_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CH4", "C4H10", nil, "C3H6"})
    },
    {
        localised_name = {"recipe-name." .. methane_and_propene_from_butane},
        name = methane_and_propene_from_butane_2,
        categories = {chemistry},
        subgroup = is_methane,
        icons = THREE_R_I(butane_angels, methane_angels, propene_angels, number_2),
        order = a_b .. "-" .. a,
        -- C₄H₁₀(g) -cat-> CH₄(g) + C₃H₆(g)
        ingredients =
        {
            {type = fluid, name = butane_angels, amount = 60},
            {type = item, name = s_steel_catalyst_zeolite, amount = 1}
        },
        results =
        {
            {type = fluid, name = methane_angels, amount = 60},
            {type = fluid, name = propene_angels, amount = 60},
            {type = item, name = s_steel_catalyst_zeolite, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = methane_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CH4", "C4H10", nil, "C3H6"})
    },
    {
        name = methane_from_acetylene_gas,
        categories = {chemistry},
        subgroup = is_methane,
        icons = THREE_I(acetylene_gas, hydrogen_angels, methane_angels),
        order = a_c,
        -- C₂H₂(g) + H₂(g) -cat-> C₂H₄(g)
        ingredients =
        {
            {type = fluid, name = acetylene_gas, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 60},
            {type = item, name = s_steel_catalyst_Cu_Al, amount = 1}
        },
        results =
        {
            {type = fluid, name = methane_angels, amount = 60},
            {type = item, name = s_steel_catalyst_Cu_Al, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = methane_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H4", "C2H2", "HHH"})
    },
    {
        localised_name = {"fluid-name." .. methanol_angels},
        name = methanol_liquid_2,
        categories = {chemistry},
        subgroup = is_methane,
        icons = THREE_I(carbon_monoxide_angels, hydrogen_angels, methanol_angels, number_2),
        order = b_a,
        -- CO(g) + 2H₂(g) -cat-> CH₄O(l)
        ingredients =
        {
            {type = fluid, name = carbon_monoxide_angels, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 60},
            {type = item, name = s_steel_catalyst_Cu_Zn_Al, amount = 1}
        },
        results =
        {
            {type = fluid, name = methanol_angels, amount = 60},
            {type = item, name = s_steel_catalyst_Cu_Zn_Al, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = methanol_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CH4O", "CO", "HHH"})
    },
    {
        localised_name = {"recipe-name." .. formaldehyde_angels},
        name = formaldehyde_gas_2,
        categories = {chemistry},
        subgroup = is_methane,
        icons = TWO_I(methanol_angels, formaldehyde_angels, number_2),
        order = c_a,
        -- 2CH₄O(l) + O₂(g) -cat-> 2CH₂O(g) + 2H₂O(g)
        ingredients =
        {
            {type = fluid, name = methanol_angels, amount = 60},
            {type = fluid, name = oxygen_angels, amount = 30},
            {type = item, name = s_steel_catalyst_silver, amount = 1}
        },
        results =
        {
            {type = fluid, name = formaldehyde_angels, amount = 60},
            {type = fluid, name = steam, amount = 60},
            {type = item, name = s_steel_catalyst_silver, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = formaldehyde_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CH2O", "CH4O", "OOO", "StStSt"})
    },
    {
        name = dimethyl_carbonate,
        categories = {chemistry},
        subgroup = is_methane,
        icons = TWO_D_I(methanol_angels, phosgene_gas, dimethyl_carbonate, hydrogen_chloride_angels),
        order = d,
        -- 2CH₄O(l) + COCl₂(g) --> C₃H₆O₃(l) + 2HCl(g)
        ingredients =
        {
            {type = fluid, name = methanol_angels, amount = 120},
            {type = fluid, name = phosgene_gas, amount = 60}
        },
        results =
        {
            {type = fluid, name = dimethyl_carbonate, amount = 60},
            {type = fluid, name = hydrogen_chloride_angels, amount = 30} -- 60
        },
        main_product = dimethyl_carbonate,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C3H6O3", "CH4O", "COCl2", "HCl"})
    }
})

-- ETHANE
ethane_and_ethylene_from_butane = "ethane-and-ethylene-from-butane"
ethane_and_ethylene_from_butane_2 = ethane_and_ethylene_from_butane .. "-2"
ethane_from_acetylene_gas = "ethane-from-acetylene-gas"
propene_gas_2 = "propene-gas-2"
catalyst_steam_cracking_naphtha_2 = "catalyst-steam-cracking-naphtha-2"
ethylene_oxide_gas_2 = ethylene_oxide_gas .. "-2"
ethylene_carbonate_liquid_2 = ethylene_carbonate_liquid .. "-2"
TIMSABA.functions.create_recipes
({
    {
        name = ethane_angels,
        categories = {chemistry},
        subgroup = is_ethane,
        icons = TWO_D_I(chloromethane_angels, sodium_angels, ethane_angels, salt_angels),
        order = a,
        -- 2CH₃Cl(g) + 2Na(s) --> C₂H₆(g) + 2NaCl(s)
        ingredients =
        {
            {type = fluid, name = chloromethane_angels, amount = 120},
            {type = item, name = sodium_angels, amount = 8}
        },
        results =
        {
            {type = fluid, name = ethane_angels, amount = 60},
            {type = item, name = salt_angels, amount = 4} -- 8
        },
        main_product = ethane_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H6", "CH3Cl", "Na", "NaCl"})
    },
    {
        name = ethane_and_ethylene_from_butane,
        categories = {chemistry},
        subgroup = is_ethane,
        icons = THREE_R_I(butane_angels, ethane_angels, ethylene_angels, number_1),
        order = a_a,
        -- C₄H₁₀(g) -cat-> C₂H₆(g) + C₂H₄(g)
        ingredients =
        {
            {type = fluid, name = butane_angels, amount = 60},
            {type = item, name = catalyst_zeolite, amount = 1}
        },
        results =
        {
            {type = fluid, name = ethane_angels, amount = 60},
            {type = fluid, name = ethylene_angels, amount = 60}
        },
        main_product = ethane_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H6", "C4H10", nil, "C2H4"})
    },
    {
        localised_name = {"recipe-name." .. ethane_and_ethylene_from_butane},
        name = ethane_and_ethylene_from_butane_2,
        categories = {chemistry},
        subgroup = is_ethane,
        icons = THREE_R_I(butane_angels, ethane_angels, ethylene_angels, number_2),
        order = a_a .. "-" .. a,
        -- C₄H₁₀(g) -cat-> C₂H₆(g) + C₂H₄(g)
        ingredients =
        {
            {type = fluid, name = butane_angels, amount = 60},
            {type = item, name = s_steel_catalyst_zeolite, amount = 1}
        },
        results =
        {
            {type = fluid, name = ethane_angels, amount = 60},
            {type = fluid, name = ethylene_angels, amount = 60},
            {type = item, name = s_steel_catalyst_zeolite, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = ethane_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H6", "C4H10", nil, "C2H4"})
    },
    {
        name = ethane_from_acetylene_gas,
        categories = {chemistry},
        subgroup = is_ethane,
        icons = THREE_I(acetylene_gas, hydrogen_angels, ethane_angels),
        order = a_b,
        -- C₂H₂(g) + 2H₂(g) -cat-> C₂H₆(g)
        ingredients =
        {
            {type = fluid, name = acetylene_gas, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 120},
            {type = item, name = s_steel_catalyst_nickel, amount = 1}
        },
        results =
        {
            {type = fluid, name = ethane_angels, amount = 60},
            {type = item, name = s_steel_catalyst_nickel, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = ethane_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H6", "C2H2", "HHH"})
    },
    {
        localised_name = {"recipe-name." .. propene_angels},
        name = propene_gas_2,
        categories = {chemistry},
        subgroup = is_ethane,
        icons = THREE_I(ethane_angels, butene_gas, propene_angels, number_2),
        order = c_a,
        -- C₂H₆(g) + C₄H₈(g) -cat-> 2C₃H₆(g) + H₂(g)
        ingredients =
        {
            {type = fluid, name = ethane_angels, amount = 60},
            {type = fluid, name = butene_gas, amount = 60},
            {type = item, name = s_steel_catalyst_Sn_zeolite, amount = 1}
        },
        results =
        {
            {type = fluid, name = propene_angels, amount = 120},
            {type = fluid, name = hydrogen_angels, amount = 60},
            {type = item, name = s_steel_catalyst_Sn_zeolite, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = propene_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C3H6", "C2H6", "C4H8", "HHH"})
    },
    {
        localised_name = {"recipe-name." .. catalyst_steam_cracking_naphtha},
        name = catalyst_steam_cracking_naphtha_2,
        categories = {angels_steam_cracking},
        subgroup = is_ethane,
        icons = THREE_R_I(naphtha_angels, propene_angels, ethane_angels, number_2),
        order = c_b .. "-" .. a,
        energy_required = 8, -- C₈H₁₈(l) -H₂O(g)/cat-> 2C₃H₆(g) + C₂H₆(g)
        ingredients =
        {
            {type = fluid, name = naphtha_angels, amount = 240},
            {type = fluid, name = steam, amount = 240},
            {type = item, name = s_steel_catalyst_zeolite, amount = 1}
        },
        results =
        {
            {type = fluid, name = propene_angels, amount = 480},
            {type = fluid, name = ethane_angels, amount = 240},
            {type = fluid, name = steam, amount = 120}, -- 240
            {type = item, name = s_steel_catalyst_zeolite, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = ethane_angels
    },
    {
        name = polyethylene,
        categories = {angels_advanced_chemistry},
        subgroup = is_ethane,
        icons = TWO_I(ethylene_angels, polyethylene),
        order = d,
        energy_required = 8, -- C₂H₄(g) -TiCl₄(l)/Al(C₂H₅)₃(l)-> (C₂H₄)n(s)
        ingredients =
        {
            {type = fluid, name = ethylene_angels, amount = 240},
            {type = fluid, name = titanium_chloride_IV, amount = 240},
            {type = fluid, name = triethylaluminium_liquid, amount = 240}
        },
        results =
        {
            {type = item, name = polyethylene, amount = 16},
            {type = fluid, name = titanium_chloride_IV, amount = 120}, -- 240
            {type = fluid, name = triethylaluminium_liquid, amount = 120} -- 240
        },
        main_product = polyethylene
    },
    {
        name = ethylene_oxide_gas,
        categories = {chemistry},
        subgroup = is_ethane,
        icons = THREE_I(ethylene_angels, oxygen_angels, ethylene_oxide_gas, number_1),
        order = e,
        -- 2C₂H₄(g) + O₂(g) -cat-> 2C₂H₄O(g)
        ingredients =
        {
            {type = fluid, name = ethylene_angels, amount = 60},
            {type = fluid, name = oxygen_angels, amount = 30},
            {type = item, name = catalyst_silver, amount = 1}
        },
        results =
        {
            {type = fluid, name = ethylene_oxide_gas, amount = 60}
        },
        main_product = ethylene_oxide_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H4O", "C2H4", "O2"})
    },
    {
        localised_name = {"fluid-name." .. ethylene_oxide_gas},
        name = ethylene_oxide_gas_2,
        categories = {chemistry},
        subgroup = is_ethane,
        icons = THREE_I(ethylene_angels, oxygen_angels, ethylene_oxide_gas, number_2),
        order = e_a,
        -- 2C₂H₄(g) + O₂(g) -cat-> 2C₂H₄O(g)
        ingredients =
        {
            {type = fluid, name = ethylene_angels, amount = 60},
            {type = fluid, name = oxygen_angels, amount = 30},
            {type = item, name = s_steel_catalyst_silver, amount = 1}
        },
        results =
        {
            {type = fluid, name = ethylene_oxide_gas, amount = 60},
            {type = item, name = s_steel_catalyst_silver, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = ethylene_oxide_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H4O", "C2H4", "O2"})
    },
    {
        name = ethylene_carbonate_liquid,
        categories = {chemistry},
        subgroup = is_ethane,
        icons = THREE_I(ethylene_oxide_gas, carbon_dioxide_angels, ethylene_carbonate_liquid, number_1),
        order = f,
        -- C₂H₄O(g) + CO₂(g) -cat-> C₃H₄O₃(l)
        ingredients =
        {
            {type = fluid, name = ethylene_oxide_gas, amount = 60},
            {type = fluid, name = carbon_dioxide_angels, amount = 60},
            {type = item, name = catalyst_K_Al, amount = 1}
        },
        results = {{type = fluid, name = ethylene_carbonate_liquid, amount = 60}},
        main_product = ethylene_carbonate_liquid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C3H4O3", "C2H4O", "CO2"})
    },
    {
        localised_name = {"fluid-name." .. ethylene_carbonate_liquid},
        name = ethylene_carbonate_liquid_2,
        categories = {chemistry},
        subgroup = is_ethane,
        icons = THREE_I(ethylene_oxide_gas, carbon_dioxide_angels, ethylene_carbonate_liquid, number_2),
        order = f_a,
        -- C₂H₄O(g) + CO₂(g) -cat-> C₃H₄O₃(l)
        ingredients =
        {
            {type = fluid, name = ethylene_oxide_gas, amount = 60},
            {type = fluid, name = carbon_dioxide_angels, amount = 60},
            {type = item, name = s_steel_catalyst_K_Al, amount = 1}
        },
        results =
        {
            {type = fluid, name = ethylene_carbonate_liquid, amount = 60},
            {type = item, name = s_steel_catalyst_K_Al, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = ethylene_carbonate_liquid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C3H4O3", "C2H4O", "CO2"})
    },
    {
        name = isoprene_liquid,
        categories = {chemistry},
        subgroup = is_ethane,
        icons = THREE_R_I(ethylene_angels, isoprene_liquid, methane_angels),
        order = g,
        -- 2C₃H₆(g) -Al(C₃H₇)₃(s)-> C₅H₈(l) + CH₄(g)
        ingredients =
        {
            {type = fluid, name = ethylene_angels, amount = 120},
            {type = item, name = tripropylaluminium, amount = 4}
        },
        results =
        {
            {type = fluid, name = isoprene_liquid, amount = 60},
            {type = fluid, name = methane_angels, amount = 60},
            {type = item, name = tripropylaluminium, amount = 2} -- 4
        },
        main_product = isoprene_liquid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C5H8", "C3H6", nil, "CH4"})
    },
    {
        name = ethylene_glycol_liquid,
        categories = {chemistry},
        subgroup = is_ethane,
        icons = THREE_I(ethylene_oxide_gas, water_purified_angels, ethylene_glycol_liquid),
        order = h,
        -- C₂H₄O(l) + H₂O(l) --> C₂H₆O₂(l)
        ingredients =
        {
            {type = fluid, name = ethylene_oxide_gas, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results = {{type = fluid, name = ethylene_glycol_liquid, amount = 60}},
        main_product = ethylene_glycol_liquid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H6O2", "C2H4O", "WpWpWp"})
    },
    {
        name = glyoxal_liquid,
        categories = {chemistry},
        subgroup = is_ethane,
        icons = TWO_D_I(ethylene_glycol_liquid, oxygen_angels, glyoxal_liquid, water_purified_angels),
        order = i,
        -- C₂H₆O₂(l) + O₂(g) -cat-> C₂H₂O₂(l) + 2H₂O(l)
        ingredients =
        {
            {type = fluid, name = ethylene_glycol_liquid, amount = 60},
            {type = fluid, name = oxygen_angels, amount = 60},
            {type = item, name = s_steel_catalyst_silver, amount = 1}
        },
        results =
        {
            {type = fluid, name = glyoxal_liquid, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 60}, -- 120
            {type = item, name = s_steel_catalyst_silver, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = glyoxal_liquid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H2O2", "C2H6O2", "OOO", "WpWpWp"})
    }
})

-- BUTANE
butene_gas_2 = butene_gas .. "-2"
butene_gas_from_butane_gas = "butene-gas-from-butane-gas"
butene_gas_from_butane_gas_2 = butene_gas_from_butane_gas .. "-2"
ethylbenzene_liquid_2 = "ethylbenzene-liquid-2"
TIMSABA.functions.create_recipes
({
    {
        name = butane_angels,
        categories = {chemistry},
        subgroup = is_butane,
        icons = TWO_D_I(chloroethane_gas, sodium_angels, butane_angels, salt_angels),
        order = a,
        -- 2C₂H₅Cl(g) + 2Na(s) --> C₄H₁₀(g) + 2NaCl(s)
        ingredients =
        {
            {type = fluid, name = chloroethane_gas, amount = 120},
            {type = item, name = sodium_angels, amount = 8}
        },
        results =
        {
            {type = fluid, name = butane_angels, amount = 60},
            {type = item, name = salt_angels, amount = 4} -- 8
        },
        main_product = butane_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C4H10", "C2H5Cl", "NaNaNa", "NaCl"})
    },
    {
        name = butene_gas,
        categories = {chemistry},
        subgroup = is_butane,
        icons = TWO_I(ethylene_angels, butene_gas, number_1),
        order = b,
        -- 2C₂H₄(g) -cat-> C₄H₈(g)
        ingredients =
        {
            {type = fluid, name = ethylene_angels, amount = 120},
            {type = item, name = catalyst_Ni_zeolite, amount = 1}
        },
        results = {{type = fluid, name = butene_gas, amount = 60}},
        main_product = butene_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C4H8", "C2H4"})
    },
    {
        localised_name = {"fluid-name." .. butene_gas},
        name = butene_gas_2,
        categories = {chemistry},
        subgroup = is_butane,
        icons = TWO_I(ethylene_angels, butene_gas, number_2),
        order = b_a,
        -- 2C₂H₄(g) -cat-> C₄H₈(g)
        ingredients =
        {
            {type = fluid, name = ethylene_angels, amount = 120},
            {type = item, name = s_steel_catalyst_Ni_zeolite, amount = 1}
        },
        results =
        {
            {type = fluid, name = butene_gas, amount = 60},
            {type = item, name = s_steel_catalyst_Ni_zeolite, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = butene_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C4H8", "C2H4"})
    },
    {
        name = butene_gas_from_butane_gas,
        categories = {chemistry},
        subgroup = is_butane,
        icons = THREE_R_I(butane_angels, butene_gas, hydrogen_angels, number_1),
        order = b_b .. "-" .. a,
        -- C₄H₁₀(g) -cat-> C₄H₈(g) + H₂(g)
        ingredients =
        {
            {type = fluid, name = butane_angels, amount = 60},
            {type = item, name = catalyst_Sn_zeolite, amount = 1}
        },
        results =
        {
            {type = fluid, name = butene_gas, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 30} -- 60
        },
        main_product = butene_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C4H8", "C4H10", nil, "HHH"})
    },
    {
        localised_name = {"recipe-name." .. butene_gas_from_butane_gas},
        name = butene_gas_from_butane_gas_2,
        categories = {chemistry},
        subgroup = is_butane,
        icons = THREE_R_I(butane_angels, butene_gas, hydrogen_angels, number_2),
        order = b_b .. "-" .. b,
        -- C₄H₁₀(g) -cat-> C₄H₈(g) + H₂(g)
        ingredients =
        {
            {type = fluid, name = butane_angels, amount = 60},
            {type = item, name = s_steel_catalyst_Sn_zeolite, amount = 1}
        },
        results =
        {
            {type = fluid, name = butene_gas, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 30}, -- 60
            {type = item, name = s_steel_catalyst_Sn_zeolite, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = butene_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C4H8", "C4H10", nil, "HHH"})
    },
    {
        localised_name = {"recipe-name." .. ethylbenzene_angels},
        name = ethylbenzene_liquid_2,
        categories = {chemistry},
        subgroup = is_butane,
        icons = THREE_I(benzene_angels, ethylene_angels, ethylbenzene_angels, number_2),
        order = e_a,
        -- C₂H₄(g) + C₆H₆(l) -cat-> C₈H₁₀(l)
        ingredients =
        {
            {type = fluid, name = benzene_angels, amount = 60},
            {type = fluid, name = ethylene_angels, amount = 60},
            {type = item, name = s_steel_catalyst_zeolite, amount = 1}
        },
        results =
        {
            {type = fluid, name = ethylbenzene_angels, amount = 60},
            {type = item, name = s_steel_catalyst_zeolite, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = ethylbenzene_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C8H10", "C2H4", "C6H6"})
    },
    {
        name = phenol,
        categories = {chemistry},
        subgroup = is_butane,
        icons = TWO_D_I(benzene_angels, nitrogen_oxide_I_gas, phenol, nitrogen_angels),
        order = g,
        -- 2C₆H₆(g) + N₂O(g) -cat-> 2C₆H₆O(s) + N₂(g)
        ingredients =
        {
            {type = fluid, name = benzene_angels, amount = 60},
            {type = fluid, name = nitrogen_oxide_I_gas, amount = 30},
            {type = item, name = s_steel_catalyst_Fe_zeolite, amount = 1}
        },
        results =
        {
            {type = item, name = phenol, amount = 4},
            {type = fluid, name = nitrogen_angels, amount = 15}, -- 30
            {type = item, name = s_steel_catalyst_Fe_zeolite, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = phenol,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C6H6O", "C6H6", "N2O", "NNN"})
    },
    {
        name = acetone_angels,
        categories = {chemistry},
        subgroup = is_butane,
        icons = THREE_R_I(calcium_acetate, acetone_angels, calcium_carbonate_angels),
        order = h,
        -- CaC₄H₆O₄(s) --> C₃H₆O(l) + CaCO₃(s)
        ingredients = {{type = item, name = calcium_acetate, amount = 4}},
        results =
        {
            {type = fluid, name = acetone_angels, amount = 60},
            {type = item, name = calcium_carbonate_angels, amount = 2} -- 4
        },
        main_product = acetone_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C3H6O", "CaC4H6O4", nil, "CaCO3"})
    },
    {
        name = bisphenol_a,
        categories = {chemistry},
        subgroup = is_butane,
        icons = TWO_D_I(phenol, acetone_angels, bisphenol_a, water_purified_angels),
        order = i,
        -- 2C₆H₆O(s) + C₃H₆O(l) -HCl-> C₁₅H₁₆O₂(s) + H₂O(l)
        ingredients =
        {
            {type = item, name = phenol, amount = 8},
            {type = fluid, name = acetone_angels, amount = 60},
            {type = fluid, name = hydrochloric_acid_angels, amount = 60},
        },
        results =
        {
            {type = item, name = bisphenol_a, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 30}, -- 60
            {type = fluid, name = hydrochloric_acid_angels, amount = 30}, -- 60
        },
        main_product = bisphenol_a,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C15H16O2", "C6H6O", "C3H6O", "WpWpWp"})
    }
})

-- CARBON FLUIDS 2
TIMSABA.functions.create_recipes
({
    {
        name = acetylene_gas,
        categories = {angels_advanced_chemistry},
        subgroup = is_carbon_fluids_2,
        icons = THREE_R_I(methane_angels, acetylene_gas, hydrogen_angels),
        order = a,
        energy_required = 8, -- 2CH₄(g) + H₂O(l) --> C₂H₂(g) + 3H₂(g) + H₂O(g)
        ingredients =
        {
            {type = fluid, name = methane_angels, amount = 480},
            {type = fluid, name = water_purified_angels, amount = 240}
        },
        results =
        {
            {type = fluid, name = acetylene_gas, amount = 240},
            {type = fluid, name = hydrogen_angels, amount = 720},
            {type = fluid, name = steam, amount = 120} -- 240
        },
        main_product = acetylene_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H2", "CH4", "WpWpWp", "H2St"})
    },
    {
        name = vinyl_acetate_liquid,
        categories = {chemistry},
        subgroup = is_carbon_fluids_2,
        icons = THREE_I(acetylene_gas, acetic_acid, vinyl_acetate_liquid),
        order = b,
        -- C₂H₂(g) + C₂H₄O₂(l) -ZnC₄H₆O₄(s)-> C₄H₆O₂(l)
        ingredients =
        {
            {type = fluid, name = acetylene_gas, amount = 60},
            {type = fluid, name = acetic_acid, amount = 60},
            {type = item, name = zinc_acetate, amount = 4}
        },
        results =
        {
            {type = fluid, name = vinyl_acetate_liquid, amount = 60},
            {type = item, name = zinc_acetate, amount = 2} -- 4
        },
        main_product = vinyl_acetate_liquid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C4H6O2", "C2H2", "C2H4O2"})
    },
    {
        name = polyvinyl_acetate,
        categories = {chemistry},
        subgroup = is_carbon_fluids_2,
        icons = TWO_I(vinyl_acetate_liquid, polyvinyl_acetate),
        order = c,
        -- C₄H₆O₂(l) -H₂O₂(l)-> (C₄H₆O₂)n(s)
        ingredients =
        {
            {type = fluid, name = vinyl_acetate_liquid, amount = 60},
            {type = fluid, name = hydrogen_peroxide, amount = 0.9375}
        },
        results = {{type = item, name = polyvinyl_acetate, amount = 4}},
        main_product = polyvinyl_acetate,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C4H6O2", "C4H6O2", "H2O2"})
    },
    {
        name = diethyl_ether,
        categories = {angels_advanced_chemistry},
        subgroup = is_carbon_fluids_2,
        icons = THREE_R_I(ethanol_angels, diethyl_ether, steam),
        order = d,
        energy_required = 8, -- 2C₂H₆O(l) -H₂SO₄-> (C₂H₅)₂O(l) + H₂O(g)
        ingredients =
        {
            {type = fluid, name = ethanol_angels, amount = 240},
            {type = fluid, name = sulfuric_acid_angels, amount = 240}
        },
        results =
        {
            {type = fluid, name = diethyl_ether, amount = 240},
            {type = fluid, name = steam, amount = 120}, -- 240
            {type = fluid, name = sulfuric_acid_angels, amount = 120} -- 240
        },
        main_product = diethyl_ether,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C4H10O", "C2H6O", nil, "StStSt"})
    },
    {
        name = methyl_methacrylate,
        categories = {angels_advanced_chemistry},
        subgroup = is_carbon_fluids_2,
        icons = THREE_D_I(acetone_cyanohydrin, methanol_angels, sulfuric_acid_angels, methyl_methacrylate, nil, ammonium_hydrosulfate),
        order = e,
        energy_required = 8, -- C₄H₇NO(l) + CH₄O(l) + H₂SO₄(l) --> C₅H₈O₂(l) + NH₄HSO₄(s)
        ingredients =
        {
            {type = fluid, name = acetone_cyanohydrin, amount = 240},
            {type = fluid, name = methanol_angels, amount = 240},
            {type = fluid, name = sulfuric_acid_angels, amount = 240}
        },
        results =
        {
            {type = fluid, name = methyl_methacrylate, amount = 240},
            {type = item, name = ammonium_hydrosulfate, amount = 8} -- 16
        },
        main_product = methyl_methacrylate,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C5H8O2", "C4H7NOCH4OH2SO4", "NH4HSO4"})
    },
    {
        name = acetaldehyde,
        categories = {chemistry},
        subgroup = is_carbon_fluids_2,
        icons = THREE_R_I(ethanol_angels, acetaldehyde, hydrogen_angels),
        order = f,
        -- C₂H₆O(l) -cat-> C₂H₄O(l) + H₂(g)
        ingredients =
        {
            {type = fluid, name = ethanol_angels, amount = 60},
            {type = item, name = s_steel_catalyst_Cu_Al, amount = 1}
        },
        results =
        {
            {type = fluid, name = acetaldehyde, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 30}, -- 60
            {type = item, name = s_steel_catalyst_Cu_Al, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = acetaldehyde,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H4O", "C2H6O", nil, "HHH"})
    },
    {
        name = formic_acid,
        categories = {chemistry},
        subgroup = is_carbon_fluids_2,
        icons = THREE_D_I(formaldehyde_angels, nil, copper_hydroxide_II, formic_acid, copper_oxide_I, water_purified_angels),
        order = g,
        -- CH₂O(g) + Cu(OH)₂(s) --> CH₂O₂(l) + Cu₂O(s) + H₂O(l)
        ingredients =
        {
            {type = fluid, name = formaldehyde_angels, amount = 60},
            {type = item, name = copper_hydroxide_II, amount = 4}
        },
        results =
        {
            {type = fluid, name = formic_acid, amount = 60},
            {type = item, name = copper_oxide_I, amount = 1}, -- 2
            {type = fluid, name = water_purified_angels, amount = 30} -- 60
        },
        main_product = formic_acid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"CH2O2", "CH2O", "CuO2H2", "Cu2OWp"})
    }
})

-- PLASTIC
liquid_plastic_4 = "liquid-plastic-4"
TIMSABA.functions.create_recipes
({
    {
        name = liquid_plastic_4,
        categories = {chemistry},
        subgroup = is_plastic,
        icons = TWO_I(methyl_methacrylate, liquid_plastic_angels),
        order = a_d,
        energy_required = 32, -- C₅H₈O₂(l) -C₈H₁₂N₄(s)-> жидкий пластик
        ingredients =
        {
            {type = fluid, name = methyl_methacrylate, amount = 960},
            {type = item, name = azobisisobutyronitrile, amount = 1}
        },
        results = {{type = fluid, name = liquid_plastic_angels, amount = 1920}},
        main_product = liquid_plastic_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({liquid_plastic_angels, "C5H8O2"})
    }
})

-- RESINE
TIMSABA.functions.create_recipes
({
    {
        name = epoxy_resin_liquid,
        categories = {angels_advanced_chemistry},
        subgroup = is_resin,
        icons = THREE_D_I(bisphenol_a, epichlorohydrin_angels, sodium_hydroxide_solution_angels, epoxy_resin_liquid, sodium_chloride_solution, water_purified_angels),
        order = c,
        energy_required = 8, -- 2С₃H₅ClO(l) + C₁₅H₁₆O₂(s) + 2NaOH(aq) --> C₂₁H₂₄O₄(l) + 2NaCl(aq) + 2H₂O(l)
        ingredients =
        {
            {type = item, name = bisphenol_a, amount = 32},
            {type = fluid, name = epichlorohydrin_angels, amount = 240},
            {type = fluid, name = sodium_hydroxide_solution_angels, amount = 480}
        },
        results =
        {
            {type = fluid, name = epoxy_resin_liquid, amount = 240},
            {type = fluid, name = sodium_chloride_solution, amount = 240}, -- 480
            {type = fluid, name = water_purified_angels, amount = 240} -- 480
        },
        main_product = epoxy_resin_liquid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({epoxy_resin_liquid, "С3H5ClO", "C15H16O2NaOHWp", "NaClWpWp"})
    }
})

-- RUBBER
liquid_rubber_2 = "liquid-rubber-2"
liquid_rubber_3 = "liquid-rubber-3"
liquid_rubber_4 = "liquid-rubber-4"
TIMSABA.functions.create_recipes
({

    {
        localised_name = {"fluid-name." .. liquid_rubber_angels},
        name = liquid_rubber_2,
        categories = {chemistry},
        subgroup = is_rubber,
        icons = THREE_I(styrene_angels, butadiene_angels, liquid_rubber_angels),
        order = a_a,
        -- C₈H₈(l) + C₄H₆(g) --> liquid rubber
        ingredients =
        {
            {type = fluid, name = styrene_angels, amount = 60},
            {type = fluid, name = butadiene_angels, amount = 60}
        },
        results = {{type = fluid, name = liquid_rubber_angels, amount = 60}},
        main_product = liquid_rubber_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({liquid_rubber_angels, "C8H8", "C4H6"})
    },
    {
        localised_name = {"fluid-name." .. liquid_rubber_angels},
        name = liquid_rubber_3,
        categories = {chemistry},
        subgroup = is_rubber,
        icons = THREE_I(styrene_angels, isoprene_liquid, liquid_rubber_angels),
        order = a_b,
        -- C₈H₈(l) + C₅H₈(l) --> liquid rubber
        ingredients =
        {
            {type = fluid, name = styrene_angels, amount = 60},
            {type = fluid, name = isoprene_liquid, amount = 60}
        },
        results = {{type = fluid, name = liquid_rubber_angels, amount = 120}},
        main_product = liquid_rubber_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({liquid_rubber_angels, "C8H8", "C5H8"})
    },
    {
        localised_name = {"fluid-name." .. liquid_rubber_angels},
        name = liquid_rubber_4,
        categories = {chemistry},
        subgroup = is_rubber,
        icons = THREE_I(butadiene_angels, acrylonitrile, liquid_rubber_angels),
        order = a_c,
        -- C₄H₆(g) + C₃H₃N(l) --> liquid rubber
        ingredients =
        {
            {type = fluid, name = butadiene_angels, amount = 60},
            {type = fluid, name = acrylonitrile, amount = 60}
        },
        results = {{type = fluid, name = liquid_rubber_angels, amount = 240}},
        main_product = liquid_rubber_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({liquid_rubber_angels, "C4H6", "C3H3N"})
    }
})

-- EXPLOSIVES
toluene_liquid_2 = "toluene-liquid-2"
toluene_from_benzene_2 = "toluene-from-benzene-2"
TIMSABA.functions.create_recipes
({
    {
        name = glycerol_dichlorohydrin,
        categories = {chemistry},
        subgroup = is_explosives,
        icons = TWO_D_I(allyl_chloride_angels, hypochlorous_acid, glycerol_dichlorohydrin, water_purified_angels),
        order = b,
        -- C₃H₅Cl(l) + HClO(aq) --> C₃H₆Cl₂O(l) + H₂O(l)
        ingredients =
        {
            {type = fluid, name = allyl_chloride_angels, amount = 60},
            {type = fluid, name = hypochlorous_acid, amount = 60}
        },
        results =
        {
            {type = fluid, name = glycerol_dichlorohydrin, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 30} -- 60
        },
        main_product = glycerol_dichlorohydrin,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C3H6Cl2O", "C3H5Cl", "HClOWp", "WpWpWp"})
    },
    {
        localised_name = {"fluid-name." .. toluene_angels},
        name = toluene_liquid_2,
        categories = {angels_advanced_chemistry},
        subgroup = is_explosives,
        icons = FOUR_R_I(naphtha_angels, methane_angels, toluene_angels, hydrogen_angels, number_2),
        order = e_a,
        energy_required = 8, -- C₈H₁₈(l) -cat-> C₇H₈(l) + CH₄(g) + 3H₂(g)
        ingredients =
        {
            {type = fluid, name = naphtha_angels, amount = 240},
            {type = item, name = s_steel_catalyst_Zn_zeolite, amount = 1}
        },
        results =
        {
            {type = fluid, name = toluene_angels, amount = 240},
            {type = fluid, name = methane_angels, amount = 240},
            {type = fluid, name = hydrogen_angels, amount = 720},
            {type = item, name = s_steel_catalyst_Zn_zeolite, amount = 1},
            {type = item, name = s_steel_catalyst_carrier, amount = 1}
        },
        main_product = toluene_angels
    },
    {
        localised_name = {"recipe-name." .. toluene_from_benzene},
        name = toluene_from_benzene_2,
        categories = {chemistry},
        subgroup = is_explosives,
        icons = TWO_D_I(benzene_angels, chloromethane_angels, toluene_angels, hydrogen_chloride_angels, number_2),
        order = e_b .. "-" .. b,
        -- C₆H₆(l) + CH₃Cl(g) -cat-> C₇H₈(l) + HCl(g)
        ingredients =
        {
            {type = fluid, name = benzene_angels, amount = 60},
            {type = fluid, name = chloromethane_angels, amount = 60},
            {type = item, name = s_steel_catalyst_zeolite, amount = 1}
        },
        results =
        {
            {type = fluid, name = toluene_angels, amount = 60},
            {type = fluid, name = hydrogen_chloride_angels, amount = 30}, -- 60
            {type = item, name = s_steel_catalyst_zeolite, amount = 1},
            {type = item, name = s_steel_catalyst_carrier, amount = 1}
        },
        main_product = toluene_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C7H8", "C6H6", "CH3Cl", "HCl"})
    }
})

-- CATALYST
TIMSABA.functions.create_recipes
({
    {
        name = zeolite,
        categories = {chemistry},
        subgroup = is_buildings_liquefier,
        icons = THREE_D_I(sodium_hydroxide_solution_angels, silicon_oxide_IV, aluminium_oxide, zeolite),
        order = e,
        -- 2NaOH(aq) + 2SiO₂(s) + Al₂O₃(s) --> zeolite
        ingredients =
        {
            {type = fluid, name = sodium_hydroxide_solution_angels, amount = 60},
            {type = item, name = silicon_oxide_IV, amount = 4},
            {type = item, name = aluminium_oxide, amount = 2}
        },
        results = {{type = item, name = zeolite, amount = 4}},
        main_product = zeolite,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NaOHWpAl2SiO5", "NaOHWp", "Al2SiO5"})
    },
    {
        name = active_acidic_zeolite,
        categories = {chemistry},
        subgroup = is_buildings_liquefier,
        icons = TWO_I(zeolite, active_acidic_zeolite),
        order = f,
        -- zeolite -HCl(aq)-> active_acidic_zeolite
        ingredients =
        {
            {type = item, name = zeolite, amount = 4},
            {type = fluid, name = hydrochloric_acid_angels, amount = 60}
        },
        results =
        {
            {type = item, name = active_acidic_zeolite, amount = 4},
            {type = fluid, name = hydrochloric_acid_angels, amount = 30} -- 60
        },
        main_product = active_acidic_zeolite,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"NaOHWpAl2SiO5", "NaOHWpAl2SiO5"})
    }
})

-- STEEL
TIMSABA.functions.create_recipes
({
    {
        name = catalyst_iron,
        categories = {crafting},
        subgroup = is_buildings_chemical_plant,
        icons = TWO_D_I(catalyst_carrier, iron_plate, catalyst_iron),
        order = f,
        -- catalyst_carrier + iron_plate --> catalyst_iron
        ingredients =
        {
            {type = item, name = catalyst_carrier, amount = 4},
            {type = item, name = iron_plate, amount = 4}
        },
        results = {{type = item, name = catalyst_iron, amount = 4}},
        main_product = catalyst_iron
    },
    {
        name = catalyst_nickel,
        categories = {crafting},
        subgroup = is_buildings_chemical_plant,
        icons = TWO_D_I(catalyst_carrier, nickel_plate_bob, catalyst_nickel),
        order = g,
        -- catalyst_carrier + nickel_plate --> catalyst_nickel
        ingredients =
        {
            {type = item, name = catalyst_carrier, amount = 4},
            {type = item, name = nickel_plate_bob, amount = 4}
        },
        results = {{type = item, name = catalyst_nickel, amount = 4}},
        main_product = catalyst_nickel
    },
    {
        name = catalyst_silver,
        categories = {crafting},
        subgroup = is_buildings_chemical_plant,
        icons = TWO_D_I(catalyst_carrier, silver_plate_bob, catalyst_silver),
        order = h,
        -- catalyst_carrier + silver_plate --> catalyst_silver
        ingredients =
        {
            {type = item, name = catalyst_carrier, amount = 4},
            {type = item, name = silver_plate_bob, amount = 4}
        },
        results = {{type = item, name = catalyst_silver, amount = 4}},
        main_product = catalyst_silver
    },
    {
        name = catalyst_zeolite,
        categories = {crafting},
        subgroup = is_buildings_chemical_plant,
        icons = TWO_D_I(catalyst_carrier, active_acidic_zeolite, catalyst_zeolite),
        order = i,
        -- catalyst_carrier + active_acidic_zeolite --> catalyst_zeolite
        ingredients =
        {
            {type = item, name = catalyst_carrier, amount = 4},
            {type = item, name = active_acidic_zeolite, amount = 4}
        },
        results = {{type = item, name = catalyst_zeolite, amount = 4}},
        main_product = catalyst_zeolite
    },
    {
        name = catalyst_Fe_K_Cu,
        categories = {crafting},
        subgroup = is_buildings_chemical_plant,
        icons = FOUR_THREE_I(catalyst_carrier, iron_plate, potassium_oxide, copper_plate, catalyst_Fe_K_Cu),
        order = j,
        -- catalyst_carrier + iron_plate + potassium_oxide + copper_plate --> catalyst_Fe_K_Cu
        ingredients =
        {
            {type = item, name = catalyst_carrier, amount = 4},
            {type = item, name = iron_plate, amount = 4},
            {type = item, name = potassium_oxide, amount = 2},
            {type = item, name = copper_plate, amount = 4}
        },
        results = {{type = item, name = catalyst_Fe_K_Cu, amount = 4}},
        main_product = catalyst_Fe_K_Cu
    },
    {
        name = catalyst_Cu_Zn_Al,
        categories = {crafting},
        subgroup = is_buildings_chemical_plant,
        icons = FOUR_THREE_I(catalyst_carrier, copper_plate, zinc_oxide, aluminium_oxide, catalyst_Cu_Zn_Al),
        order = k,
        -- catalyst_carrier + copper_plate + zinc_oxide + aluminium_oxide --> catalyst_Cu_Zn_Al
        ingredients =
        {
            {type = item, name = catalyst_carrier, amount = 4},
            {type = item, name = copper_plate, amount = 4},
            {type = item, name = zinc_oxide, amount = 4},
            {type = item, name = aluminium_oxide, amount = 2}
        },
        results = {{type = item, name = catalyst_Cu_Zn_Al, amount = 4}},
        main_product = catalyst_Cu_Zn_Al
    },
    {
        name = catalyst_Sn_zeolite,
        categories = {crafting},
        subgroup = is_buildings_chemical_plant,
        icons = THREE_D_I(catalyst_carrier, tin_plate_bob, active_acidic_zeolite, catalyst_Sn_zeolite),
        order = l,
        -- catalyst_carrier + tin_plate + active_acidic_zeolite --> catalyst_Sn_zeolite
        ingredients =
        {
            {type = item, name = catalyst_carrier, amount = 4},
            {type = item, name = tin_plate_bob, amount = 4},
            {type = item, name = active_acidic_zeolite, amount = 4}
        },
        results = {{type = item, name = catalyst_Sn_zeolite, amount = 4}},
        main_product = catalyst_Sn_zeolite
    },
    {
        name = catalyst_Ni_zeolite,
        categories = {crafting},
        subgroup = is_buildings_chemical_plant,
        icons = THREE_D_I(catalyst_carrier, nickel_oxide_II, active_acidic_zeolite, catalyst_Ni_zeolite),
        order = m,
        -- catalyst_carrier + nickel_oxide_II + active_acidic_zeolite --> catalyst_Ni_zeolite
        ingredients =
        {
            {type = item, name = catalyst_carrier, amount = 4},
            {type = item, name = nickel_oxide_II, amount = 4},
            {type = item, name = active_acidic_zeolite, amount = 4}
        },
        results = {{type = item, name = catalyst_Ni_zeolite, amount = 4}},
        main_product = catalyst_Ni_zeolite
    },
    {
        name = catalyst_Zn_zeolite,
        categories = {crafting},
        subgroup = is_buildings_chemical_plant,
        icons = THREE_D_I(catalyst_carrier, zinc_oxide, active_acidic_zeolite, catalyst_Zn_zeolite),
        order = n,
        -- catalyst_carrier + zinc_oxide + active_acidic_zeolite --> catalyst_Zn_zeolite
        ingredients =
        {
            {type = item, name = catalyst_carrier, amount = 4},
            {type = item, name = zinc_oxide, amount = 4},
            {type = item, name = active_acidic_zeolite, amount = 4}
        },
        results = {{type = item, name = catalyst_Zn_zeolite, amount = 4}},
        main_product = catalyst_Zn_zeolite
    },
    {
        name = catalyst_K_Al,
        categories = {crafting},
        subgroup = is_buildings_chemical_plant,
        icons = THREE_D_I(catalyst_carrier, potassium_iodide, aluminium_sulfate, catalyst_K_Al),
        order = o,
        -- catalyst_carrier + potassium_iodide + aluminium_sulfate --> catalyst_K_Al
        ingredients =
        {
            {type = item, name = catalyst_carrier, amount = 4},
            {type = item, name = potassium_iodide, amount = 4},
            {type = item, name = aluminium_sulfate, amount = 2}
        },
        results = {{type = item, name = catalyst_K_Al, amount = 4}},
        main_product = catalyst_K_Al
    }
})

-- TITANIUM
TIMSABA.functions.create_recipes
({
    {
        name = titanium_catalyst_carrier,
        categories = {crafting},
        subgroup = is_buildings_advanced_chemical_plant,
        icons = TWO_I(titanium_plate_bob, titanium_catalyst_carrier),
        order = e,
        energy_required = 1, -- titanium_plate --> titanium_catalyst_carrier
        ingredients = {{type = item, name = titanium_plate_bob, amount = 1}},
        results = {{type = item, name = titanium_catalyst_carrier, amount = 1}},
        main_product = titanium_catalyst_carrier
    },
    {
        name = titanium_catalyst_cobalt,
        categories = {crafting},
        subgroup = is_buildings_advanced_chemical_plant,
        icons = TWO_D_I(titanium_catalyst_carrier, cobalt_plate, titanium_catalyst_cobalt),
        order = f,
        -- titanium_catalyst_carrier + cobalt_plate --> titanium_catalyst_cobalt
        ingredients =
        {
            {type = item, name = titanium_catalyst_carrier, amount = 4},
            {type = item, name = cobalt_plate, amount = 4}
        },
        results = {{type = item, name = titanium_catalyst_cobalt, amount = 4}},
        main_product = titanium_catalyst_cobalt
    }
})

-- STAINLESS STEEL
-- PART 1
TIMSABA.functions.create_recipes
({
    {
        name = s_steel_catalyst_carrier,
        categories = {crafting},
        subgroup = is_buildings_gas_refinery,
        icons = TWO_I(stainless_steel_plate, s_steel_catalyst_carrier),
        order = e,
        energy_required = 1, -- stainless_steel_plate --> s_steel_catalyst_carrier
        ingredients = {{type = item, name = stainless_steel_plate, amount = 1}},
        results = {{type = item, name = s_steel_catalyst_carrier, amount = 1}},
        main_product = s_steel_catalyst_carrier
    },
    {
        name = s_steel_catalyst_iron,
        categories = {crafting},
        subgroup = is_buildings_gas_refinery,
        icons = TWO_D_I(s_steel_catalyst_carrier, iron_plate, s_steel_catalyst_iron),
        order = f,
        -- s_steel_catalyst_carrier + iron_plate --> s_steel_catalyst_iron
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = iron_plate, amount = 4}
        },
        results = {{type = item, name = s_steel_catalyst_iron, amount = 4}},
        main_product = s_steel_catalyst_iron
    },
    {
        name = s_steel_catalyst_nickel,
        categories = {crafting},
        subgroup = is_buildings_gas_refinery,
        icons = TWO_D_I(s_steel_catalyst_carrier, nickel_plate_bob, s_steel_catalyst_nickel),
        order = g,
        -- s_steel_catalyst_carrier + nickel_plate --> s_steel_catalyst_nickel
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = nickel_plate_bob, amount = 4}
        },
        results = {{type = item, name = s_steel_catalyst_nickel, amount = 4}},
        main_product = s_steel_catalyst_nickel
    },
    {
        name = s_steel_catalyst_silver,
        categories = {crafting},
        subgroup = is_buildings_gas_refinery,
        icons = TWO_D_I(s_steel_catalyst_carrier, silver_plate_bob, s_steel_catalyst_silver),
        order = h,
        -- s_steel_catalyst_carrier + silver_plate --> s_steel_catalyst_silver
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = silver_plate_bob, amount = 4}
        },
        results = {{type = item, name = s_steel_catalyst_silver, amount = 4}},
        main_product = s_steel_catalyst_silver
    },
    {
        name = s_steel_catalyst_zeolite,
        categories = {crafting},
        subgroup = is_buildings_gas_refinery,
        icons = TWO_D_I(s_steel_catalyst_carrier, active_acidic_zeolite, s_steel_catalyst_zeolite),
        order = i,
        -- s_steel_catalyst_carrier + active_acidic_zeolite --> s_steel_catalyst_zeolite
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = active_acidic_zeolite, amount = 4}
        },
        results = {{type = item, name = s_steel_catalyst_zeolite, amount = 4}},
        main_product = s_steel_catalyst_zeolite
    },
    {
        name = s_steel_catalyst_Fe_K_Cu,
        categories = {crafting},
        subgroup = is_buildings_gas_refinery,
        icons = FOUR_THREE_I(s_steel_catalyst_carrier, iron_plate, potassium_oxide, copper_plate, s_steel_catalyst_Fe_K_Cu),
        order = j,
        -- s_steel_catalyst_carrier + iron_plate + potassium_oxide + copper_plate --> s_steel_catalyst_Fe_K_Cu
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = iron_plate, amount = 4},
            {type = item, name = potassium_oxide, amount = 2},
            {type = item, name = copper_plate, amount = 4}
        },
        results = {{type = item, name = s_steel_catalyst_Fe_K_Cu, amount = 4}},
        main_product = s_steel_catalyst_Fe_K_Cu
    },
    {
        name = s_steel_catalyst_Cu_Zn_Al,
        categories = {crafting},
        subgroup = is_buildings_gas_refinery,
        icons = FOUR_THREE_I(s_steel_catalyst_carrier, copper_plate, zinc_oxide, aluminium_oxide, s_steel_catalyst_Cu_Zn_Al),
        order = k,
        -- s_steel_catalyst_carrier + copper_plate + zinc_oxide + aluminium_oxide --> s_steel_catalyst_Cu_Zn_Al
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = copper_plate, amount = 4},
            {type = item, name = zinc_oxide, amount = 4},
            {type = item, name = aluminium_oxide, amount = 2}
        },
        results = {{type = item, name = s_steel_catalyst_Cu_Zn_Al, amount = 4}},
        main_product = s_steel_catalyst_Cu_Zn_Al
    },
    {
        name = s_steel_catalyst_Sn_zeolite,
        categories = {crafting},
        subgroup = is_buildings_gas_refinery,
        icons = THREE_D_I(s_steel_catalyst_carrier, tin_plate_bob, active_acidic_zeolite, s_steel_catalyst_Sn_zeolite),
        order = l,
        -- s_steel_catalyst_carrier + tin_plate + active_acidic_zeolite --> s_steel_catalyst_Sn_zeolite
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = tin_plate_bob, amount = 4},
            {type = item, name = active_acidic_zeolite, amount = 4}
        },
        results = {{type = item, name = s_steel_catalyst_Sn_zeolite, amount = 4}},
        main_product = s_steel_catalyst_Sn_zeolite
    },
    {
        name = s_steel_catalyst_Ni_zeolite,
        categories = {crafting},
        subgroup = is_buildings_gas_refinery,
        icons = THREE_D_I(s_steel_catalyst_carrier, nickel_oxide_II, active_acidic_zeolite, s_steel_catalyst_Ni_zeolite),
        order = m,
        -- s_steel_catalyst_carrier + nickel_oxide_II + active_acidic_zeolite --> s_steel_catalyst_Ni_zeolite
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = nickel_oxide_II, amount = 4},
            {type = item, name = active_acidic_zeolite, amount = 4}
        },
        results = {{type = item, name = s_steel_catalyst_Ni_zeolite, amount = 4}},
        main_product = s_steel_catalyst_Ni_zeolite
    },
    {
        name = s_steel_catalyst_Zn_zeolite,
        categories = {crafting},
        subgroup = is_buildings_gas_refinery,
        icons = THREE_D_I(s_steel_catalyst_carrier, zinc_oxide, active_acidic_zeolite, s_steel_catalyst_Zn_zeolite),
        order = n,
        -- s_steel_catalyst_carrier + zinc_oxide + active_acidic_zeolite --> s_steel_catalyst_Zn_zeolite
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = zinc_oxide, amount = 4},
            {type = item, name = active_acidic_zeolite, amount = 4}
        },
        results = {{type = item, name = s_steel_catalyst_Zn_zeolite, amount = 4}},
        main_product = s_steel_catalyst_Zn_zeolite
    },
    {
        name = s_steel_catalyst_K_Al,
        categories = {crafting},
        subgroup = is_buildings_gas_refinery,
        icons = THREE_D_I(s_steel_catalyst_carrier, potassium_iodide, aluminium_sulfate, s_steel_catalyst_K_Al),
        order = o,
        -- s_steel_catalyst_carrier + potassium_iodide + aluminium_sulfate --> s_steel_catalyst_K_Al
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = potassium_iodide, amount = 4},
            {type = item, name = aluminium_sulfate, amount = 2}
        },
        results = {{type = item, name = s_steel_catalyst_K_Al, amount = 4}},
        main_product = s_steel_catalyst_K_Al
    }
})

-- PART 2
TIMSABA.functions.create_recipes
({
    {
        name = s_steel_catalyst_Fe_zeolite,
        categories = {crafting},
        subgroup = is_buildings_advanced_gas_refinery,
        icons = THREE_D_I(s_steel_catalyst_carrier, iron_plate, active_acidic_zeolite, s_steel_catalyst_Fe_zeolite),
        order = e,
        -- s_steel_catalyst_carrier + iron_plate + active_acidic_zeolite --> s_steel_catalyst_Fe_zeolite
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = iron_plate, amount = 4},
            {type = item, name = active_acidic_zeolite, amount = 4}
        },
        results = {{type = item, name = s_steel_catalyst_Fe_zeolite, amount = 4}},
        main_product = s_steel_catalyst_Fe_zeolite
    },
    {
        name = s_steel_catalyst_Cu_Al,
        categories = {crafting},
        subgroup = is_buildings_advanced_gas_refinery,
        icons = THREE_D_I(s_steel_catalyst_carrier, copper_plate, aluminium_oxide, s_steel_catalyst_Cu_Al),
        order = f,
        -- s_steel_catalyst_carrier + copper_plate + aluminium_oxide --> s_steel_catalyst_Cu_Al
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = copper_plate, amount = 4},
            {type = item, name = aluminium_oxide, amount = 4}
        },
        results = {{type = item, name = s_steel_catalyst_Cu_Al, amount = 4}},
        main_product = s_steel_catalyst_Cu_Al
    },
    {
        name = s_steel_catalyst_Au_C,
        categories = {crafting},
        subgroup = is_buildings_advanced_gas_refinery,
        icons = THREE_D_I(s_steel_catalyst_carrier, gold_chloride_dimer_III, activated_carbon, s_steel_catalyst_Au_C),
        order = g,
        -- s_steel_catalyst_carrier + gold_chloride_dimer_III + activated_carbon --> s_steel_catalyst_Au_C
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = gold_chloride_dimer_III, amount = 2},
            {type = item, name = activated_carbon, amount = 4}
        },
        results = {{type = item, name = s_steel_catalyst_Au_C, amount = 4}},
        main_product = s_steel_catalyst_Au_C
    },
    {
        name = s_steel_catalyst_Co_Ni,
        categories = {crafting},
        subgroup = is_buildings_advanced_gas_refinery,
        icons = THREE_D_I(s_steel_catalyst_carrier, cobalt_plate, nickel_plate_bob, s_steel_catalyst_Co_Ni),
        order = h,
        -- s_steel_catalyst_carrier + cobalt_plate + nickel_plate --> s_steel_catalyst_Co_Ni
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = cobalt_plate, amount = 4},
            {type = item, name = nickel_plate_bob, amount = 4}
        },
        results = {{type = item, name = s_steel_catalyst_Co_Ni, amount = 4}},
        main_product = s_steel_catalyst_Co_Ni
    },
    {
        name = s_steel_catalyst_platinum,
        categories = {crafting},
        subgroup = is_buildings_advanced_gas_refinery,
        icons = TWO_D_I(s_steel_catalyst_carrier, platinum_plate, s_steel_catalyst_platinum),
        order = i,
        -- s_steel_catalyst_carrier + platinum_plate --> s_steel_catalyst_platinum
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = platinum_plate, amount = 4}
        },
        results = {{type = item, name = s_steel_catalyst_platinum, amount = 4}},
        main_product = s_steel_catalyst_platinum
    },
    {
        name = s_steel_catalyst_Mo_Re_zeolite,
        categories = {crafting},
        subgroup = is_buildings_advanced_gas_refinery,
        icons = FOUR_THREE_I(s_steel_catalyst_carrier, molybdenum_plate, rhenium_plate, active_acidic_zeolite, s_steel_catalyst_Mo_Re_zeolite),
        order = j,
        -- s_steel_catalyst_carrier + molybdenum_plate + rhenium_plate + active_acidic_zeolite --> s_steel_catalyst_Mo_Re_zeolite
        ingredients =
        {
            {type = item, name = s_steel_catalyst_carrier, amount = 4},
            {type = item, name = molybdenum_plate, amount = 4},
            {type = item, name = rhenium_plate, amount = 4},
            {type = item, name = active_acidic_zeolite, amount = 4}
        },
        results = {{type = item, name = s_steel_catalyst_Mo_Re_zeolite, amount = 4}},
        main_product = s_steel_catalyst_Mo_Re_zeolite
    }
})

if mods[vesta_mods] then
    TIMSABA.functions.create_recipes
    ({
        {
            name = s_steel_catalyst_iridium,
            categories = {crafting},
            subgroup = is_buildings_advanced_gas_refinery,
            icons = TWO_D_I(s_steel_catalyst_carrier, iridium_plate_mods, s_steel_catalyst_iridium),
            order = z,
            -- s_steel_catalyst_carrier + iridium_plate --> s_steel_catalyst_iridium
            ingredients =
            {
                {type = item, name = s_steel_catalyst_carrier, amount = 4},
                {type = item, name = iridium_plate_mods, amount = 4}
            },
            results = {{type = item, name = s_steel_catalyst_iridium, amount = 4}},
            main_product = s_steel_catalyst_iridium
        }
    })
end