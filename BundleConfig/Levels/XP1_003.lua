-- Why each bundle is loaded:
-- Levels/Coop_010/Coop_010: objects/deadperson_01/deadperson_03, objects/shopshowcase_02
-- Levels/MP_013/MP_013: bushes, catwalks, rocks, warehouse walls, concrete blocks, fences; the level that ConquestLarge belongs to
-- Levels/Coop_003/ab00_art_sewer_parent: the 10 m ladder (props/streetprops/ladder_10m). Coop_003 is its level
-- Levels/MP_013/ConquestLarge: Vodnik (T-90, M1A2, AH-6 and Z-11W are in it too)

return {
	terrainAssetName = 'Levels/XP1_003/XPACK1_003_Terrain',
	superBundles = {
		'Levels/Coop_010/Coop_010',
		'Levels/MP_013/MP_013',
		'Levels/Coop_003/Coop_003'
	},
	bundles = {
		[ResourceCompartment.ResourceCompartment_Game] = {
			'Levels/Coop_010/Coop_010',
			'Levels/MP_013/MP_013',
			'Levels/Coop_003/Coop_003',
			'levels/coop_003/ab00_art_sewer_parent'
		},
		[4] = {
			'Levels/MP_013/ConquestLarge'
		}
	},
	registries = {
		[ResourceCompartment.ResourceCompartment_Game] = {
			'levels/coop_003/ab00_art_sewer_parent'
		},
		[4] = {
			'Levels/MP_013/ConquestLarge',
		}
	},
	uiBundles = {
	},
	blueprintGuidsToBlock = {

	},
	exceptionGameModeList = {

	}
}
