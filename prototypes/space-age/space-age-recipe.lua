-- ROCKET PART
rocket_part_nauvis = "rocket-part-nauvis"
TIMSABA.functions.create_recipes
({
    {
        localised_name = {"item-name." .. rocket_part},
        name = rocket_part_nauvis,
        categories = {"rocket-building"},
        subgroup = "space-interactors",
        icons = R_P_I(rocket_part, planet_nauvis),
        order = c .. "-" .. data_planet[planet_nauvis].order,
        allow_productivity = true,
        allow_quality = true,
        ingredients =
        {
            {type = item, name = low_density_structure, amount = 1},
            {type = item, name = heat_shielding_tile, amount = 8},
            {type = item, name = advanced_processing_unit, amount = 1},
            {type = item, name = molybdenum_rhenium_pipe, amount = 16},
            {type = item, name = rocket_fuel, amount = 1}
        },
        results = {{type = item, name = rocket_part, amount = 1}},
        main_product = rocket_part,
        surface_conditions = {{property = pressure, min = 1000, max = 1000}}
    }
})

-- METALLIC
metallic_asteroid_crushing_2 = "timsaba-metallic-asteroid-crushing-2" -- Copper ore
metallic_asteroid_crushing_3 = "metallic-asteroid-crushing-3" -- Lead ore
metallic_asteroid_crushing_4 = "metallic-asteroid-crushing-4" -- Tin ore
metallic_asteroid_crushing_5 = "metallic-asteroid-crushing-5" -- Manganese ore
metallic_asteroid_crushing_6 = "metallic-asteroid-crushing-6" -- Magnesium ore
advanced_metallic_asteroid_crushing_2 = "advanced-metallic-asteroid-crushing-2" -- Aluminium ore
advanced_metallic_asteroid_crushing_3 = "advanced-metallic-asteroid-crushing-3" -- Zinc ore
advanced_metallic_asteroid_crushing_4 = "advanced-metallic-asteroid-crushing-4" -- Silver ore
full_metallic_asteroid_crushing_1 = "full-metallic-asteroid-crushing-1" -- Titanium ore
full_metallic_asteroid_crushing_2 = "full-metallic-asteroid-crushing-2" -- Gold ore
full_metallic_asteroid_crushing_3 = "full-metallic-asteroid-crushing-3" -- Cobalt ore
full_metallic_asteroid_crushing_4 = "full-metallic-asteroid-crushing-4" -- Uranium ore
full_metallic_asteroid_crushing_5 = "full-metallic-asteroid-crushing-5" -- Thorium ore
full_metallic_asteroid_crushing_6 = "full-metallic-asteroid-crushing-6" -- Tungsten ore
full_metallic_asteroid_crushing_7 = "full-metallic-asteroid-crushing-7" -- Tungsten ore
full_metallic_asteroid_crushing_8 = "full-metallic-asteroid-crushing-8" -- Platinum ore
advanced_full_metallic_asteroid_crushing_1 = "advanced-full-metallic-asteroid-crushing-1" -- Molybdenum ore
advanced_full_metallic_asteroid_crushing_2 = "advanced-full-metallic-asteroid-crushing-2" -- Rhenium ore
--advanced_full_metallic_asteroid_crushing_3 = "advanced-full-metallic-asteroid-crushing-3" -- Tantalum ore / Lignumis
advanced_full_metallic_asteroid_crushing_4 = "advanced-full-metallic-asteroid-crushing-4" -- Niobium ore
advanced_full_metallic_asteroid_crushing_5 = "advanced-full-metallic-asteroid-crushing-5" -- Holmium ore
advanced_full_metallic_asteroid_crushing_6 = "advanced-full-metallic-asteroid-crushing-6" -- Vanadium ore
advanced_full_metallic_asteroid_crushing_7 = "advanced-full-metallic-asteroid-crushing-7" -- Antimony ore
advanced_full_metallic_asteroid_crushing_8 = "advanced-full-metallic-asteroid-crushing-8" -- Germanium ore
advanced_full_metallic_asteroid_crushing_9 = "advanced-full-metallic-asteroid-crushing-9" -- Gallium ore
--advanced_full_metallic_asteroid_crushing_10 = "advanced-full-metallic-asteroid-crushing-10" -- Neodymium ore / Moshine
--advanced_full_metallic_asteroid_crushing_11 = "advanced-full-metallic-asteroid-crushing-11" -- Cerium ore / Moshine
local function metallic_asteroid_crushing(name, order, result)
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"recipe-name.metallic-asteroid-crushing", {"item-name." .. result}},
            name = name,
            categories = {crushing},
            subgroup = is_space_environment_1,
            icons = TWO_I(metallic_asteroid_chunk, result),
            order = order,
            allow_productivity = true,
            ingredients = {{type = item, name = metallic_asteroid_chunk, amount = 1}},
            results = {{type = item, name = result, amount = 8}},
            main_product = result
        }
    })
end
metallic_asteroid_crushing(metallic_asteroid_crushing_2,               e_b, copper_ore)
metallic_asteroid_crushing(metallic_asteroid_crushing_3,               e_c, lead_ore_bob)
metallic_asteroid_crushing(metallic_asteroid_crushing_4,               e_d, tin_ore_bob)
metallic_asteroid_crushing(metallic_asteroid_crushing_5,               e_e, manganese_ore_angels)
metallic_asteroid_crushing(metallic_asteroid_crushing_6,               e_f, magnesium_ore)
metallic_asteroid_crushing(advanced_metallic_asteroid_crushing_2,      f_b, aluminium_ore_bob)
metallic_asteroid_crushing(advanced_metallic_asteroid_crushing_3,      f_c, zinc_ore_bob)
metallic_asteroid_crushing(advanced_metallic_asteroid_crushing_4,      f_d, silver_ore_bob)
metallic_asteroid_crushing(full_metallic_asteroid_crushing_1,          g_a, titanium_ore_bob)
metallic_asteroid_crushing(full_metallic_asteroid_crushing_2,          g_b, gold_ore_bob)
metallic_asteroid_crushing(full_metallic_asteroid_crushing_3,          g_c, cobalt_ore_bob)
metallic_asteroid_crushing(full_metallic_asteroid_crushing_4,          g_d, uranium_ore)
metallic_asteroid_crushing(full_metallic_asteroid_crushing_5,          g_e, thorium_ore_bob)
metallic_asteroid_crushing(full_metallic_asteroid_crushing_6,          g_f, chromium_ore_angels)
metallic_asteroid_crushing(full_metallic_asteroid_crushing_7,          g_g, tungsten_ore_bob)
metallic_asteroid_crushing(full_metallic_asteroid_crushing_8,          g_h, platinum_ore_angels)
metallic_asteroid_crushing(advanced_full_metallic_asteroid_crushing_1, h_a, molybdenum_ore)
metallic_asteroid_crushing(advanced_full_metallic_asteroid_crushing_2, h_b, rhenium_ore)
--metallic_asteroid_crushing(advanced_full_metallic_asteroid_crushing_3, h_c, tantalum_ore)
metallic_asteroid_crushing(advanced_full_metallic_asteroid_crushing_4, h_d, niobium_ore)
metallic_asteroid_crushing(advanced_full_metallic_asteroid_crushing_5, h_e, holmium_ore)
metallic_asteroid_crushing(advanced_full_metallic_asteroid_crushing_6, h_f, vanadium_ore)
metallic_asteroid_crushing(advanced_full_metallic_asteroid_crushing_7, h_g, antimony_ore)
metallic_asteroid_crushing(advanced_full_metallic_asteroid_crushing_8, h_h, germanium_ore)
metallic_asteroid_crushing(advanced_full_metallic_asteroid_crushing_9, h_i, gallium_ore)
--metallic_asteroid_crushing(advanced_full_metallic_asteroid_crushing_10, h_j, neodymium_ore)
--metallic_asteroid_crushing(advanced_full_metallic_asteroid_crushing_11, h_k, cerium_ore)

-- CARBONIC
carbonic_asteroid_crushing_2 = "timsaba-carbonic-asteroid-crushing-2"
carbonic_asteroid_crushing_3 = "carbonic-asteroid-crushing-3"
advanced_carbonic_asteroid_crushing_2 = "advanced-carbonic-asteroid-crushing-2"
TIMSABA.functions.create_recipes
({
    {
        localised_name = {"recipe-name.carbonic-asteroid-crushing", {"item-name." .. limestone_angels}},
        name = carbonic_asteroid_crushing_2,
        categories = {crushing},
        subgroup = is_space_environment_2,
        icons = TWO_I(carbonic_asteroid_chunk, limestone_angels),
        order = e_b,
        allow_productivity = true,
        allow_quality = true,
        ingredients = {{type = item, name = carbonic_asteroid_chunk, amount = 1}},
        results = {{type = item, name = limestone_angels, amount = 8}},
        main_product = limestone_angels
    },
    {
        localised_name = {"recipe-name.carbonic-asteroid-crushing", {"item-name." .. calcium_carbonate_angels}},
        name = carbonic_asteroid_crushing_3,
        categories = {crushing},
        subgroup = is_space_environment_2,
        icons = TWO_I(carbonic_asteroid_chunk, calcium_carbonate_angels),
        order = e_c,
        allow_productivity = true,
        allow_quality = true,
        ingredients = {{type = item, name = carbonic_asteroid_chunk, amount = 1}},
        results = {{type = item, name = calcium_carbonate_angels, amount = 8}},
        main_product = calcium_carbonate_angels
    },
    {
        localised_name = {"recipe-name.carbonic-asteroid-crushing", {"item-name." .. calcite}},
        name = advanced_carbonic_asteroid_crushing_2,
        categories = {crushing},
        subgroup = is_space_environment_2,
        icons = TWO_I(carbonic_asteroid_chunk, calcite),
        order = f_b,
        allow_productivity = true,
        allow_quality = true,
        ingredients = {{type = item, name = carbonic_asteroid_chunk, amount = 1}},
        results = {{type = item, name = calcite, amount = 8}},
        main_product = calcite
    }
})

-- OXIDE
oxide_asteroid_crushing_2 = "timsaba-oxide-asteroid-crushing-2"
oxide_asteroid_crushing_3 = "oxide-asteroid-crushing-3"
oxide_asteroid_crushing_4 = "oxide-asteroid-crushing-4"
oxide_asteroid_crushing_5 = "oxide-asteroid-crushing-5"
advanced_oxide_asteroid_crushing_2 = "advanced-oxide-asteroid-crushing-2"
full_oxide_asteroid_crushing_1 = "full-oxide-asteroid-crushing-1"
full_oxide_asteroid_crushing_2 = "full-oxide-asteroid-crushing-2"
local function oxide_asteroid_crushing(name, categories, order, type_results, result, amount)
    local recipe =
    {
        name = name,
        categories = categories,
        subgroup = is_space_environment_3,
        icons = TWO_I(oxide_asteroid_chunk, result),
        order = order,
        allow_productivity = true,
        ingredients = {{type = item, name = oxide_asteroid_chunk, amount = 1}},
        results = {{type = type_results, name = result, amount = amount}},
        main_product = result
    }
    if type_results == item then
        recipe.localised_name = {"recipe-name.oxide-asteroid-crushing", {"item-name." .. result}}
    end
    if type_results == fluid then
        recipe.localised_name = {"recipe-name.oxide-asteroid-crushing", {"fluid-name." .. result}}
    end

    TIMSABA.functions.create_recipes({recipe})
end
oxide_asteroid_crushing(oxide_asteroid_crushing_2,          {chemistry}, e_b, fluid,     nitrogen_oxide_I_gas, 120)
oxide_asteroid_crushing(oxide_asteroid_crushing_3,          {chemistry}, e_c, fluid,       chlorine_oxide_I_gas, 120)
oxide_asteroid_crushing(oxide_asteroid_crushing_4,           {crushing}, e_d,  item,             sodium_oxide, 8)
oxide_asteroid_crushing(oxide_asteroid_crushing_5,           {crushing}, e_e,  item,            lithium_oxide, 8)
oxide_asteroid_crushing(advanced_oxide_asteroid_crushing_2, {chemistry}, f_b, fluid, nitrogen_oxide_IV_angels, 120)
--oxide_asteroid_crushing(advanced_oxide_asteroid_crushing_3, {chemistry}, f_b, fluid,    chlorine_oxide_IV_gas, 120)
oxide_asteroid_crushing(full_oxide_asteroid_crushing_1,      {crushing}, g_a,  item,          boron_oxide_III, 8)
oxide_asteroid_crushing(full_oxide_asteroid_crushing_2,     {chemistry}, g_b, fluid,      oxygen_fluoride_gas, 120)

-- SPACE PROCESSING
sodium_hydroxide_space = "sodium-hydroxide-space"
lithium_space = "lithium-space"
TIMSABA.functions.create_recipes
({
    {
        name = sodium_hydroxide_space,
        categories = {chemistry},
        subgroup = is_space_processing,
        icons = THREE_I(sodium_oxide, water_purified_angels, sodium_hydroxide_angels),
        order = a,
        allow_quality = true,
        -- Na₂O(s) + H₂O(l) --> 2NaOH(s)
        ingredients =
        {
            {type = item, name = sodium_oxide, amount = 4},
            {type = fluid, name = water_purified_angels, amount = 60}
        },
        results = {{type = item, name = sodium_hydroxide_angels, amount = 8}},
        main_product = sodium_hydroxide_angels
    },
    {
        name = lithium_space,
        categories = {smelting_filtering},
        subgroup = is_space_processing,
        icons = TWO_D_I(lithium_oxide, silicon_powder, lithium_bob, silicon_oxide_IV),
        order = b,
        allow_quality = true,
        -- 2Li₂O(s) + Si(s) --> 4Li(s) + SiO₂(s)
        ingredients =
        {
            {type = item, name = lithium_oxide, amount = 8},
            {type = item, name = silicon_powder, amount = 4}
        },
        results =
        {
            {type = item, name = lithium_bob, amount = 16},
            {type = item, name = silicon_oxide_IV, amount = 2}
        },
        main_product = lithium_bob
    }
})

-- SPACE PROCESSING 2
nitrogen_oxide_separation = "nitrogen-oxide-gas-separation"
chlorine_oxide_separation = "chlorine-oxide-gas-separation"
fluoroketone_liquid = "fluoroketone-liquid"
thruster_fuel_3 = thruster_fuel .. "-3"
thruster_fuel_4 = thruster_fuel .. "-4"
thruster_oxidizer_3 = thruster_oxidizer .. "-3"
thruster_oxidizer_4 = thruster_oxidizer .. "-4"
TIMSABA.functions.create_recipes
({
    {
        name = nitrogen_oxide_separation,
        categories = {chemistry},
        subgroup = is_space_processing_2,
        icons = THREE_R_I(nitrogen_oxide_I_gas, nitrogen_angels, oxygen_angels),
        order = b,
        -- 2N₂O(g) --> 2N₂(g) + O₂(g)
        ingredients =
        {
            {type = fluid, name = nitrogen_oxide_I_gas, amount = 60},
        },
        results =
        {
            {type = fluid, name = nitrogen_angels, amount = 60},
            {type = fluid, name = oxygen_angels, amount = 30}
        },
        main_product = nitrogen_angels
    },
    {
        name = chlorine_oxide_separation,
        categories = {chemistry},
        subgroup = is_space_processing_2,
        icons = THREE_R_I(chlorine_oxide_I_gas, chlorine_angels, oxygen_angels),
        order = c,
        -- 2Cl₂O(g) --> 2Cl₂(g) + O₂(g)
        ingredients = {{type = fluid, name = chlorine_oxide_I_gas, amount = 60}},
        results =
        {
            {type = fluid, name = chlorine_angels, amount = 60},
            {type = fluid, name = oxygen_angels, amount = 30}
        },
        main_product = chlorine_angels
    },
    {
        categories = {chemistry},
        name = oxygen_fluoride_gas,
        subgroup = is_fluorine_fluid,
        icons = THREE_I(fluorine, oxygen_angels, oxygen_fluoride_gas),
        order = d,
        -- 2F₂(g) + O₂(g) --> 2OF₂(g)
        ingredients =
        {
            {type = fluid, name = fluorine, amount = 60},
            {type = fluid, name = oxygen_angels, amount = 30}
        },
        results = {{type = fluid, name = oxygen_fluoride_gas, amount = 60}},
        main_product = oxygen_fluoride_gas
    },
    {
        localised_name = {"fluid-name." .. fluoroketone_hot},
        name = fluoroketone_liquid,
        categories = {cryogenics},
        subgroup = is_aquilo_fluorine,
        icons = THREE_I(hexafluoropropylene_gas, oxygen_fluoride_gas, C6F12O_png),
        order = h_a,
        -- 2C₃F₆(g) + OF₂(g) --> C₆F₁₂O(l) + F₂(g)
        ingredients =
        {
            {type = fluid, name = hexafluoropropylene_gas, amount = 120},
            {type = fluid, name = oxygen_fluoride_gas, amount = 60}
        },
        results =
        {
            {type = fluid, name = fluoroketone_hot, amount = 60},
            {type = fluid, name = fluorine, amount = 30} -- 60
        },
        main_product = fluoroketone_hot
    },
    {
        localised_name = {"fluid-name." .. thruster_fuel},
        categories = {chemistry},
        name = thruster_fuel_3,
        subgroup = is_space_processing_2,
        icons = TWO_I(pentaborane_liquid, thruster_fuel, number_3),
        order = y_b,
        allow_productivity = true,
        ingredients = {{type = fluid, name = pentaborane_liquid, amount = 60}},
        results = {{type = fluid, name = thruster_fuel, amount = 240}},
        main_product = thruster_fuel
    },
    {
        localised_name = {"fluid-name." .. thruster_oxidizer},
        categories = {chemistry},
        name = thruster_oxidizer_3,
        subgroup = is_space_processing_2,
        icons = TWO_I(oxygen_fluoride_gas, thruster_oxidizer, number_3),
        order = z_b,
        allow_productivity = true,
        ingredients = {{type = fluid, name = oxygen_fluoride_gas, amount = 60}},
        results = {{type = fluid, name = thruster_oxidizer, amount = 240}},
        main_product = thruster_oxidizer
    },
    {
        localised_name = {"fluid-name." .. thruster_fuel},
        categories = {chemistry},
        name = thruster_fuel_4,
        subgroup = is_space_processing_2,
        icons = TWO_I(hydrogen_liquid, thruster_fuel, number_4),
        order = y_b,
        allow_productivity = true,
        ingredients = {{type = fluid, name = hydrogen_liquid, amount = 60}},
        results = {{type = fluid, name = thruster_fuel, amount = 480}},
        main_product = thruster_fuel
    },
    {
        localised_name = {"fluid-name." .. thruster_oxidizer},
        categories = {chemistry},
        name = thruster_oxidizer_4,
        subgroup = is_space_processing_2,
        icons = TWO_I(oxygen_liquid, thruster_oxidizer, number_4),
        order = z_b,
        allow_productivity = true,
        ingredients = {{type = fluid, name = oxygen_liquid, amount = 60}},
        results = {{type = fluid, name = thruster_oxidizer, amount = 480}},
        main_product = thruster_oxidizer
    }
})

require("prototypes.space-age.vulcanus.vulcanus-recipe")
require("prototypes.space-age.gleba.gleba-recipe")
require("prototypes.space-age.fulgora.fulgora-recipe")
require("prototypes.space-age.aquilo.aquilo-recipe")