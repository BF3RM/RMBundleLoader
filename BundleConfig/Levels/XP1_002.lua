-- Why each bundle is loaded:
-- Levels/Coop_006/Coop_006: Iran fence, ME_House01 destruction, rubble piles, tire stacks, missile container; also sky textures for RealityMod
-- Levels/XP5_001/XP5_001: concrete blocks, border fence, storage and boat houses, dam bridge, stairs; the level that the next two belong to
-- Levels/XP5_001/CQS: dirt bike (KLR650), AH-1Z, Mi-28, T-90
-- Levels/XP5_001/Air_Superiority: F/A-18F and Su-35 that spawn in the air

return {
	terrainAssetName = 'Levels/XP1_002/Terrain_2/GulfTerrain_03', --XPACK1_001_Terrain.txt/json
	superBundles = {
		'Levels/Coop_006/Coop_006',
		'Xp5Chunks',
		'Levels/XP5_001/XP5_001',
	},
	bundles = {
		[ResourceCompartment.ResourceCompartment_Game] = {
			'Levels/Coop_006/Coop_006', -- sky textures used by RealityMod's VE presets for this map
			'Levels/XP5_001/XP5_001',
			'Levels/XP5_001/CQS',
			'Levels/XP5_001/Air_Superiority',
		},
	},
	registries = {
		[ResourceCompartment.ResourceCompartment_Game] = {
			'Levels/Coop_006/Coop_006',
			'Levels/XP5_001/CQS'
		}
	},
	uiBundles = {
	},
	blueprintGuidsToBlock = {

	},
	exceptionGameModeList = {

	}
}
