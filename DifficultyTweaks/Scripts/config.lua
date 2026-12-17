---@class DifficultyTweaks.ConfigClass
local M = {
    General = {
        PlayerHpMult = 100.0,
        MRPMult = 100.0,
    },
    Casual = {
        PlayerHealthModifier = 300.0,
        bEnableGunUnlimitedLoadCount = true,
        bEnableMainWeaponUnlimitedLoadCount = true,
        bEnableReturnLineRecoveryHealth = true,
        bFlightAssistOnForNewGame = true,
        MissionClearMRPModifier = 100,
        CooldownPursuitAttackTimeModifier = 150.0,
        CooldownNonpursuitAttackTimeModifier = 150.0,
    },
    Easy = {
        PlayerHealthModifier = 200.0,
        bEnableGunUnlimitedLoadCount = true,
        bEnableMainWeaponUnlimitedLoadCount = false,
        bEnableReturnLineRecoveryHealth = true,
        bFlightAssistOnForNewGame = true,
        MissionClearMRPModifier = 100,
        CooldownPursuitAttackTimeModifier = 120.0,
        CooldownNonpursuitAttackTimeModifier = 120.0,
    },
    Normal = {
        PlayerHealthModifier = 100.0,
        bEnableGunUnlimitedLoadCount = true,
        bEnableMainWeaponUnlimitedLoadCount = false,
        bEnableReturnLineRecoveryHealth = true,
        bFlightAssistOnForNewGame = false,
        MissionClearMRPModifier = 100,
        CooldownPursuitAttackTimeModifier = 100.0,
        CooldownNonpursuitAttackTimeModifier = 100.0,
    },
    Hard = {
        PlayerHealthModifier = 100.0,
        bEnableGunUnlimitedLoadCount = false,
        bEnableMainWeaponUnlimitedLoadCount = false,
        bEnableReturnLineRecoveryHealth = true,
        bFlightAssistOnForNewGame = false,
        MissionClearMRPModifier = 120,
        CooldownPursuitAttackTimeModifier = 50.0,
        CooldownNonpursuitAttackTimeModifier = 50.0,
    },
    Ace = {
        PlayerHealthModifier = 100.0,
        bEnableGunUnlimitedLoadCount = false,
        bEnableMainWeaponUnlimitedLoadCount = false,
        bEnableReturnLineRecoveryHealth = false,
        bFlightAssistOnForNewGame = false,
        MissionClearMRPModifier = 150,
        CooldownPursuitAttackTimeModifier = 25.0,
        CooldownNonpursuitAttackTimeModifier = 25.0,
    },
}

return M
