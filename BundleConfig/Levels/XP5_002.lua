-- Why each bundle is loaded:
-- Levels/Coop_006/Coop_006: ME_House01 destruction, linden tree, water tower, tire stacks, cable rolls; also sky textures for RealityMod
-- Levels/MP_012/MP_012: desert bushes, HESCOs, rocks, border fence, oil silo, construction fence
-- Levels/XP5_002/Air_Superiority: this map's own F/A-18F and Su-35 that spawn in the air. The F/A-18 wreck placed on this map is in it too
-- Levels/MP_013/ConquestLarge: Vodnik (T-90, M1A2, AH-6 and Z-11W are in it too)

return {
	terrainAssetName = 'Levels/XP5_002/XP5_002_Terrain/XP5_002_Terrain',
	superBundles = {
		'Levels/Coop_006/Coop_006',
		'MpChunks',
		'Levels/MP_012/MP_012',
		'Levels/MP_013/MP_013',
	},
	bundles = {
		[ResourceCompartment.ResourceCompartment_Game] = {
			'Levels/Coop_006/Coop_006', -- sky textures used by RealityMod's VE presets for this map
			'Levels/MP_012/MP_012'
		},
		[4] = {
			'levels/xp5_002/air_superiority',
			'Levels/MP_013/ConquestLarge'
		}
	},
	registries = {
		[ResourceCompartment.ResourceCompartment_Game] = {
			'Levels/Coop_006/Coop_006'
		},
		[4] = {
			'levels/xp5_002/air_superiority',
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
