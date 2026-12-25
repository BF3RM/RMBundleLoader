-- Why each bundle is loaded:
-- Levels/Coop_006/Coop_006: palm bushes, tire stacks, construction pipes, brick walls, Iraq fence, water tower ruin; also sky textures for RealityMod
-- Levels/MP_017/MP_017: harbor blocks, warehouse and catwalk parts, border fence, sandbags, canal bridge; the level that CQL belongs to
-- Levels/Coop_003/ab00_art_sewer_parent: the 10 m ladder (props/streetprops/ladder_10m). Coop_003 is its level
-- Levels/MP_017/CQL: AAV-7A1, F/A-18F, AH-1Z, Mi-28, Venom, Su-35, T-90, BMP-2, LAV-25, Growler, VDV buggy
-- Levels/XP3_Desert/RushLarge0: this map's own Rush vehicles: AAV-7A1, Su-25, A-10, Stryker, Sprut-SD, C-RAM, RHIB, quad bike

return {
	terrainAssetName = 'Levels/XP3_Desert/Terrain/Terrain_8k',
	superBundles = {
		'Levels/Coop_006/Coop_006',
		'levels/MP_017/MP_017',
		'Levels/Coop_003/Coop_003',
	},
	bundles = {
		[ResourceCompartment.ResourceCompartment_Game] = {
			'Levels/Coop_006/Coop_006', -- sky textures used by RealityMod's VE presets for this map
			'levels/MP_017/MP_017',
			'Levels/Coop_003/Coop_003',
			'levels/coop_003/ab00_art_sewer_parent'
		},
		[4] = {
			'Levels/MP_017/CQL',
			'levels/xp3_desert/rushlarge0'
		}
	},
	registries = {
		[ResourceCompartment.ResourceCompartment_Game] = {
			'Levels/Coop_006/Coop_006',
			'levels/coop_003/ab00_art_sewer_parent'
		},
		[4] = {
			'Levels/MP_017/CQL',
			'levels/xp3_desert/rushlarge0'
		}
	},
	uiBundles = {
	},
	blueprintGuidsToBlock = {
	},
	exceptionGameModeList = {
	}
}
