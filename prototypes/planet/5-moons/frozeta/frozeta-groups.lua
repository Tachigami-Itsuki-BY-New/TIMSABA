if mods[secretas_frozeta_mods] then
    ig_frozeta = "frozeta"
    data:extend
    ({
        {
            type = item_group,
            name = ig_frozeta,
            order = data_planet[planet_frozeta].order,
            icon = "__TIMSABA-graphics__/graphics/icons/frozeta/frozeta-planet.png",
            icon_size = 128
        }
    })

    is_frozeta_air = "is-frozeta-air"
    is_frozeta_recipe = "is-frozeta-recipe"
    is_gallite = "is-gallite"
    is_sylvanite = "is-sylvanite"
    is_frozeta_building = "is-frozeta-building"
    TIMSABA.functions.create_subgroups(ig_frozeta,
    {
        {name = is_frozeta_air,      order = a},
        {name = is_frozeta_recipe,   order = b},
        {name = is_gallite,          order = c},
        {name = is_sylvanite,        order = d},
        {name = is_frozeta_building, order = j}
    })
end