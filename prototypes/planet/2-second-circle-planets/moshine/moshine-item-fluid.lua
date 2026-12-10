if mods[moshine_mods] then
    local graphics_moshine = "__TIMSABA__/graphics/icons/moshine/"

    -- MOSHINE AIR
    moshine_air = "moshine-air"
    TIMSABA.functions.create_fluids
    ({
        {
            name = moshine_air,
            subgroup = is_moshine_air,
            icon = graphics_moshine .. moshine_air .. ".png",
            order = a,
            base_color = {r = 168 / 255, g = 109 / 255, b = 061 / 255},
            flow_color = {r = 180 / 255, g = 120 / 255, b = 070 / 255}
        }
    })
    TIMSABA.barreling.add_gas(moshine_air)

    local graphics_neodymium = "__TIMSABA__/graphics/icons/moshine/neodymium/"

    -- NEODYMIUM ITEM
    neodymium_ore = "neodymium-ore"
    neodymium_processed = "neodymium-processed"
    neodymium_pellet = "neodymium-pellet"
    neodymium_ingot = "neodymium-ingot"
    neodymium_chloride_III = "neodymium-chloride-III"
    neodymium_hydroxide_III = "neodymium-hydroxide-III"
    neodymium_oxide_III = "neodymium-oxide-III"
    TIMSABA.functions.create_items
    ({
        {
            localised_description = show_formula and {chemical_formula, "Nd"} or nil,
            name = neodymium_ore,
            subgroup = is_neodymium,
            icon = graphics_neodymium .. neodymium_ore .. ".png",
            pictures =
            {
                {filename = graphics_neodymium .. neodymium_ore .. "-1.png", width = 64, height = 64, scale = 0.5},
                {filename = graphics_neodymium .. neodymium_ore .. "-2.png", width = 64, height = 64, scale = 0.5},
                {filename = graphics_neodymium .. neodymium_ore .. "-3.png", width = 64, height = 64, scale = 0.5}
            },
            order = a
        },
        {
            localised_description = show_formula and {chemical_formula, "Nd"} or nil,
            name = neodymium_processed,
            subgroup = is_neodymium,
            icon = graphics_neodymium .. neodymium_processed .. ".png",
            order = b
        },
        {
            localised_description = show_formula and {chemical_formula, "Nd"} or nil,
            name = neodymium_pellet,
            subgroup = is_neodymium,
            icon = graphics_neodymium .. neodymium_pellet .. ".png",
            order = c
        },
        {
            localised_description = show_formula and {chemical_formula, "Nd"} or nil,
            name = neodymium_ingot,
            subgroup = is_neodymium,
            icon = graphics_neodymium .. neodymium_ingot .. ".png",
            pictures =
            {
                {filename = graphics_neodymium .. neodymium_ingot .. "-1.png", width = 64, height = 64, scale = 0.5},
                {filename = graphics_neodymium .. neodymium_ingot .. "-2.png", width = 64, height = 64, scale = 0.5},
                {filename = graphics_neodymium .. neodymium_ingot .. "-3.png", width = 64, height = 64, scale = 0.5},
                {filename = graphics_neodymium .. neodymium_ingot .. "-3.png", width = 64, height = 64, scale = 0.5},
                {filename = graphics_neodymium .. neodymium_ingot .. "-5.png", width = 64, height = 64, scale = 0.5},
                {filename = graphics_neodymium .. neodymium_ingot .. "-6.png", width = 64, height = 64, scale = 0.5},
                {filename = graphics_neodymium .. neodymium_ingot .. "-7.png", width = 64, height = 64, scale = 0.5},
                {filename = graphics_neodymium .. neodymium_ingot .. "-8.png", width = 64, height = 64, scale = 0.5}
            },
            order = d
        },
        -- CHEMISTRY
        {
            localised_description = show_formula and {chemical_formula, "NdCl[font=default-tiny-bold]3[/font]"} or nil,
            name = neodymium_chloride_III,
            subgroup = is_neodymium_chemistry,
            icon = graphics_neodymium .. neodymium_chloride_III .. ".png",
            order = a
        },
        {
            localised_description = show_formula and {chemical_formula, "Nd(OH)[font=default-tiny-bold]3[/font]"} or nil,
            name = neodymium_hydroxide_III,
            subgroup = is_neodymium_chemistry,
            icon = graphics_neodymium .. neodymium_hydroxide_III .. ".png",
            order = b
        },
        {
            localised_description = show_formula and {chemical_formula, "Nd[font=default-tiny-bold]2[/font]O[font=default-tiny-bold]3[/font]"} or nil,
            name = neodymium_oxide_III,
            subgroup = is_neodymium_chemistry,
            icon = graphics_neodymium .. neodymium_oxide_III .. ".png",
            order = c
        }
    })

    -- NEODYMIUM FLUID
    neodymium_iron_boron_molten = "neodymium-iron-boron-molten"
    TIMSABA.functions.create_fluids
    ({
        -- CASTING
        {
            localised_description = show_formula and {chemical_formula, "NdFeB"} or nil,
            name = neodymium_iron_boron_molten,
            subgroup = is_neodymium_casting,
            icon = graphics_neodymium .. neodymium_iron_boron_molten .. ".png",
            order = a,
            base_color = TIMSABA.functions.fluid_color("NdFeB"),
            flow_color = TIMSABA.functions.flow_color("NdFeB")
        }
    })

    -- CERIUM
    cerium_ore = "cerium-ore"
    TIMSABA.functions.create_items
    ({
        {
            localised_description = show_formula and {chemical_formula, "Ce"} or nil,
            name = cerium_ore,
            subgroup = is_cerium,
            icon = graphics_moshine .. cerium_ore .. ".png",
            pictures =
            {
                {filename = graphics_moshine .. cerium_ore .. "-1.png", width = 64, height = 64, scale = 0.5},
                {filename = graphics_moshine .. cerium_ore .. "-2.png", width = 64, height = 64, scale = 0.5},
                {filename = graphics_moshine .. cerium_ore .. "-3.png", width = 64, height = 64, scale = 0.5}
            },
            order = a
        }
    })

    -- PROMETHIUM
    promethium_ore = "promethium-ore"
    TIMSABA.functions.create_items
    ({
        {
            localised_description = show_formula and {chemical_formula, "Pm"} or nil,
            name = promethium_ore,
            subgroup = is_promethium,
            icon = graphics_moshine .. promethium_ore .. ".png",
            pictures =
            {
                {filename = graphics_moshine .. promethium_ore .. "-1.png", width = 64, height = 64, scale = 0.5},
                {filename = graphics_moshine .. promethium_ore .. "-2.png", width = 64, height = 64, scale = 0.5},
                {filename = graphics_moshine .. promethium_ore .. "-3.png", width = 64, height = 64, scale = 0.5}
            },
            order = a
        }
    })

    -- BARITE
    barite = "barite"
    barium_sulfate = "barium-sulfate"
    TIMSABA.functions.create_items
    ({
        {
            localised_description = show_formula and {chemical_formula, "(Ba,Ca,Pb)SO[font=default-tiny-bold]4[/font]"} or nil,
            name = barite,
            subgroup = is_barium,
            icon = graphics_moshine .. barite .. ".png",
            order = a
        },
        {
            localised_description = show_formula and {chemical_formula, "BaSO[font=default-tiny-bold]4[/font]"} or nil,
            name = barium_sulfate,
            subgroup = is_barium,
            icon = graphics_moshine .. barium_sulfate .. ".png",
            order = b
        }
    })

    -- BIOTITE MICA
    biotite_mica = "biotite-mica"
    TIMSABA.functions.create_items
    ({
        {
            localised_description = show_formula and {chemical_formula, "K(Mg,Fe)[font=default-tiny-bold]3[/font][AlSi[font=default-tiny-bold]3[/font]O[font=default-tiny-bold]10[/font]](OH,F)[font=default-tiny-bold]2[/font]"} or nil,
            name = biotite_mica,
            subgroup = is_biotite_mica,
            icon = graphics_moshine .. biotite_mica .. ".png",
            order = a
        }
    })

    -- SMELTING ITEM 
    iron_oxide_II = "iron-oxide-II"
    lead_sulfate_II = "lead-sulfate-II"
    TIMSABA.functions.create_items
    ({
        -- IRON CHEMISTRY
        {
            localised_description = show_formula and {chemical_formula, "FeO"} or nil,
            name = iron_oxide_II,
            subgroup = is_iron_chemistry,
            icon = graphics_moshine .. iron_oxide_II .. ".png",
            order = i
        },
        -- LEAD CHEMISTRY
        {
            localised_description = show_formula and {chemical_formula, "PbSO[font=default-tiny-bold]4[/font]"} or nil,
            name = lead_sulfate_II,
            subgroup = is_lead_chemistry,
            icon = graphics_moshine .. lead_sulfate_II .. ".png",
            order = g
        }
    })

    -- WATER TREATMENT (Phosphoric Waste Water)
    water_orange_waste = "water-orange-waste"
    TIMSABA.functions.create_fluids
    ({
        {
            localised_description = show_formula and {chemical_formula, "H[font=default-tiny-bold]2[/font]O(Ca[font=default-tiny-bold]3[/font](PO[font=default-tiny-bold]4[/font])[font=default-tiny-bold]2[/font])"} or nil,
            name = water_orange_waste,
            subgroup = is_water_cleaning_fluid,
            icon = graphics_moshine .. water_orange_waste .. ".png",
            order = e,
            base_color = TIMSABA.functions.fluid_color("WpPOWp"),
            flow_color = TIMSABA.functions.flow_color("WpPOWp")
        }
    })
    TIMSABA.barreling.add_simple_fluid(water_orange_waste)

    -- CHEMISTRY ITEM
    boron = "boron"
    potassium_oxide = "potassium-oxide"
    red_phosphorus = "red-phosphorus"
    phosphorus_oxide_V = "phosphorus-oxide-V"
    TIMSABA.functions.create_items
    ({
        -- BORON
        {
            localised_description = show_formula and {chemical_formula, "B"} or nil,
            name = boron,
            subgroup = is_boron,
            icon = graphics_moshine .. boron .. ".png",
            order = c
        },
        -- POTASSIUM
        {
            localised_description = show_formula and {chemical_formula, "K[font=default-tiny-bold]2[/font]O"} or nil,
            name = potassium_oxide,
            subgroup = is_potassium,
            icon = graphics_moshine .. potassium_oxide .. ".png",
            order = j
        },
        -- PHOSPHORUS
        {
            localised_description = show_formula and {chemical_formula, "P"} or nil,
            name = red_phosphorus,
            subgroup = is_phosphorus,
            icon = graphics_moshine .. red_phosphorus .. ".png",
            order = c
        },
        {
            localised_description = show_formula and {chemical_formula, "P[font=default-tiny-bold]4[/font]O[font=default-tiny-bold]10[/font]"} or nil,
            name = phosphorus_oxide_V,
            subgroup = is_phosphorus,
            icon = graphics_moshine .. phosphorus_oxide_V .. ".png",
            order = e
        }
    })

    -- CHEMISTRY FLUID
    red_phosphorus_gas = "red-phosphorus-gas"
    TIMSABA.functions.create_fluids
    ({
        {
            localised_description = show_formula and {chemical_formula, "P"} or nil,
            name = red_phosphorus_gas,
            subgroup = is_phosphorus_fluid,
            icon = graphics_moshine .. red_phosphorus_gas .. ".png",
            order = b,
            base_color = TIMSABA.functions.fluid_color("PPP"),
            flow_color = TIMSABA.functions.flow_color("PPP")
        },
    })
end