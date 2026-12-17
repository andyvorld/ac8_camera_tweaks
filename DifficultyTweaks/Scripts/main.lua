-- DifficultyTweaks Tweaks

local Config = require("config")

local SettingsMenu = require("settings_menu")
local settingsHandle

local runtime = { active = true }
ModRef.OnUnload = function()
    print("[DifficultyTweaks] DifficultyTweaks is unloading.")
    runtime.active = false

    if settingsHandle then settingsHandle.detach() end
end

local DT_Difficulty = {
    fullName = "DataTable /Game/Datatables/Difficulty/DT_Difficulty.DT_Difficulty",
    instance = nil
}

function DT_Difficulty.GetTable(self)
    if (self.instance ~= nil) then
        return self.instance
    end

    local dts = FindAllOf("DataTable")
    for _, dt in ipairs(dts) do
        if dt:GetFullName() == self.fullName then
            self.instance = dt
        end
    end

    return self.instance
end

local function ApplyUpdate()
    local dt = DT_Difficulty:GetTable()
    if dt == nil then return end

    print("[DifficultyTweaks] Found difficulty data table, patching ...")
    dt:ForEachRow(function(rowName, rowData)
        if Config[rowName] ~= nil then
            print(rowName)
            for k, v in pairs(Config[rowName]) do
                if k == "PlayerHealthModifier" then
                    rowData[k] = v * Config.General.PlayerHpMult * 1.0 / 100.0;
                elseif k == "MissionClearMRPModifier" then
                    rowData[k] = v * Config.General.MRPMult * 1.0 / 100.0;
                else
                    rowData[k] = v
                end
            end
        end
    end)
end

NotifyOnNewObject('/Script/Engine.DataTable', function(dt)
    if not runtime.active then return true end

    if dt:GetFullName() == DT_Difficulty.fullName then
        DT_Difficulty.instance = dt
        ApplyUpdate()
        return true
    end
end)

settingsHandle = SettingsMenu.attachSettings(Config, ApplyUpdate)
if settingsHandle == nil then
    ApplyUpdate()
end
