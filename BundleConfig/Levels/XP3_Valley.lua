-- Why each bundle is loaded:
-- Levels/XP5_002/XP5_002: the level that CTF belongs to
-- Levels/XP5_002/CTF: Kornet, TOW, dirt bike (KLR650), T-90, M1A2, AH-6

return {
	terrainAssetName = 'Levels/MP_Canyon/MP_Canyon_Terrain/MP_Canyon_Terrain/MP_Canyon_Terrain',
	superBundles = {
		'levels/XP5_002/XP5_002'
	},
	bundles = {
		[3] = {
			'levels/XP5_002/XP5_002'
		},
		[4] = {
			'levels/XP5_002/ctf'
		}
	},
	registries = {
		[4] = {
			'levels/XP5_002/ctf'
		}
	},
	uiBundles = {
	},
	blueprintGuidsToBlock = {

	},
	exceptionGameModeList = {
	}
}
