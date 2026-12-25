-- Why each bundle is loaded:
-- Levels/MP_012/MP_012: C-RAM; the level that TutorialMP belongs to
-- Levels/MP_012/TutorialMP: F/A-18F, Mi-28

return {
    terrainAssetName = 'Levels/XP4_FinancialDistrict/Terrain4k/XP4_FD_Terrain/XP4_FD_Terrain',
    superBundles = {
        'MpChunks',
        'Levels/MP_012/MP_012',
    },
    bundles = {
        [ResourceCompartment.ResourceCompartment_Game] = {
            'Levels/MP_012/MP_012'
        },
		[4] = {
			'levels/mp_012/tutorialmp'
        }
    },
    registries = {
		[4] = {
			'levels/mp_012/tutorialmp'
        }
    },
    uiBundles = {
    },
    blueprintGuidsToBlock = {
    },
    exceptionGameModeList = {
    }
}
