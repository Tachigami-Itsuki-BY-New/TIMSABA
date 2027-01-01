TIMSABA.functions.create_items
({
    -- CASTING
    {
        name = tungsten_plate_bob,
        subgroup = is_tungsten_casting,
        icon = "__reskins-angels__/graphics/icons/smelting/plates/angels-plate-tungsten.png",
        order = a
    },
    {
        name = tungsten_carbide_bob,
        subgroup = is_tungsten_chemistry,
        icon = "__TIMSABA-graphics__/graphics/icons/angels/metallurgy/tungsten/" .. tungsten_carbide_bob .. ".png",
        order = g
    },
    {
        name = lithium_bob,
        subgroup = is_lithium,
        icon = "__TIMSABA-graphics__/graphics/icons/angels/petrochem/lithium/" .. lithium_bob .. ".png",
        order = c
    }
})

TIMSABA.functions.create_recipes
({
    -- CHEMISTRY
    {
        name = tungsten_carbide_bob,
        categories = {angels_sintering_4},
        subgroup = is_tungsten_chemistry,
        order = g,
        energy_required = 8,
        ingredients =
        {
            {type = item, name = tungsten_powder, amount = 16},
            {type = item, name = carbon_angels, amount = 16}
        },
        results = {{type = item, name = tungsten_carbide_bob, amount = 16}},
        main_product = tungsten_carbide_bob
    },
    -- CASTING
    {
        name = lithium_bob,
        categories = {angels_electrolysis},
        subgroup = is_lithium,
        order = c,
        energy_required = 8,
        ingredients =
        {
            {type = item, name = lithium_chloride_angels, amount = 16},
            {type = item, name = electrode, amount = 1}
        },
        results =
        {
            {type = item, name = lithium_bob, amount = 16},
            {type = fluid, name = chlorine_angels, amount = 240},
            {type = item, name = electrode, amount = 1, shared_probability = {min = 0.0, max = 0.875}},
            {type = item, name = electrode_used, amount = 1, shared_probability = {min = 0.875, max = 1.0}}
        },
        main_product = lithium_bob
    }
})

if not data_technology[tech_copper_tungsten_processing] then
    data:extend
    ({
        {
            localised_name = {"technology-name.bob-tungsten-alloy-processing"},
            localised_description = {"technology-description.bob-tungsten-alloy-processing"},
            type = technology,
            name = tech_copper_tungsten_processing,
            icon = "__reskins-bobs__/graphics/technology/plates/plates/bob-tungsten-alloy-processing.png",
            icon_size = 256,
            prerequisites = {tech_tungsten_processing, tech_copper_smelting_2, utility_science_pack},
            effects =
            {
                {type = unlock_recipe, recipe = copper_tungsten_plate_bob},
                {type = unlock_recipe, recipe = copper_tungsten_pipe},
                {type = unlock_recipe, recipe = copper_tungsten_pipe_to_ground}
            },
            unit =
            {
                count = 64,
                ingredients =
                {
                    {automation_science_pack, 1},
                    {logistic_science_pack, 1},
                    {chemical_science_pack, 1},
                    {production_science_pack, 1},
                    {utility_science_pack, 1}
                },
                time = 32
            }
        }
    })
end