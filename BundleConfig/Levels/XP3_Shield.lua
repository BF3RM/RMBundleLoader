-- Why each bundle is loaded:
-- Levels/Coop_006/Coop_006: boulders 01 to 03; also sky textures for RealityMod
-- Levels/XP3_Alborz/XP3_Alborz: pine trees, beech bush
-- Levels/MP_013/MP_013: the level that ConquestLarge belongs to
-- Levels/Coop_003/ab00_art_sewer_parent: the 10 m ladder (props/streetprops/ladder_10m). Coop_003 is its level
-- Levels/MP_013/ConquestLarge: Vodnik (T-90, M1A2, AH-6 and Z-11W are in it too); also the AH-6 wreck parts placed on this map

return {
	terrainAssetName = 'levels/xp3_legrandval/terrain/legrandval',
	superBundles = {
		'Levels/Coop_006/Coop_006',
		'Xp3Chunks',
		'Levels/XP3_Alborz/XP3_Alborz',
		'Levels/MP_013/MP_013',
		'Levels/Coop_003/Coop_003',
	},
	bundles = {
		[ResourceCompartment.ResourceCompartment_Game] = {
			'Levels/Coop_006/Coop_006', -- sky textures used by RealityMod's VE presets for this map
			'Levels/XP3_Alborz/XP3_Alborz',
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
			'Levels/Coop_006/Coop_006',
			'levels/coop_003/ab00_art_sewer_parent'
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
