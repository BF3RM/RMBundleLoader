-- Why each bundle is loaded:
-- Levels/Coop_006/Coop_006: palm bushes, tire stacks, containers, concrete bridge parts; also sky textures for RealityMod
-- Levels/Coop_010/Coop_010: objects/deadperson_01/deadperson_03
-- Levels/MP_013/MP_013: concrete blocks, large containers, HESCOs, catwalks, warehouse parts, fences; the level that ConquestLarge belongs to
-- Levels/MP_013/ConquestLarge: Vodnik (T-90, M1A2, AH-6 and Z-11W are in it too)

return {
	terrainAssetName = 'Levels/XP1_001/XPACK1_001_Terrain', --XPACK1_001_Terrain.txt/json
	superBundles = {
		'Levels/Coop_006/Coop_006',
		'Levels/Coop_010/Coop_010',
		'Levels/MP_013/MP_013',
	},
	bundles = {
		[ResourceCompartment.ResourceCompartment_Game] = {
			'Levels/Coop_006/Coop_006', -- sky textures used by RealityMod's VE presets for this map
			'Levels/Coop_010/Coop_010',
			'Levels/MP_013/MP_013'
		},
		[4] = {
			'Levels/MP_013/ConquestLarge'
		}
	},
	registries = {
		[ResourceCompartment.ResourceCompartment_Game] = {
			'Levels/Coop_006/Coop_006'
		},
		[4] = {
			'Levels/MP_013/ConquestLarge'
		}
	},
	uiBundles = {
	},
	blueprintGuidsToBlock = {
	},
	exceptionGameModeList = {
	}
}
