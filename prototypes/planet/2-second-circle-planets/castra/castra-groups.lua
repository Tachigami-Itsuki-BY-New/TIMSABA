if mods[castra_mods] then
    local ig_castra = "castra"
    data:extend
    ({
        {
            type = item_group,
            name = ig_castra,
            order = data_planet[planet_castra].order,
            icon = "__TIMSABA-graphics__/graphics/icons/castra/castra-planet.png",
            icon_size = 128
        }
    })

    is_castra_air = "is-castra-air"
    is_gunpowder = "is-gunpowder"
    is_millerite = "is-millerite"
    is_castra_nickel = "is-castra-nickel"
    is_castra_recipe = "is-castra-recipe"
    is_castra_logistic = "is-castra-logistic"
    is_castra_building = "is-castra-building"
    is_castra_war = "is-castra-war"
    TIMSABA.functions.create_subgroups(ig_castra,
    {
        {name = is_castra_air,      order = a},
        {name = is_gunpowder,       order = b},
        {name = is_millerite,       order = c},
        {name = is_castra_nickel,   order = c_a},
        {name = is_castra_recipe,   order = d},
        {name = is_castra_logistic, order = e},
        {name = is_castra_building, order = f},
        {name = is_castra_war,      order = g}
    })
end