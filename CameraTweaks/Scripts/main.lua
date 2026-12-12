-- 3rd Person Camera Tweaks
---@alias double number
---@alias float number
---@alias int32 integer
---@alias int64 integer

local runtime = { active = true }
local Config = require("config")
local Common = require("common")

local SettingsMenu = require("settings_menu")
local settingsHandle

ModRef.OnUnload = function()
    print("[CameraTweaks] CameraTweaks is unloading.")
    runtime.active = false

    if settingsHandle then settingsHandle.detach() end
end

local function has_property(obj, field_name)
    if not obj or not obj:IsValid() then return false end
    local prop = obj:Reflection():GetProperty(field_name)
    return prop ~= nil and prop:IsValid()
end

local function bootstrap_init(className, fn)
    local els = FindAllOf(className)
    if els then
        for _, el in pairs(els) do
            fn(el)
        end
    end
end

---@param cameraInput ULiveThirdPersonCameraInputComponent
local function update_cameraInput(cameraInput)
    if not cameraInput:IsValid() then return end
    if not runtime.active then return true end

    if not cameraInput:IsA("/Script/Live.LiveThirdPersonCameraInputComponent") then return end

    ExecuteInGameThread(function()
        cameraInput.NeutralCameraLocation = Config.NeutralCameraLocation
    end)
end

---@param camera ULiveThirdPersonCameraComponent
local function update_camera(camera)
    if not camera:IsValid() then return end
    if not runtime.active then return true end

    if not camera:IsA("/Script/Live.LiveThirdPersonCameraComponent") then return end

    ExecuteInGameThread(function()
        camera:SetFieldOfView(Config.FOV)

        for _, cs in ipairs(Common.ControlSchemes) do
            for _, cc in ipairs(Common.CameraCorrections) do
                camera[cs][cc] = Config[cs][cc]
            end
        end
    end)
end

print("[CameraTweaks] Initialising mod")

local function Bootstrap()
    bootstrap_init("LiveThirdPersonCameraInputComponent", update_cameraInput)
    bootstrap_init("LiveThirdPersonCameraComponent", update_camera)
end

settingsHandle = SettingsMenu.attachSettings(Config, Bootstrap)

Bootstrap()
NotifyOnNewObject("/Script/Live.LiveThirdPersonCameraInputComponent", update_cameraInput)
NotifyOnNewObject("/Script/Live.LiveThirdPersonCameraComponent", update_camera)
