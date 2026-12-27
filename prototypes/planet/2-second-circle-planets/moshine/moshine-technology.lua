if mods[moshine_mods] then
    planet_discovery_moshine = "planet-discovery-moshine"
    tech_magnet_moshine = "moshine-tech-magnet"
    tech_machine_learning = "moshine-tech-data-processor"

    -- MONAZITE
    local graphics_monazite_tech = "__TIMSABA-graphics__/graphics/icons/moshine/technology/monazite-processing.png"
    tech_monazite_processing_1 = "monazite-processing-1"
    tech_monazite_processing_2 = "monazite-processing-2"
    tech_monazite_processing_3 = "monazite-processing-3"
    tech_monazite_processing_4 = "monazite-processing-4"
    data:extend
    ({
        {
            localised_name = {"technology-name." .. tech_monazite_processing_1},
            localised_description = {"technology-description.angels-ore-crushing"},
            type = technology,
            name = tech_monazite_processing_1,
            icon = graphics_monazite_tech,
            icon_size = 256,
            prerequisites = {planet_discovery_moshine, tech_advanced_ore_refining_5},
            effects =
            {
                {type = unlock_recipe, recipe = monazite_ore .. _sorting},
                {type = unlock_recipe, recipe = monazite_crushed},
                {type = unlock_recipe, recipe = monazite_crushed .. _sorting}
            },
            research_trigger = {type = craft_item, item = monazite_ore}
        },
        {
            localised_name = {"technology-name." .. tech_monazite_processing_2},
            localised_description = {"technology-description.angels-ore-floatation"},
            type = technology,
            name = tech_monazite_processing_2,
            icon = graphics_monazite_tech,
            icon_size = 256,
            prerequisites = {tech_machine_learning, tech_monazite_processing_1},
            effects =
            {
                {type = unlock_recipe, recipe = monazite_chunks},
                {type = unlock_recipe, recipe = monazite_chunks .. _sorting}
            },
            unit =
            {
                count = 200,
                ingredients =
                {
                    {automation_science_pack, 1},
                    {logistic_science_pack, 1},
                    {chemical_science_pack, 1},
                    {production_science_pack, 1},
                    {utility_science_pack, 1},
                    {space_science_pack, 1},
                    {metallurgic_science_pack, 1},
                    {electromagnetic_science_pack, 1}
                },
                time = 30
            }
        },
        {
            localised_name = {"technology-name." .. tech_monazite_processing_3},
            localised_description = {"technology-description.angels-ore-leaching"},
            type = technology,
            name = tech_monazite_processing_3,
            icon = graphics_monazite_tech,
            icon_size = 256,
            prerequisites = {cryogenic_science_pack, tech_monazite_processing_2},
            effects =
            {
                {type = unlock_recipe, recipe = monazite_crystals},
                {type = unlock_recipe, recipe = monazite_crystals .. _sorting}
            },
            unit =
            {
                count = 200,
                ingredients =
                {
                    {automation_science_pack, 1},
                    {logistic_science_pack, 1},
                    {chemical_science_pack, 1},
                    {production_science_pack, 1},
                    {utility_science_pack, 1},
                    {space_science_pack, 1},
                    {metallurgic_science_pack, 1},
                    {agricultural_science_pack, 1},
                    {electromagnetic_science_pack, 1},
                    {cryogenic_science_pack, 1}
                },
                time = 30
            }
        },
        {
            localised_name = {"technology-name." .. tech_monazite_processing_4},
            localised_description = {"technology-description.angels-ore-refining"},
            type = technology,
            name = tech_monazite_processing_4,
            icon = graphics_monazite_tech,
            icon_size = 256,
            prerequisites = {tech_monazite_processing_3},
            effects =
            {
                {type = unlock_recipe, recipe = monazite_purified},
                {type = unlock_recipe, recipe = monazite_purified .. _sorting}
            },
            unit =
            {
                count = 200,
                ingredients =
                {
                    {automation_science_pack, 1},
                    {logistic_science_pack, 1},
                    {chemical_science_pack, 1},
                    {production_science_pack, 1},
                    {utility_science_pack, 1},
                    {space_science_pack, 1},
                    {metallurgic_science_pack, 1},
                    {agricultural_science_pack, 1},
                    {electromagnetic_science_pack, 1},
                    {cryogenic_science_pack, 1}
                },
                time = 30
            }
        }
    })

    -- AESCHYNITE
    local graphics_aeschynite_tech = "__TIMSABA-graphics__/graphics/icons/moshine/technology/aeschynite-processing.png"
    tech_aeschynite_processing_1 = "aeschynite-processing-1"
    tech_aeschynite_processing_2 = "aeschynite-processing-2"
    tech_aeschynite_processing_3 = "aeschynite-processing-3"
    tech_aeschynite_processing_4 = "aeschynite-processing-4"
    data:extend
    ({
        {
            localised_name = {"technology-name." .. tech_aeschynite_processing_1},
            localised_description = {"technology-description.angels-ore-crushing"},
            type = technology,
            name = tech_aeschynite_processing_1,
            icon = graphics_aeschynite_tech,
            icon_size = 256,
            prerequisites = {planet_discovery_moshine, tech_advanced_ore_refining_5},
            effects =
            {
                {type = unlock_recipe, recipe = aeschynite_ore .. _sorting},
                {type = unlock_recipe, recipe = aeschynite_crushed},
                {type = unlock_recipe, recipe = aeschynite_crushed .. _sorting}
            },
            research_trigger = {type = craft_item, item = aeschynite_ore}
        },
        {
            localised_name = {"technology-name." .. tech_aeschynite_processing_2},
            localised_description = {"technology-description.angels-ore-floatation"},
            type = technology,
            name = tech_aeschynite_processing_2,
            icon = graphics_aeschynite_tech,
            icon_size = 256,
            prerequisites = {tech_machine_learning, tech_aeschynite_processing_1},
            effects =
            {
                {type = unlock_recipe, recipe = aeschynite_chunks},
                {type = unlock_recipe, recipe = aeschynite_chunks .. _sorting}
            },
            unit =
            {
                count = 200,
                ingredients =
                {
                    {automation_science_pack, 1},
                    {logistic_science_pack, 1},
                    {chemical_science_pack, 1},
                    {production_science_pack, 1},
                    {utility_science_pack, 1},
                    {space_science_pack, 1},
                    {metallurgic_science_pack, 1},
                    {electromagnetic_science_pack, 1}
                },
                time = 30
            }
        },
        {
            localised_name = {"technology-name." .. tech_aeschynite_processing_3},
            localised_description = {"technology-description.angels-ore-leaching"},
            type = technology,
            name = tech_aeschynite_processing_3,
            icon = graphics_aeschynite_tech,
            icon_size = 256,
            prerequisites = {cryogenic_science_pack, tech_aeschynite_processing_2},
            effects =
            {
                {type = unlock_recipe, recipe = aeschynite_crystals},
                {type = unlock_recipe, recipe = aeschynite_crystals .. _sorting}
            },
            unit =
            {
                count = 200,
                ingredients =
                {
                    {automation_science_pack, 1},
                    {logistic_science_pack, 1},
                    {chemical_science_pack, 1},
                    {production_science_pack, 1},
                    {utility_science_pack, 1},
                    {space_science_pack, 1},
                    {metallurgic_science_pack, 1},
                    {agricultural_science_pack, 1},
                    {electromagnetic_science_pack, 1},
                    {cryogenic_science_pack, 1}
                },
                time = 30
            }
        },
        {
            localised_name = {"technology-name." .. tech_aeschynite_processing_4},
            localised_description = {"technology-description.angels-ore-refining"},
            type = technology,
            name = tech_aeschynite_processing_4,
            icon = graphics_aeschynite_tech,
            icon_size = 256,
            prerequisites = {tech_aeschynite_processing_3},
            effects =
            {
                {type = unlock_recipe, recipe = aeschynite_purified},
                {type = unlock_recipe, recipe = aeschynite_purified .. _sorting}
            },
            unit =
            {
                count = 200,
                ingredients =
                {
                    {automation_science_pack, 1},
                    {logistic_science_pack, 1},
                    {chemical_science_pack, 1},
                    {production_science_pack, 1},
                    {utility_science_pack, 1},
                    {space_science_pack, 1},
                    {metallurgic_science_pack, 1},
                    {agricultural_science_pack, 1},
                    {electromagnetic_science_pack, 1},
                    {cryogenic_science_pack, 1}
                },
                time = 30
            }
        }
    })

    -- NEODYMIUM
    local graphics_neodymium_smelting_tech = "__TIMSABA-graphics__/graphics/icons/moshine/neodymium/technology/smelting-neodymium-tech.png"
    tech_neodymium_smelting_1 = "neodymium-smelting-1"
    local tech_neodymium_smelting_2 = "neodymium-smelting-2"
    tech_neodymium_smelting_3 = "neodymium-smelting-3"
    tech_boron_processing_2 = "boron-processing-2"
    tech_phosphorus_processing_2 = "phosphorus-processing-2"
    tech_phosphorus_processing_3 = "phosphorus-processing-3"
    data:extend
    ({
        {
            localised_name = {"technology-name." .. tech_neodymium_smelting_1},
            localised_description = {"technology-description." .. tech_neodymium_smelting_1},
            type = technology,
            name = tech_neodymium_smelting_1,
            icon = graphics_neodymium_smelting_tech,
            icon_size = 256,
            prerequisites = {tech_monazite_processing_1, tech_aeschynite_processing_1},
            effects =
            {
                {type = unlock_recipe, recipe = neodymium_chloride_III},
                {type = unlock_recipe, recipe = neodymium_ingot}
            },
            unit =
            {
                count = 200,
                ingredients =
                {
                    {automation_science_pack, 1},
                    {logistic_science_pack, 1},
                    {chemical_science_pack, 1},
                    {production_science_pack, 1},
                    {utility_science_pack, 1},
                    {space_science_pack, 1},
                    {electromagnetic_science_pack, 1},
                    {metallurgic_science_pack, 1}
                },
                time = 30
            }
        },
        {
            localised_name = {"technology-name." .. tech_neodymium_smelting_2},
            localised_description = {"technology-description." .. tech_neodymium_smelting_2},
            type = technology,
            name = tech_neodymium_smelting_2,
            icon = graphics_neodymium_smelting_tech,
            icon_size = 256,
            prerequisites = {tech_monazite_processing_2, tech_aeschynite_processing_2, tech_neodymium_smelting_1, tech_chlorine_processing_5},
            effects =
            {
                {type = unlock_recipe, recipe = neodymium_processed},
                {type = unlock_recipe, recipe = neodymium_hydroxide_III},
                {type = unlock_recipe, recipe = neodymium_oxide_III},
                {type = unlock_recipe, recipe = neodymium_ingot_2}
            },
            unit =
            {
                count = 200,
                ingredients =
                {
                    {automation_science_pack, 1},
                    {logistic_science_pack, 1},
                    {chemical_science_pack, 1},
                    {production_science_pack, 1},
                    {utility_science_pack, 1},
                    {space_science_pack, 1},
                    {metallurgic_science_pack, 1},
                    {electromagnetic_science_pack, 1}
                },
                time = 30
            }
        },
        {
            localised_name = {"technology-name." .. tech_neodymium_smelting_3},
            localised_description = {"technology-description." .. tech_neodymium_smelting_3},
            type = technology,
            name = tech_neodymium_smelting_3,
            icon = graphics_neodymium_smelting_tech,
            icon_size = 256,
            prerequisites = {tech_monazite_processing_3, tech_aeschynite_processing_3, tech_neodymium_smelting_2},
            effects =
            {
                {type = unlock_recipe, recipe = neodymium_pellet},
                {type = unlock_recipe, recipe = neodymium_oxide_III_2}
            },
            unit =
            {
                count = 200,
                ingredients =
                {
                    {automation_science_pack, 1},
                    {logistic_science_pack, 1},
                    {chemical_science_pack, 1},
                    {production_science_pack, 1},
                    {utility_science_pack, 1},
                    {space_science_pack, 1},
                    {metallurgic_science_pack, 1},
                    {electromagnetic_science_pack, 1},
                    {cryogenic_science_pack, 1}
                },
                time = 30
            }
        },
        {
            type = technology,
            name = tech_boron_processing_2,
            icons = TIMSABA.functions.create_gas_tech_icon("BBB"),
            prerequisites = {tech_boron_processing_1, planet_discovery_moshine},
            effects =
            {
                {type = unlock_recipe, recipe = boron_oxide_III},
                {type = unlock_recipe, recipe = boron}
            },
            unit =
            {
                count = 100,
                ingredients =
                {
                    {automation_science_pack, 1},
                    {logistic_science_pack, 1},
                    {chemical_science_pack, 1},
                    {production_science_pack, 1},
                    {utility_science_pack, 1},
                    {space_science_pack, 1},
                    {metallurgic_science_pack, 1},
                    {electromagnetic_science_pack, 1}
                },
                time = 30
            }
        },
        {
            type = technology,
            name = tech_phosphorus_processing_2,
            icons = TIMSABA.functions.create_gas_tech_icon("PPP"),
            prerequisites = {tech_phosphorus_processing_1, tech_monazite_processing_2},
            effects =
            {
                {type = unlock_recipe, recipe = water_orange_waste_purification},
                {type = unlock_recipe, recipe = orthophosphoric_acid_2}
            },
            unit =
            {
                count = 100,
                ingredients =
                {
                    {automation_science_pack, 1},
                    {logistic_science_pack, 1},
                    {chemical_science_pack, 1},
                    {production_science_pack, 1},
                    {utility_science_pack, 1},
                    {space_science_pack, 1},
                    {metallurgic_science_pack, 1},
                    {electromagnetic_science_pack, 1}
                },
                time = 30
            }
        },
        {
            type = technology,
            name = tech_phosphorus_processing_3,
            icons = TIMSABA.functions.create_gas_tech_icon("PPP"),
            prerequisites = {tech_phosphorus_processing_2, cryogenic_science_pack},
            effects =
            {
                {type = unlock_recipe, recipe = red_phosphorus_gas},
                {type = unlock_recipe, recipe = red_phosphorus},
                {type = unlock_recipe, recipe = phosphorus_oxide_V},
                {type = unlock_recipe, recipe = orthophosphoric_acid_3}
            },
            unit =
            {
                count = 200,
                ingredients =
                {
                    {automation_science_pack, 1},
                    {logistic_science_pack, 1},
                    {chemical_science_pack, 1},
                    {production_science_pack, 1},
                    {utility_science_pack, 1},
                    {space_science_pack, 1},
                    {metallurgic_science_pack, 1},
                    {agricultural_science_pack, 1},
                    {electromagnetic_science_pack, 1},
                    {cryogenic_science_pack, 1}
                },
                time = 30
            }
        }
    })

    table.insert(data_technology[tech_monazite_processing_3].prerequisites, tech_phosphorus_processing_2)
end