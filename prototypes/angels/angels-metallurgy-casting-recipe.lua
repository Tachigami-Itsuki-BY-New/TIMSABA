local function rod_molten_recipe(name, categories, subgroup, order, molten, rod)
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"item-name." .. rod},
            name = name,
            categories = {categories},
            subgroup = subgroup,
            icons = TWO_I(molten, rod),
            order = order,
            allow_productivity = true,
            allow_quality = true,
            energy_required = 4,
            ingredients = {{type = fluid, name = molten, amount = 60}},
            results = {{type = item, name = rod, amount = 16}},
            main_product = rod,
            crafting_machine_tint = angelsmods.functions.get_fluid_recipe_tint(molten)
        }
    })
end

local function gear_wheel_molten_recipe(name, categories, subgroup, order, molten, gear_wheel)
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"item-name." .. gear_wheel},
            name = name,
            categories = {categories},
            subgroup = subgroup,
            icons = TWO_I(molten, gear_wheel),
            order = order,
            allow_productivity = true,
            allow_quality = true,
            energy_required = 4,
            ingredients = {{type = fluid, name = molten, amount = 60}},
            results = {{type = item, name = gear_wheel, amount = 8}},
            main_product = gear_wheel,
            crafting_machine_tint = angelsmods.functions.get_fluid_recipe_tint(molten)
        }
    })
end

local function gear_wheel_sintering_recipe(name, categories, subgroup, order, powder, gear_wheel)
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"item-name." .. gear_wheel},
            name = name,
            categories = {categories},
            subgroup = subgroup,
            icons = TWO_I(powder, gear_wheel),
            order = order,
            allow_productivity = true,
            allow_quality = true,
            energy_required = 8,
            ingredients = {{type = item, name = powder, amount = 16}},
            results = {{type = item, name = gear_wheel, amount = 32}},
            main_product = gear_wheel
        }
    })
end

local function bearing_ball_molten_recipe(name, categories, subgroup, order, molten, bearing_ball)
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"item-name." .. bearing_ball},
            name = name,
            categories = {categories},
            subgroup = subgroup,
            icons = TWO_I(molten, bearing_ball),
            order = order,
            allow_productivity = true,
            allow_quality = true,
            energy_required = 4,
            ingredients = {{type = fluid, name = molten, amount = 60}},
            results = {{type = item, name = bearing_ball, amount = 32}},
            main_product = bearing_ball,
            crafting_machine_tint = angelsmods.functions.get_fluid_recipe_tint(molten)
        }
    })
end

local function bearing_ball_sintering_recipe(name, categories, subgroup, order, powder, bearing_ball)
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"item-name." .. bearing_ball},
            name = name,
            categories = {categories},
            subgroup = subgroup,
            icons = TWO_I(powder, bearing_ball),
            order = order,
            allow_productivity = true,
            allow_quality = true,
            energy_required = 8,
            ingredients = {{type = item, name = powder, amount = 16}},
            results = {{type = item, name = bearing_ball, amount = 128}},
            main_product = bearing_ball
        }
    })
end

local function bearing_molten_recipe(name, categories, subgroup, order, molten, bearing_ball, bearing, fluid_lubricant)
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"item-name." .. bearing},
            name = name,
            categories = {categories},
            subgroup = subgroup,
            icons = B_F_L(nil, bearing_ball, molten, bearing),
            order = order,
            allow_productivity = true,
            allow_quality = true,
            energy_required = 4,
            ingredients =
            {
                {type = item, name = bearing_ball, amount = 32},
                {type = fluid, name = molten, amount = 60}
            },
            results = {{type = item, name = bearing, amount = 8}},
            main_product = bearing,
            crafting_machine_tint = angelsmods.functions.get_fluid_recipe_tint(molten)
        }
    })
    if fluid_lubricant then
        data_recipe[name].icons = B_F_L(lubricant, bearing_ball, molten, bearing)
        table.insert(data_recipe[name].ingredients, {type = fluid, name = lubricant, amount = 60})
    end
end

local function bearing_sintering_recipe(name, categories, subgroup, order, powder, bearing_ball, bearing)
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"item-name." .. bearing},
            name = name,
            categories = {categories},
            subgroup = subgroup,
            icons = B_F_L(nil, bearing_ball, powder, bearing),
            order = order,
            allow_productivity = true,
            allow_quality = true,
            energy_required = 8,
            ingredients =
            {
                {type = item, name = bearing_ball, amount = 128},
                {type = item, name = powder, amount = 16}
            },
            results = {{type = item, name = bearing, amount = 32}},
            main_product = bearing
        }
    })
end

-- IRON and STEEL
iron_rod_casting = "iron-rod-casting"
steel_rod_casting = "steel-rod-casting"
rod_molten_recipe(iron_rod_casting, angels_casting_3, is_iron_casting, d_a, iron_molten_angels, iron_rod)
rod_molten_recipe(steel_rod_casting, angels_casting_3, is_steel_casting, d_a, steel_molten_angels, steel_rod)

iron_gear_wheel_casting = "iron-gear-wheel-casting"
steel_gear_wheel_casting = "steel-gear-wheel-casting"
gear_wheel_molten_recipe(iron_gear_wheel_casting, angels_casting_2, is_iron_casting, e, iron_molten_angels, iron_gear_wheel)
gear_wheel_molten_recipe(steel_gear_wheel_casting, angels_casting_2, is_steel_casting, e, steel_molten_angels, steel_gear_wheel)

iron_bearing_ball_casting = "iron-bearing-ball-casting"
steel_bearing_ball_casting = "steel-bearing-ball-casting"
bearing_ball_molten_recipe(iron_bearing_ball_casting, angels_casting_2, is_iron_casting, f, iron_molten_angels, iron_bearing_ball)
bearing_ball_molten_recipe(steel_bearing_ball_casting, angels_casting_2, is_steel_casting, f, steel_molten_angels, steel_bearing_ball)

iron_bearing_casting = "iron-bearing-casting"
steel_bearing_casting = "steel-bearing-casting"
bearing_molten_recipe(iron_bearing_casting, angels_casting_2, is_iron_casting, g, iron_molten_angels, iron_bearing_ball, iron_bearing)
bearing_molten_recipe(steel_bearing_casting, angels_casting_2, is_steel_casting, g, steel_molten_angels, steel_bearing_ball, steel_bearing)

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

-- ALUMINIUM
aluminium_molten_4 = "aluminium-molten-4"
TIMSABA.functions.create_recipes
({
    {
        localised_name = {"fluid-name." .. aluminium_molten_angels},
        name = aluminium_molten_4,
        categories = {angels_induction_smelting_4},
        subgroup = is_aluminium_casting,
        icons = TWO_I(aluminium_ingot, aluminium_molten_angels, number_4),
        order = a_c,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 8,
        ingredients =
        {
            {type = item, name = aluminium_ingot, amount = 16},
            {type = item, name = manganese_ingot, amount = 2},
            {type = item, name = magnesium_ingot, amount = 2},
            {type = item, name = nickel_ingot, amount = 4},
            {type = item, name = cobalt_ingot, amount = 4},
            {type = item, name = chromium_ingot, amount = 4}
        },
        results = {{type = fluid, name = aluminium_molten_angels, amount = 480}},
        main_product = aluminium_molten_angels,
        crafting_machine_tint = angelsmods.functions.get_fluid_recipe_tint(aluminium_molten_angels)
    }
})

-- TITANIUM
titanium_rod_casting = "titanium-rod-casting"
rod_molten_recipe(titanium_rod_casting, angels_casting_4, is_titanium_casting, d_a, titanium_molten_angels, titanium_rod)

titanium_gear_wheel_casting = "titanium-gear-wheel-casting"
gear_wheel_molten_recipe(titanium_gear_wheel_casting, angels_casting_4, is_titanium_casting, e, titanium_molten_angels, titanium_gear_wheel)

titanium_bearing_ball_casting = "titanium-bearing-ball-casting"
bearing_ball_molten_recipe(titanium_bearing_ball_casting, angels_casting_4, is_titanium_casting, f, titanium_molten_angels, titanium_bearing_ball)

titanium_bearing_casting = "titanium-bearing-casting"
bearing_molten_recipe(titanium_bearing_casting, angels_casting_4, is_titanium_casting, g, titanium_molten_angels, titanium_bearing_ball, titanium_bearing, lubricant)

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

-- COBALT
cobalt_plate_2_TIMSABA = "cobalt-plate-2"
TIMSABA.functions.create_recipes
({
    {
        localised_name = {"item-name." .. cobalt_plate},
        name = cobalt_plate_2_TIMSABA,
        categories = {angels_casting_3},
        subgroup = is_cobalt_casting,
        icons = TWO_I(cobalt_molten_angels, cobalt_plate),
        order = c_a,
        allow_productivity = true,
        allow_quality = true,
        ingredients = {{type = fluid, name = cobalt_molten_angels, amount = 60}},
        results = {{type = item, name = cobalt_plate, amount = 4}},
        main_product = cobalt_plate
    }
})

-- TUNGSTEN and COPPER TUNGSTEN
tungsten_gear_wheel_casting = "tungsten-gear-wheel-casting"
copper_tungsten_gear_wheel_casting = "copper-tungsten-gear-wheel-casting"
gear_wheel_sintering_recipe(tungsten_gear_wheel_casting, angels_sintering_2, is_tungsten_casting, b, tungsten_powder, tungsten_gear_wheel)
gear_wheel_sintering_recipe(copper_tungsten_gear_wheel_casting, angels_sintering_3, is_tungsten_casting, f, copper_tungsten_powder, copper_tungsten_gear_wheel)

tungsten_bearing_ball_casting = "tungsten-bearing-ball-casting"
copper_tungsten_bearing_ball_casting = "copper-tungsten-bearing-ball-casting"
bearing_ball_sintering_recipe(tungsten_bearing_ball_casting, angels_sintering_2, is_tungsten_casting, c, tungsten_powder, tungsten_bearing_ball)
bearing_ball_sintering_recipe(copper_tungsten_bearing_ball_casting, angels_sintering_3, is_tungsten_casting, g, copper_tungsten_powder, copper_tungsten_bearing_ball)

tungsten_bearing_casting = "tungsten-bearing-casting"
copper_tungsten_bearing_casting = "copper-tungsten-bearing-casting"
bearing_sintering_recipe(tungsten_bearing_casting, angels_sintering_2, is_tungsten_casting, d, tungsten_powder, tungsten_bearing_ball, tungsten_bearing)
bearing_sintering_recipe(copper_tungsten_bearing_casting, angels_sintering_3, is_tungsten_casting, h, copper_tungsten_powder, copper_tungsten_bearing_ball, copper_tungsten_bearing)

-- PLATINUM
platinum_plate_2_TIMSABA = "platinum-plate-2"
TIMSABA.functions.create_recipes
({
    {
        localised_name = {"item-name." .. platinum_plate},
        name = platinum_plate_2_TIMSABA,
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

-- ALLOYS
brass_gear_wheel_casting = "brass-gear-wheel-casting"
cobalt_steel_gear_wheel_casting = "cobalt-steel-gear-wheel-casting"
nitinol_gear_wheel_casting = "nitinol-gear-wheel-casting"
gear_wheel_molten_recipe(brass_gear_wheel_casting, angels_casting_3, is_alloys_casting_2, c, brass_molten_angels, brass_gear_wheel)
gear_wheel_molten_recipe(cobalt_steel_gear_wheel_casting, angels_casting_4, is_alloys_casting_5, c, cobalt_steel_molten_angels, cobalt_steel_gear_wheel)
gear_wheel_molten_recipe(nitinol_gear_wheel_casting, angels_casting_4, is_alloys_casting_6, c, nitinol_molten_angels, nitinol_gear_wheel)

brass_bearing_ball_casting = "brass-bearing-ball-casting"
cobalt_steel_bearing_ball_casting = "cobalt-steel-bearing-ball-casting"
nitinol_bearing_ball_casting = "nitinol-bearing-ball-casting"
bearing_ball_molten_recipe(brass_bearing_ball_casting, angels_casting_3, is_alloys_casting_2, d, brass_molten_angels, brass_bearing_ball)
bearing_ball_molten_recipe(cobalt_steel_bearing_ball_casting, angels_casting_4, is_alloys_casting_5, d, cobalt_steel_molten_angels, cobalt_steel_bearing_ball)
bearing_ball_molten_recipe(nitinol_bearing_ball_casting, angels_casting_4, is_alloys_casting_6, d, nitinol_molten_angels, nitinol_bearing_ball)

brass_bearing_casting = "brass-bearing-casting"
cobalt_steel_bearing_casting = "cobalt-steel-bearing-casting"
nitinol_bearing_casting = "nitinol-bearing-casting"
bearing_molten_recipe(brass_bearing_casting, angels_casting_3, is_alloys_casting_2, e, brass_molten_angels, brass_bearing_ball, brass_bearing, lubricant)
bearing_molten_recipe(cobalt_steel_bearing_casting, angels_casting_4, is_alloys_casting_5, e, cobalt_steel_molten_angels, cobalt_steel_bearing_ball, cobalt_steel_bearing, lubricant)
bearing_molten_recipe(nitinol_bearing_casting, angels_casting_4, is_alloys_casting_6, e, nitinol_molten_angels, nitinol_bearing_ball, nitinol_bearing, lubricant)

stainless_steel_plate_2 = stainless_steel_plate .. "-2"
aluminium_lithium_plate_2 = aluminium_lithium_plate .. "-2"
TIMSABA.functions.create_recipes
({
    -- STAINLESS STEEL
    {
        name = stainless_steel_molten,
        categories = {angels_induction_smelting_4},
        subgroup = is_alloys_casting_7,
        icons = B_F_L(iron_ingot, nickel_ingot, chromium_ingot, stainless_steel_molten),
        order = a,
        energy_required = 8,
        ingredients =
        {
            {type = item, name = iron_ingot, amount = 16},
            {type = item, name = nickel_ingot, amount = 16},
            {type = item, name = chromium_ingot, amount = 16}
        },
        results = {{type = fluid, name = stainless_steel_molten, amount = 240}},
        main_product = stainless_steel_molten,
        hide_from_signal_gui = true,
        crafting_machine_tint = angelsmods.functions.get_fluid_recipe_tint(stainless_steel_molten)
    },
    {
        localised_name = {"item-name." .. stainless_steel_plate},
        name = stainless_steel_plate_2,
        categories = {angels_casting_4},
        subgroup = is_alloys_casting_7,
        icons = TWO_I(stainless_steel_molten, stainless_steel_plate),
        order = b_a,
        allow_productivity = true,
        allow_quality = true,
        ingredients = {{type = fluid, name = stainless_steel_molten, amount = 60}},
        results = {{type = item, name = stainless_steel_plate, amount = 4}},
        main_product = stainless_steel_plate
    },
    -- ALUMINIUM LITHIUM
    {
        name = aluminium_lithium_molten,
        categories = {angels_induction_smelting_4},
        subgroup = is_alloys_casting_8,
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
        hide_from_signal_gui = true,
        crafting_machine_tint = angelsmods.functions.get_fluid_recipe_tint(aluminium_lithium_molten)
    },
    {
        localised_name = {"item-name." .. aluminium_lithium_plate},
        name = aluminium_lithium_plate_2,
        categories = {angels_casting_4},
        subgroup = is_alloys_casting_8,
        icons = TWO_I(aluminium_lithium_molten, aluminium_lithium_plate),
        order = b_a,
        allow_productivity = true,
        allow_quality = true,
        ingredients = {{type = fluid, name = aluminium_lithium_molten, amount = 60}},
        results = {{type = item, name = aluminium_lithium_plate, amount = 4}},
        main_product = aluminium_lithium_plate
    }
})

-- SALT
TIMSABA.functions.create_recipes
({
    {
        name = molten_salt,
        categories = {angels_induction_smelting_3},
        subgroup = is_salt_casting,
        icons = TWO_I(salt_angels, molten_salt),
        order = a,
        energy_required = 8,
        ingredients = {{type = item, name = salt_angels, amount = 16}},
        results = {{type = fluid, name = molten_salt, amount = 240}},
        main_product = molten_salt,
        hide_from_signal_gui = true,
        crafting_machine_tint = angelsmods.functions.get_fluid_recipe_tint(molten_salt)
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
        main_product = refined_concrete_liquid,
        crafting_machine_tint = angelsmods.functions.get_fluid_recipe_tint(refined_concrete_liquid)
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
        order = c_a,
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
        order = f,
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
        order = g,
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
        order = h,
        allow_productivity = true,
        allow_quality = true,
        energy_required = 8, -- Graphene + Refined liquid concrete + Ionic liquid ([C₇H₁₃N₂]PF₆(l)) + Nb-W-Mo Powder --> Reinforced graphene concrete brick
        ingredients =
        {
            {type = item, name = graphene, amount = 16},
            {type = item, name = niobium_tungsten_molybdenum_powder_mixture, amount = 16},
            {type = fluid, name = refined_concrete_liquid, amount = 240},
            {type = fluid, name = ionic_liquid, amount = 240}
        },
        results = {{type = item, name = reinforced_graphene_concrete_brick, amount = 16}},
        main_product = reinforced_graphene_concrete_brick
    }
})