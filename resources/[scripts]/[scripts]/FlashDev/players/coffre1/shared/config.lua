-- Pensez à save les coffre avant de reboot votre serveur avec la commande /savecoffreveh
Config = {
    ESX = "",
    Touche = "L",
    MessageBan = "Tentative de Cheat",
    OnlyOwnerConfig = {
        Deposit = true,-- Peut déposer 
        Remove = true, -- Ne peux pas retirer
    },
    Money = {
        cash = "money",
        argentsale = "black_money"
    },
    Logs = {
        Actif = true, 
        --Items 
        DepotItem = "https://discordapp.com/api/webhooks/1352609371892482049/RV7vIlPxRiy8DRgCLSpp-7C1LoScdIrMd5oCn_yf-dHhKwlGMX5STzyionR7Fm5IlLkt",
        RemoveItem = "https://discordapp.com/api/webhooks/1352609371892482049/RV7vIlPxRiy8DRgCLSpp-7C1LoScdIrMd5oCn_yf-dHhKwlGMX5STzyionR7Fm5IlLkt",
        -- Armes
        DepotWeapons = "https://discordapp.com/api/webhooks/1352609371892482049/RV7vIlPxRiy8DRgCLSpp-7C1LoScdIrMd5oCn_yf-dHhKwlGMX5STzyionR7Fm5IlLkt",
        RemoveWeapon = "https://discordapp.com/api/webhooks/1352609371892482049/RV7vIlPxRiy8DRgCLSpp-7C1LoScdIrMd5oCn_yf-dHhKwlGMX5STzyionR7Fm5IlLkt",
        --Argent 
        DepotMoney = "https://discordapp.com/api/webhooks/1352609371892482049/RV7vIlPxRiy8DRgCLSpp-7C1LoScdIrMd5oCn_yf-dHhKwlGMX5STzyionR7Fm5IlLkt",
        RemoveMoney = "https://discordapp.com/api/webhooks/1352609371892482049/RV7vIlPxRiy8DRgCLSpp-7C1LoScdIrMd5oCn_yf-dHhKwlGMX5STzyionR7Fm5IlLkt",
    }
}

WeightWeh = {
    [0] = 250, --Compact
    [1] = 250,
    [2] = 250,
    [3] = 250,
    [4] = 250, --Vans
    [5] = 250,
    [6] = 250,
    [7] = 250, --LE 8 C LES MOTO MES G RETIRER  Le 7 c supersportive
    [9] = 250, --Style Bifta
    [10] = 500, --Style Guardian
    [11] = 250,
    [12] = 250,
    [13] = 250,
    [14] = 250,
    [15] = 250, --Helico
    [16] = 250, --Avion
    [17] = 250,
    [18] = 250,
    [19] = 250,
    [20] = 250,
    [21] = 250,
}

WeaponWeight = {
    ["WEAPON_NIGHTSTICK"] = 1,
    ["WEAPON_STUNGUN"] = 1,
    ["WEAPON_FLASHLIGHT"] = 1,
    ["WEAPON_FLAREGUN"] = 1,
    ["WEAPON_FLARE"] = 1,
    ["WEAPON_COMBATPISTOL"] = 1,
    ["WEAPON_HEAVYPISTOL"] = 1,
    ["WEAPON_ASSAULTSMG"] = 1,
    ["WEAPON_BULLPUPRIFLE"] = 1,
    ["WEAPON_ASSAULTRIFLE"] = 1,
    ["WEAPON_PUMPSHOTGUN"] = 1,
    ["WEAPON_BULLPUPSHOTGUN"] = 1,
    ["WEAPON_CARBINERIFLE"] = 1,
    ["WEAPON_ADVANCEDRIFLE"] = 1,
    ["WEAPON_MARKSMANRRIFLE"] = 1,
    ["WEAPON_SNIPERRIFLE"] = 1,
    ["WEAPON_FIREEXTINGUISHER"] = 1, 
    ["GADGET_PARACHUTE"] = 1,
    ["WEAPON_PISTOL"] = 1,
    ["WEAPON_PISTOL50"] = 1, 
    ["WEAPON_SNSPISTOL"] = 1,
    ["WEAPON_revolver"] = 1,
    ["WEAPON_vintagepistol"] = 1,
    ["WEAPON_microsmg"] = 1,
    ["WEAPON_SMG"] = 1,
    ["WEAPON_MACHINEPISTOL"] = 1,
    ["WEAPON_MINISMG"] = 1,
    ["WEAPON_compactrifle"] = 1,
    ["WEAPON_heavyshotgun"] = 1,
    ["WEAPON_autoshotgun"] = 1,
    ["WEAPON_dagger"] = 1,
    ["WEAPON_crowbar"] = 1,
    ["WEAPON_knuckle"] = 1,
    ["WEAPON_KNIFE"] = 1,
    ["WEAPON_wrench"] = 1,
    ["WEAPON_poolcue"] = 1,
    ["WEAPON_HATCHET"] = 1,
    ["WEAPON_BOTTLE"] = 1,
    ["WEAPON_BATTLEAXE"] = 1,
    ["WEAPON_MACHETE"] = 1,
    ["WEAPON_SWITCHBLADE"] = 1,
    ["WEAPON_PROXMINE"] = 1,
    ["WEAPON_PIPEBOMB"] = 1,
    ["WEAPON_HOMINGLAUNCHER"] = 1,
    ["WEAPON_COMPACTLAUNCHER"] = 1,
    ["WEAPON_RAILGUN"] = 1,
    ["WEAPON_GRENADELAUNCHER"] = 1,
    ["WEAPON_RPG"] = 1,
    ["WEAPON_MINIGUN"] = 1,
    ["WEAPON_FIREWORK"] = 1,
    ["WEAPON_MUSKET"] = 1,
    ["WEAPON_MARKSMANPISTOL"] = 1,
    ["WEAPON_FLARE"] = 1,
    ["WEAPON_REVOLVER_MK2"] = 1,
    ["WEAPON_SNSPISTOL_MK2"] = 1,
    ["WEAPON_DOUBLEACTION"] = 1,
    ["WEAPON_NAVYREVOLVER"] = 1,
    ["WEAPON_CERAMICPISTOL"] = 1,
    ["WEAPON_UPANATOMIZER"] = 1,
    ["WEAPON_RAYPISTOL"] = 1,
    ["WEAPON_RAYCARBINE"] = 1,
    ["WEAPON_RAYMINIGUN"] = 1,
    ["WEAPON_COMBATSHOTGUN"] = 1,
    ["WEAPON_MILITARYRIFLE"] = 1,
    ["WEAPON_HEAVYRIFLE"] = 1,
    ["WEAPON_PRECISIONRIFLE"] = 1,
    ["WEAPON_TACTICALRIFLE"] = 1,
    ["WEAPON_STONEHATCHET"] = 1,
    ["WEAPON_PIPEWRENCH"] = 1,
    ["WEAPON_POOLCUE"] = 1,
    ["WEAPON_BZGAS"] = 1,
    ["WEAPON_MOLOTOV"] = 1,
    ["WEAPON_BALL"] = 1,
    ["WEAPON_SMOKEGRENADE"] = 1,
    ["WEAPON_PETROLCAN"] = 1,
    ["WEAPON_SNOWBALL"] = 1,
    ["WEAPON_BZGAS"] = 1,
    ["WEAPON_MOLOTOV"] = 1,
    ["WEAPON_BALL"] = 1,
    ["WEAPON_SMOKEGRENADE"] = 1,
    ["WEAPON_PETROLCAN"] = 1,
    ["WEAPON_SNOWBALL"] = 1
}


ItemWeight = {
    ["FENTANYL_POOCH"] = 500,
}
