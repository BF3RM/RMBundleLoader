-- Why each bundle is loaded:
-- Levels/Coop_003/Coop_003: street lamps (lamppostbig_02)
-- Levels/Coop_003/ab00_art_sewer_parent: the 10 m ladder (props/streetprops/ladder_10m), debris pile
-- Levels/MP_013/ConquestLarge: Vodnik (T-90, M1A2, AH-6 and Z-11W are in it too). Its level bundle MP_013 is left out: it has the storeroom that this map breaks too

return {
	terrainAssetName = 'Levels/XP5_003/XP5_003_Terrain/XP5_003_Terrain',
	superBundles = {
		'Levels/MP_013/MP_013',
		'Levels/Coop_003/Coop_003',
	},
	bundles = {
		[ResourceCompartment.ResourceCompartment_Game] = {
			'Levels/Coop_003/Coop_003',
			'levels/coop_003/ab00_art_sewer_parent'
		},
		[4] = {
			'Levels/MP_013/ConquestLarge'
		}
	},
	registries = {
		[ResourceCompartment.ResourceCompartment_Game] = {
			'levels/coop_003/ab00_art_sewer_parent',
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
