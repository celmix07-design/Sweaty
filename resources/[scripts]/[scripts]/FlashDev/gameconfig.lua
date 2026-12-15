Config = {}
Config.Locale = GetConvar('esx:locale', 'fr')

ServerConfig = {
    serverName = "SweatyLife",
    color = "~g~",
    rgbColor = { r = 0, g = 255, b = 0 },
  --  rgbRageUI = { r = 71, g = 71, b = 71, a = 10 }, -- Assurez-vous que 'a' (alpha) est conforme à vos attentes
    developer = "Redex",
    version = "1.0.0",
    language = "fr",

    --- RICH PRESENCE ---

    discordAppId = 1305018600439939092,
    discordAsset = 'logo',
    discordAssetText = 'SweatyLifeFA',
    discordAssetSmall = 'discord',
    discordInviteLink = 'https://discord.gg/sweatylife',
    connectLink = '',

   --- LICENSE OWNER ---

    admins = {
        'license:f0d01d86271c972071d8f2449d1ae59646401f23',
    },

   --- MARKERS ---

    Marker = {type = 1, x = 3.5, y = 3.5, z = 0.7, r = 240, g = 240, b = 240, a = 100, rotate = false},
   
                                            --- DROGUES ---

    MarkerDrugs = {type = 1, x = 4.5, y = 4.5, z = 0.7, r = 203, g = 0, b = 0, a = 100, rotate = false},

                                            --- GARAGES ---

    MarkerSortie = {type = 1, x = 4.5, y = 4.5, z = 0.7, r = 0, g = 255, b = 0, a = 100, rotate = false}, -- VERT 
    MarkerRentrer = {type = 1, x = 4.5, y = 4.5, z = 0.7, r = 255, g = 0, b = 0, a = 100, rotate = false}, -- ROUGE
    MarkerFourriere = {type = 1, x = 4.5, y = 4.5, z = 0.7, r = 255, g = 165, b = 0, a = 100, rotate = false}, -- ROUGE

    --- ECHAP ---

    textEntries = {
        PM_PANE_LEAVE = function() return ServerConfig.color .. 'Se déconnecter de SweatyLife 💜' end,
        PM_PANE_QUIT = function() return ServerConfig.color .. 'Quitter FiveM 🐌' end,
        PM_SCR_MAP = function() return ServerConfig.color .. 'Map ' .. ServerConfig.serverName end,
        PM_SCR_GAM = function() return ServerConfig.color .. 'Aéroport' end,
        PM_SCR_INF = function() return ServerConfig.color .. 'Logs' end,
        PM_SCR_SET = function() return ServerConfig.color .. 'Configuration' end,
        PM_SCR_STA = function() return ServerConfig.color .. 'Statistiques' end,
        PM_SCR_RPL = function() return ServerConfig.color .. 'Éditeur ∑' end,
        PM_SCR_GAL = function() return ServerConfig.color .. 'Galerie' end,
        PM_PANE_CFX = function() return ServerConfig.color .. ServerConfig.serverName end
    },
    

    ems = {
        DrawDistance = 20.0,
        Marker = {type = 1, x = 3.5, y = 3.5, z = 0.7, r = 77, g = 55, b = 89, a = 255, rotate = false},
        ReviveReward = 4000,
        AntiCombatLog = true,
        Locale = 'fr',
        EarlyRespawnTimer = 600000,
        BleedoutTimer = 600000,
        EnablePlayerManagement = true,
        RemoveWeaponsAfterRPDeath = false,
        RemoveCashAfterRPDeath = false,
        RemoveItemsAfterRPDeath = false,
        EarlyRespawnFine = false,
        EarlyRespawnFineAmount = 4000,
        RespawnPoint = {coords = vector3(-294.4, -577.8, 43.2), heading = 228.7},
        
        Hospitals = {
            CentralLosSantos = {
                AmbulanceActions = { vector3(304.7, -589.9, 43.2) },
                Boss = { vector3(327.8, -601.8, 43.3) },
                Pharmacies = { vector3(-1832.49, -379.57, 49.4-0.98) },
                Vehicles = { vector3(294.2, -603.2, 43.2) },
                Helicopters = { vector3(-1862.8, -346.33, 58.04) },
                Deleter = { vector3(292.9, -608.5, 43.2), vector3(-1862.8, -346.33, 58.04) }
            }
        },

        Cloak = {
            clothes = {
                specials = {
                    [0] = {
                        label = "Tenue Civil",
                        minimum_grade = 0,
                        variations = {male = {}, female = {}},
                        onEquip = function()
                            ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
                                TriggerEvent('skinchanger:loadSkin', skin)
                            end)
                            SetPedArmour(PlayerPedId(), 0)
                        end
                    },
                    [1] = {
                        minimum_grade = 3,
                        label = "Tenue de Directeur",
                        variations = {
                            male = {
                                tshirt_1 = 46, tshirt_2 = 0,
                                torso_1 = 29, torso_2 = 5,
                                decals_1 = 0, decals_2 = 0,
                                arms = 1,
                                pants_1 = 8, pants_2 = 14,
                                shoes_1 = 8, shoes_2 = 0,
                                helmet_1 = -1, helmet_2 = 0,
                                chain_1 = 34, chain_2 = 2,
                                ears_1 = 0, ears_2 = 0
                            },
                            female = {
                                tshirt_1 = 36, tshirt_2 = 1,
                                torso_1 = 48, torso_2 = 0,
                                decals_1 = 0, decals_2 = 0,
                                arms = 44,
                                pants_1 = 34, pants_2 = 0,
                                shoes_1 = 27, shoes_2 = 0,
                                helmet_1 = 45, helmet_2 = 0,
                                chain_1 = 0, chain_2 = 0,
                                ears_1 = 2, ears_2 = 0
                            }
                        },
                        onEquip = function() end
                    }
                },
                grades = {
                    [0] = {
                        label = "Tenue d'Ambulancier",
                        minimum_grade = 0,
                        variations = {
                            male = {
                                bags_1 = 0, bags_2 = 0,
                                tshirt_1 = 15, tshirt_2 = 0,
                                torso_1 = 188, torso_2 = 3,
                                arms = 1,
                                pants_1 = 268, pants_2 = 0,
                                shoes_1 = 10, shoes_2 = 0,
                                chain_1 = 232, chain_2 = 0
                            },
                            female = {
                                bags_1 = 0, bags_2 = 0,
                                tshirt_1 = 129, tshirt_2 = 0,
                                torso_1 = 75, torso_2 = 6,
                                arms = 86,
                                pants_1 = 33, pants_2 = 0,
                                shoes_1 = 25, shoes_2 = 0,
                                mask_1 = 0, mask_2 = 0,
                                bproof_1 = 14, bproof_2 = 0,
                                helmet_1 = -1, helmet_2 = 0,
                                chain_1 = 0, chain_2 = 0,
                                decals_1 = 0, decals_2 = 0
                            }
                        },
                        onEquip = function() end
                    },
                    [1] = {
                        minimum_grade = 0,
                        label = "Tenue Médecin",
                        variations = {
                            male = {
                                bags_1 = 0, bags_2 = 0,
                                tshirt_1 = 15, tshirt_2 = 0,
                                torso_1 = 188, torso_2 = 3,
                                arms = 1,
                                pants_1 = 268, pants_2 = 0,
                                shoes_1 = 10, shoes_2 = 0,
                                chain_1 = 232, chain_2 = 0
                            },
                            female = {
                                tshirt_1 = 36, tshirt_2 = 1,
                                torso_1 = 48, torso_2 = 0,
                                decals_1 = 0, decals_2 = 0,
                                arms = 44,
                                pants_1 = 34, pants_2 = 0,
                                shoes_1 = 27, shoes_2 = 0,
                                helmet_1 = 45, helmet_2 = 0,
                                chain_1 = 0, chain_2 = 0,
                                ears_1 = 2, ears_2 = 0
                            }
                        },
                        onEquip = function() end
                    }
                }
            },
            vehicles = {
                car = {
                    {category = "↓ ~b~Véhicules Normaux ~s~↓"},
                    {model = "ambulance", label = "Ambulance", minimum_grade = 0},
                    {model = "dodgeEMS", label = "Dodge EMS", minimum_grade = 0}
                }
            },
            helico = {
                car = {
                    {category = "↓ ~b~Véhicules Normaux ~s~↓"},
                    {model = "polmav", label = "Hélicoptère", minimum_grade = 2}
                }
            }
        }
    }
}

exports('getServerName', function()
    return ServerConfig.serverName
end)


    --- GARAGE ---

ServerConfigGarage = {
    poundprice = 500, -- Prix à payer pour la fourrière

    sortie = {
        {x = -285.49, y = -886.92, z = 30.13},
        {x = 228.74, y = -801.03, z = 29.62},
        {x = 235.5, y = -785.1, z = 29.6},
        {x = 289.47, y = -341.06, z = 43.96},
        {x = 1208.87, y = 2707.66, z = 37.05},
        {x = 1707.81, y = 3763.26, z = 33.33},
        {x = 107.30, y = 6611.76, z = 31.02},
        {x = -3050.76, y = 592.41, z = 6.61},
        {x = -341.71, y = 271.41, z = 84.60},
        {x = -2170.44, y = -373.32, z = 12.09},
        {x = 1034.83, y = -767.45, z = 57.00},
        {x = 63.55, y = 15.59, z = 68.10},
        {x = -398.44, y = 1201.28, z = 324.64},
        {x = -934.11, y = -2100.78, z = 8.30},
    },
    
    rentrer = {
        {x = -285.09, y = -905.46, z = 30.13},
        {x = 213.8, y = -795.2, z = 29.9},
        {x = 219.26, y = -779.17, z = 29.85},
        {x = 273.64, y = -331.10, z = 43.96},
        {x = 1223.94, y = 2707.83, z = 37.05},
        {x = 1715.50, y = 3773.87, z = 33.44},
        {x = 123.18, y = 6618.63, z = 30.87},
        {x = -3049.19, y = 603.92, z = 6.29},
        {x = -333.72, y = 285.10, z = 84.90},
        {x = -2165.35, y = -386.27, z = 12.26},
        {x = 1046.48, y = -781.83, z = 57.00},
        {x = 56.58, y = 26.77, z = 68.96},
        {x = -414.97, y = 1203.97, z = 324.64},
        {x = -940.77, y = -2079.07, z = 8.30},
    },
    

    pound = {
        {x = 402.05, y = -1632.43, z = 28.29}, -- Point de la fourrière LS
        {x = -145.5, y = -1172.8, z = 22.80}, -- Point de la fourrière NORD
    },
    
    -- Nouvelle propriété pour suivre l'état des véhicules (true = disponible, false = déjà sorti)
    vehicleStates = {}
}

ServerConfigBlanchiZones = {
    ["coke"] = {
        ["harvest"] = {x = 1013.6, y = -2893.9, z = 11.2},
        ["transform"] = {x = 2329.82, y = 2571.59, z = 45.68},
        ["sell"] = {x = 570.58, y = 2796.52, z = 41.01}
    },
    ["weed"] = {
        ["harvest"] = {x = -924, y = -1163.38, z = 3.82},
        ["transform"] = {x = 1090.02, y = -1278.18, z = 19.22},
        ["sell"] = {x = 988.85, y = -1665.39, z = 36.14}
    },
    ["meth"] = {
        ["harvest"] = {x = 1573.09, y = -2176.58, z = 76.43},
        ["transform"] = {x = 1480.64, y = -1915.35, z = 70.47},
        ["sell"] = {x = -1269.89, y = -1096.3, z = 38.43}
    },
    ["opium"] = {
        ["harvest"] = {x = -303.63, y = 2816.99, z = 58.43},
        ["transform"] = {x = 1388.8, y = 3607.21, z = 38.94},
        ["sell"] = {x = 1514.76, y = 3784.73, z = 33.47}
    },
    ["moneywash"] = {
        ["sell"] = {x = 722.49, y = 4188.9, z = 40.09}
    },
    ["washblack"] = {
        ["sell"] = {x = 2134.52, y = 1944.7, z = 93.76-0.96}
    },
    ["sellall"] = {
        ["sellall"] = {x = 2022.49, y = 2671.8, z = 47-0.97}
    },
}

ServerConfigRadio = {
    Item = {
        NeedItem = true,
        NameItem = "radio"
    },
    Menu = {
        KeyToOpenMenu = "F9",
        Title = "",
        Subtitle = "Voici les actions disponibles"
    }
}

-- Pensez à sauvegarder les coffres avant de redémarrer votre serveur avec la commande /savecoffreveh
Config = {
    ESX = "",
    Touche = "L",
    MessageBan = "Tentative de Cheat",
    OnlyOwnerConfig = {
        Deposit = false, -- Peut déposer 
        Remove = false, -- Ne peut pas retirer
    },
    Money = {
        money = "money",
        black_money = "black_money"
    },
    Logs = {
        Actif = true,
        -- Items
        DepotItem = "https://discordapp.com/api/webhooks/1352606372700885104/2J9WCDzsjYRDQX9i8OtjYGKiPl2KQW99qDq1uSM6CWhjsUBYEuTPZeKlfASE9_hJXfSx",
        RemoveItem = "https://discordapp.com/api/webhooks/1352606372700885104/2J9WCDzsjYRDQX9i8OtjYGKiPl2KQW99qDq1uSM6CWhjsUBYEuTPZeKlfASE9_hJXfSx",
        -- Armes
        DepotWeapons = "https://discordapp.com/api/webhooks/1352606372700885104/2J9WCDzsjYRDQX9i8OtjYGKiPl2KQW99qDq1uSM6CWhjsUBYEuTPZeKlfASE9_hJXfSx",
        RemoveWeapon = "https://discordapp.com/api/webhooks/1352606372700885104/2J9WCDzsjYRDQX9i8OtjYGKiPl2KQW99qDq1uSM6CWhjsUBYEuTPZeKlfASE9_hJXfSx",
        -- Argent
        DepotMoney = "https://discordapp.com/api/webhooks/1352606372700885104/2J9WCDzsjYRDQX9i8OtjYGKiPl2KQW99qDq1uSM6CWhjsUBYEuTPZeKlfASE9_hJXfSx",
        RemoveMoney = "https://discordapp.com/api/webhooks/1352606372700885104/2J9WCDzsjYRDQX9i8OtjYGKiPl2KQW99qDq1uSM6CWhjsUBYEuTPZeKlfASE9_hJXfSx",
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


ServerConfigBarberShop = {
    getSharedObject = "last", -- last : es_extended version >= 1.9.0 / old : es_extended version < 1.9.0
    Locale = GetConvar('esx:locale', 'fr'),
    Translate = _U, -- TranslateCap : es_extended version >= 1.9.0 / _U : es_extended version < 1.9.0
    MenuX = 0,
    price = 100,
    key = { -- https://docs.fivem.net/docs/game-references/controls/
        tournerdroite = 47, -- turn left
        tournergauche = 75, -- turn right
        activerdesactivercamera = 82, -- enable cam
        tourner90 = 22, -- turn 90°
        dezoomer = 11, -- zoom out
        zoomer = 10, -- zoom in
    },
    coords = {
        {x = -814.3, y = -183.8, z = 36.57},
        {x = 136.8, y = -1708.4, z = 28.30},
        {x = -1282.6, y = -1116.8, z = 6.00},
        {x = 1931.5, y = 3729.7, z = 31.85},
        {x = 1212.8, y = -472.9, z = 65.22},
        {x = -32.9, y = -152.3, z = 56.08},
        {x = -278.1, y = 6228.5, z = 30.70},
    },
    blip = { -- https://docs.fivem.net/docs/game-references/blips/
        sprite = 71,
        scale = 0.7,
        colour = 29,
    },
    marker = {
        type = 6, -- https://docs.fivem.net/docs/game-references/markers/
        rotation = {
            x = -90.0,
            y = 0.0,
            z = 0.0
        },
        scale = {
            x = 0.5,
            y = 0.1,
            z = 0.5
        },
        color = { -- https://www.rapidtables.com/web/color/RGB_Color.html
            r = 0,
            g = 0,
            b = 0,
            a = 200
        },
        jump = false,
        rotate = false
    },
    array = {
        cheveux = 79,
        barbe = 29,
        sourcil = 34,
        maquillage = 95,
        bouche = 10,
        lentille = 32,
    },
    index = {
        couleurcheveuxprimaire = {1, 1},
        couleurbarbeprimaire = {1, 1},
        couleursourcilprimaire = {1, 1},
        couleurmaquillageprimaire = {1, 1},
        couleurboucheprimaire = {1, 1},
        couleurcheveuxsecondaire = {1, 1},
        couleurbarbesecondaire = {1, 1},
        couleursourcilsecondaire = {1, 1},
        couleurmaquillagesecondaire = {1, 1},
        couleurbouchesecondaire = {1, 1},
    }
}

ServerConfigBahamas = {}

ServerConfigBahamas.jeveuxmarker = true --- true = Oui | false = Non

ServerConfigBahamas.jeveuxblips = true --- true = Oui | false = Non

ServerConfigBahamas.pos = {
	coffre = { 
		position = {x = -1385.9005, y = -629.9639, z = 30.8235} 
	},
	garage = {
		position = {x = -1394.13, y = -589.18, z = 400.10}
	},
	spawnvoiture = {
		position = {x = -1398.91, y = -584.18, z = 29.97, h = 299.417}
	},
	MenuPrendre = {
		position = {x = -1375.6051, y = -628.9373, z = 30.8196}
	},
}

ServerConfigBahamasBar = {
    item = {
	{ Label = 'jager',      Name = ('jager'),   Price = 3 },
	{ Label = 'rhum',       Name = ('rhum'),    Price = 2 },
	{ Label = 'whisky',     Name = ('whisky'),  Price = 7 },
	{ Label = 'tequila',    Name = ('tequila'), Price = 2 },
	{ Label = 'martini',    Name = ('martini'), Price = 5 },
	{ Label = 'jusfruit',    Name = ('jusfruit'), Price = 3 },
	{ Label = 'limonade',    Name = ('limonade'), Price = 1 },
	{ Label = 'grapperaisin',    Name = ('grapperaisin'),     Price = 15 },
	{ Label = 'ice',     Name = ('ice'),      Price = 1 },
	{ Label = 'menthe',  Name = ('menthe'),   Price = 2 }
    },
}

ServerConfigGBahamasvoiture = {
    {nom = "Blista", modele = "blista"},
}

Bahamas             = {}



Bahamas.jeveuxmarker = true --- true = Oui | false = Non

Bahamas.jeveuxblips = true --- true = Oui | false = Non

Bahamas.pos = {
	coffre = { 
		position = {x = -1385.9005, y = -629.9639, z = 30.8235} 
	},
	garage = {
		position = {x = -1394.13, y = -589.18, z = 400.10}
	},
	spawnvoiture = {
		position = {x = -1398.91, y = -584.18, z = 29.97, h = 299.417}
	},
	MenuPrendre = {
		position = {x = -1375.6051, y = -628.9373, z = 30.8196}
	},
}

BahamasBar = {
    item = {
	{ Label = 'jager',      Name = ('jager'),   Price = 3 },
	{ Label = 'rhum',       Name = ('rhum'),    Price = 2 },
	{ Label = 'whisky',     Name = ('whisky'),  Price = 7 },
	{ Label = 'tequila',    Name = ('tequila'), Price = 2 },
	{ Label = 'martini',    Name = ('martini'), Price = 5 },
	{ Label = 'jusfruit',    Name = ('jusfruit'), Price = 3 },
	{ Label = 'limonade',    Name = ('limonade'), Price = 1 },
	{ Label = 'grapperaisin',    Name = ('grapperaisin'),     Price = 15 },
	{ Label = 'ice',     Name = ('ice'),      Price = 1 },
	{ Label = 'menthe',  Name = ('menthe'),   Price = 2 }
    },
}

GBahamasvoiture = {
    {nom = "Blista", modele = "blista"},
}

ServerConfig3DME = {
    language = 'en',
    color = { r = 230, g = 230, b = 230, a = 255 }, -- Text color
    font = 0, -- Text font
    time = 5000, -- Duration to display the text (in ms)
    scale = 0.5, -- Text scale
    dist = 250, -- Min. distance to draw 

    -- Languages available
    Languages = {
        ['en'] = {
            commandName = 'me',
            commandDescription = 'Display an action above your head.',
            commandSuggestion = {{ name = 'action', help = '"scratch his nose" for example.' }},
            prefix = 'the person '
        },
        ['fr'] = {
            commandName = 'me',
            commandDescription = 'Affiche une action au dessus de votre tête.',
            commandSuggestion = {{ name = 'action', help = '"se gratte le nez" par exemple.' }},
            prefix = 'l\'individu '
        },
        ['dk'] = {
            commandName = 'me',
            commandDescription = 'Viser en handling over hovedet.',
            commandSuggestion = {{ name = 'Handling', help = '"Tager en smøg op ad lommen" for eksempel.' }},
            prefix = 'Personen '
        },
        ['de'] = { -- Langue allemande ajoutée
            commandName = 'me',
            commandDescription = 'Zeigt eine Aktion über deinem Kopf an.',
            commandSuggestion = {{ name = 'action', help = '"kratzt sich an der Nase" zum Beispiel.' }},
            prefix = 'die Person '
        }
    }
}