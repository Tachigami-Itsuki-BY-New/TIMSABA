-- ANGELS BIOPROCESSING NAUVIS
iodine_gas_2 = "iodine-gas-2"
sulfur_2 = sulfur .. "-2"
fertilizer_2 = "fertilizer-2"
TIMSABA.functions.create_recipes
({
    -- BROWN
    {
        name = iodine_gas,
        categories = {angels_liquifying},
        subgroup = is_bio_processing_brown,
        icons = TWO_I(algae_brown, iodine_gas),
        order = e,
        ingredients = {{type = item, name = algae_brown, amount = 16}},
        results = {{type = fluid, name = iodine_gas, amount = 60}},
        main_product = iodine_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"III", tint_brown})
    },
    {
        localised_name = {"fluid-name." .. iodine_gas},
        name = iodine_gas_2,
        categories = {chemistry},
        subgroup = is_bio_processing_brown,
        icons = THREE_D_I(sodium_iodide_solution, potassium_permanganate, potassium_hydroxide, iodine_gas, potassium_manganate, sodium_hydroxide_solution_angels),
        order = e_a,
        -- 2NaI(aq) + 2KMnO₄(s) + 2KOH(s) --> I₂(g) + 2K₂MnO₄(s) + 2NaOH(aq)
        ingredients =
        {
            {type = fluid, name = sodium_iodide_solution, amount = 60},
            {type = item, name = potassium_permanganate, amount = 4},
            {type = item, name = potassium_hydroxide, amount = 4}
        },
        results =
        {
            {type = fluid, name = iodine_gas, amount = 30},
            {type = item, name = potassium_manganate, amount = 2}, -- 4
            {type = fluid, name = sodium_hydroxide_solution_angels, amount = 30} -- 60
        },
        main_product = iodine_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"III", "NaIWp", "KMnO4KOH", "K2MnO4NaOHWp"})
    },
    {
        name = hydrogen_iodide_gas,
        categories = {chemistry},
        subgroup = is_bio_processing_brown,
        icons = THREE_I(iodine_gas, hydrogen_angels, hydrogen_iodide_gas),
        order = f,
        -- I₂(g) + H₂(g) --> 2HI(g)
        ingredients =
        {
            {type = fluid, name = iodine_gas, amount = 60},
            {type = fluid, name = hydrogen_angels, amount = 60}
        },
        results =
        {
            {type = fluid, name = hydrogen_iodide_gas, amount = 120}
        },
        main_product = hydrogen_iodide_gas,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"HI", "III", "HHH"})
    },
    -- RED
    {
        localised_name = {"item-name." .. sulfur},
        name = sulfur_2,
        categories = {smelting_filtering},
        subgroup = is_bio_processing_red,
        icons = TWO_I(cellulose_fiber_red, sulfur),
        order = d,
        ingredients = {{type = item, name = cellulose_fiber_red, amount = 16}},
        results = {{type = item, name = sulfur, amount = 4}},
        main_product = sulfur
    },
    -- WOOD
    {
        localised_name = {"item-name." .. fertilizer_angels},
        name = fertilizer_2,
        categories = {chemistry},
        subgroup = "angels-bio-wood",
        icons = THREE_I(compost_angels, potassium_sulfate_solution, fertilizer_angels),
        order = b_a,
        -- Compost + K₂SO₄(aq) --> Fertilizer
        ingredients =
        {
            {type = item, name = compost_angels, amount = 4},
            {type = fluid, name = potassium_sulfate_solution, amount = 60}
        },
        results = {{type = item, name = fertilizer_angels, amount = 2}},
        main_product = fertilizer_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({nil, tint_brown, "K2SO4Wp"})
    }
})

-- ANGELS BIOPROCESSING VEGETABLES
acetic_anhydride_2 = "acetic-anhydride-2"
acetic_anhydride_3 = "acetic-anhydride-3"
ethanol_liquid_2 = "ethanol-liquid-2"
ethanol_liquid_3 = "ethanol-liquid-3"
propionic_acid_2 = "propionic-acid-2"
TIMSABA.functions.create_recipes
({
    {
        localised_name = {"fluid-name." .. acetic_anhydride},
        type = recipe,
        name = acetic_anhydride_2,
        categories = {chemistry},
        subgroup = is_bio_processor_fermentation,
        icons = TWO_D_I(sodium_acetate, acetyl_chloride_liquid, acetic_anhydride, salt_angels),
        order = c_a,
        -- NaC₂H₃O₂(s) + C₂H₃ClO(l) --> C₄H₆O₃(l) + NaCl(s)
        ingredients =
        {
            {type = item, name = sodium_acetate, amount = 4},
            {type = fluid, name = acetyl_chloride_liquid, amount = 60}
        },
        results =
        {
            {type = fluid, name = acetic_anhydride, amount = 60},
            {type = item, name = salt_angels, amount = 2} -- 4
        },
        main_product = acetic_anhydride,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C4H6O3", "C2H3O2Na", "C2H3ClO", "NaCl"})
    },
    {
        localised_name = {"fluid-name." .. acetic_anhydride},
        type = recipe,
        name = acetic_anhydride_3,
        categories = {chemistry},
        subgroup = is_bio_processor_fermentation,
        icons = THREE_D_I(acetic_acid, nil, phosgene_gas, acetic_anhydride, hydrogen_chloride_angels, carbon_dioxide_angels),
        order = c_b,
        -- 2C₂H₄O₂(l) + COCl₂(g) -AlCl₃(s)-> C₄H₆O₃(l) + 2HCl(g) + CO₂(g)
        ingredients =
        {
            {type = fluid, name = acetic_acid, amount = 480},
            {type = fluid, name = phosgene_gas, amount = 240},
            {type = item, name = aluminium_chloride, amount = 16}
        },
        results =
        {
            {type = fluid, name = acetic_anhydride, amount = 240},
            {type = fluid, name = hydrogen_chloride_angels, amount = 240}, -- 480
            {type = fluid, name = carbon_dioxide_angels, amount = 120}, -- 240
            {type = item, name = aluminium_chloride, amount = 8} -- 16
        },
        main_product = acetic_anhydride
    },
    {
        localised_name = {"fluid-name." .. ethanol_angels},
        type = recipe,
        name = ethanol_liquid_2,
        categories = {chemistry},
        subgroup = is_bio_processor_fermentation,
        icons = FOUR_THREE_R_I(lithium_tetraethoxy_aluminate_solution_ether, nil, water_purified_angels, ethanol_angels, lithium_hydroxide, aluminium_hydroxide, diethyl_ether),
        order = d_a,
        -- LiAl(C₂H₅O)₄(ether) + 4H₂O(l) --> 4C₂H₆O(l) + LiOH(s) + Al(OH)₃(s) + (C₂H₅)₂O(l)
        ingredients =
        {
            {type = fluid, name = lithium_tetraethoxy_aluminate_solution_ether, amount = 60},
            {type = fluid, name = water_purified_angels, amount = 240}
        },
        results =
        {
            {type = fluid, name = ethanol_angels, amount = 240},
            {type = item, name = lithium_hydroxide, amount = 2}, -- 4
            {type = item, name = aluminium_hydroxide, amount = 2}, -- 4
            {type = fluid, name = diethyl_ether, amount = 30} -- 60
        },
        main_product = ethanol_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H6O", "LiAlC8H20O4De", "WpWpWp", "LiOHAlO3H3C4H10O"})
    },
    {
        localised_name = {"fluid-name." .. ethanol_angels},
        type = recipe,
        name = ethanol_liquid_3,
        categories = {chemistry},
        subgroup = is_bio_processor_fermentation,
        icons = TWO_D_I(chloroethane_gas, sodium_hydroxide_solution_angels, ethanol_angels, sodium_chloride_solution),
        order = d_b,
        -- C₂H₅Cl(g) + NaOH(aq) --> C₂H₆O(l) + NaCl(aq)
        ingredients =
        {
            {type = fluid, name = chloroethane_gas, amount = 60},
            {type = fluid, name = sodium_hydroxide_solution_angels, amount = 60}
        },
        results =
        {
            {type = fluid, name = ethanol_angels, amount = 60},
            {type = fluid, name = sodium_chloride_solution, amount = 30} -- 60
        },
        main_product = ethanol_angels,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H6O", "C2H5Cl", "NaOHWp", "NaClWp"})
    },
    {
        type = recipe,
        name = acetyl_chloride_liquid,
        categories = {chemistry},
        subgroup = is_bio_processor_fermentation,
        icons = THREE_D_I(sodium_acetate, nil, thionyl_chloride_liquid, acetyl_chloride_liquid, salt_angels, sulfur_dioxide_angels),
        order = f,
        -- NaC₂H₃O₂(s) + SOCl₂(l) --> C₂H₃ClO(l) + NaCl(s) + SO₂(g)
        ingredients =
        {
            {type = item, name = sodium_acetate, amount = 4},
            {type = fluid, name = thionyl_chloride_liquid, amount = 60}
        },
        results =
        {
            {type = fluid, name = acetyl_chloride_liquid, amount = 60},
            {type = item, name = salt_angels, amount = 2}, -- 4
            {type = fluid, name = sulfur_dioxide_angels, amount = 30} -- 60
        },
        main_product = acetyl_chloride_liquid,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C2H3ClO", "C2H3O2Na", "SOCl2", "NaClSO2"})
    },
    {
        name = cellulose_triacetate,
        categories = {angels_advanced_chemistry},
        subgroup = is_bio_plastic,
        icons = THREE_I(cellulose_fiber_angels, acetic_anhydride, cellulose_triacetate),
        order = a,
        energy_required = 8, -- (C₆H₁₀O₅)n(s) + C₄H₆O₃(l) -H₂SO₄(l)/C₂H₄O₂(l)-> (C₁₂H₁₆O₈)n(s)
        ingredients =
        {
            {type = item, name = cellulose_fiber_angels, amount = 16},
            {type = fluid, name = acetic_anhydride, amount = 240},
            {type = fluid, name = sulfuric_acid_angels, amount = 240},
            {type = fluid, name = acetic_acid, amount = 240}
        },
        results =
        {
            {type = item, name = cellulose_triacetate, amount = 16},
            {type = fluid, name = sulfuric_acid_angels, amount = 120}, -- 240
            {type = fluid, name = acetic_acid, amount = 120} -- 240
        },
        main_product = cellulose_triacetate,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C12H16O8", "C6H10O5C4H6O3"})
    },
    {
        name = cellulose_diacetate,
        categories = {chemistry},
        subgroup = is_bio_plastic,
        icons = TWO_D_I(cellulose_triacetate, water_purified_angels, cellulose_diacetate, acetic_acid),
        order = b,
        -- (C₁₂H₁₆O₈)n(s) + H₂O(l) --> (C₁₀H₁₄O₇)n(s) + C₂H₄O₂(l)
        ingredients =
        {
            {type = item, name = cellulose_triacetate, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results =
        {
            {type = item, name = cellulose_diacetate, amount = 4},
            {type = fluid, name = acetic_acid, amount = 30}, -- 60
        },
        main_product = cellulose_diacetate,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C10H14O7", "C12H16O8", "WpWpWp", "C2H4O2"})
    },
    {
        localised_name = {"fluid-name." .. propionic_acid},
        name = propionic_acid_2,
        categories = {angels_advanced_chemistry},
        subgroup = is_bio_plastic,
        icons = THREE_D_I(ethylene_angels, carbon_monoxide_angels, water_purified_angels, propionic_acid, nil, nil, number_2),
        order = c_a,
        energy_required = 8, -- C₂H₄(g) + CO(g) + H₂O(l) -cat-> C₃H₆O₂(l) 
        ingredients =
        {
            {type = fluid, name = ethylene_angels, amount = 240},
            {type = fluid, name = carbon_monoxide_angels, amount = 240},
            {type = fluid, name = water_purified_angels, amount = 240},
            {type = item, name = s_steel_catalyst_nickel, amount = 1}
        },
        results =
        {
            {type = fluid, name = propionic_acid, amount = 240},
            {type = item, name = s_steel_catalyst_nickel, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = s_steel_catalyst_carrier, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = propionic_acid
    }
})

-- ANGELS BIOPROCESSING ANIMALIS
TIMSABA.functions.create_recipes
({
    {
        localised_name = {"recipe-name.raw-fish"},
        name = factorian_fish,
        categories = {angels_bio_refugium_fish},
        subgroup = is_bio_fish,
        icons = {{icon = "__angelsbioprocessinggraphics__/graphics/icons/breeding.png", icon_size = 32}, {icon = "__base__/graphics/icons/fish.png", icon_size = 64}},
        order = a,
        allow_productivity = true,
        energy_required = 64,
        ingredients =
        {
            {type = item, name = factorian_fish, amount = 2},
            {type = fluid, name = nutrient_pulp, amount = 30},
            {type = fluid, name = water_for_fish, amount = 240}
        },
        results =
        {
            {type = item, name = factorian_fish, amount = 4, reset_freshness_on_craft = true},
            {type = fluid, name = polluted_water_for_fish, amount = 240, ignored_by_productivity = 240}
        },
        main_product = factorian_fish
    },
    {
        name = polluted_water_for_fish,
        categories = {angels_liquifying},
        subgroup = "angels-bio-fish-breeding",
        icons = THREE_I(raw_meat, water_for_fish, polluted_water_for_fish),
        order = b,
        ingredients =
        {
            {type = item, name = raw_meat, amount = 16},
            {type = fluid, name = water_for_fish, amount = 60}
        },
        results = {{type = fluid, name = polluted_water_for_fish, amount = 60}},
        main_product = polluted_water_for_fish,
        crafting_machine_tint = TIMSABA.functions.get_recipe_tints({polluted_water_for_fish, nil, water_for_fish})
    },
    {
        name = crystal_splinter_blue_cut,
        categories = {crafting},
        subgroup = is_crystals_splinter_2,
        icons = THREE_R_I(crystal_splinter, crystal_splinter_blue_cut, crystal_powder),
        order = a,
        energy_required = 2,
        ingredients = {{type = item, name = crystal_splinter, amount = 1}},
        results =
        {
            {type = item, name = crystal_splinter_blue_cut, amount = 1},
            {type = item, name = crystal_powder, amount = 2}
        },
        main_product = crystal_splinter_blue_cut
    },
    {
        name = crystal_splinter_green_cut,
        categories = {crafting},
        subgroup = is_crystals_splinter_2,
        icons = THREE_R_I(crystal_splinter, crystal_splinter_green_cut, crystal_powder),
        order = b,
        energy_required = 2,
        ingredients = {{type = item, name = crystal_splinter, amount = 1}},
        results =
        {
            {type = item, name = crystal_splinter_green_cut, amount = 1},
            {type = item, name = crystal_powder, amount = 2}
        },
        main_product = crystal_splinter_green_cut
    },
    {
        type = recipe,
        name = crystal_splinter_red_cut,
        categories = {crafting},
        subgroup = is_crystals_splinter_2,
        icons = THREE_R_I(crystal_splinter, crystal_splinter_red_cut, crystal_powder),
        order = c,
        energy_required = 2,
        ingredients = {{type = item, name = crystal_splinter, amount = 1}},
        results =
        {
            {type = item, name = crystal_splinter_red_cut, amount = 1},
            {type = item, name = crystal_powder, amount = 2}
        },
        main_product = crystal_splinter_red_cut
    },
    {
        name = crystal_shard_blue_cut,
        categories = {crafting},
        subgroup = is_crystals_shard_2,
        icons = THREE_R_I(crystal_shard, crystal_shard_blue_cut, crystal_powder),
        order = a,
        energy_required = 2,
        ingredients = {{type = item, name = crystal_shard, amount = 1}},
        results =
        {
            {type = item, name = crystal_shard_blue_cut, amount = 1},
            {type = item, name = crystal_powder, amount = 2}
        },
        main_product = crystal_shard_blue_cut
    },
    {
        name = crystal_shard_green_cut,
        categories = {crafting},
        subgroup = is_crystals_shard_2,
        icons = THREE_R_I(crystal_shard, crystal_shard_green_cut, crystal_powder),
        order = b,
        energy_required = 2,
        ingredients = {{type = item, name = crystal_shard, amount = 1}},
        results =
        {
            {type = item, name = crystal_shard_green_cut, amount = 1},
            {type = item, name = crystal_powder, amount = 2}
        },
        main_product = crystal_shard_green_cut
    },
    {
        name = crystal_shard_red_cut,
        categories = {crafting},
        subgroup = is_crystals_shard_2,
        icons = THREE_R_I(crystal_shard, crystal_shard_red_cut, crystal_powder),
        order = c,
        energy_required = 2,
        ingredients = {{type = item, name = crystal_shard, amount = 1}},
        results =
        {
            {type = item, name = crystal_shard_red_cut, amount = 1},
            {type = item, name = crystal_powder, amount = 2}
        },
        main_product = crystal_shard_red_cut
    },
    {
        name = crystal_full_blue_cut,
        categories = {crafting},
        subgroup = is_crystals_full_2,
        icons = THREE_R_I(crystal_full, crystal_full_blue_cut, crystal_powder),
        order = a,
        energy_required = 2,
        ingredients = {{type = item, name = crystal_full, amount = 1}},
        results =
        {
            {type = item, name = crystal_full_blue_cut, amount = 1},
            {type = item, name = crystal_powder, amount = 2}
        },
        main_product = crystal_full_blue_cut
    },
    {
        name = crystal_full_green_cut,
        categories = {crafting},
        subgroup = is_crystals_full_2,
        icons = THREE_R_I(crystal_full, crystal_full_green_cut, crystal_powder),
        order = b,
        energy_required = 2,
        ingredients = {{type = item, name = crystal_full, amount = 1}},
        results =
        {
            {type = item, name = crystal_full_green_cut, amount = 1},
            {type = item, name = crystal_powder, amount = 2}
        },
        main_product = crystal_full_green_cut
    },
    {
        name = crystal_full_red_cut,
        categories = {crafting},
        subgroup = is_crystals_full_2,
        icons = THREE_R_I(crystal_full, crystal_full_red_cut, crystal_powder),
        order = c,
        energy_required = 2,
        ingredients = {{type = item, name = crystal_full, amount = 1}},
        results =
        {
            {type = item, name = crystal_full_red_cut, amount = 1},
            {type = item, name = crystal_powder, amount = 2}
        },
        main_product = crystal_full_red_cut
    }
})