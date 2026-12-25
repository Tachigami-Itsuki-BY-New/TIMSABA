if mods[moshine_mods] then
    -- MOSHINE AIR
    moshine_air_separation = "moshine-air-separation"
    moshine_air_separation_2 = "moshine-air-separation-2"
    TIMSABA.functions.create_recipes
    ({
        {
            name = moshine_air,
            categories = {angels_air_filtering},
            subgroup = is_moshine_air,
            order = a,
            energy_required = 8,
            ingredients = {},
            results = {{type = fluid, name = moshine_air, amount = 240}},
            main_product = moshine_air,
            surface_conditions = {{property = pressure, min = 701, max = 701}}
        },
        {
            name = moshine_air_separation,
            categories = {angels_gas_refining},
            subgroup = is_moshine_air,
            icons = FOUR_R_I(moshine_air, nitrogen_angels, carbon_dioxide_angels, steam),
            order = a_a,
            energy_required = 2,
            ingredients = {{type = fluid, name = moshine_air, amount = 120}},
            results =
            {
                {type = fluid, name = nitrogen_angels, amount = 60},
                {type = fluid, name = carbon_dioxide_angels, amount = 30},
                {type = fluid, name = steam, amount = 30}
            },
            main_product = nitrogen_angels
        },
        {
            name = moshine_air_separation_2,
            categories = {angels_gas_refining},
            subgroup = is_moshine_air,
            icons = FOUR_R_I(moshine_air, hydrogen_sulfide_angels, hydrogen_fluoride_angels, sulfur_dioxide_angels),
            order = a_a,
            energy_required = 2,
            ingredients = {{type = fluid, name = moshine_air, amount = 120}},
            results =
            {
                {type = fluid, name = hydrogen_sulfide_angels, amount = 60},
                {type = fluid, name = hydrogen_fluoride_angels, amount = 30},
                {type = fluid, name = sulfur_dioxide_angels, amount = 30}
            },
            main_product = hydrogen_sulfide_angels
        }
    })

    -- RECIPE
    saphirite_from_lava_moshine = "saphirite-from-lava-moshine"
    jivolite_from_lava_moshine = "jivolite-from-lava-moshine"
    stiratite_from_lava_moshine = "stiratite-from-lava-moshine"
    crotinnium_from_lava_moshine = "crotinnium-from-lava-moshine"
    rubyte_from_lava_moshine = "rubyte-from-lava-moshine"
    bobmonium_from_lava_moshine = "bobmonium-from-lava-moshine"
    senaite_from_lava_moshine = "senaite-from-lava-moshine"
    franckeite_from_lava_moshine = "franckeite-from-lava-moshine"
    local function resource_from_lava_moshine(name, order, result)
        TIMSABA.functions.create_recipes
        ({
            {
                localised_name = {"recipe-name.ore-from-lava", {"item-name." .. result}},
                name = name,
                categories = {metallurgy},
                subgroup = is_moshine_recipe,
                icons = TWO_I(lava, result),
                order = order,
                allow_productivity = true,
                energy_required = 16,
                ingredients = {{type = fluid, name = lava, amount = 480}},
                results = {{type = item, name = result, amount = 16}},
                main_product = result,
                surface_conditions = {{property = pressure, min = 701, max = 701}}
            }
        })
    end
    resource_from_lava_moshine(saphirite_from_lava_moshine,  a_a, ore_saphirite)
    resource_from_lava_moshine(jivolite_from_lava_moshine,   a_b, ore_jivolite)
    resource_from_lava_moshine(stiratite_from_lava_moshine,  a_c, ore_stiratite)
    resource_from_lava_moshine(crotinnium_from_lava_moshine, a_d, ore_crotinnium)
    resource_from_lava_moshine(rubyte_from_lava_moshine,     a_e, ore_rubyte)
    resource_from_lava_moshine(bobmonium_from_lava_moshine,  a_f, ore_bobmonium)
    resource_from_lava_moshine(senaite_from_lava_moshine,    a_g, ore_senaite)
    resource_from_lava_moshine(franckeite_from_lava_moshine, a_h, ore_franckeite)

    -- NEODYMIUM
    neodymium_ingot_2 = "neodymium-ingot-2"
    neodymium_oxide_III_2 = "neodymium-oxide-III-2"
    TIMSABA.functions.create_recipes
    ({
        {
            name = neodymium_processed,
            categories = {angels_processed_pressing_4},
            subgroup = is_neodymium,
            icons = TWO_I(neodymium_ore, neodymium_processed),
            order = b,
            ingredients = {{type = item, name = neodymium_ore, amount = 4}},
            results = {{type = item, name = neodymium_processed, amount = 4}},
            main_product = neodymium_processed
        },
        {
            name = neodymium_pellet,
            categories = {angels_pellet_pressing_4},
            subgroup = is_neodymium,
            icons = TWO_I(neodymium_processed, neodymium_pellet),
            order = c,
            ingredients = {{type = item, name = neodymium_processed, amount = 4}},
            results = {{type = item, name = neodymium_pellet, amount = 4}},
            main_product = neodymium_pellet
        },
        {
            name = neodymium_ingot,
            categories = {angels_blast_smelting_4},
            subgroup = is_neodymium,
            icons = TWO_D_I(neodymium_chloride_III, calcium, neodymium_ingot, calcium_chloride_angels),
            order = d,
            energy_required = 8, -- 2NdCl₃(s) + 3Ca(s) --> 2Nd(s) + 3CaCl₂(s)
            ingredients =
            {
                {type = item, name = neodymium_chloride_III, amount = 16},
                {type = item, name = calcium, amount = 24}
            },
            results =
            {
                {type = item, name = neodymium_ingot, amount = 16},
                {type = item, name = calcium_chloride_angels, amount = 16} -- 24
            },
            main_product = neodymium_ingot
        },
        {
            name = neodymium_ingot_2,
            categories = {angels_blast_smelting_4},
            subgroup = is_neodymium,
            icons = THREE_D_I(neodymium_oxide_III, calcium_chloride_angels, sodium_angels, neodymium_ingot, calcium_oxide, salt_angels),
            order = d_a,
            energy_required = 8, -- Nd₂O₃(s) + 3CaCl₂(s) + 6Na(s) --> 2Nd(s) + 3CaO(s) + 6NaCl(s)
            ingredients =
            {
                {type = item, name = neodymium_oxide_III, amount = 8},
                {type = item, name = calcium_chloride_angels, amount = 24},
                {type = item, name = sodium_angels, amount = 48}
            },
            results =
            {
                {type = item, name = neodymium_ingot, amount = 16},
                {type = item, name = calcium_oxide, amount = 16}, -- 24
                {type = item, name = salt_angels, amount = 32} -- 48
            },
            main_product = neodymium_ingot
        },
        -- CHEMISTRY
        {
            name = neodymium_chloride_III,
            categories = {angels_chemical_smelting_4},
            subgroup = is_neodymium_chemistry,
            icons = THREE_I(neodymium_ore, chlorine_angels, neodymium_chloride_III),
            order = a,
            energy_required = 8, -- 2Nd(s) + 3Cl₂(g) --> 2NdCl₃(s)
            ingredients =
            {
                {type = item, name = neodymium_ore, amount = 32},
                {type = fluid, name = chlorine_angels, amount = 360}
            },
            results = {{type = item, name = neodymium_chloride_III, amount = 16}},
            main_product = neodymium_chloride_III
        },
        {
            name = neodymium_hydroxide_III,
            categories = {angels_chemical_smelting_4},
            subgroup = is_neodymium_chemistry,
            icons = TWO_D_I(neodymium_processed, water_purified_angels, neodymium_hydroxide_III, hydrogen_angels),
            order = b,
            energy_required = 8, -- 2Nd(s) + 6H₂O(l) --> 2Nd(OH)₃(s) + 3H₂(g)
            ingredients =
            {
                {type = item, name = neodymium_processed, amount = 16},
                {type = fluid, name = water_purified_angels, amount = 720}
            },
            results =
            {
                {type = item, name = neodymium_hydroxide_III, amount = 16},
                {type = fluid, name = hydrogen_angels, amount = 240} -- 360
            },
            main_product = neodymium_hydroxide_III
        },
        {
            name = neodymium_oxide_III,
            categories = {angels_blast_smelting_4},
            subgroup = is_neodymium_chemistry,
            icons = THREE_R_I(neodymium_hydroxide_III, neodymium_oxide_III, steam),
            order = c,
            energy_required = 8, -- 2Nd(OH)₃(s) --> Nd₂O₃(s) + 3H₂O(g)
            ingredients = {{type = item, name = neodymium_hydroxide_III, amount = 16}},
            results =
            {
                {type = item, name = neodymium_oxide_III, amount = 8},
                {type = fluid, name = steam, amount = 240} -- 360
            },
            main_product = neodymium_oxide_III
        },
        {
            name = neodymium_oxide_III_2,
            categories = {angels_blast_smelting_4},
            subgroup = is_neodymium_chemistry,
            icons = THREE_I(neodymium_pellet, oxygen_angels, neodymium_oxide_III),
            order = c_a,
            energy_required = 8, -- 4Nd(s) + 3O₂(g) --> 2Nd₂O₃(s)
            ingredients =
            {
                {type = item, name = neodymium_pellet, amount = 8},
                {type = fluid, name = oxygen_angels, amount = 180}
            },
            results = {{type = item, name = neodymium_oxide_III, amount = 8}},
            main_product = neodymium_oxide_III
        },
        -- CASTING
        {
            name = neodymium_iron_boron_molten,
            categories = {metallurgy},
            subgroup = is_neodymium_casting,
            icons = THREE_D_I(neodymium_ingot, iron_ingot, boron, neodymium_iron_boron_molten),
            order = a,
            energy_required = 8, -- Nd(s) + Fe(s) + B(s) -Ar-> NdFeB(molten)
            ingredients =
            {
                {type = item, name = neodymium_ingot, amount = 16},
                {type = item, name = iron_ingot, amount = 16},
                {type = item, name = boron, amount = 16}
            },
            results = {{type = fluid, name = neodymium_iron_boron_molten, amount = 240}},
            main_product = neodymium_iron_boron_molten
        }
    })

    -- LEAD
    lead_ingot_4 = "lead-ingot-4"
    TIMSABA.functions.create_recipes
    ({
        {
            name = lead_ingot_4,
            categories = {angels_blast_smelting_4},
            subgroup = is_lead,
            icons = THREE_D_I(lead_sulfate_II, nil, coal, lead_ingot, sulfur_dioxide_angels, carbon_dioxide_angels),
            order = d_e,
            energy_required = 8, -- PbSO₄(s) + C(s) --> Pb(s) + SO₂(g) + CO₂(g)
            ingredients =
            {
                {type = item, name = lead_sulfate_II, amount = 16},
                {type = item, name = coal, amount = 16}
            },
            results =
            {
                {type = item, name = lead_ingot, amount = 16},
                {type = fluid, name = sulfur_dioxide_angels, amount = 120}, -- 240
                {type = fluid, name = carbon_dioxide_angels, amount = 120} -- 240
            },
            main_product = lead_ingot
        }
    })

    -- WATER TREATMENT
    water_orange_waste_purification = "water-orange-waste-purification"
    TIMSABA.functions.create_recipes
    ({
        {
            name = water_orange_waste_purification,
            categories = {angels_water_treatment},
            subgroup = is_water_cleaning,
            icons = FOUR_R_I(water_orange_waste, water_purified_angels, calcium_phosphate, water_mineralized_angels),
            order = e,
            energy_required = 8,
            ingredients = {{type = fluid, name = water_orange_waste, amount = 480}},
            results =
            {
                {type = fluid, name = water_purified_angels, amount = 240},
                {type = fluid, name = water_mineralized_angels, amount = 120},
                {type = item, name = calcium_phosphate, amount = 8}
            }
        }
    })

    -- CHEMISTRY
    orthophosphoric_acid_2 = orthophosphoric_acid .. "-2"
    orthophosphoric_acid_3 = orthophosphoric_acid .. "-3"
    TIMSABA.functions.create_recipes
    ({
        -- BORON
        {
            name = boron_oxide_III,
            categories = {chemistry},
            subgroup = is_boron,
            icons = THREE_R_I(boric_acid_solution, boron_oxide_III, steam),
            order = b,
            -- 2H₃BO₃(aq) --> B₂O₃(s) + 5H₂O(g)
            ingredients = {{type = fluid, name = boric_acid_solution, amount = 60}},
            results =
            {
                {type = item, name = boron_oxide_III, amount = 2},
                {type = fluid, name = steam, amount = 180} -- 300
            },
            main_product = boron_oxide_III
        },
        {
            name = boron,
            categories = {smelting_filtering},
            subgroup = is_boron,
            icons = TWO_D_I(boron_oxide_III, magnesium_powder, boron, magnesium_oxide),
            order = c,
            -- B₂O₃(s) + 3Mg(s) --> 2B(s) + 3MgO(s)
            ingredients =
            {
                {type = item, name = boron_oxide_III, amount = 2},
                {type = item, name = magnesium_powder, amount = 6}
            },
            results =
            {
                {type = item, name = boron, amount = 4},
                {type = item, name = magnesium_oxide, amount = 4} -- 6
            },
            main_product = boron
        },
        -- PHOSPHORUS
        {
            name = red_phosphorus,
            categories = {angels_cooling},
            subgroup = is_phosphorus,
            icons = TWO_I(red_phosphorus_gas, red_phosphorus),
            order = c,
            -- P(g) -H₂O-> P(s)
            ingredients =
            {
                {type = fluid, name = red_phosphorus_gas, amount = 60},
                {type = fluid, name = water_purified_angels, amount = 60}
            },
            results =
            {
                {type = item, name = red_phosphorus, amount = 4},
                {type = fluid, name = steam, amount = 30} -- 60
            },
            main_product = red_phosphorus
        },
        {
            name = phosphorus_oxide_V,
            categories = {chemistry},
            subgroup = is_phosphorus,
            icons = THREE_I(red_phosphorus, oxygen_angels, phosphorus_oxide_V),
            order = e,
            -- 4P(s) + 5O₂(g) --> P₄O₁₀(s)
            ingredients =
            {
                {type = item, name = red_phosphorus, amount = 4},
                {type = fluid, name = oxygen_angels, amount = 75}
            },
            results = {{type = item, name = phosphorus_oxide_V, amount = 1}},
            main_product = phosphorus_oxide_V
        },
        -- FLUID
        {
            name = red_phosphorus_gas,
            categories = {chemistry},
            subgroup = is_phosphorus,
            icons = THREE_D_I(calcium_phosphate, sand_angels, coke_angels, red_phosphorus_gas, calcium_silicate, carbon_monoxide_angels),
            order = b,
            -- Ca₃(PO₄)₂(s) + 3SiO₂(s) + 5C(s) --> 2P(g) + 3CaSiO₃(s) + 5CO(g)
            ingredients =
            {
                {type = item, name = calcium_phosphate, amount = 2},
                {type = item, name = sand_angels, amount = 6},
                {type = item, name = coke_angels, amount = 10}
            },
            results =
            {
                {type = fluid, name = red_phosphorus_gas, amount = 60},
                {type = item, name = calcium_silicate, amount = 6},
                {type = fluid, name = carbon_monoxide_angels, amount = 150}
            },
            main_product = red_phosphorus_gas
        },
        {
            localised_name = {"fluid-name." .. orthophosphoric_acid},
            name = orthophosphoric_acid_2,
            categories = {chemistry},
            subgroup = is_phosphorus_fluid,
            icons = THREE_D_I(calcium_phosphate, sulfuric_acid_angels, water_purified_angels, orthophosphoric_acid, nil, calcium_sulfate_angels),
            order = f_a,
            -- Ca₃(PO₄)₂(s) + 3H₂SO₄(l) + 2H₂O(l) --> 2H₃PO₄(aq) + 3CaSO₄(s)
            ingredients =
            {
                {type = item, name = calcium_phosphate, amount = 2},
                {type = fluid, name = sulfuric_acid_angels, amount = 90},
                {type = fluid, name = water_purified_angels, amount = 60}
            },
            results =
            {
                {type = fluid, name = orthophosphoric_acid, amount = 60},
                {type = item, name = calcium_sulfate_angels, amount = 4} -- 6
            },
            main_product = orthophosphoric_acid
        },
        {
            localised_name = {"fluid-name." .. orthophosphoric_acid},
            name = orthophosphoric_acid_3,
            categories = {chemistry},
            subgroup = is_phosphorus_fluid,
            icons = THREE_I(phosphorus_oxide_V, water_purified_angels, orthophosphoric_acid),
            order = f_b,
            -- P₄O₁₀(s) + 10H₂O(g) --> 4H₃PO₄(aq)
            ingredients =
            {
                {type = item, name = phosphorus_oxide_V, amount = 1},
                {type = fluid, name = water_purified_angels, amount = 150}
            },
            results = {{type = fluid, name = orthophosphoric_acid, amount = 60}},
            main_product = orthophosphoric_acid
        }
    })

    -- BARITE
    barite_sorting = "barite-sorting"
    TIMSABA.functions.create_recipes
    ({
        {
            name = barite_sorting,
            categories = {ore_sorting_6},
            subgroup = is_barium,
            icons = RECYCLING_I(recycling_png, barite),
            order = a_a,
            energy_required = 8, -- (Ba,Ca,Pb)SO₄(s) --> BaSO₄(s) + CaSO₄(s) + PbSO₄(s)
            ingredients = {{type = item, name = barite, amount = 32}},
            results =
            {
                {type = item, name = barium_sulfate, amount = 32, independent_probability = 0.33},
                {type = item, name = lead_sulfate_II, amount = 32, independent_probability = 0.33},
                {type = item, name = calcium_sulfate_angels, amount = 32, independent_probability = 0.33}
            },
            main_product = barium_sulfate
        }
    })

    -- BIOTITE MICA
    biotite_mica_sorting = "biotite-mica-sorting"
    TIMSABA.functions.create_recipes
    ({
        {
            name = biotite_mica_sorting,
            categories = {ore_sorting_6},
            subgroup = is_biotite_mica,
            icons = RECYCLING_I(recycling_png, biotite_mica),
            order = a_a,
            energy_required = 8, -- 2K(Mg,Fe)₃(AlSi₃O₁₀)(OH,F)₂(s) --> K₂O(s) + 3MgO(s) + 3FeO(s) + Al₂O₃(s) + 6SiO₂(s) + H₂O(g) + HF(g)
            ingredients = {{type = item, name = biotite_mica, amount = 32}},
            results =
            {
                {type = item, name = potassium_oxide, amount = 16},
                {type = item, name = magnesium_oxide, amount = 48},
                {type = item, name = iron_oxide_II, amount = 48},
                {type = item, name = aluminium_oxide, amount = 16},
                {type = item, name = silicon_oxide_IV, amount = 96},
                {type = fluid, name = steam, amount = 240},
                {type = fluid, name = hydrogen_fluoride_angels, amount = 240}
            }
        }
    })

    -- POTASSIUM
    potassium_hydroxide_2 = potassium_hydroxide .. "-2"
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"item-name." .. potassium_hydroxide},
            name = potassium_hydroxide_2,
            categories = {chemistry},
            subgroup = is_potassium,
            icons = THREE_I(potassium_oxide, water_purified_angels, potassium_hydroxide),
            order = c_a,
            energy_required = 4, -- K₂O(s) + H₂O(l) --> 2KOH(s)
            ingredients =
            {
                {type = item, name = potassium_oxide, amount = 4},
                {type = fluid, name = water_purified_angels, amount = 60}
            },
            results = {{type = item, name = potassium_hydroxide, amount = 8}},
            main_product = potassium_hydroxide
        }
    })

    -- IRON
    iron_ingot_4 = "iron-ingot-4"
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"item-name." .. iron_ingot},
            name = iron_ingot_4,
            categories = {angels_blast_smelting_4},
            subgroup = is_iron,
            icons = TWO_D_I(iron_oxide_II, carbon_angels, iron_ingot, carbon_monoxide_angels),
            order = d_c,
            energy_required = 8, -- FeO(s) + C(s) --> Fe(s) + CO(g)
            ingredients =
            {
                {type = item, name = iron_oxide_II, amount = 16},
                {type = item, name = carbon_angels, amount = 16}
            },
            results =
            {
                {type = item, name = iron_ingot, amount = 16},
                {type = fluid, name = carbon_monoxide_angels, amount = 120} -- 240
            },
            main_product = iron_ingot
        }
    })

    -- SPACE
    advanced_full_metallic_asteroid_crushing_10 = "advanced-full-metallic-asteroid-crushing-10" -- Neodymium ore
    advanced_full_metallic_asteroid_crushing_11 = "advanced-full-metallic-asteroid-crushing-11" -- Cerium ore
    promethium_asteroid_crushing_1 = "promethium-asteroid-crushing"
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"recipe-name.metallic-asteroid-crushing", {"item-name." .. neodymium_ore}},
            name = advanced_full_metallic_asteroid_crushing_10,
            categories = {crushing},
            subgroup = is_space_environment_1,
            icons = TWO_I(metallic_asteroid_chunk, neodymium_ore),
            order = h_j,
            allow_productivity = true,
            ingredients = {{type = item, name = metallic_asteroid_chunk, amount = 1}},
            results = {{type = item, name = neodymium_ore, amount = 8}},
            main_product = neodymium_ore
        },
        {
            localised_name = {"recipe-name.metallic-asteroid-crushing", {"item-name." .. cerium_ore}},
            name = advanced_full_metallic_asteroid_crushing_11,
            categories = {crushing},
            subgroup = is_space_environment_1,
            icons = TWO_I(metallic_asteroid_chunk, cerium_ore),
            order = h_k,
            allow_productivity = true,
            ingredients = {{type = item, name = metallic_asteroid_chunk, amount = 1}},
            results = {{type = item, name = cerium_ore, amount = 8}},
            main_product = cerium_ore
        },
        {
            name = promethium_asteroid_crushing_1,
            categories = {crushing},
            subgroup = is_space_environment_6,
            icons = TWO_I(promethium_asteroid_chunk, promethium_ore),
            order = e_a,
            allow_productivity = true,
            allow_quality = true,
            energy_required = 16,
            ingredients = {{type = item, name = promethium_asteroid_chunk, amount = 1}},
            results = {{type = item, name = promethium_ore, amount = 4}},
            main_product = promethium_ore
        }
    })

    -- DATA
    cosmic_data_outsignal_creation = cosmic_data_outsignal .. "-creation"
    local cosmic_data_outsignal_recipe = util.table.deepcopy(data_recipe[cosmic_data_outsignal_creation])
    cosmic_data_outsignal_recipe.name = cosmic_data_outsignal
    cosmic_data_outsignal_recipe.subgroup = is_moshine_datacell
    cosmic_data_outsignal_recipe.order = h
    cosmic_data_outsignal_recipe.energy_required = 8
    cosmic_data_outsignal_recipe.ingredients =
    {
        {type = fluid, name = raw_data, amount = 1920},
        {type = fluid, name = solved_equation_data, amount = 120}
    }
    cosmic_data_outsignal_recipe.results[1].amount = 15

    cosmic_data_creation = cosmic_data .. "-creation"
    local cosmic_data_recipe = util.table.deepcopy(data_recipe[cosmic_data_creation])
    cosmic_data_recipe.name = cosmic_data
    cosmic_data_recipe.subgroup = is_moshine_datacell
    cosmic_data_recipe.order = j
    cosmic_data_recipe.energy_required = 128
    cosmic_data_recipe.ingredients[1].amount = 960
    cosmic_data_recipe.results = {{type = fluid, name = cosmic_data, amount_min = 960, amount_max = 15360, independent_probability = 0.5}}

    data:extend({cosmic_data_outsignal_recipe, cosmic_data_recipe})

    if mods[panglia_mods] then
        timewarp_data_making = "panglia_" .. timewarp_data .. "_making"
        local timewarp_data_recipe = util.table.deepcopy(data_recipe[timewarp_data_making])
        timewarp_data_recipe.name = timewarp_data
        timewarp_data_recipe.subgroup = is_moshine_datacell
        timewarp_data_recipe.order = l
        timewarp_data_recipe.energy_required = 128
        timewarp_data_recipe.ingredients[1].amount = 120
        timewarp_data_recipe.results = {{type = fluid, name = timewarp_data, amount_min = 0, amount_max = 120}}

        data:extend({timewarp_data_recipe})
    end

    -- SLAG PROCESSING
    moshine_slag_processing = "moshine-slag-processing"
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"recipe-name.angels-slag_processing_2", {"item-name." .. monazite_ore}, {"item-name." .. aeschynite_ore}},
            name = moshine_slag_processing,
            categories = {crystallizing_4},
            subgroup = is_slag_processing_2,
            icons = THREE_R_I(sludge_mineral, monazite_ore, aeschynite_ore),
            order = c .. "-" .. data_planet[planet_moshine].order,
            allow_productivity = true,
            energy_required = 8,
            ingredients = {{type = fluid, name = sludge_mineral, amount = 240}},
            results =
            {
                {type = item, name = monazite_ore, amount = 8, independent_probability = 0.5},
                {type = item, name = aeschynite_ore, amount = 8, independent_probability = 0.5}
            },
            surface_conditions = {{property = pressure, min = 701, max = 701}},
        hide_from_signal_gui = false
        }
    })
end