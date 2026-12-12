-- TIN
TIMSABA.functions.create_recipes
({
    {
        name = tin_insulated_cable,
        categories = {crafting, electronics},
        subgroup = is_tin_casting,
        icons = THREE_I(tin_cable, rubber_bob, tin_insulated_cable),
        order = f,
        allow_quality = true,
        energy_required = 4,
        ingredients =
        {
            {type = item, name = tin_cable, amount = 8},
            {type = item, name = rubber_bob, amount = 4}
        },
        results = {{type = item, name = tin_insulated_cable, amount = 8}},
        main_product = tin_insulated_cable,
        hide_from_signal_gui = true
    }
})

-- SILVER
TIMSABA.functions.create_recipes
({
    {
        name = silver_insulated_cable,
        categories = {crafting, electronics},
        subgroup = is_silver_casting,
        icons = THREE_I(silver_cable, rubber_bob, silver_insulated_cable),
        order = f,
        allow_quality = true,
        energy_required = 4,
        ingredients =
        {
            {type = item, name = silver_cable, amount = 8},
            {type = item, name = rubber_bob, amount = 4}
        },
        results = {{type = item, name = silver_insulated_cable, amount = 8}},
        main_product = silver_insulated_cable,
        hide_from_signal_gui = true
    }
})

-- TITANIUM
TIMSABA.functions.create_recipes
({
    {
        name = titanium_rod,
        categories = {crafting},
        subgroup = is_titanium_casting,
        icons = TWO_I(titanium_plate_bob, titanium_rod),
        order = d,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 1,
        ingredients = {{type = item, name = titanium_plate_bob, amount = 1}},
        results = {{type = item, name = titanium_rod, amount = 2}},
        main_product = titanium_rod
    }
})

-- GOLD
TIMSABA.functions.create_recipes
({
    {
        name = gold_insulated_cable,
        categories = {crafting, electronics},
        subgroup = is_gold_casting,
        icons = THREE_I(gold_cable, rubber_bob, gold_insulated_cable),
        order = f,
        allow_quality = true,
        energy_required = 4,
        ingredients =
        {
            {type = item, name = gold_cable, amount = 8},
            {type = item, name = rubber_bob, amount = 4}
        },
        results = {{type = item, name = gold_insulated_cable, amount = 8}},
        main_product = gold_insulated_cable,
        hide_from_signal_gui = true
    }
})

-- PLATINUM
platinum_plate_2 = "platinum-plate-2"
TIMSABA.functions.create_recipes
({
    {
        localised_name = {"item-name." .. platinum_plate},
        name = platinum_plate_2,
        categories = {angels_casting_4},
        subgroup = is_platinum_casting,
        icons = TWO_I(platinum_molten_angels, platinum_plate),
        order = c_a,
        allow_productivity = true,
        allow_quality = true,
        ingredients = {{type = fluid, name = platinum_molten_angels, amount = 60}},
        results = {{type = item, name = platinum_plate, amount = 4}},
        main_product = platinum_plate
    },
    {
        name = platinum_insulated_cable,
        categories = {crafting, electronics},
        subgroup = is_platinum_casting,
        icons = THREE_I(platinum_cable, rubber_bob, platinum_insulated_cable),
        order = f,
        allow_quality = true,
        energy_required = 4,
        ingredients =
        {
            {type = item, name = platinum_cable, amount = 8},
            {type = item, name = rubber_bob, amount = 4}
        },
        results = {{type = item, name = platinum_insulated_cable, amount = 8}},
        main_product = platinum_insulated_cable,
        hide_from_signal_gui = true
    }
})

-- STONE
hazard_concrete_processing = "hazard-concrete-processing"
reinforced_hazard_concrete_processing = "reinforced-hazard-concrete-processing"
reinforced_concrete_2 = "reinforced-concrete-2"
TIMSABA.functions.create_recipes
({
    {
        name = hazard_concrete_processing,
        categories = {crafting},
        subgroup = is_stone_casting,
        icons = TWO_I(hazard_concrete, concrete),
        order = b_a,
        energy_required = 0.25,
        ingredients = {{type = item, name = hazard_concrete, amount = 1}},
        results = {{type = item, name = concrete, amount = 1}},
        main_product = concrete
    },
    {
        name = reinforced_hazard_concrete_processing,
        categories = {crafting},
        subgroup = is_stone_casting,
        icons = TWO_I(reinforced_hazard_concrete, reinforced_concrete),
        order = d_a,
        energy_required = 0.25,
        ingredients = {{type = item, name = reinforced_hazard_concrete, amount = 1}},
        results = {{type = item, name = reinforced_concrete, amount = 1}},
        main_product = reinforced_concrete
    },
    {
        localised_name = {"item-name." .. reinforced_concrete},
        name = reinforced_concrete_2,
        categories = {crafting_fluid},
        subgroup = is_stone_casting,
        icons = R_P_I(reinforced_concrete, nil, nil, number_2),
        order = c_a,
        allow_productivity = true,
        allow_quality = true,
        ingredients =
        {
            {type = item, name = iron_rod, amount = 4},
            {type = fluid, name = concrete_liquid, amount = 60}
        },
        results = {{type = item, name = reinforced_concrete, amount = 4}},
        main_product = reinforced_concrete
    },
    {
        name = refined_concrete_liquid,
        categories = {centrifuging_4},
        subgroup = is_stone_casting,
        icons = TWO_I(concrete_liquid, refined_concrete_liquid),
        order = f,
        energy_required = 32, -- Liquid Concrete --> Refined liquid concrete
        ingredients = {{type = fluid, name = concrete_liquid, amount = 960}},
        results = {{type = fluid, name = refined_concrete_liquid, amount = 480}},
        main_product = refined_concrete_liquid
    }
})

-- BRICKS
stone_brick_from_stone_crushed = "stone-brick-from-stone-crushed"
TIMSABA.functions.create_recipes
({
    {
        name = stone_brick_from_stone_crushed,
        categories = {smelting},
        subgroup = is_bricks_casting,
        icons = TWO_I(stone_crushed_angels, stone_brick),
        order = d_a,
        enabled = true,
        allow_productivity = true,
        allow_quality = true,
        ingredients = {{type = item, name = stone_crushed_angels, amount = 4}},
        results = {{type = item, name = stone_brick, amount = 1}},
        main_product = stone_brick
    },
    {
        name = reinforced_titanium_concrete_brick,
        categories = {crafting_fluid},
        subgroup = is_bricks_casting,
        icons = AR_FOUR_ALT_I(concrete_liquid, titanium_rod, stone_brick, reinforced_titanium_concrete_brick),
        order = g,
        allow_productivity = true,
        allow_quality = true,
        -- Titanium rod + Liquid concrete + Stone brick --> Reinforced titanium concrete brick
        ingredients =
        {
            {type = item, name = titanium_rod, amount = 4},
            {type = item, name = stone_brick, amount = 4},
            {type = fluid, name = concrete_liquid, amount = 60}
        },
        results = {{type = item, name = reinforced_titanium_concrete_brick, amount = 4}},
        main_product = reinforced_titanium_concrete_brick
    },
    {
        name = carbon_concrete_brick,
        categories = {crafting_fluid},
        subgroup = is_bricks_casting,
        order = h,
        allow_productivity = true,
        allow_quality = true,
        -- Carbon nanotube + Epoxy liquid resin + Hexamethylenediamine + Concrete brick --> Carbon concrete brick
        ingredients =
        {
            {type = item, name = concrete_brick, amount = 4},
            {type = item, name = carbon_nanotube, amount = 4},
            {type = item, name = hexamethylenediamine, amount = 4},
            {type = fluid, name = epoxy_resin_liquid, amount = 60}
        },
        results = {{type = item, name = carbon_concrete_brick, amount = 4}},
        main_product = carbon_concrete_brick
    },
    {
        name = reinforced_graphene_concrete_brick,
        categories = {metallurgy},
        subgroup = is_bricks_casting,
        order = i,
        allow_productivity = true,
        allow_quality = true,
        -- Graphene + Refined liquid concrete + Ionic liquid ([C₇H₁₃N₂]PF₆(l)) + Nb-W-Mo Powder --> Reinforced graphene concrete brick
        ingredients =
        {
            {type = item, name = graphene, amount = 4},
            {type = item, name = niobium_tungsten_molybdenum_powder_mixture, amount = 4},
            {type = fluid, name = refined_concrete_liquid, amount = 60},
            {type = fluid, name = ionic_liquid, amount = 60}
        },
        results = {{type = item, name = reinforced_graphene_concrete_brick, amount = 4}},
        main_product = reinforced_graphene_concrete_brick
    }
})

-- ALLOYS
aluminium_lithium_plate_2 = "aluminium-lithium-plate-2"
TIMSABA.functions.create_recipes
({
    {
        name = aluminium_lithium_molten,
        categories = {angels_induction_smelting_4},
        subgroup = is_alloys_casting_7,
        icons = THREE_I(aluminium_ingot, lithium_bob, aluminium_lithium_molten),
        order = a,
        energy_required = 8,
        ingredients =
        {
            {type = item, name = aluminium_ingot, amount = 16},
            {type = item, name = lithium_bob, amount = 16}
        },
        results = {{type = fluid, name = aluminium_lithium_molten, amount = 240}},
        main_product = aluminium_lithium_molten,
        hide_from_signal_gui = true
    },
    {
        localised_name = {"item-name." .. aluminium_lithium_plate},
        name = aluminium_lithium_plate_2,
        categories = {angels_casting_4},
        subgroup = is_alloys_casting_7,
        icons = TWO_I(aluminium_lithium_molten, aluminium_lithium_plate),
        order = b_a,
        allow_productivity = true,
        allow_quality = true,
        ingredients = {{type = fluid, name = aluminium_lithium_molten, amount = 60}},
        results = {{type = item, name = aluminium_lithium_plate, amount = 4}},
        main_product = aluminium_lithium_plate
    }
})