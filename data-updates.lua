require("prototypes-update.base.base-update-icon-building")
require("prototypes-update.base.base-update-icon-technology")
require("prototypes-update.angels.angels-update-icon-building")
require("prototypes-update.angels.angels-update-icon-technology")
require("prototypes-update.bobs.bobs-update-icon-building")
require("prototypes-update.bobs.bobs-update-icon-technology")

require("prototypes-update.update-technology")
require("prototypes-update.update-technology-space")

require("prototypes-update.update-name-recipe")
require("prototypes-update.update-icons")
require("prototypes-update.update-equipment-grid")

require("prototypes-update.base.base-override")
require("prototypes-update.base.base-logistics")
require("prototypes-update.base.base-production")
require("prototypes-update.base.base-intermediate-products")
require("prototypes-update.base.base-combat-part-one")
require("prototypes-update.base.base-combat-part-two")

require("prototypes-update.bobs.bobs-override")
require("prototypes-update.bobs.bobs-advanced-logistics")
require("prototypes-update.bobs.bobs-modules")

require("prototypes-update.angels.angels-override-one")
require("prototypes-update.angels.angels-override-two")
require("prototypes-update.angels.angels-resource-refining")
require("prototypes-update.angels.angels-metallurgy-smelting")
require("prototypes-update.angels.angels-metallurgy-casting")
require("prototypes-update.angels.angels-water-treatment")
require("prototypes-update.angels.angels-petrochem-refining")
require("prototypes-update.angels.angels-bioprocessing-nauvis")
require("prototypes-update.angels.angels-bioprocessing-vegetabilis")
require("prototypes-update.angels.angels-bioprocessing-animalis")

require("prototypes-update.space-age.space-age-override")

-- FIRST CIRCLE PLANETS
require("prototypes-update.space-age.vulcanus.vulcanus-override")
require("prototypes-update.space-age.gleba.gleba-override")
require("prototypes-update.space-age.fulgora.fulgora-override")

-- SECOND CIRCLE PLANETS
require("prototypes-update.planet.moshine.moshine-override")
require("prototypes-update.planet.arig.arig-override")
require("prototypes-update.planet.hyarion.hyarion-override")
require("prototypes-update.planet.tellus.tellus-override")
require("prototypes-update.planet.tellus.tellus-update-icon")
require("prototypes-update.planet.corrundum.corrundum-override")
require("prototypes-update.planet.castra.castra-override")
require("prototypes-update.planet.shchierbin.shchierbin-override")
require("prototypes-update.planet.muria.muria-override")
require("prototypes-update.planet.pelagos.pelagos-override")
require("prototypes-update.planet.apia-carnova.apia-carnova-override")

-- THIRD CIRCLE PLANETS
require("prototypes-update.space-age.aquilo.aquilo-override")
require("prototypes-update.space-age.aquilo.aquilo-asteroid-spawn")

require("prototypes-update.planet.paracelsin.paracelsin-override")
require("prototypes-update.planet.maraxsis.maraxsis-override")

-- FOURTH CIRCLE PLANETS
require("prototypes-update.planet.vesta.vesta-override")

-- MOONS
require("prototypes-update.planet.muluna.muluna-override")
require("prototypes-update.planet.panglia.panglia-override")
require("prototypes-update.planet.frozeta.frozeta-override")
require("prototypes-update.planet.terrapalus.terrapalus-override")
require("prototypes-update.planet.lignumis.lignumis-override")
require("prototypes-update.planet.lignumis.lignumis-update-icon-building")
require("prototypes-update.planet.lignumis.lignumis-update-lumber-mill")

-- OTHER STAR SYSTEMS
require("prototypes-update.planet.aegis-bellicos.aegis-bellicos-override")

-- FINAL CIRCLE PLANETS
require("prototypes-update.planet.shattered.shattered-override")

-- ???
require("prototypes-update.planet.eneas.eneas-override")
--require("prototypes-update.planet.rubia.rubia-override")
--require("prototypes-update.planet.cubium.cubium-override")
--require("prototypes-update.planet.nexus.nexus-override")

require("prototypes-update.planet.asteroid-belt-override")

require("prototypes-update.mods.mods-override")
require("prototypes-update.mods.dynamic-underground-belts")
require("prototypes-update.mods.dynamic-pipe-to-ground")
require("prototypes-update.mods.freezing")
require("prototypes-update.mods.refresh")

require("prototypes-update.mods.flare-stack")
require("prototypes-update.mods.rocket-silo-construction")
require("prototypes-update.mods.transport-drones")
require("prototypes-update.mods.jatz-distribution")

require("prototypes-update.update-settings")
require("prototypes-update.update-horogon-balance")

local function check_array_for_nils(arr, label)
    if type(arr) ~= "table" then return end

    local max_idx = 0
    local count = 0
    for k, _ in pairs(arr) do
        if type(k) == "number" then
            count = count + 1
            if k > max_idx then max_idx = k end
        end
    end

    if max_idx > count then
        for i = 1, max_idx do
            if arr[i] == nil then
                log("[TIMSABA DEBUG] Найден nil в " .. label .. " на позиции [" .. i .. "]")
            end
        end
    end
end

local function check_all_prototypes_for_nils()
    for name, recipe in pairs(data_recipe) do
        check_array_for_nils(recipe.ingredients, "recipe['" .. name .. "'].ingredients")
        check_array_for_nils(recipe.results,     "recipe['" .. name .. "'].results")
    end

    for name, tech in pairs(data_technology) do
        check_array_for_nils(tech.prerequisites, "technology['" .. name .. "'].prerequisites")
        check_array_for_nils(tech.effects,       "technology['" .. name .. "'].effects")
        if tech.unit then
            check_array_for_nils(tech.unit.ingredients, "technology['" .. name .. "'].unit.ingredients")
        end
    end
end

check_all_prototypes_for_nils()