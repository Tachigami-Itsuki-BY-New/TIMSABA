-- BOBS LOGISTICS
-- BETLS
function bobmods.logistics.belt_speed(level)
    return level * settings.startup[setting_bobmods_logistics_beltspeedperlevel].value / 480
end

function bobmods.logistics.set_belt_speed(type, belt, level)
    if data.raw[type][belt] then
        data.raw[type][belt].speed = bobmods.logistics.belt_speed(level)
    end
end

function bobmods.logistics.belt_distance(level)
    return ((level - 1) * settings.startup[setting_bobmods_logistics_beltperlevel].value) + settings.startup[setting_bobmods_logistics_beltstarting].value
end

function bobmods.logistics.set_belt_distance(belt, level)
    if data_underground_belt[belt] then
        data_underground_belt[belt].max_distance = bobmods.logistics.belt_distance(level)
    end
end

if settings.startup[setting_bobmods_logistics_beltoverhaulspeed].value then
    if settings.startup[setting_bobmods_logistics_beltoverhaul].value then
        bobmods.logistics.set_belt_speed(splitter,         wood_splitter,         0.5)
        bobmods.logistics.set_belt_speed(transport_belt,   wood_transport_belt,   0.5)
        bobmods.logistics.set_belt_speed(underground_belt, wood_underground_belt, 0.5)

        bobmods.logistics.set_belt_speed(splitter,         T0_splitter,         1)
        bobmods.logistics.set_belt_speed(transport_belt,   T0_transport_belt,   1)
        bobmods.logistics.set_belt_speed(underground_belt, T0_underground_belt, 1)

        bobmods.logistics.set_belt_speed(splitter,         T1_splitter,         2)
        bobmods.logistics.set_belt_speed(transport_belt,   T1_transport_belt,   2)
        bobmods.logistics.set_belt_speed(underground_belt, T1_underground_belt, 2)

        bobmods.logistics.set_belt_speed(splitter,         T2_splitter,         3)
        bobmods.logistics.set_belt_speed(transport_belt,   T2_transport_belt,   3)
        bobmods.logistics.set_belt_speed(underground_belt, T2_underground_belt, 3)

        bobmods.logistics.set_belt_speed(splitter,         T3_splitter,         4)
        bobmods.logistics.set_belt_speed(transport_belt,   T3_transport_belt,   4)
        bobmods.logistics.set_belt_speed(underground_belt, T3_underground_belt, 4)

        bobmods.logistics.set_belt_speed(splitter,         military_splitter_mods,         4)
        bobmods.logistics.set_belt_speed(transport_belt,   military_transport_belt_mods,   4)
        bobmods.logistics.set_belt_speed(underground_belt, military_underground_belt_mods, 4)

        bobmods.logistics.set_belt_speed(splitter,         T4_splitter,         5)
        bobmods.logistics.set_belt_speed(transport_belt,   T4_transport_belt,   5)
        bobmods.logistics.set_belt_speed(underground_belt, T4_underground_belt, 5)

        bobmods.logistics.set_belt_speed(splitter,         T5_splitter,         6)
        bobmods.logistics.set_belt_speed(transport_belt,   T5_transport_belt,   6)
        bobmods.logistics.set_belt_speed(underground_belt, T5_underground_belt, 6)

        bobmods.logistics.set_belt_speed(splitter,         vulcanus_splitter,         7)
        bobmods.logistics.set_belt_speed(transport_belt,   vulcanus_transport_belt,   7)
        bobmods.logistics.set_belt_speed(underground_belt, vulcanus_underground_belt, 7)

        bobmods.logistics.set_belt_speed(splitter,         space_splitter,         8)
        bobmods.logistics.set_belt_speed(transport_belt,   space_transport_belt,   8)
        bobmods.logistics.set_belt_speed(underground_belt, space_underground_belt, 8)

        bobmods.logistics.set_belt_speed(splitter,         hyper_splitter_arig,         9)
        bobmods.logistics.set_belt_speed(transport_belt,   hyper_transport_belt_arig,   9)
        bobmods.logistics.set_belt_speed(underground_belt, hyper_underground_belt_arig, 9)
    else
        bobmods.logistics.set_belt_speed(splitter,         wood_splitter,         0.5)
        bobmods.logistics.set_belt_speed(transport_belt,   wood_transport_belt,   0.5)
        bobmods.logistics.set_belt_speed(underground_belt, wood_underground_belt, 0.5)

        bobmods.logistics.set_belt_speed(splitter,         T1_splitter,         1)
        bobmods.logistics.set_belt_speed(transport_belt,   T1_transport_belt,   1)
        bobmods.logistics.set_belt_speed(underground_belt, T1_underground_belt, 1)

        bobmods.logistics.set_belt_speed(splitter,         T2_splitter,         2)
        bobmods.logistics.set_belt_speed(transport_belt,   T2_transport_belt,   2)
        bobmods.logistics.set_belt_speed(underground_belt, T2_underground_belt, 2)

        bobmods.logistics.set_belt_speed(splitter,         T3_splitter,         3)
        bobmods.logistics.set_belt_speed(transport_belt,   T3_transport_belt,   3)
        bobmods.logistics.set_belt_speed(underground_belt, T3_underground_belt, 3)

        bobmods.logistics.set_belt_speed(splitter,         military_splitter_mods,         3)
        bobmods.logistics.set_belt_speed(transport_belt,   military_transport_belt_mods,   3)
        bobmods.logistics.set_belt_speed(underground_belt, military_underground_belt_mods, 3)

        bobmods.logistics.set_belt_speed(splitter,         T4_splitter,         4)
        bobmods.logistics.set_belt_speed(transport_belt,   T4_transport_belt,   4)
        bobmods.logistics.set_belt_speed(underground_belt, T4_underground_belt, 4)

        bobmods.logistics.set_belt_speed(splitter,         T5_splitter,         5)
        bobmods.logistics.set_belt_speed(transport_belt,   T5_transport_belt,   5)
        bobmods.logistics.set_belt_speed(underground_belt, T5_underground_belt, 5)

        bobmods.logistics.set_belt_speed(splitter,         vulcanus_splitter,         6)
        bobmods.logistics.set_belt_speed(transport_belt,   vulcanus_transport_belt,   6)
        bobmods.logistics.set_belt_speed(underground_belt, vulcanus_underground_belt, 6)

        bobmods.logistics.set_belt_speed(splitter,         space_splitter,         7)
        bobmods.logistics.set_belt_speed(transport_belt,   space_transport_belt,   7)
        bobmods.logistics.set_belt_speed(underground_belt, space_underground_belt, 7)

        bobmods.logistics.set_belt_speed(splitter,         hyper_splitter_arig,         8)
        bobmods.logistics.set_belt_speed(transport_belt,   hyper_transport_belt_arig,   8)
        bobmods.logistics.set_belt_speed(underground_belt, hyper_underground_belt_arig, 8)
    end
end

if settings.startup[setting_rebalance_belts_and_pipes].value then
    local function set_belt_distance(underground_belt)
        if data_underground_belt[underground_belt] then
            data_underground_belt[underground_belt].max_distance = 16
        end
    end
    set_belt_distance(wood_underground_belt)
    set_belt_distance(T0_underground_belt)
    set_belt_distance(T1_underground_belt)
    set_belt_distance(T2_underground_belt)
    set_belt_distance(T3_underground_belt)
    set_belt_distance(military_underground_belt_mods)
    set_belt_distance(T4_underground_belt)
    set_belt_distance(T5_underground_belt)
    set_belt_distance(vulcanus_underground_belt)
    set_belt_distance(hyper_underground_belt_arig)
    set_belt_distance(space_underground_belt)
else
    if settings.startup[setting_bobmods_logistics_ugdistanceoverhaul].value then
        if settings.startup[setting_bobmods_logistics_beltoverhaul].value then
            bobmods.logistics.set_belt_distance(wood_underground_belt,        0.5)
            bobmods.logistics.set_belt_distance(T0_underground_belt,            1)
            bobmods.logistics.set_belt_distance(T1_underground_belt,            2)
            bobmods.logistics.set_belt_distance(T2_underground_belt,            3)
            bobmods.logistics.set_belt_distance(T3_underground_belt,            4)
            bobmods.logistics.set_belt_distance(military_underground_belt_mods, 4)
            bobmods.logistics.set_belt_distance(T4_underground_belt,            5)
            bobmods.logistics.set_belt_distance(T5_underground_belt,            6)
            bobmods.logistics.set_belt_distance(vulcanus_underground_belt,      7)
            bobmods.logistics.set_belt_distance(hyper_underground_belt_arig,    8)
            bobmods.logistics.set_belt_distance(space_underground_belt,         9)
        else
            bobmods.logistics.set_belt_distance(wood_underground_belt,        0.5)
            bobmods.logistics.set_belt_distance(T1_underground_belt,            1)
            bobmods.logistics.set_belt_distance(T2_underground_belt,            2)
            bobmods.logistics.set_belt_distance(T3_underground_belt,            3)
            bobmods.logistics.set_belt_distance(military_underground_belt_mods, 3)
            bobmods.logistics.set_belt_distance(T4_underground_belt,            4)
            bobmods.logistics.set_belt_distance(T5_underground_belt,            5)
            bobmods.logistics.set_belt_distance(vulcanus_underground_belt,      6)
            bobmods.logistics.set_belt_distance(hyper_underground_belt_arig,    7)
            bobmods.logistics.set_belt_distance(space_underground_belt,         8)
        end
    else
        local function set_belt_distance(underground_belt, tier)
            if data_underground_belt[underground_belt] then
                data_underground_belt[underground_belt].max_distance = (5 * tier)
            end
        end
        if settings.startup[setting_bobmods_logistics_beltoverhaul].value then
            set_belt_distance(wood_underground_belt,          1)
            set_belt_distance(T0_underground_belt,            1)
            set_belt_distance(T1_underground_belt,            2)
            set_belt_distance(T2_underground_belt,            3)
            set_belt_distance(T3_underground_belt,            4)
            set_belt_distance(military_underground_belt_mods, 4)
            set_belt_distance(T4_underground_belt,            5)
            set_belt_distance(T5_underground_belt,            6)
            set_belt_distance(vulcanus_underground_belt,      7)
            set_belt_distance(hyper_underground_belt_arig,    8)
            set_belt_distance(space_underground_belt,         9)
        else
            set_belt_distance(wood_underground_belt,          1)
            set_belt_distance(T1_underground_belt,            1)
            set_belt_distance(T2_underground_belt,            2)
            set_belt_distance(T3_underground_belt,            3)
            set_belt_distance(military_underground_belt_mods, 3)
            set_belt_distance(T4_underground_belt,            4)
            set_belt_distance(T5_underground_belt,            5)
            set_belt_distance(vulcanus_underground_belt,      6)
            set_belt_distance(hyper_underground_belt_arig,    7)
            set_belt_distance(space_underground_belt,         8)
        end
    end
end

-- PIPES
function bobmods.logistics.pipe_distance(level)
    return ((level - 1) * settings.startup[setting_bobmods_logistics_pipeperlevel].value) + settings.startup[setting_bobmods_logistics_pipestarting].value
end

function bobmods.logistics.set_pipe_distance(pipe, level)
    if data_pipe_to_ground[pipe] then
        for index, connection in pairs(data_pipe_to_ground[pipe].fluid_box.pipe_connections) do
            if connection.max_underground_distance then
                data_pipe_to_ground[pipe].fluid_box.pipe_connections[index].max_underground_distance = bobmods.logistics.pipe_distance(level)
            end
        end
    end
end

if settings.startup[setting_rebalance_belts_and_pipes].value then
    local function set_pipe_distance(pipe_to_ground, distance)
        if data_pipe_to_ground[pipe] then
            for index, connection in pairs(data_pipe_to_ground[pipe].fluid_box.pipe_connections) do
                if connection.max_underground_distance then
                    data_pipe_to_ground[pipe].fluid_box.pipe_connections[index].max_underground_distance = distance
                end
            end
        end
    end
    set_pipe_distance(iron_pipe_to_ground,               8)
    set_pipe_distance(copper_pipe_to_ground,             8)
    set_pipe_distance(stone_pipe_to_ground,              8)
    set_pipe_distance(orange_pipe_to_ground,             8)
    set_pipe_distance(blue_pipe_to_ground,               8)
    set_pipe_distance(yellow_pipe_to_ground,             8)
    set_pipe_distance(magenta_pipe_to_ground,            8)
    set_pipe_distance(green_pipe_to_ground,              8)
    set_pipe_distance(red_pipe_to_ground,                8)
    set_pipe_distance(cyan_pipe_to_ground,               8)
    set_pipe_distance(black_pipe_to_ground,              8)
    set_pipe_distance(bronze_pipe_to_ground,             16)
    set_pipe_distance(steel_pipe_to_ground,              16)
    set_pipe_distance(plastic_pipe_to_ground,            24)
    set_pipe_distance(brass_pipe_to_ground,              24)
    set_pipe_distance(aluminium_pipe_to_ground,          24)
    set_pipe_distance(titanium_pipe_to_ground,           32)
    set_pipe_distance(ceramic_pipe_to_ground,            32)
    set_pipe_distance(tungsten_pipe_to_ground,           32)
    set_pipe_distance(gold_pipe_to_ground,               32)
    set_pipe_distance(nitinol_pipe_to_ground,            40)
    set_pipe_distance(copper_tungsten_pipe_to_ground,    40)
    set_pipe_distance(molybdenum_rhenium_pipe_to_ground, 48)
    set_pipe_distance(galvanized_pipe_to_ground,         48)
else
    if settings.startup[setting_bobmods_logistics_ugdistanceoverhaul].value then
        bobmods.logistics.set_pipe_distance(iron_pipe_to_ground,               1)
        bobmods.logistics.set_pipe_distance(copper_pipe_to_ground,             1)
        bobmods.logistics.set_pipe_distance(stone_pipe_to_ground,              1)
        bobmods.logistics.set_pipe_distance(orange_pipe_to_ground,             1)
        bobmods.logistics.set_pipe_distance(blue_pipe_to_ground,               1)
        bobmods.logistics.set_pipe_distance(yellow_pipe_to_ground,             1)
        bobmods.logistics.set_pipe_distance(magenta_pipe_to_ground,            1)
        bobmods.logistics.set_pipe_distance(green_pipe_to_ground,              1)
        bobmods.logistics.set_pipe_distance(red_pipe_to_ground,                1)
        bobmods.logistics.set_pipe_distance(cyan_pipe_to_ground,               1)
        bobmods.logistics.set_pipe_distance(black_pipe_to_ground,              1)
        bobmods.logistics.set_pipe_distance(bronze_pipe_to_ground,             2)
        bobmods.logistics.set_pipe_distance(steel_pipe_to_ground,              2)
        bobmods.logistics.set_pipe_distance(plastic_pipe_to_ground,            3)
        bobmods.logistics.set_pipe_distance(brass_pipe_to_ground,              3)
        bobmods.logistics.set_pipe_distance(aluminium_pipe_to_ground,          3)
        bobmods.logistics.set_pipe_distance(titanium_pipe_to_ground,           4)
        bobmods.logistics.set_pipe_distance(ceramic_pipe_to_ground,            4)
        bobmods.logistics.set_pipe_distance(tungsten_pipe_to_ground,           4)
        bobmods.logistics.set_pipe_distance(gold_pipe_to_ground,               4)
        bobmods.logistics.set_pipe_distance(nitinol_pipe_to_ground,            5)
        bobmods.logistics.set_pipe_distance(copper_tungsten_pipe_to_ground,    5)
        bobmods.logistics.set_pipe_distance(molybdenum_rhenium_pipe_to_ground, 6)
        bobmods.logistics.set_pipe_distance(galvanized_pipe_to_ground,         6)
    else
        local function set_pipe_distance(pipe_to_ground, distance)
            if data_pipe_to_ground[pipe] then
                for index, connection in pairs(data_pipe_to_ground[pipe].fluid_box.pipe_connections) do
                    if connection.max_underground_distance then
                        data_pipe_to_ground[pipe].fluid_box.pipe_connections[index].max_underground_distance = distance
                    end
                end
            end
        end
        set_pipe_distance(iron_pipe_to_ground,               10)
        set_pipe_distance(copper_pipe_to_ground,             10)
        set_pipe_distance(stone_pipe_to_ground,              10)
        set_pipe_distance(orange_pipe_to_ground,             10)
        set_pipe_distance(blue_pipe_to_ground,               10)
        set_pipe_distance(yellow_pipe_to_ground,             10)
        set_pipe_distance(magenta_pipe_to_ground,            10)
        set_pipe_distance(green_pipe_to_ground,              10)
        set_pipe_distance(red_pipe_to_ground,                10)
        set_pipe_distance(cyan_pipe_to_ground,               10)
        set_pipe_distance(black_pipe_to_ground,              10)
        set_pipe_distance(bronze_pipe_to_ground,             15)
        set_pipe_distance(steel_pipe_to_ground,              15)
        set_pipe_distance(plastic_pipe_to_ground,            20)
        set_pipe_distance(brass_pipe_to_ground,              20)
        set_pipe_distance(aluminium_pipe_to_ground,          20)
        set_pipe_distance(titanium_pipe_to_ground,           25)
        set_pipe_distance(ceramic_pipe_to_ground,            25)
        set_pipe_distance(tungsten_pipe_to_ground,           25)
        set_pipe_distance(gold_pipe_to_ground,               25)
        set_pipe_distance(nitinol_pipe_to_ground,            35)
        set_pipe_distance(copper_tungsten_pipe_to_ground,    35)
        set_pipe_distance(molybdenum_rhenium_pipe_to_ground, 45)
        set_pipe_distance(galvanized_pipe_to_ground,         45)
    end
end

-- FLUID
for _, fluid in pairs(data_fluid) do
    fluid.auto_barrel = false
end

-- TWO LISTS TO ONE LIST
local function merge_lists(target, source)
    if source then
        for _, value in ipairs(source) do
            table.insert(target, value)
        end
    end
end
merge_lists(TIMSABA.void.fluids, TIMSABA.barreling.dangerous_fluids)
merge_lists(TIMSABA.void.fluids, TIMSABA.barreling.simple_fluids)