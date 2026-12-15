Config = {}

Config.Zones = {
    yacht = {
        name = "Zone Bateau",
        center = vector3(-1413.6, 6750.6, 11.9),
        radius = 70.0,
        spawns = {
            vector3(-1454.6, 6764.2, 9),
            vector3(-1388.9, 6741.8, 9),
            vector3(-1389.3, 6743.7, 12),
            vector3(-1466, 6767.6, 8)
        },
        exitCoords = vector3(215.76, -810.12, 30.73),
        image = "https://media.discordapp.net/attachments/1335714373376671774/1357259444257292350/image.png?ex=67ef8ddc&is=67ee3c5c&hm=576d608fd890f819ee72958ea9869b7a9bb47557795ea480987c543e293a24e6&=&format=webp&quality=lossless&width=1794&height=655",
        weaponRestriction = "all",
        allowedWeapons = {},
        respawnTime = 3,
        invincibilityTime = 3
    },

    military = {
        name = "Casse d'avions",
        center = vector3(2402.116, 3108.057, 48.15588),
        radius = 110.0,
        spawns = {
            vector3(2404.18, 3139.52, 48.15),
            vector3(2340.83, 3053.01, 48.15),
            vector3(2409.31, 3032.96, 48.15),
            vector3(2351.32, 3142.94, 48.20)
        },
        image = "https://resources.dynastyrp.fr/images/casseavion.jpg",
        weaponRestriction = "all",
        allowedWeapons = {},
        instance = 3,
        respawnTime = 5,
        invincibilityTime = 3,
        exitCoords = vector3(215.76, -810.12, 30.73),
        blipSettings = {
            sprite = 84,
            color = 1,
            scale = 1.0,
            shortRange = true
        }
    }
}

Config.Settings = {
    defaultRespawnTime = 5,
    defaultInvincibilityTime = 3,
    killFeedDuration = 5000,
    leaderboardUpdateInterval = 5000,
    zoneCheckInterval = 1000,
    scoreMultiplier = 1,
    minPlayersForPoints = 2,
    leaveZoneTime = 5, -- Temps en secondes avant d'être expulsé de la zone
    hitmarker = {
        enabled = true,
        sound = true,
        displayTime = 1000,
        fadeSpeed = 2,
        headshot = {
            sound = "TENNIS_MATCH_POINT",
            soundSet = "HUD_AWARDS",
            scale = 0.85,
            color = {255, 0, 0}
        },
        normal = {
            sound = "TENNIS_POINT_WON",
            soundSet = "HUD_AWARDS",
            scale = 0.65,
            color = {255, 255, 255}
        }
    }
}

Config.Messages = {
    enterZone = "Vous êtes entré dans une zone gunfight",
    exitZone = "Vous avez quitté la zone gunfight",
    alreadyInZone = "Vous êtes déjà dans une zone gunfight",
    notEnoughPlayers = "Pas assez de joueurs pour gagner des points !",
    deathMessage = "Mort en combat",
    respawnMessage = "Vous avez été réanimé[e] 💉",
    moneyReward = "Vous venez de tuer un joueur en zone de non droit, vous recevez ~r~%s$~s~ ",
    leaveZoneWarning = "⚠️ Retournez dans la zone ! %d secondes restantes"
}

Config.Rewards = {
    kill = 100,
    headshot = 50,
    Reward = 4000,
    streak = {
        [3] = 1,
        [5] = 2,
        [10] = 5
    }
}

return Config