if mods[lignumis_mods] then
    local molten_gold_mods = "molten-gold"
    local replace_prototypes =
    {
        [basic_circuit_board_mods] = basic_circuit_board,
        [molten_gold_mods] = gold_molten_angels,
    }
	TIMSABA.functions.replace_duplicate_prototypes(replace_prototypes)

    data_fluid[molten_gold_mods] = nil
    data_recipe[molten_gold_mods] = nil

    local delete_proto =
	{
        basic_circuit_board_mods
    }
	TIMSABA.functions.delete_duplicated_items(delete_proto)

    local delete_prototypes =
	{
        "basic-construction-robot-copper",
        "basic-portable-generator-equipment-copper",
        "basic-personal-roboport-equipment-copper",
        "basic-construction-robotics-copper",
        lumber_mill_lignumis .. "-copper",
		burner .. "-" .. L2_inserter,
        steam .. "-" .. inserter,
        steam .. "-" .. inserter .. "-iron",
        steam .. "-" .. L2_inserter,
        steam .. "-" .. L2_inserter .. "-iron",
        basic_circuit_board_mods .. "-copper",
        low_density_structure .. "-gold",
        processing_unit .. "-gold",
        "desiccation-" .. furnace .. "-iron",
        steam .. "-" .. assembling_machine .. "-iron",
        "gold-module-3",
        "burner-lamp",
        "burner-lamp-copper",
        "basic-storage-chest",
        "basic-roboport",
        "basic-repair-pack-copper",
        "wood-lab-copper",
        electronic_circuit .. "-iron",
        "experienced-quality-assembling-3",
        steam .. "-" .. assembling_machine,
        steam .. "-" .. tech_automation_1,
        "big-wooden-pole",
        "advanced-repair-pack"
	}
	TIMSABA.functions.delete_prototypes(delete_prototypes)

    for i, prerequisite in ipairs(data_technology[production_science_pack].prerequisites) do
        if prerequisite == tech_space_platform_thruster then
            table.remove(data_technology[production_science_pack].prerequisites, i) break
        end
    end

    for i, prerequisite in ipairs(data_technology[utility_science_pack].prerequisites) do
        if prerequisite == tech_space_platform_thruster then
            table.remove(data_technology[utility_science_pack].prerequisites, i) break
        end
    end
end