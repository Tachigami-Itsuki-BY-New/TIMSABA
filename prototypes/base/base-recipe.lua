TIMSABA.functions.create_recipes
({
    {
        name = pistol,
        categories = {crafting},
        subgroup = data_gun[pistol].subgroup,
        order = data_gun[pistol].order,
        enabled = true,
        allow_quality = true,
        energy_required = 1,
        ingredients =
        {
            {type = item, name = iron_plate, amount = 4},
            {type = item, name = copper_plate, amount = 4}
        },
        results = {{type = item, name = pistol, amount = 1}},
        main_product = pistol
    }
})

petroleum_jelly_2 = "petroleum-jelly-2"
if mods[bobwarfare] then
    TIMSABA.functions.create_recipes
    ({
        {
            localised_name = {"item-name." .. petroleum_jelly},
            name = petroleum_jelly_2,
            categories = {chemistry},
            subgroup = is_ammo_parts,
            icons = TWO_D_I(hydrogen_angels, carbon_monoxide_angels, petroleum_jelly, steam, number_2),
            order = a_a,
            -- (2n+1)H₂(g) + nCO(g) --> CnH2n+2(s) + nH₂O(g) (n = 32) petroleum_jelly (18-35)
            ingredients =
            {
                {type = fluid, name = hydrogen_angels, amount = 975},
                {type = fluid, name = carbon_monoxide_angels, amount = 480},
                {type = item, name = s_steel_catalyst_Fe_K_Cu, amount = 1}
            },
            results =
            {
                {type = item, name = petroleum_jelly, amount = 1},
                {type = fluid, name = steam, amount = 480},
                {type = item, name = s_steel_catalyst_Fe_K_Cu, amount = 1},
                {type = item, name = s_steel_catalyst_carrier, amount = 1}
            },
            main_product = petroleum_jelly,
            crafting_machine_tint = TIMSABA.functions.get_recipe_tints({"C32H66", "HHH", "CO", "StStSt"})
        }
    })
end