-- Why each bundle is loaded:
-- Levels/Coop_006/Coop_006: sky textures for RealityMod
-- Levels/MP_013/MP_013: 5 m ladder, helipad decal, barrack stairs, catwalk railing; the level that ConquestLarge belongs to
-- Levels/MP_013/ConquestLarge: Vodnik (T-90, M1A2, AH-6 and Z-11W are in it too)
-- Levels/MP_012/MP_012: the level that Conquest_Large belongs to
-- Levels/MP_012/Conquest_Large: Ka-60

return {
	terrainAssetName = 'Levels/XP1_004/XP1_004_Terrain8k',
	superBundles = {
		'Levels/Coop_006/Coop_006',
		'MpChunks',
		'Levels/MP_012/MP_012',
		'Levels/MP_013/MP_013'
	},
	bundles = {
		-- [3] is ResourceCompartment_Game: one key, or the later one silently replaces the earlier.
		[3] = {
			'Levels/Coop_006/Coop_006', -- sky textures used by RealityMod's VE presets for this map
			'Levels/MP_013/MP_013',
			'Levels/MP_012/MP_012'
		},
		[4] = {
			'levels/MP_013/ConquestLarge',
			'Levels/MP_012/Conquest_Large'
		}
	},
	registries = {
		[3] = {
			'Levels/Coop_006/Coop_006',
			'Levels/MP_013/MP_013',
			'Levels/MP_012/MP_012'
		},
		[4] = {
			'levels/MP_013/ConquestLarge',
			'Levels/MP_012/Conquest_Large'
		}
	},
	uiBundles = {
	},
	blueprintGuidsToBlock = {
	},
	exceptionGameModeList = {
	}
}
