--[[
Copyright (c) [2023] [Flash_Hit a/k/a Bree_Arnold]

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in
all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.
--]]

if Class then
	-- Using LoggingClass
	---@class BundleLoader:Class
	---@overload fun():BundleLoader
	---@diagnostic disable-next-line: assign-type-mismatch
	BundleLoader = Class("BundleLoader")
else
	BundleLoader = class("BundleLoader")

	-- These formatted their message and dropped it, so not even an error ever reached the log.
	-- Errors and warnings always print; the per-bundle debug trace only with DEBUG = true.
	function BundleLoader:debug(message, ...)
		if not DEBUG then return end
		print(string.format("[BundleLoader] DEBUG: " .. message, ...))
	end

	function BundleLoader:error(message, ...)
		print(string.format("[BundleLoader] ERROR: " .. message, ...))
	end

	function BundleLoader:warn(message, ...)
		print(string.format("[BundleLoader] WARNING: " .. message, ...))
	end
end

---@enum UiBundleTypes
UiBundleTypes = {
	Unknown = 0,
	Loading = 1,
	Playing = 2,
	PreEndOfRound = 3,
	EndOfRound = 4
}

function BundleLoader:__init()
	self.currentLevelConfig = {}
	self.currentGameModeConfig = {}
	self.currentLevelGameModeConfig = {}
	self.commonConfig = BundleLoader.GetCommonBundleConfig()
	self.LevelName = nil
	self.commonSuperBundlesMounted = false
	-- Only the VISUAL terrain of another level is dropped. Cancelling Terrain:Load makes VU hand the
	-- engine a placeholder object in place of the TerrainStreamingTree, and VU's terrain editing
	-- (TerrainEditing:ApplyHeightEdit, used by MapEditor) then walks a heightfield that does not
	-- exist and takes the client down. The streaming tree of a level whose world is not created is
	-- only data: it is never drawn and nothing collides with it.
	Hooks:Install("VisualTerrain:Load", 999, self, self.OnTerrainLoad)
	Events:Subscribe('Level:RegisterEntityResources', self, self.OnLevelRegisterEntityResources)

	return self
end

function BundleLoader:OnLevelDestroy()
	self:debug("Level destroyed, cleaning up bundles...")

	-- Unmount level-specific SuperBundles
	if self.currentLevelConfig.superBundles then
		for _, l_SuperBundle in ipairs(self.currentLevelConfig.superBundles) do
			self:debug("Unmounting Level SuperBundle: %s", l_SuperBundle)
			ResourceManager:UnmountSuperBundle(l_SuperBundle)
		end
	end

	-- Unmount level+gamemode SuperBundles
	if self.currentLevelGameModeConfig.superBundles then
		for _, l_SuperBundle in ipairs(self.currentLevelGameModeConfig.superBundles) do
			self:debug("Unmounting Level+GameMode SuperBundle: %s", l_SuperBundle)
			ResourceManager:UnmountSuperBundle(l_SuperBundle)
		end
	end

	-- Unmount gamemode SuperBundles
	if self.currentGameModeConfig.superBundles then
		for _, l_SuperBundle in ipairs(self.currentGameModeConfig.superBundles) do
			self:debug("Unmounting GameMode SuperBundle: %s", l_SuperBundle)
			ResourceManager:UnmountSuperBundle(l_SuperBundle)
		end
	end

	-- Clear configs
	self.currentLevelConfig = {}
	self.currentGameModeConfig = {}
	self.currentLevelGameModeConfig = {}
	self.LevelName = nil

	-- Force garbage collection
	collectgarbage("collect")
	collectgarbage("collect")

	self:debug("Cleanup complete.")
end

function BundleLoader:UpdateConfig()
	self.currentLevelConfig = BundleLoader.GetLevelBundleConfig()
	self.currentGameModeConfig = BundleLoader.GetGameModeBundleConfig()
	self.currentLevelGameModeConfig = BundleLoader.GetLevelAndGameModeBundleConfig()

	local s_LevelName = SharedUtils:GetLevelName()
	self.LevelName = s_LevelName
	if s_LevelName and self.currentGameModeConfig.exceptionLevelList then
		for _, l_LevelName in ipairs(self.currentGameModeConfig.exceptionLevelList) do
			if s_LevelName:match(l_LevelName) then
				self.currentGameModeConfig = {}
				break
			end
		end
	end

	local s_GameMode = SharedUtils:GetCurrentGameMode()
	if s_GameMode and self.currentLevelConfig.exceptionGameModeList then
		for _, l_GameMode in ipairs(self.currentLevelConfig.exceptionGameModeList) do
			if s_GameMode:match(l_GameMode) then
				self.currentLevelConfig = {}
				break
			end
		end
	end
end

function BundleLoader:OnEntityCreateFromBlueprint(p_HookCtx, p_Blueprint, p_Transform, p_Variation, p_ParentRepresentative)
	if self.currentLevelConfig.blueprintGuidsToBlock and self.currentLevelConfig.blueprintGuidsToBlock[tostring(p_Blueprint.instanceGuid)] then
		p_HookCtx:Return()
	end
end

function BundleLoader:GetUIBundleType(p_Bundles)
	for _, l_Bundle in ipairs(p_Bundles) do
		if l_Bundle:match("UiLoading") then
			return UiBundleTypes.Loading
		elseif l_Bundle:match("UiPlaying") then
			return UiBundleTypes.Playing
		elseif l_Bundle:match("UiPreEndOfRound") then
			return UiBundleTypes.PreEndOfRound
		elseif l_Bundle:match("UiEndOfRound") then
			return UiBundleTypes.EndOfRound
		end
	end

	return UiBundleTypes.Unknown
end

local function _ContainsBundle(p_Bundles, p_Bundle)
	p_Bundle = p_Bundle:lower()

	for _, l_Bundle in ipairs(p_Bundles) do
		if l_Bundle:lower() == p_Bundle then
			return true
		end
	end

	return false
end

function BundleLoader:AddBundles(p_Bundles, p_BundlesToAdd)
	for l_Index, l_Bundle in ipairs(p_BundlesToAdd) do
		if _ContainsBundle(p_Bundles, l_Bundle) then
			self:debug("Ignoring bundle '%s'. It is already in the list.", l_Bundle)
		else
			self:debug("%s: %s", l_Index, l_Bundle)
			table.insert(p_Bundles, l_Bundle)
		end
		::continue::
	end
end

function BundleLoader:GetBundles(p_Bundles, p_Compartment)
	local s_Bundles = {}
	self:debug("Loading compartment %s", p_Compartment)

	if self.commonConfig.bundles and self.commonConfig.bundles[p_Compartment] then
		self:debug("Common Config Bundles:")
		self:AddBundles(s_Bundles, self.commonConfig.bundles[p_Compartment])
	end

	if self.currentLevelConfig.bundles and self.currentLevelConfig.bundles[p_Compartment] then
		self:debug("Current Level Config Bundles:")
		self:AddBundles(s_Bundles, self.currentLevelConfig.bundles[p_Compartment])
	end

	if self.currentLevelGameModeConfig.bundles and self.currentLevelGameModeConfig.bundles[p_Compartment] then
		self:debug("Current Level + GameMode Config Bundles:")
		self:AddBundles(s_Bundles, self.currentLevelGameModeConfig.bundles[p_Compartment])
	end

	if self.currentGameModeConfig.bundles and self.currentGameModeConfig.bundles[p_Compartment] then
		self:debug("Current GameMode Config Bundles:")
		self:AddBundles(s_Bundles, self.currentGameModeConfig.bundles[p_Compartment])
	end

	-- Handle special client compartment
	if p_Compartment == ResourceCompartment.ResourceCompartment_Frontend then
		local s_Type = self:GetUIBundleType(p_Bundles)
		if self.commonConfig.uiBundles and self.commonConfig.uiBundles[s_Type] then
			self:debug("Common Config UI Bundles:")
			self:AddBundles(s_Bundles, self.commonConfig.uiBundles[s_Type])
		end

		if self.currentLevelConfig.uiBundles and self.currentLevelConfig.uiBundles[s_Type] then
			self:debug("Current Level Config UI Bundles:")
			self:AddBundles(s_Bundles, self.currentLevelConfig.uiBundles[s_Type])
		end

		if self.currentLevelGameModeConfig.uiBundles and self.currentLevelGameModeConfig.uiBundles[s_Type] then
			self:debug("Current Level + GameMode Config UI Bundles:")
			self:AddBundles(s_Bundles, self.currentLevelGameModeConfig.uiBundles[s_Type])
		end

		if self.currentGameModeConfig.uiBundles and self.currentGameModeConfig.uiBundles[s_Type] then
			self:debug("Current GameMode Config UI Bundles:")
			self:AddBundles(s_Bundles, self.currentGameModeConfig.uiBundles[s_Type])
		end
	end

	self:debug("Game Bundles:")
	self:AddBundles(s_Bundles, p_Bundles)

	return s_Bundles
end

function BundleLoader:OnMountSuperBundles()
	-- Only mount common SuperBundles ONCE
	if not self.commonSuperBundlesMounted and self.commonConfig.superBundles then
		for l_Index, l_SuperBundle in ipairs(self.commonConfig.superBundles) do
			self:debug("Mounting Common SuperBundle %s: %s.", l_Index, l_SuperBundle)
			ResourceManager:MountSuperBundle(l_SuperBundle)
			::continue::
		end

		-- Mark as mounted so we don't do it again
		self.commonSuperBundlesMounted = true
		self:debug("Common SuperBundles mounted (will not remount on next map).")
	end

	-- Always mount level-specific SuperBundles
	if self.currentLevelConfig.superBundles then
		for l_Index, l_SuperBundle in ipairs(self.currentLevelConfig.superBundles) do
			self:debug("Mounting Level SuperBundle %s: %s.", l_Index, l_SuperBundle)
			ResourceManager:MountSuperBundle(l_SuperBundle)
		end
	end

	if self.currentLevelGameModeConfig.superBundles then
		for l_Index, l_SuperBundle in ipairs(self.currentLevelGameModeConfig.superBundles) do
			self:debug("Mounting Level + GameMode SuperBundle %s: %s.", l_Index, l_SuperBundle)
			ResourceManager:MountSuperBundle(l_SuperBundle)
		end
	end

	if self.currentGameModeConfig.superBundles then
		for l_Index, l_SuperBundle in ipairs(self.currentGameModeConfig.superBundles) do
			self:debug("Mounting GameMode SuperBundle %s: %s.", l_Index, l_SuperBundle)
			ResourceManager:MountSuperBundle(l_SuperBundle)
		end
	end

	self:debug("Mounted all SuperBundles.")
end

function BundleLoader:AddRegistries(p_Registries)
	for l_Compartment, l_Names in pairs(p_Registries) do
		for _, l_Name in ipairs(l_Names) do
			self:AddRegistry(l_Name, l_Compartment)
		end
	end
end

---Register the RegistryContainer of bundle `p_Name`'s SubWorldData in `p_Compartment`. A name that
---cannot be resolved is reported and skipped; the others are still added.
function BundleLoader:AddRegistry(p_Name, p_Compartment)
	self:debug("Adding RegistryContainer from '%s' to compartment %s.", p_Name, p_Compartment)
	local s_SubWorldData = ResourceManager:SearchForDataContainer(p_Name)

	if not s_SubWorldData then
		self:error("Failed to find the SubWorldData for '%s'.", p_Name)
		return
	end

	s_SubWorldData = SubWorldData(s_SubWorldData)

	if not s_SubWorldData.registryContainer then
		self:error("Failed to find the RegistryContainer to add for '%s'.", p_Name)
		return
	end

	ResourceManager:AddRegistry(s_SubWorldData.registryContainer, p_Compartment)
end

---VEXT Shared Level:RegisterEntityResources Event
---@param p_LevelData DataContainer|LevelData @needs to be upcasted to LevelData
function BundleLoader:OnLevelRegisterEntityResources(p_LevelData)
	if self.commonConfig.registries then
		self:AddRegistries(self.commonConfig.registries)
	end

	if self.currentLevelConfig.registries then
		self:AddRegistries(self.currentLevelConfig.registries)
	end

	if self.currentLevelGameModeConfig.registries then
		self:AddRegistries(self.currentLevelGameModeConfig.registries)
	end

	if self.currentGameModeConfig.registries then
		self:AddRegistries(self.currentGameModeConfig.registries)
	end
end

---VEXT Shared ResourceManager:LoadBundles Hook
---@param p_HookCtx HookContext
---@param p_Bundles string[]
---@param p_Compartment ResourceCompartment|integer
function BundleLoader:OnLoadBundles(p_HookCtx, p_Bundles, p_Compartment)
	if p_Compartment == ResourceCompartment.ResourceCompartment_Game then
		self:UpdateConfig()
		self:OnMountSuperBundles()
	end

	p_HookCtx:Pass(self:GetBundles(p_Bundles, p_Compartment), p_Compartment)
end

---VEXT Shared VisualTerrain:Load Hook
---VEXT Shared Terrain:Load Hook
---@param p_HookCtx HookContext
---@param p_TerrainName string
function BundleLoader:OnTerrainLoad(p_HookCtx, p_TerrainName)
	if self.currentLevelGameModeConfig.terrainAssetName then
		if not string.find(p_TerrainName:lower(), self.currentLevelGameModeConfig.terrainAssetName:lower()) then
			p_HookCtx:Return()
		end

		return
	end

	if self.currentLevelConfig.terrainAssetName then
		if not string.find(p_TerrainName:lower(), self.currentLevelConfig.terrainAssetName:lower()) then
			p_HookCtx:Return()
		end
		return
	end

	-- No terrain named for this level. The bundles the config injects from other levels (Common's
	-- SP_Tank, SP_Bank, Coop_009, ...) bring those levels' terrains along, and without a filter they
	-- all load on top of this level's own. Drop the terrains under the folders of the injected levels
	-- only: the level's own terrain does not always live under its own folder (XP4_Parl's is under
	-- Levels/XP4_Parliament/), so anything not known to be foreign still loads, as before.
	local s_TerrainName = p_TerrainName:lower()

	for l_Folder, _ in pairs(self:InjectedLevelFolders()) do
		if s_TerrainName:sub(1, #l_Folder) == l_Folder then
			self:debug("Not loading terrain '%s': it belongs to injected level '%s'", p_TerrainName, l_Folder)
			p_HookCtx:Return()
			return
		end
	end
end

---Folders ("levels/sp_tank/") of the other levels whose bundles the active configs inject, never the
---running level's own.
---@return table<string, boolean>
function BundleLoader:InjectedLevelFolders()
	local s_Own = BundleLoader.LevelFolder(SharedUtils:GetLevelName())
	local s_Folders = {}
	local s_Configs = { self.commonConfig, self.currentLevelConfig, self.currentLevelGameModeConfig, self.currentGameModeConfig }

	for _, l_Config in ipairs(s_Configs) do
		if l_Config and l_Config.bundles then
			for _, l_Bundles in pairs(l_Config.bundles) do
				for _, l_Bundle in ipairs(l_Bundles) do
					local s_Folder = BundleLoader.LevelFolder(l_Bundle)

					if s_Folder and s_Folder ~= s_Own then
						s_Folders[s_Folder] = true
					end
				end
			end
		end
	end

	return s_Folders
end

---"levels/mp_001/" for "Levels/MP_001/MP_001", or nil.
---@param p_LevelName string|nil
---@return string|nil
function BundleLoader.LevelFolder(p_LevelName)
	if type(p_LevelName) ~= "string" then
		return nil
	end

	return p_LevelName:lower():match("^(levels/[^/]+/)")
end

-- NOTE: THIS BELOW EXPECTS A SPECIFIC STRUCTURE

-- Include modifications that should get loaded every time.
function BundleLoader.GetCommonBundleConfig()
	local s_Success, s_BundleConfig = pcall(require, "__shared/BundleLoader/BundleConfig/Common")
	return s_Success and s_BundleConfig or {}
end

-- Include level specific modifications. Only get loaded when the level does.
function BundleLoader.GetLevelBundleConfig()
	local s_LevelName = SharedUtils:GetLevelName():gsub(".*/", "")
	local s_Success, s_BundleConfig = pcall(require, string.format("__shared/BundleLoader/BundleConfig/Levels/%s", s_LevelName))
	return s_Success and s_BundleConfig or {}
end

-- Include gamemode specific modifications. Only get loaded when the gamemode does.
function BundleLoader.GetGameModeBundleConfig()
	local s_Success, s_BundleConfig = pcall(require, string.format("__shared/BundleLoader/BundleConfig/GameModes/%s", SharedUtils:GetCurrentGameMode()))
	return s_Success and s_BundleConfig or {}
end

-- Include level & gamemode specific modifications. Only get loaded when the level & gamemode does.
function BundleLoader.GetLevelAndGameModeBundleConfig()
	local s_LevelName = SharedUtils:GetLevelName():gsub(".*/", "")
	local s_Success, s_BundleConfig = pcall(require, string.format("__shared/BundleLoader/BundleConfig/Levels/%s/%s", s_LevelName, SharedUtils:GetCurrentGameMode()))
	return s_Success and s_BundleConfig or {}
end

BundleLoader = BundleLoader()

return BundleLoader
