local M = {}

local Helpers = require("helpers")

---@generic T1, T2
---@param t T1[]
---@param fn fun(idx: integer, element: T1): T2
---@return T2[]
local function select(t, fn)
    local res = {}

    for i, el in ipairs(t) do
        res[#res + 1] = fn(i, el)
    end

    return res
end

---@generic T1, T2
---@param t T1[]
---@param fn fun(idx: integer, element: T1): T2[]
---@return T2[]
local function selectMany(t, fn)
    local res = {}

    for i, el in ipairs(t) do
        for _, el2 in ipairs(fn(i, el)) do
            res[#res + 1] = el2
        end
    end

    return res
end

local _difficulties = {
    "Casual",
    "Easy",
    "Normal",
    "Hard",
    "Ace",
}
local _difficultyLabel = {
    Casual = "Rookie",
    Easy = "Pilot",
    Normal = "Veteran",
    Hard = "Elite",
    Ace = "Ace",
}

local _settings = {
    "PlayerHealthModifier",
    "bEnableGunUnlimitedLoadCount",
    "bEnableMainWeaponUnlimitedLoadCount",
    "bEnableReturnLineRecoveryHealth",
    "bFlightAssistOnForNewGame",
    "MissionClearMRPModifier",
    "CooldownPursuitAttackTimeModifier",
    "CooldownNonpursuitAttackTimeModifier",
}
local _settingLayers = {
    PlayerHealthModifier = {
        label = "Player Health Modifier [%]",
        min = 0,
        max = 3000,
        step = 10,
    },
    bEnableGunUnlimitedLoadCount = {
        label = "Unlimited Gun Ammo"
    },
    bEnableMainWeaponUnlimitedLoadCount = {
        label = "Unlimited Missile Ammo"
    },
    bEnableReturnLineRecoveryHealth = {
        label = "Recover Health on return line/landing"
    },
    bFlightAssistOnForNewGame = {
        label = "Reduced Collision Damage"
    },
    MissionClearMRPModifier = {
        label = "Mission MRP Reward Multiplier [%]",
        min = 0,
        max = 3000,
        step = 10,
    },
    CooldownPursuitAttackTimeModifier = {
        label = "Enemy Attack Cooldown Modifier - Pursuit [%]"
    },
    CooldownNonpursuitAttackTimeModifier = {
        label = "Enemy Attack Cooldown Modifier - Non Pursuit [%]"
    },
}

---@param config DifficultyTweaks.ConfigClass
function M.attachSettings(config, afterChanged)
    local ok, Settings = pcall(require, "AC8ModSettings")
    if not ok or type(Settings) ~= "table" then
        return -- Framework is optional; keep using config.
    end

    local compatible = Settings.apiVersion == 1
        or (type(Settings.supportsApi) == "function" and Settings.supportsApi(1))
    if not compatible then
        return
    end


    local sections = select(_difficulties, function(_, difficulty)
        return
        {
            id = difficulty:lower(),
            label = _difficultyLabel[difficulty],
            collapsible = true,
            defaultExpanded = false
        }
    end)

    local settings = selectMany(_difficulties, function(_, difficulty)
        return select(_settings, function(_, setting)
            local base = Helpers.str_starts_with(setting, "b") and {
                type = "boolean"
            } or {
                type = "number",
                min = 0,
                max = 1000,
                step = 1,
            }

            return Helpers.MergeDict(base,
                _settingLayers[setting],
                {
                    id = string.format("%s_%s", difficulty:lower(), setting:lower()),
                    default = config[difficulty][setting],
                    applyMode = "runtime",
                    section = difficulty:lower(),
                })
        end)
    end)

    local attached, result = pcall(Settings.attach, {
        id = "andyvorld.difficultytweak",
        name = "Difficulty Tweaks",
        schemaVersion = 1,
        sections = Helpers.MergeArray({
                {
                    id = "general",
                    label = "General",
                    collapsible = true,
                    defaultExpanded = true
                }
            },
            sections),
        settings = Helpers.MergeArray(
            {
                {
                    id = "general_playerhpmult",
                    label = "Global Player Health Mult [%]",
                    default = config.General.PlayerHpMult,
                    applyMode = "runtime",
                    section = "general",
                    type = "number",
                    min = 0,
                    max = 1000,
                    step = 5,
                },
                {
                    id = "general_mrpmult",
                    label = "Global Mission MRP Mult [%]",
                    default = config.General.PlayerHpMult,
                    applyMode = "runtime",
                    section = "general",
                    type = "number",
                    min = 0,
                    max = 1000,
                    step = 5,
                },
            },
            settings),
        read = function()
            local res = {}
            Helpers.WalkTable(config, function(path, value)
                path      = path:gsub("%.", "_"):lower()
                res[path] = value
            end)

            return res
        end,
        onChanged = function(values, context)
            Helpers.WalkTable(config, function(path, _)
                path = path:gsub("%.", "_"):lower()
                return values[path]
            end)

            afterChanged()
        end
    })

    if attached then
        return result
    else
        print("[DifficultyTweaks] Settings integration failed: " .. tostring(result))
    end
end

return M
