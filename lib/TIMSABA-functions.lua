TIMSABA = TIMSABA or {}

TIMSABA.functions = TIMSABA.functions or {}

local function unify_tint(tint)
    if tint then
        local unified_tint = {}
        unified_tint.r = tint.r or tint[1] or 0
        unified_tint.g = tint.g or tint[2] or 0
        unified_tint.b = tint.b or tint[3] or 0
        if unified_tint.r > 1 or unified_tint.g > 1 or unified_tint.b > 1 then
            unified_tint.r = (unified_tint.r <= 255 and unified_tint.r or 255) / 255
            unified_tint.g = (unified_tint.g <= 255 and unified_tint.g or 255) / 255
            unified_tint.b = (unified_tint.b <= 255 and unified_tint.b or 255) / 255
        end
        unified_tint.a = tint.a or tint[4] or 1
        unified_tint.a = unified_tint.a > 1 and unified_tint.a / 255 or unified_tint.a
        return unified_tint
    else
        return nil
    end
end

---------------------------------------------------------------------
------------------------- CHEMICAL ELEMENTS -------------------------
---------------------------------------------------------------------
local table_of_chemical_elements =
{
    H  = {{255, 255, 255}, {243, 243, 243}, {242, 242, 242}}, -- Hydrogen
    D  = {{255, 255, 192}, {206, 206, 173}, {196, 196, 156}}, -- Deuterium
    T  = {{234, 255, 192}, {195, 206, 173}, {183, 196, 156}}, -- Tritium
    He = {{217, 255, 255}, {197, 232, 232}, {173, 203, 203}}, -- Helium
    Li = {{121, 239, 232}, {109, 215, 209}, {098, 194, 188}}, -- Lithium
    Be = {{031, 173, 112}, {099, 161, 139}, {044, 151, 104}}, -- Beryllium
    B  = {{254, 181, 181}, {233, 164, 164}, {209, 143, 143}}, -- Boron
    C  = {{044, 044, 044}, {064, 064, 064}, {090, 090, 090}}, -- Carbon
    N  = {{048, 080, 248}, {045, 076, 175}, {038, 063, 150}}, -- Nitrogen
    O  = {{255, 013, 013}, {214, 012, 012}, {198, 011, 011}}, -- Oxygen
    F  = {{181, 208, 000}, {163, 187, 000}, {147, 168, 000}}, -- Fluorine
    Ne = {{179, 227, 245}, {159, 202, 218}, {139, 176, 190}}, -- Neon
    Na = {{143, 064, 212}, {129, 058, 191}, {116, 052, 172}}, -- Sodium
    Mg = {{216, 181, 237}, {194, 163, 213}, {175, 147, 192}}, -- Magnesium
    Al = {{173, 162, 084}, {156, 146, 076}, {140, 131, 068}}, -- Aluminium
    Si = {{211, 211, 211}, {190, 190, 190}, {171, 171, 171}}, -- Silicon
    P  = {{255, 128, 000}, {212, 107, 000}, {172, 086, 000}}, -- Phosphorus
    S  = {{255, 255, 048}, {216, 196, 017}, {210, 187, 012}}, -- Sulfur
    Cl = {{031, 240, 031}, {057, 211, 040}, {075, 195, 045}}, -- Chlorine
    Ar = {{128, 209, 227}, {115, 186, 202}, {100, 161, 175}}, -- Argon
    K  = {{204, 153, 255}, {184, 138, 230}, {163, 122, 204}}, -- Potassium
    Ca = {{255, 069, 000}, {230, 062, 000}, {207, 056, 000}}, -- Calcium
    --Sc = {{, , }, {, , }, {, , }}, -- Scandium
    Ti = {{120, 093, 117}, {108, 084, 105}, {097, 076, 095}}, -- Titanium
    V  = {{104, 104, 104}, {090, 090, 090}, {080, 080, 080}}, -- Vanadium
    Cr = {{198, 185, 243}, {178, 167, 219}, {160, 150, 197}}, -- Chromium
    Mn = {{212, 087, 087}, {191, 078, 078}, {172, 070, 070}}, -- Manganese
    Fe = {{119, 138, 153}, {107, 124, 138}, {096, 112, 124}}, -- Iron
    Co = {{049, 071, 106}, {044, 064, 095}, {040, 058, 086}}, -- Cobalt
    Ni = {{059, 123, 117}, {053, 111, 105}, {048, 100, 095}}, -- Nickel
    Cu = {{149, 098, 083}, {134, 088, 075}, {121, 079, 068}}, -- Copper
    Zn = {{098, 180, 174}, {088, 162, 157}, {079, 146, 141}}, -- Zinc
    Ga = {{160, 120, 120}, {140, 100, 100}, {120, 080, 080}}, -- Gallium
    Ge = {{100, 140, 140}, {085, 120, 120}, {070, 100, 100}}, -- Germanium
    As = {{143, 161, 073}, {117, 133, 055}, {101, 116, 047}}, -- Arsenic
    Se = {{126, 040, 068}, {090, 030, 050}, {060, 020, 040}}, -- Selenium
    --Br = {{, , }, {, , }, {, , }}, -- Bromine
    Kr = {{092, 184, 209}, {082, 164, 186}, {072, 144, 163}}, -- Krypton
    --Rb = {{, , }, {, , }, {, , }}, -- Rubidium
    --Sr = {{, , }, {, , }, {, , }}, -- Strontium
    --Y  = {{, , }, {, , }, {, , }}, -- Yttrium
    --Zr = {{, , }, {, , }, {, , }}, -- Zirconium
    Nb = {{120, 163, 169}, {106, 143, 148}, {091, 124, 128}}, -- Niobium
    Mo = {{070, 085, 105}, {059, 071, 088}, {048, 058, 072}}, -- Molybdenum
    --Tc = {{, , }, {, , }, {, , }}, -- Technetium
    --Ru = {{, , }, {, , }, {, , }}, -- Ruthenium
    Rh = {{149, 148, 129}, {123, 122, 106}, {103, 102, 088}}, -- Rhodium
    --Pd = {{, , }, {, , }, {, , }}, -- Palladium
    Ag = {{152, 172, 186}, {137, 155, 167}, {123, 140, 150}}, -- Silver
    --Cd = {{, , }, {, , }, {, , }}, -- Cadmium
    --In = {{, , }, {, , }, {, , }}, -- Indium
    Sn = {{085, 127, 094}, {076, 114, 085}, {068, 103, 076}}, -- Tin
    Sb = {{103, 181, 236}, {088, 156, 205}, {077, 136, 178}}, -- Antimony
    --Te = {{, , }, {, , }, {, , }}, -- Tellurium
    I  = {{148, 000, 148}, {133, 000, 133}, {120, 000, 120}}, -- Iodine
    Xe = {{066, 158, 176}, {057, 136, 151}, {048, 114, 127}}, -- Xenon
    --Cs = {{, , }, {, , }, {, , }}, -- Cesium
    --Ba = {{, , }, {, , }, {, , }}, -- Barium
    --La = {{, , }, {, , }, {, , }}, -- Lanthanum
    Ce = {{195, 195, 150}, {175, 175, 135}, {155, 155, 120}}, -- Cerium
    --Pr = {{, , }, {, , }, {, , }}, -- Praseodymium
    Nd = {{134, 150, 150}, {117, 131, 131}, {102, 115, 115}}, -- Neodymium
    Pm = {{136, 022, 049}, {118, 019, 042}, {102, 012, 037}}, -- Promethium
    --Sm = {{, , }, {, , }, {, , }}, -- Samarium
    --Eu = {{, , }, {, , }, {, , }}, -- Europium
    --Gd = {{, , }, {, , }, {, , }}, -- Gadolinium
    --Tb = {{, , }, {, , }, {, , }}, -- Terbium
    --Dy = {{, , }, {, , }, {, , }}, -- Dysprosium
    Ho = {{244, 192, 212}, {227, 179, 197}, {209, 164, 181}}, -- Holmium
    --Er = {{, , }, {, , }, {, , }}, -- Erbium
    --Tm = {{, , }, {, , }, {, , }}, -- Thulium
    --Yb = {{, , }, {, , }, {, , }}, -- Ytterbium
    --Lu = {{, , }, {, , }, {, , }}, -- Lutetium
    --Hf = {{, , }, {, , }, {, , }}, -- Hafnium
    Ta = {{142, 142, 142}, {118, 118, 118}, {095, 095, 095}}, -- Tantalum
    W  = {{138, 096, 063}, {124, 086, 057}, {112, 077, 051}}, -- Tungsten
    Re = {{126, 090, 102}, {110, 079, 089}, {094, 067, 076}}, -- Rhenium
    --Os = {{, , }, {, , }, {, , }}, -- Osmium
    Ir = {{186, 232, 224}, {133, 187, 177}, {104, 154, 143}}, -- Iridium
    Pt = {{241, 212, 193}, {217, 191, 174}, {195, 172, 157}}, -- Platinum
    Au = {{231, 186, 028}, {208, 167, 025}, {187, 150, 023}}, -- Gold
    --Hg = {{, , }, {, , }, {, , }}, -- Mercury
    --Tl = {{, , }, {, , }, {, , }}, -- Thallium
    Pb = {{076, 077, 088}, {068, 069, 079}, {061, 062, 071}}, -- Lead
    Bi = {{246, 187, 217}, {222, 159, 191}, {202, 134, 168}}, -- Bismuth
    --Po = {{, , }, {, , }, {, , }}, -- Polonium
    --At = {{, , }, {, , }, {, , }}, -- Astatine
    --Rn = {{, , }, {, , }, {, , }}, -- Radon
    --Fr = {{, , }, {, , }, {, , }}, -- Francium
    --Ra = {{, , }, {, , }, {, , }}, -- Radium
    --Ac = {{, , }, {, , }, {, , }}, -- Actinium
    Th = {{168, 025, 030}, {139, 021, 023}, {098, 020, 021}}, -- Thorium
    --Pa = {{, , }, {, , }, {, , }}, -- Protactinium
    U  = {{116, 197, 028}, {096, 166, 022}, {089, 154, 015}}, -- Uranium
    Np = {{084, 234, 220}, {078, 213, 200}, {070, 191, 180}}, -- Neptunium
    Pu = {{245, 169, 029}, {224, 154, 026}, {202, 139, 024}}, -- Plutonium
    Am = {{201, 197, 134}, {175, 172, 117}, {151, 148, 100}}, -- Americium
    Cm = {{216, 201, 104}, {194, 181, 094}, {172, 160, 084}}, -- Curium
    --Bk = {{, , }, {, , }, {, , }}, -- Berkelium
    --Cf = {{, , }, {, , }, {, , }}, -- Californium
    --Es = {{, , }, {, , }, {, , }}, -- Einsteinium
    --Fm = {{, , }, {, , }, {, , }}, -- Fermium
    --Md = {{, , }, {, , }, {, , }}, -- Mendelevium
    --No = {{, , }, {, , }, {, , }}, -- Nobelium
    --Lr = {{, , }, {, , }, {, , }}, -- Lawrencium
    --Rf = {{, , }, {, , }, {, , }}, -- Rutherfordium
    --Db = {{, , }, {, , }, {, , }}, -- Dubnium
    --Sg = {{, , }, {, , }, {, , }}, -- Seaborgium
    --Bh = {{, , }, {, , }, {, , }}, -- Bohrium
    --Hs = {{, , }, {, , }, {, , }}, -- Hassium
    --Mt = {{, , }, {, , }, {, , }}, -- Meitnerium
    --Ds = {{, , }, {, , }, {, , }}, -- Darmstadtium
    --Rg = {{, , }, {, , }, {, , }}, -- Roentgenium
    --Cn = {{, , }, {, , }, {, , }}, -- Copernicium
    --Nh = {{, , }, {, , }, {, , }}, -- Nihonium
    --Fl = {{, , }, {, , }, {, , }}, -- Flerovium
    --Mc = {{, , }, {, , }, {, , }}, -- Moscovium
    --Lv = {{, , }, {, , }, {, , }}, -- Livermorium
    --Ts = {{, , }, {, , }, {, , }}, -- Tennessine
    --Og = {{, , }, {, , }, {, , }}, -- Oganesson
    -- OTHERS
    Ms = {{194, 185, 161}, {171, 163, 142}, {151, 144, 125}}, -- Molten Salt
    Sa = {{255, 220, 189}, {199, 163, 133}, {170, 142, 119}}, -- Sand Fluid
    Sl = {{105, 046, 007}, {086, 037, 004}, {063, 026, 002}}, -- Slurry Slag
    Sd = {{230, 100, 000}, {210, 080, 000}, {190, 060, 000}}, -- Sludge Mineral
    -- SOLUTIONS
    Wp = {{090, 106, 164}, {090, 106, 164}, {090, 106, 164}}, -- Water purified
    St = {{129, 129, 129}, {093, 093, 093}, {069, 069, 069}}, -- Steam
    De = {{187, 174, 174}, {187, 174, 174}, {187, 174, 174}}, -- Diethyl ether
    Ec = {{170, 114, 114}, {170, 114, 114}, {170, 114, 114}}, -- Ethylene carbonate
    Dk = {{065, 065, 065}, {065, 065, 065}, {065, 065, 065}}, -- Dark
}
local function get_molecule_codes(molec_formula)
    local orig = molec_formula
    local string_codes = {}
    while string.len(molec_formula) > 0 do
        local symbol, amount_str, last
        local f2n, l2n = string.find(molec_formula, "^%u%l%d+")
        local f2, l2 = string.find(molec_formula, "^%u%l")
        local f1n, l1n = string.find(molec_formula, "^%u%d+")
        local f1, l1 = string.find(molec_formula, "^%u")
        if f2n then
            symbol, amount_str, last = string.sub(molec_formula, 1, 2), string.sub(molec_formula, 3, l2n), l2n
        elseif f2 then
            symbol, amount_str, last = string.sub(molec_formula, 1, 2), "1", l2
        elseif f1n then
            symbol, amount_str, last = string.sub(molec_formula, 1, 1), string.sub(molec_formula, 2, l1n), l1n
        elseif f1 then
            symbol, amount_str, last = string.sub(molec_formula, 1, 1), "1", l1
        else
            error("Unable to parse the formula: '" .. molec_formula .. "' in " .. orig)
        end
        table.insert(string_codes,
        {
            form = symbol,
            amount = tonumber(amount_str) or 1
        })
        molec_formula = string.sub(molec_formula, last + 1)
    end
    return string_codes
end

local function rgb_fetch(chemical_formula)
    local rgb = {}
    local codes = get_molecule_codes(chemical_formula)
    for i = 1, #codes do
        local tint_table = table_of_chemical_elements[codes[i].form]
        if tint_table then
            local color_index = math.min(i, #tint_table)
            rgb[i] = tint_table[color_index]
        else
            rgb[i] = {0, 0, 0}
        end
    end
    return rgb
end

local function RGBtoHSV(color)
    local r, g, b = color.r, color.g, color.b
    local max, min = math.max(r, g, b), math.min(r, g, b)
    local range = max - min
    local h = 0
    if range > 0 then
        if max == r then h = (g - b) / range * 60
        elseif max == g then h = (2 + (b - r) / range) * 60
        elseif max == b then h = (4 + (r - g) / range) * 60 end
    end
    if h < 0 then h = h + 360 end
    return { h = h, s = (max == 0 and 0 or range / max), v = max, a = color.a or 1 }
end

local function HSVtoRGB(color)
    local h, s, v = color.h, color.s, color.v
    local function f(n)
        local k = (n + h / 60) % 6
        return v - v * s * math.max(math.min(k, 4 - k, 1), 0)
    end
    return { r = f(5), g = f(3), b = f(1), a = color.a or 1 }
end

function TIMSABA.functions.fluid_color(chemical_formula)
    chemical_formula = chemical_formula:gsub("%s+", "")
    local codes = get_molecule_codes(chemical_formula)
    local rgb = rgb_fetch(chemical_formula)
    local red, green, blue, comb = 0, 0, 0, 0
    for i, colour in ipairs(rgb) do
        local amt = codes[i].amount
        local alpha = colour[4] or 1
        red = red + ((colour[1] / 255) ^ 2 * amt * alpha)
        green = green + ((colour[2] / 255) ^ 2 * amt * alpha)
        blue = blue + ((colour[3] / 255) ^ 2 * amt * alpha)
        comb = comb + (amt * alpha)
    end
    local res = {r = math.sqrt(red / comb), g = math.sqrt(green / comb), b = math.sqrt(blue / comb)}
    local hsv = RGBtoHSV(res)
    if hsv.s > 0.02 then
        hsv.v = 0.8 * hsv.v
        hsv.s = 1 - 0.60 * (1 - hsv.s)
    else
        hsv.v = hsv.v * 0.95
        hsv.s = 0
    end
    return HSVtoRGB(hsv)
end

local function total_shade(chemical_formula)
    local change = 0
    local array = get_molecule_codes(chemical_formula)
    for i = 1, #array do
        change = change + array[i].amount
    end
    return change
end

function TIMSABA.functions.flow_color(chemical_formula)
    local change = math.ceil(total_shade(chemical_formula) * 1.2)
    local new_formula = chemical_formula .. "H" .. change
    return TIMSABA.functions.fluid_color(new_formula)
end

function TIMSABA.functions.create_gas_tech_icon(tints)
    if tints then
        if type(tints) ~= "table" then
            local reference = get_molecule_codes(tints)
            tints =
            {
                top = unify_tint(table_of_chemical_elements[(reference[1] or {form = "unknown"}).form][1] or {}),
                mid = unify_tint(table_of_chemical_elements[(reference[2] or {form = "unknown"}).form][2] or {}),
                bot = unify_tint(table_of_chemical_elements[(reference[3] or {form = "unknown"}).form][3] or {}),
            }
        else
            tints.top = unify_tint(tints.top or tints[1] or nil)
            tints.mid = unify_tint(tints.mid or tints[2] or nil)
            tints.bot = unify_tint(tints.bot or tints[3] or nil)
        end
    else
        tints = {}
    end
    return
    {
        {
            icon = "__angelsrefininggraphics__/graphics/icons/angels-gas/gas-tech-base.png",
            icon_size = 604,
            scale = 32 / 604,
            tint = {r = 0.25, g = 0.25, b = 0.25, a = 0.7}
        },
        {
            icon = "__angelsrefininggraphics__/graphics/icons/angels-gas/gas-tech-top.png",
            icon_size = 604,
            scale = 32 / 604,
            tint = tints.top
        },
        {
            icon = "__angelsrefininggraphics__/graphics/icons/angels-gas/gas-tech-mid.png",
            icon_size = 604,
            scale = 32 / 604,
            tint = tints.mid
        },
        {
            icon = "__angelsrefininggraphics__/graphics/icons/angels-gas/gas-tech-bot.png",
            icon_size = 604,
            scale = 32 / 604,
            tint = tints.bot
        }
    }
end

local function hex_to_rgb(hex_str)
    if type(hex_str) ~= "string" then return hex_str end

    hex_str = hex_str:gsub("#", "")

    if #hex_str == 6 then
        local r = tonumber(hex_str:sub(1, 2), 16) or 0
        local g = tonumber(hex_str:sub(3, 4), 16) or 0
        local b = tonumber(hex_str:sub(5, 6), 16) or 0
        return {r = r / 255, g = g / 255, b = b / 255}
    end

    return nil
end

function TIMSABA.functions.create_fluid_tech_icon(tints)
    if type(tints) == "string" and (tints:sub(1,1) == "#" or #tints == 6) then
        local rgb = hex_to_rgb(tints)
        tints = {top = rgb, mid = rgb, bot = rgb}
    elseif tints then
        if type(tints) ~= "table" then
            local reference = get_molecule_codes(tints)
            tints =
            {
                top = unify_tint(table_of_chemical_elements[(reference[1] or {form = "unknown"}).form][1] or {}),
                mid = unify_tint(table_of_chemical_elements[(reference[2] or {form = "unknown"}).form][2] or {}),
                bot = unify_tint(table_of_chemical_elements[(reference[3] or {form = "unknown"}).form][3] or {}),
            }
        else
            local top_raw = tints.top or tints[1]
            local mid_raw = tints.mid or tints[2]
            local bot_raw = tints.bot or tints[3]

            if tints.r or tints.g or tints.b then
                tints = {top = tints, mid = tints, bot = tints}
            else
                tints =
                {
                    top = type(top_raw) == "string" and hex_to_rgb(top_raw) or top_raw,
                    mid = type(mid_raw) == "string" and hex_to_rgb(mid_raw) or mid_raw,
                    bot = type(bot_raw) == "string" and hex_to_rgb(bot_raw) or bot_raw,
                }
            end

            tints.top = unify_tint(tints.top or nil)
            tints.mid = unify_tint(tints.mid or nil)
            tints.bot = unify_tint(tints.bot or nil)
        end
    else
        tints = {}
    end
    return
    {
        {
            icon = "__angelsrefininggraphics__/graphics/icons/angels-liquid/liquid-item-base.png",
            icon_size = 330,
            scale = 32 / 330,
            tint = {r = 0.25, g = 0.25, b = 0.25, a = 0.7}
        },
        {
            icon = "__angelsrefininggraphics__/graphics/icons/angels-liquid/liquid-item-top.png",
            icon_size = 330,
            scale = 32 / 330,
            tint = tints.top
        },
        {
            icon = "__angelsrefininggraphics__/graphics/icons/angels-liquid/liquid-item-mid.png",
            icon_size = 330,
            scale = 32 / 330,
            tint = tints.mid
        },
        {
            icon = "__angelsrefininggraphics__/graphics/icons/angels-liquid/liquid-item-bot.png",
            icon_size = 330,
            scale = 32 / 330,
            tint = tints.bot
        }
    }
end

local DEFAULT_ALPHA = 185 / 255
local LAYER_KEYS = { "primary", "secondary", "tertiary", "quaternary" }

local function get_molecule_average_tint(formula)
    if type(formula) ~= "string" or formula == "" then return nil end
    if not formula:match("^[A-Z]") then return nil end

    local total_r, total_g, total_b = 0, 0, 0
    local total_weight = 0
    local pos = 1
    local len = #formula
    local token_index = 0

    while pos <= len do
        local sym, count_str, next_pos = formula:match("^([A-Z][a-z]*)(%d*)()", pos)
        if not sym then
            return nil
        end

        token_index = token_index + 1
        local shade = math.min(token_index, 3)

        local elem_table = table_of_chemical_elements[sym]
        if not elem_table or not elem_table[shade] then
            return nil
        end

        local weight = tonumber(count_str) or 1
        local col = unify_tint(elem_table[shade])

        if col and col.r and col.g and col.b then
            total_r = total_r + col.r * weight
            total_g = total_g + col.g * weight
            total_b = total_b + col.b * weight
            total_weight = total_weight + weight
        end

        pos = next_pos
    end

    if total_weight == 0 then return nil end

    return
    {
        r = total_r / total_weight,
        g = total_g / total_weight,
        b = total_b / total_weight,
    }
end

function TIMSABA.functions.get_recipe_tints(layers, opacity)
    if not layers then return {} end

    local result = {}
    local default_alpha = 185 / 255
    local forced_alpha = opacity and (opacity > 1 and opacity / 255 or opacity) or nil

    for i = 1, 4 do
        local entry = layers[i]
        local resolved = nil

        if type(entry) == "table" then
            resolved = unify_tint(entry)
        elseif type(entry) == "string" then
            if entry:match("^#?%x%x%x%x%x%x$") then
                resolved = hex_to_rgb(entry)
            else
                resolved = get_molecule_average_tint(entry)
            end
            if not resolved then
                local fluid = data_fluid[entry]
                if fluid and fluid.base_color then
                    resolved = unify_tint(fluid.base_color)
                end
            end
        end

        if resolved then
        result[LAYER_KEYS[i]] =
        {
            r = resolved.r or 0,
            g = resolved.g or 0,
            b = resolved.b or 0,
            a = forced_alpha or resolved.a or default_alpha,
        }
        end
    end

    return result
end
function TIMSABA.functions.get_element_recipe_tint(element_symbol)
    local element = table_of_chemical_elements[element_symbol]
    if not element or not element[1] then return nil end

    local primary_rgb = element[1]
    local secondary_rgb = element[2]
    local alpha = 185 / 255

    return
    {
        primary =
        {
            r = (primary_rgb[1] or 0) / 255,
            g = (primary_rgb[2] or 0) / 255,
            b = (primary_rgb[3] or 0) / 255,
            a = alpha
        },
            secondary =
            {
            r = (secondary_rgb[1] or 0) / 255,
            g = (secondary_rgb[2] or 0) / 255,
            b = (secondary_rgb[3] or 0) / 255,
            a = alpha
        }
    }
end
--[[
crafting_machine_tint = TIMSABA.functions.get_element_recipe_tint("element_symbol") for Ore Processing
crafting_machine_tint = angelsmods.functions.get_fluid_recipe_tint("fluid_molten") for Ore Processing, Induction Smelting, Strand Casting

crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"result_1", "ingredient_1", "result_2"}) for Electrolyser, Gas Refining, Separation
crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"result_1", "ingredient_1"}) for Air Filtering
crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"result_1", "ingredient_2", "ingredient_1", "result_2"}) for Liquifying
crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"result_1", "ingredient_1", "ingredient_2", "result_2"}) for Chemistry
crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"result_1", "ingredient", "result_2", "result_3"}) for Advanced Chemistry
crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"result_2", "ingredient_2", "result_1", "ingredient_1"}) for Steam Cracking
]]
-- CREATE PROTOTYPES
function TIMSABA.functions.create_subgroups(group_var, list)
    for _, subgroup in ipairs(list) do
        data:extend
        ({
            {
                type = item_subgroup,
                name = subgroup.name,
                group = group_var,
                order = subgroup.order
            }
        })
    end
end

function TIMSABA.functions.create_items(list)
    for _, items in ipairs(list) do
        data:extend
        ({
            {
                localised_name = items.localised_name,
                localised_description = items.localised_description,
                type = item,
                name = items.name,
                subgroup = items.subgroup,
                icon = items.icon or error_png,
                icon_size = items.icon_size or 64,

                pictures = items.pictures,

                order = items.order,
                stack_size = items.stack_size or 200,
                weight = items.weight or 5000,

                place_result = items.place_result,
                place_as_tile = items.place_as_tile,

                drop_sound = items.drop_sound,
                inventory_move_sound = items.inventory_move_sound,
                pick_sound = items.pick_sound,

                fuel_categories = items.fuel_categories,
                fuel_value = items.fuel_value,

                consumption_glow_alternative_tint = items.consumption_glow_alternative_tint,
                fuel_glow_color = items.fuel_glow_color
            }
        })
    end
end

function TIMSABA.functions.create_fluids(list)
    for _, fluids in ipairs(list) do
        data:extend
        ({
            {
                localised_name = fluids.localised_name,
                localised_description = fluids.localised_description,
                type = fluid,
                name = fluids.name,
                subgroup = fluids.subgroup,
                order = fluids.order,
                icon = fluids.icon or error_png,
                icon_size = fluids.icon_size or 64,

                default_temperature = fluids.default_temperature or 0,
                max_temperature = fluids.max_temperature or 0,
                heat_capacity = fluids.heat_capacity or "0.1kJ",

                base_color = fluids.base_color,
                flow_color = fluids.flow_color,

                auto_barrel = false
            }
        })
    end
end

function TIMSABA.functions.create_recipes(list)
    for _, recipes in ipairs(list) do
        data:extend
        ({
            {
                localised_name = recipes.localised_name,
                localised_description = recipes.localised_description,
                type = recipe,
                name = recipes.name,
                categories = recipes.categories,
                subgroup = recipes.subgroup,
                icons = recipes.icons,
                order = recipes.order,
                enabled = recipes.enabled or false,
                auto_recycle = recipes.auto_recycle or false,
                allow_productivity = recipes.allow_productivity or false,
                allow_quality = recipes.allow_quality or false,
                allow_decomposition = recipes.allow_decomposition or true,
                energy_required = recipes.energy_required or 4,
                ingredients = recipes.ingredients,
                results = recipes.results,
                main_product = recipes.main_product,
                surface_conditions = recipes.surface_conditions,
                hide_from_signal_gui = recipes.hide_from_signal_gui,
                crafting_machine_tint = recipes.crafting_machine_tint
            }
        })
    end
end

function TIMSABA.functions.create_buildings(list)
    for _, buildings in ipairs(list) do
        local new_building = util.merge
        ({
            buildings.base_prototype,
            {
                localised_name = buildings.localised_name,
                localised_description = buildings.localised_description,
                name = buildings.name,
                subgroup = buildings.subgroup,
                icons = buildings.icons,
                order = buildings.order or d,
                minable = {result = buildings.name},
                module_slots = buildings.module_slots or 4,
                crafting_speed = buildings.crafting_speed or 4,
                energy_source =
                {
                    type = electric,
                    usage_priority = secondary_input,
                    emissions_per_minute = {pollution = buildings.pollution or 4},
                    drain = buildings.drain or (60 .. kW)
                },
                energy_usage = buildings.energy_usage or (420 .. kW),
                max_health = buildings.max_health,
                heating_energy = buildings.heating_energy,
                allowed_effects = buildings.allowed_effects,
                allowed_module_categories = buildings.allowed_module_categories
            }
        })

        data:extend
        ({
            {
                localised_name = buildings.localised_name,
                type = item,
                name = buildings.name,
                subgroup = buildings.subgroup,
                icons = buildings.icons,
                order = buildings.order or d,
                place_result = buildings.name,
                stack_size = buildings.stack_size or 32,
                weight = buildings.weight or 31250
            },
            {
                localised_name = buildings.localised_name,
                type = recipe,
                name = buildings.name,
                categories = {crafting},
                subgroup = buildings.subgroup,
                icons = buildings.icons,
                order = buildings.order or d,
                enabled = buildings.enabled or false,
                auto_recycle = true,
                allow_productivity = false,
                allow_quality = true,
                allow_decomposition = true,
                energy_required = buildings.energy_required or 4,
                ingredients = buildings.ingredients,
                results = {{type = item, name = buildings.name, amount = 1}},
                main_product = buildings.name,
                surface_conditions = buildings.surface_conditions
            },
            new_building
        })
    end
end

function TIMSABA.functions.create_burner_buildings(list)
    for _, buildings in ipairs(list) do
        local new_building =
        util.merge
        ({
            buildings.base_prototype,
            {
                localised_name = buildings.localised_name,
                localised_description = buildings.localised_description,
                name = buildings.name,
                subgroup = buildings.subgroup,
                icons = buildings.icons,
                order = buildings.order or d,
                minable = {result = buildings.name},
                module_slots = buildings.module_slots or 0,
                crafting_speed = buildings.crafting_speed or 4,
                crafting_categories = buildings.crafting_categories,
                energy_source =
                {
                    type = burner,
                    effectivity = 1,
                    fuel_categories = {base_fuel, advanced_fuel},
                    fuel_inventory_size = 1,
                    emissions_per_minute = {pollution = buildings.pollution or 4}
                },
                energy_usage = buildings.energy_usage or (900 .. kW),
                max_health = buildings.max_health,
                allowed_effects = buildings.allowed_effects,
                allowed_module_categories = buildings.allowed_module_categories
            }
        })

        data:extend
        ({
            {
                localised_name = buildings.localised_name,
                type = item,
                name = buildings.name,
                subgroup = buildings.subgroup,
                icons = buildings.icons,
                order = buildings.order or d,
                place_result = buildings.name,
                stack_size = buildings.stack_size or 32,
                weight = buildings.weight or 31250
            },
            {
                localised_name = buildings.localised_name,
                type = recipe,
                name = buildings.name,
                categories = {crafting},
                subgroup = buildings.subgroup,
                icons = buildings.icons,
                order = buildings.order or d,
                enabled = buildings.enabled or false,
                auto_recycle = true,
                allow_productivity = false,
                allow_quality = true,
                allow_decomposition = true,
                energy_required = buildings.energy_required or 4,
                ingredients = buildings.ingredients,
                results = {{type = item, name = buildings.name, amount = 1}},
                main_product = buildings.name,
                surface_conditions = buildings.surface_conditions
            },
            new_building
        })
    end
end

local resource_autoplace = require("resource-autoplace")
local base_tile_sounds = require("__base__.prototypes.tile.tile-sounds")
function TIMSABA.functions.create_resource(resource_parameters, autoplace_parameters)
    local mask = resource_parameters.collision_mask
    if mask and not mask.layers then
        mask = {layers = {}}
        for _, layer in ipairs(resource_parameters.collision_mask) do
            mask.layers[layer] = true
        end
    end

    return
    {
        localised_description = {"entity-description." .. resource_parameters.name},
        factoriopedia_description = resource_parameters.factoriopedia_description or "",
        type = resource,
        name = resource_parameters.name,
        subgroup = resource_parameters.subgroup,
        icon = data_item[resource_parameters.name].icon,
        icon_size = resource_parameters.icon_size or 64,
        order = resource_parameters.order,
        category = resource_parameters.category,
        minable = resource_parameters.minable or
        {
            mining_particle = resource_parameters.name .. _particle,
            mining_time = 1,
            result = resource_parameters.name
        },
        flags = {flag_placeable_neutral},
        tree_removal_probability = 0.8,
        tree_removal_max_distance = 32 * 32,
        walking_sound = base_tile_sounds.walking.ore,

        collision_mask = mask,
        collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
        selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
        resource_patch_search_radius = resource_parameters.resource_patch_search_radius,

        autoplace = autoplace_parameters.probability_expression ~= nil and
        {
            order = resource_parameters.order,
            probability_expression = autoplace_parameters.probability_expression,
            richness_expression = autoplace_parameters.richness_expression
        }
            or resource_autoplace.resource_autoplace_settings
        {
            name = resource_parameters.name,
            order = resource_parameters.order,
            autoplace_control_name = resource_parameters.name,
            base_density = autoplace_parameters.base_density,
            base_spots_per_km = autoplace_parameters.base_spots_per_km2,
            regular_rq_factor_multiplier = autoplace_parameters.regular_rq_factor_multiplier,
            starting_rq_factor_multiplier = autoplace_parameters.starting_rq_factor_multiplier,
            candidate_spot_count = autoplace_parameters.candidate_spot_count,
            tile_restriction = autoplace_parameters.tile_restriction
        },
        stage_counts = {15000, 9500, 5500, 2900, 1300, 400, 150, 80},
        stages =
        {
            sheet =
            {
                filename = "__TIMSABA-graphics__/graphics/icons/angels/resource/ores/" .. resource_parameters.name .. ".png",
                priority = extra_high,
                size = 128,
                frame_count = 8,
                variation_count = 8,
                scale = 0.5
            }
        },
        map_color = resource_parameters.map_color,
        mining_visualisation_tint = resource_parameters.mining_visualisation_tint,
        factoriopedia_simulation = resource_parameters.factoriopedia_simulation
    }
end

function TIMSABA.functions.create_autoplace_control(name, order, localised_name)
    data:extend
    ({
        {
            localised_name = localised_name or {"", "[item=" .. name .. "] ", {"entity-name." .. name .. ""}},
            type = autoplace_control,
            name = name,
            order = order or name,
            category = resource,
            richness = true,
            can_be_disabled = true
        }
    })
end

-- REPLACE PROTOTYPES
function TIMSABA.functions.replace_duplicate_prototypes(replacements)
    -- Ingredients and Results(main_product)
    for _, recipe in pairs(data_recipe or {}) do
        for _, ingredient in pairs(recipe.ingredients or {}) do
            local name = ingredient.name or ingredient[1] or ingredient
            local replace = replacements[name]
            if replace then
                if ingredient.name then ingredient.name = replace elseif ingredient[1] then ingredient[1] = replace end
            end
        end

        for _, result in pairs(recipe.results or {}) do
            local name = result.name or result[1] or result
            local replace = replacements[name]
            if replace then
                if result.name then result.name = replace elseif result[1] then result[1] = replace end
            end
        end

        if recipe.main_product then
            local replace = replacements[recipe.main_product]
            if replace then
                recipe.main_product = replace
            end
        end
    end
    -- Tiles
    for _, tile in pairs(data_tile or {}) do
        if tile.fluid then
            local replace = replacements[tile.fluid]
            if replace then
                tile.fluid = replace
            end
        end
    end
    -- Technology
    for _, technology in pairs(data_technology or {}) do
        if technology.research_trigger then
            if technology.research_trigger.item then
                local replace = replacements[technology.research_trigger.item]
                if replace and data_item[replace] then
                    technology.research_trigger.item = replace
                end
            end
            if technology.research_trigger.fluid then
                local replace = replacements[technology.research_trigger.fluid]
                if replace and data_fluid[replace] then
                    technology.research_trigger.fluid = replace
                end
            end
        end
    end
    -- Resource
    for _, resource in pairs(data_resource or {}) do
        if resource.minable then
            if resource.minable.result then
                local replace = replacements[resource.minable.result]
                if replace then
                    resource.minable.result = replace
                end
            end
            for _, results in pairs(resource.minable.results or {}) do
                local name = results.name or results[1] or results
                local replace = replacements[name]
                if replace then
                    if results.name then results.name = replace elseif results[1] then results[1] = replace end
                end
            end
            if resource.minable.required_fluid then
                local replace = replacements[resource.minable.required_fluid]
                if replace then
                    resource.minable.required_fluid = replace
                end
            end
        end
    end
    -- Entity / Tree / Plant
    local entities_to_check = {data_entity, data_tree, data_plant}
    for _, entity_table in ipairs(entities_to_check) do
        for _, entity in pairs(entity_table or {}) do
            if entity.minable and entity.minable.results then
                for _, results in pairs(entity.minable.results) do
                    local name = results.name or results[1] or results
                    local replace = replacements[name]
                    if replace then
                        if results.name then results.name = replace elseif results[1] then results[1] = replace end
                    end
                end
            end
        end
    end
    -- Agricultural Tower
    for _, tower in pairs(data_agricultural_tower or {}) do
        if tower.accepted_seeds then
            for i, seed_name in ipairs(tower.accepted_seeds) do
                local new = replacements[seed_name]
                if new then
                    tower.accepted_seeds[i] = new
                end
            end
        end
    end
    -- Spawner
    for _, spawner in pairs(data_unit_spawner or {}) do
		if spawner.loot then
    		for _, entry in pairs(spawner.loot) do
				local new = replacements[entry.item]
				if new then
					entry.item = new
				end
    		end
  		end
	end
    -- Fluid Turrets
    for _, turret in pairs(data_fluid_turret or {}) do
        if turret.attack_parameters and turret.attack_parameters.fluids then
            local seen = {}

            for i = #turret.attack_parameters.fluids, 1, -1 do
                local fluid_entry = turret.attack_parameters.fluids[i]
                local current_fluid = fluid_entry.type
                local replace = replacements[current_fluid]

                local should_remove = false
                local target_fluid = current_fluid

                if replace then
                    if data_fluid[replace] then
                        target_fluid = replace
                    else
                        should_remove = true
                    end
                end

                if should_remove or seen[target_fluid] then
                    table.remove(turret.attack_parameters.fluids, i)
                else
                    fluid_entry.type = target_fluid
                    seen[target_fluid] = true
                end
            end
        end
    end
    -- Achievement
    for _, achievement in pairs(data_produce_per_hour_achievement or {}) do
        if achievement.item_product then
            local replace = replacements[achievement.item_product]
            if replace then
                achievement.item_product = replace
            end
        end
    end
    for _, achievement in pairs(data_produce_achievement or {}) do
        if achievement.item_product then
            local replace = replacements[achievement.item_product]
            if replace then
                achievement.item_product = replace
            end
        end
    end
    -- Spoil Results
    local proto_types = {item, capsule, tool}
    for _, proto_type in ipairs(proto_types) do
        local data_proto_type = data.raw[proto_type]
        for _, type in pairs(data_proto_type or {}) do
            if type.spoil_result then
                local replace = replacements[type.spoil_result]
                if replace then
                    type.spoil_result = replace
                end
            end
        end
    end
    -- Loot
    for _, proto_type in pairs(data.raw) do
        for _, entity in pairs(proto_type) do
            if type(entity) == "table" and entity.loot then
                for _, entry in pairs(entity.loot) do
                    local replace = replacements[entry.name]
                    if replace then
                        entry.name = replace
                    end
                end
            end
        end
    end
    -- Projectiles and Streams
    local projectile_types = {"stream", "projectile"}
    for _, proto_type in ipairs(projectile_types) do
        local data_proto_type = data.raw[proto_type]
        for _, proj in pairs(data_proto_type or {}) do
            if proj.action then
                local function check_action_effects(effects)
                    if not effects then return end
                    for i = #effects, 1, -1 do
                        local effect = effects[i]

                        if effect.action_delivery then
                            if effect.action_delivery.target_effects then
                                check_action_effects(effect.action_delivery.target_effects)
                            end
                        end

                        if effect.type == "create-entity" or effect.type == "spawn-entity" then
                            local replace = replacements[effect.entity_name]
                            if replace then
                                if replace == "nil" or replace == nil then
                                    table.remove(effects, i)
                                else
                                    effect.entity_name = replace
                                end
                            end
                        end
                    end
                end

                if proj.action.action_delivery then
                    check_action_effects(proj.action.action_delivery.target_effects)
                elseif type(proj.action) == "table" then
                    for _, act in ipairs(proj.action) do
                        if act.action_delivery then
                            check_action_effects(act.action_delivery.target_effects)
                        end
                    end
                end
            end

            if proj.spawn_entity then
                local replace = replacements[proj.spawn_entity]
                if replace then
                    if replace == "nil" or replace == nil then
                        proj.spawn_entity = nil
                    else
                        proj.spawn_entity = replace
                    end
                end
            end
        end
    end
end

-- DELETED PROTOTYPES
function TIMSABA.functions.delete_prototypes(replacements)
    local proto_types =
    {
        item, capsule, tool, fluid, recipe, technology, resource,
        ammo, wall, item_entity, ammo_turret, fluid_turret, energy_shield_eq, generator_eq, roboport_eq, land_mine, radar,
        car, locomotive, wagon_cargo, wagon_fluid, unit,
        item_module, beacon,
        assembling_machine, furnace, mining_drill, reactor, boiler, valve, thruster, asteroid_collector, rocket_silo, solar_panel, burner_generator, fusion_reactor, generator,
        inserter, heat_pipe, container, logistic_container, logistic_robot, construction_robot, roboport, pipe_to_ground,
        repair_tool, tile, electric_pole, plant, accumulator, solar_panel,
        projectile, ammo_category
    }
    for _, name in ipairs(replacements or {}) do
        for _, proto_type in ipairs(proto_types) do
            local data_proto_type = data.raw[proto_type]
            if data_proto_type then
                data_proto_type[name] = nil
                data_proto_type[tiny_ .. name] = nil
                for i = 25, 2400, 25 do
                    data_proto_type[name .. __rigor_module_mod__ .. i] = nil
                end
                data_proto_type[harene_infused_ .. name] = nil
            end
        end
        data_item[RTThrower_ .. name .. _Item] = nil
        data_recipe[name .. _recycling] = nil
        data_recipe[name .. _barrel_recycling] = nil
        data_recipe[name .. _flaring] = nil
        data_recipe[name .. _incineration] = nil
        data_recipe[item_ .. name .. _panglia_crushing] = nil
        data_recipe[item_ .. name .. _barrel_panglia_crushing] = nil
        data_recipe[ammo_ .. name .. _panglia_crushing] = nil
        data_recipe[repair_tool_ .. name .. _panglia_crushing] = nil
        data_recipe[module_ .. name .. _panglia_crushing] = nil
        data_recipe[capsule_ .. name .. _panglia_crushing] = nil
        data_recipe[name .. _smelting] = nil
        data_recipe[cargo_crate_ .. name] = nil
        data_recipe[item_ .. cargo_crate_ .. name .. _panglia_crushing] = nil
        data_recipe[unpack_cargo_crate_ .. name] = nil
        data_recipe[maraxsis_fluid_void_ .. name] = nil
        data_recipe[item_ .. name .. _incineration] = nil
        data_recipe[ammo_ .. name .. _incineration] = nil
        data_recipe[repair_tool_ .. name .. _incineration] = nil
        data_recipe[module_ .. name .. _incineration] = nil
        data_recipe[capsule_ .. name .. _incineration] = nil
        data_recipe[item_ .. name .. _barrel_incineration] = nil
        data_recipe[name .. _outlet] = nil
        data_recipe[item_ .. tiny_ .. name .. _panglia_crushing] = nil
        data_recipe[yeet_ammo_ .. name] = nil
        data_recipe[yeet_capsule_ .. name] = nil
        data_recipe[yeet_item_ .. name] = nil
        data_recipe[yeet_item_entity_ .. name] = nil
        data_recipe[yeet_module_ .. name] = nil
        data_recipe[yeet_repair_tool_ .. name] = nil
        data_recipe[yeet_item_ .. name .. _barrel] = nil
        data_recipe[yeet_item_ .. tiny_ .. name] = nil
        data_recipe[harene_infused_ .. name .. _recycling] = nil
        data_recipe[item_ .. harene_infused_ .. name .. _panglia_crushing] = nil
        data_recipe[RTThrower_ .. name .. _Recipe] = nil
        data_recipe[RTThrower_ .. name .. _Recipe .. _recycling] = nil
        data_recipe[item_ .. RTThrower_ .. name .. _Item .. _panglia_crushing] = nil
        data_recipe[yeet_item_ .. RTThrower_ .. name .. _Item] = nil
        data_recipe[request_ .. name] = nil
        data_recipe[fluid_depot_ .. name] = nil
        data_inserter[name .. _panglia_fast_version] = nil
        data_inserter[harene_infused_ .. name .. _panglia_fast_version] = nil
        data_inserter[RTThrower_ .. name] = nil
        data_inserter[RTThrower_ .. name .. _panglia_fast_version] = nil
        for i = 1, 99 do
            data_solar_panel[sp_ .. i .. "-" .. name] = nil
            data_solar_panel[sp_ .. i .. "-" .. tiny_ .. name] = nil
            data_accumulator[sp_ .. i .. "-" .. name] = nil
        end
        for _, container_type in ipairs({container, logistic_container}) do
            local data_container_type = data.raw[container_type]
            if data_container_type then
                for _, chest in pairs(data_container_type) do
                    if chest.next_upgrade == name then
                        chest.next_upgrade = nil
                    end
                end
            end
        end
        data_car[rubia_auto_variant_ .. name] = nil
        data_stream[name .. _projectileFromRenaiTransportationPrimed] = nil
        data_turret[RTPrimerThrowerShooter_ .. name] = nil
    end
end

function TIMSABA.functions.delete_duplicated_items(replacements)
    for _, name in ipairs(replacements or {}) do
        data_item[name] = nil
        data_recipe[name .. _recycling] = nil
        data_recipe[item_ .. name .. _panglia_crushing] = nil
        data_recipe[yeet_item_ .. name] = nil
        data_recipe[name .. _incineration] = nil
        data_recipe[item_ .. name .. _incineration] = nil
        data_recipe[ammo_ .. name .. _incineration] = nil
        data_recipe[ammo_ .. name .. _incineration] = nil
        data_recipe[repair_tool_ .. name .. _incineration] = nil
        data_recipe[module_ .. name .. _incineration] = nil
        data_recipe[capsule_ .. name .. _incineration] = nil
        for i = 25, 2400, 25 do
            data_recipe[name .. __rigor_module_mod__ .. i] = nil
        end
        data_recipe[request_ .. name] = nil
    end
end

function TIMSABA.functions.delete_duplicated_fluids(replacements)
    for _, name in ipairs(replacements or {}) do
        data_fluid[name] = nil
        data_recipe[yeet_item_ .. name .. _barrel] = nil
        data_recipe[maraxsis_fluid_void_ .. name] = nil
        data_recipe[name .. _outlet] = nil
        data_recipe[name .. _flaring] = nil
        for i = 25, 2400, 25 do
            data_recipe[name .. __rigor_module_mod__ .. i] = nil
        end
        data_recipe[request_ .. name] = nil
        data_recipe[fluid_depot_ .. name] = nil
    end
end

-- REPLACE RESOURCES
function TIMSABA.functions.replace_vanila_resources(vanilla_resource, angel_resource, planet)
    local vanilla_resources = vanilla_resource
    local angel_resources = angel_resource

    local map_gen = data_planet[planet].map_gen_settings

    if planet == "vulcanus" then
        if not map_gen.autoplace_settings then
            map_gen.autoplace_settings = {entity = {settings = {}}}
        end

        for _, res_name in ipairs(vanilla_resources) do
            map_gen.autoplace_controls["tungsten_ore"] = nil
            if map_gen.autoplace_settings.entity.settings then
                map_gen.autoplace_settings.entity.settings[res_name] = nil
            end
            if data_resource[res_name] then
                data_resource[res_name].location = nil
            end
        end

        for _, res_name in ipairs(angel_resources) do
            map_gen.autoplace_controls["wolframite_ore"] = {}

            map_gen.autoplace_settings.entity.settings[res_name] = {}

            if data_resource[res_name] then
                data_resource[res_name].location = planet
            end
        end
    else
        if not map_gen.autoplace_settings then
            map_gen.autoplace_settings = {entity = {settings = {}}}
        end

        for _, res_name in ipairs(vanilla_resources) do
            map_gen.autoplace_controls[res_name] = nil
            if map_gen.autoplace_settings.entity.settings then
                map_gen.autoplace_settings.entity.settings[res_name] = nil
            end
            if data_resource[res_name] then
                data_resource[res_name].location = nil
            end
        end

        for _, res_name in ipairs(angel_resources) do
            map_gen.autoplace_controls[res_name] = {}

            map_gen.autoplace_settings.entity.settings[res_name] = {}

            if data_resource[res_name] then
                data_resource[res_name].location = planet
            end
        end
    end
end

function TIMSABA.functions.auto_added_science_pack(science_pack_name, technology_name)
    local memo = {}

    local function leads_to_root(tech_name, current_path)
        if tech_name == technology_name then
            return true
        end

        if memo[tech_name] ~= nil then
            return memo[tech_name]
        end

        if current_path[tech_name] then
            return false
        end

        local tech = data_technology[tech_name]
        if not tech or not tech.prerequisites then
            memo[tech_name] = false
            return false
        end
        current_path[tech_name] = true
        for _, prereq in ipairs(tech.prerequisites) do
            if leads_to_root(prereq, current_path) then
                memo[tech_name] = true
                current_path[tech_name] = nil
                return true
            end
        end
        current_path[tech_name] = nil
        memo[tech_name] = false
        return false
    end

    for tech_name, tech in pairs(data_technology) do
        if tech_name ~= technology_name and leads_to_root(tech_name, {}) then
            if tech.unit and tech.unit.ingredients and #tech.unit.ingredients > 0 then
                local has_pack = false
                local has_gold_pack = false
                local has_datacell = false
                local has_science_pack = false
                for _, ingredient in ipairs(tech.unit.ingredients) do
                    local name
                    if type(ingredient) == "table" then
                        name = ingredient.name or ingredient[1]
                    else
                        name = ingredient
                    end
                    if name then
                        name = tostring(name)

                        if name == science_pack_name then has_pack = true end
                        if name == gold_science_pack_bob then
                            has_gold_pack = true
                        else
                            if string.find(name, "%-science%-pack") then has_science_pack = true end
                        end
                        if string.find(name, "datacell%-") then has_datacell = true end
                    end
                end

                local should_exclude = has_datacell and not has_science_pack
                if not has_pack and not should_exclude and not has_gold_pack then
                    table.insert(tech.unit.ingredients, {science_pack_name, 1})
                end
            end
        end
    end
end

function TIMSABA.numeral_tier(icon_data, tier, tint)
    local icons = angelsmods.functions.add_number_icon_layer({icon_data}, tier, tint) return icons
end