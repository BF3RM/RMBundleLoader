-- Why each bundle is loaded:
-- Levels/XP3_Shield/XP3_Shield: rock formation, tire stacks
-- Levels/MP_017/MP_017: border and barbed wire fences, sandbags, jersey barriers, plank stacks, vehicle shed; the level that R belongs to
-- Levels/MP_017/R: AAV-7A1, Tunguska, Venom, RHIB
-- Levels/XP3_Alborz/RushLarge0: this map's own Rush vehicles: AAV-7A1, T-90, Su-25, A-10, Stryker, quad bike

return {
	terrainAssetName = 'Levels/MP_WhitePeak/Terrain/Terrain',
	superBundles = {
		'Xp3Chunks',
		'Levels/XP3_Shield/XP3_Shield',
		'levels/MP_017/MP_017'
	},
	bundles = {
		[ResourceCompartment.ResourceCompartment_Game] = {
			'Levels/XP3_Shield/XP3_Shield',
			'levels/MP_017/MP_017'
		},
		[4] = {
			'Levels/MP_017/R',
			'levels/xp3_alborz/rushlarge0'
		}
	},
	registries = {
		[4] = {
			'Levels/MP_017/R',
			'levels/xp3_alborz/rushlarge0'
		}
	},
	uiBundles = {
	},
	blueprintGuidsToBlock = {
	},
	exceptionGameModeList = {
	}
}
