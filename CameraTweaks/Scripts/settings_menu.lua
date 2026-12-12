local M                 = {}

local Helpers           = require("helpers")
local Common            = require("common")

local linearAxes        = { "X", "Y", "Z" }
local linearAxisSetting =
{
    type = "number",
    min = -3000,
    max = 3000,
    step = 50,
    control = "slider"
}

local rotAxes           = { "pitch", "Yaw", "Roll" }
local rotAxisSetting    =
{
    type = "number",
    min = -180,
    max = 180,
    step = 1,
    control = "slider"
}

local labels            =
{
    CameraOffsetExpert = "Camera Offset Expert",
    CameraOffsetNovice = "Camera Offset Novice",
    CorrectPitchUpOffset = "Pitch Up Offset",
    CorrectPitchDownOffset = "Pitch Down Offset",
    CorrectYawRightOffset = "Yaw Right Offset",
    CorrectYawLeftOffset = "Yaw Left Offset",
    CorrectRollRightOffset = "Roll Right Offset",
    CorrectRollRightAngle = "Roll Right Angle",
    CorrectRollLeftOffset = "Roll Left Offset",
    CorrectRollLeftAngle = "Roll Left Angle",
    CorrectSpeedUpOffset = "Speed Up Offset",
    CorrectSpeedDownOffset = "Speed Down Offset",
}

local function perAxes(axes, fn)
    local res = {}
    for _, axis in ipairs(axes) do
        table.insert(res, fn(axis))
    end

    return res
end

---@param config CameraTweaks.ConfigClass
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

    local function neutralAxisSetting(axis)
        return Helpers.MergeDict(linearAxisSetting,
            {
                id = "neutralcameralocation_" .. axis:lower(),
                label = axis .. " Location",
                default = config.NeutralCameraLocation[axis],
                applyMode = "runtime",
                pauseEditable = true,
                section = "neutral",
            })
    end

    local function offsetAxisSetting(section, category, axis)
        local baseAxis = Helpers.str_ends_with(category, "Angle") and rotAxisSetting or linearAxisSetting

        return Helpers.MergeDict(baseAxis,
            {
                id = string.format("%s_%s_%s", section:lower(), category:lower(), axis:lower()),
                label = (axis == "pitch" and "Pitch" or axis) .. " Offset",
                default = config[section][category][axis],
                applyMode = "runtime",
                pauseEditable = true,
                section = string.format("%s_%s", section:lower(), category:lower()),
            })
    end

    local ccSettings = {}
    local ccSections = {}
    for _, cs in ipairs(Common.ControlSchemes) do
        ccSections[#ccSections + 1] = {
            id = cs:lower(),
            label = labels[cs],
            collapsible = true,
            defaultExpanded = false
        }

        for _, cc in ipairs(Common.CameraCorrections) do
            local _axes = Helpers.str_ends_with(cc, "Angle") and rotAxes or linearAxes
            local _axesSettings = perAxes(_axes,
                function(axis) return offsetAxisSetting(cs, cc, axis) end)

            ccSections[#ccSections + 1] = {
                id = string.format("%s_%s", cs:lower(), cc:lower()),
                label = labels[cc],
                parent = cs:lower(),
            }
            ccSettings = Helpers.MergeArray(ccSettings, _axesSettings)
        end
    end

    local _settings = Helpers.MergeArray({
            {
                id = "fov",
                label = "Field of View",
                type = "number",
                default = config.FOV,
                min = 0,
                max = 120,
                step = 0.5,
                applyMode = "runtime",
                pauseEditable = false,
                description = "3rd Person Field of View - Only changable from main menu",
                section = "neutral",
                control = "slider"
            } },
        perAxes(linearAxes, neutralAxisSetting),
        ccSettings
    )

    local attached, result = pcall(Settings.attach, {
        id = "andyvorld.cameratweaks",
        name = "3rd Person Camera Tweaks",
        schemaVersion = 1,
        sections = Helpers.MergeArray({
            {
                id = "neutral",
                label = "Neutral Camera",
                collapsible = true,
                defaultExpanded = true
            },
        }, ccSections),
        settings = _settings,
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
        print("[CameraTweaks] Settings integration failed: " .. tostring(result))
    end
end

return M
