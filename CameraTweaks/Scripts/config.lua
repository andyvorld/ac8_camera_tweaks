---@class CameraTweaks.ConfigClass
local M = {
    NeutralCameraLocation = {
        X = -1750.0,
        Y = 0.0,
        Z = 300.0
    },
    FOV = 62,
    CameraOffsetExpert = {
        CorrectPitchUpOffset = { X = 100.000000, Y = 0.000000, Z = 300.000000 },
        CorrectPitchDownOffset = { X = 0.000000, Y = 0.000000, Z = -600.000000 },
        CorrectYawRightOffset = { X = 0.000000, Y = 50.000000, Z = 0.000000 },
        CorrectYawLeftOffset = { X = 0.000000, Y = -50.000000, Z = 0.000000 },
        CorrectRollRightOffset = { X = 0.000000, Y = 0.000000, Z = 0.000000 },
        CorrectRollRightAngle = { pitch = 0.000000, Yaw = 0.000000, Roll = 0.000000 },
        CorrectRollLeftOffset = { X = 0.000000, Y = 0.000000, Z = 0.000000 },
        CorrectRollLeftAngle = { pitch = 0.000000, Yaw = 0.000000, Roll = 0.000000 },
        CorrectSpeedUpOffset = { X = -100.000000, Y = 0.000000, Z = 0.000000 },
        CorrectSpeedDownOffset = { X = 300.000000, Y = 0.000000, Z = 0.000000 },
    },
    CameraOffsetNovice = {
        CorrectPitchUpOffset = { X = 0.000000, Y = 0.000000, Z = 200.000000 },
        CorrectPitchDownOffset = { X = 0.000000, Y = 0.000000, Z = -1200.000000 },
        CorrectYawRightOffset = { X = 0.000000, Y = 50.000000, Z = 0.000000 },
        CorrectYawLeftOffset = { X = 0.000000, Y = -50.000000, Z = 0.000000 },
        CorrectRollRightOffset = { X = 0.000000, Y = 800.000000, Z = 0.000000 },
        CorrectRollRightAngle = { pitch = 0.000000, Yaw = 0.000000, Roll = -15.000000 },
        CorrectRollLeftOffset = { X = 0.000000, Y = -800.000000, Z = 0.000000 },
        CorrectRollLeftAngle = { pitch = 0.000000, Yaw = 0.000000, Roll = 15.000000 },
        CorrectSpeedUpOffset = { X = 0.000000, Y = 0.000000, Z = 0.000000 },
        CorrectSpeedDownOffset = { X = 0.000000, Y = 0.000000, Z = 0.000000 },
    }
}

---@return CameraTweaks.ConfigClass
return M
