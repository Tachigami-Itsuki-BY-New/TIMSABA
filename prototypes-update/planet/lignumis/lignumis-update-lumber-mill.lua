if mods[lignumis_mods] then
    if mods[muluna_mods] then
        local lumber_mill_png = "__TIMSABA-graphics__/graphics/icons/muluna/lumber-mill.png"

        local lignumis_png = "__lignumis-assets__/graphics/icons/lignumis.png"
        data_item[lumber_mill_lignumis].icon = nil
        data_item[lumber_mill_lignumis].icon_size = nil
        data_item[lumber_mill_lignumis].icons =
        {
            {icon = lumber_mill_png, icon_size = 64, scale = 0.5},
            {icon = lignumis_png, icon_size = 64, scale = 0.25, shift = {8,-8}}
        }
        data_recipe[lumber_mill_lignumis].icon = nil
        data_recipe[lumber_mill_lignumis].icon_size = nil
        data_recipe[lumber_mill_lignumis].icons =
        {
            {icon = lumber_mill_png, icon_size = 64, scale = 0.5},
            {icon = lignumis_png, icon_size = 64, scale = 0.25, shift = {8,-8}}
        }
        data_assembling[lumber_mill_lignumis].icon = nil
        data_assembling[lumber_mill_lignumis].icon_size = nil
        data_assembling[lumber_mill_lignumis].icons =
        {
            {icon = lumber_mill_png, icon_size = 64, scale = 0.5},
            {icon = lignumis_png, icon_size = 64, scale = 0.25, shift = {8,-8}}
        }

        local muluna_png = "__muluna-graphics__/graphics/moon-icon-mipped.png"
        data_item[lumber_mill_muluna].icon = nil
        data_item[lumber_mill_muluna].icon_size = nil
        data_item[lumber_mill_muluna].icons =
        {
            {icon = lumber_mill_png, icon_size = 64, scale = 0.5},
            {icon = muluna_png, icon_size = 64, scale = 0.25, shift = {8,-8}}
        }
        data_recipe[lumber_mill_muluna].icon = nil
        data_recipe[lumber_mill_muluna].icon_size = nil
        data_recipe[lumber_mill_muluna].icons =
        {
            {icon = lumber_mill_png, icon_size = 64, scale = 0.5},
            {icon = muluna_png, icon_size = 64, scale = 0.25, shift = {8,-8}}
        }
        data_assembling[lumber_mill_muluna].icon = nil
        data_assembling[lumber_mill_muluna].icon_size = nil
        data_assembling[lumber_mill_muluna].icons =
        {
            {icon = lumber_mill_png, icon_size = 64, scale = 0.5},
            {icon = muluna_png, icon_size = 64, scale = 0.25, shift = {8,-8}}
        }
        data_assembling[lumber_mill_muluna].working_sound = util.table.deepcopy(data_assembling[lumber_mill_lignumis].working_sound)
    end
    data_assembling[lumber_mill_lignumis].energy_source =
    {
        type = electric,
        usage_priority = secondary_input,
        emissions_per_minute = {pollution = 0},
        drain = 60 .. kW
    }
    data_assembling[lumber_mill_lignumis].icon_draw_specification = {shift = {0, -0.3}}
    data_assembling[lumber_mill_lignumis].collision_box = {{-2.2, -2.2}, {2.2, 2.2}}
    data_assembling[lumber_mill_lignumis].selection_box = {{-2.5, -2.5}, {2.5, 2.5}}
    data_assembling[lumber_mill_lignumis].alert_icon_shift = util.by_pixel(0, -12)
    data_assembling[lumber_mill_lignumis].graphics_set =
    {
        animation =
        {
            layers =
            {
                {
                    filename = "__TIMSABA-graphics__/graphics/entity/lumber-mill/lumber-mill-hr-shadow.png",
                    priority = high,
                    width = 660,
                    height = 700,
                    frame_count = 1,
                    repeat_count = 80,
                    shift = util.by_pixel(15, 2),
                    scale = 0.3125,
                    draw_as_shadow = false
                },
                {
                    filenames = {"__TIMSABA-graphics__/graphics/entity/lumber-mill/lumber-mill-hr-animation-1.png", "__TIMSABA-graphics__/graphics/entity/lumber-mill/lumber-mill-hr-animation-2.png"},
                    priority = high,
                    width = 525,
                    height = 557,
                    frame_count = 80,
                    line_length = 8,
                    lines_per_file = 8,
                    shift = util.by_pixel(0, 2),
                    scale = 0.3125
                },
                {
                    filenames = {"__TIMSABA-graphics__/graphics/entity/lumber-mill/lumber-mill-hr-emission-1.png", "__TIMSABA-graphics__/graphics/entity/lumber-mill/lumber-mill-hr-emission-2.png"},
                    priority = high,
                    width = 525,
                    height = 557,
                    frame_count = 80,
                    line_length = 8,
                    lines_per_file = 8,
                    shift = util.by_pixel(0, 2),
                    scale = 0.3125,
                    draw_as_glow = true
                }
            }
        }
    }
end