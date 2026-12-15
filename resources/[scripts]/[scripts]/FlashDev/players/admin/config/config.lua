flashdevConfig = {} -- Version 2.5

-- Configuration : Menu d'administration
flashdevConfig.Debug = true ---@return boolean Si les prints de debug doient apparaitre (Par defaut : true)
flashdevConfig.UltimeDebug = true ---@return boolean Si les prints de ultime debug doient apparaitre (Par defaut : true)
flashdevConfig.CallbackDebug = false ---@return boolean Afficher les debugs des callbacks

flashdevConfig.IgnoreOneSync = false ---@return boolean Masquer les prints pour le warning de onesync
flashdevConfig.UseJob1 = true ---@return boolean Activer ou désactiver le job2 (les métiers)
flashdevConfig.UseJob2 = true ---@return boolean Activer ou désactiver le job2 (les gangs)
flashdevConfig.showNoteToStaff = true ---@return boolean Montrer la note qu'il a reçu de la part d'un joueur ?
flashdevConfig.bypassRename = true ---@return boolean Pouvoir changer le nom du script
flashdevConfig.Authenticator = false ---@return boolean Activer la commande /auth pour se mettre les permissions sans faire de commande depuis la console ?
flashdevConfig.ReportRaison = true ---@return boolean Besoin d'une raison pour faire un report ?
flashdevConfig.NoclipType = 2 ---@return number Type de NoClip (1 : vMenu, 2 : vue première personne)
flashdevConfig.UseStaffGun = true ---@return boolean Give une arme lorsque le mode modération est activé ? Permet de faire des actions avec le joueur et les véhicules (Staffgun Sweatylife)
flashdevConfig.StaffGunName = 'weapon_snspistol_mk2' ---@return string Si l'option au dessus est actif, quel arme donner ?
flashdevConfig.UniqueIdFormat = 'lllccc' ---@return string 'l' = lettre 'c' = chiffre (format des UID)
flashdevConfig.staffActive = {
    setPed = false, ---@return boolean Mettre un ped lorsque le mode staff est activé ?
    ped = 'u_m_y_ushi', ---@return string Si l'option au dessus est actif, quel ped mettre ? (Hash) => https://docs.fivem.net/docs/game-references/ped-models/
    showInfos = true, ---@return boolean Afficher les informations en bas de l'ecran par défaut ? Joueurs connectés / Reports
    showBlips = false, ---@return boolean Afficher les blips lorsque l'on active le mode staff ?
    staffSkin = true, ---@return boolean Mettre un skin au staff lorsque l'on active le mode staff ?
    showGamertags = true, ---@return boolean Afficher les pseudos lorsque l'on active le mode staff ?
}

flashdevConfig.staffSkins = {
    
    --------- HOMMES -----------
------- BLEU ------------
['md'] = { ---- 2
sex = 0,
tshirt_1 = 15,
tshirt_2 = 0,
torso_1 = 178,
torso_2 = 3,
arms = 1,
pants_1 = 77,
pants_2 = 3,
shoes_1 = 55,
shoes_2 = 3,
},

------- JAUNE ------------

['ad'] = { ---- 4
sex = 0,
tshirt_1 = 15,
tshirt_2 = 0,
torso_1 = 178,
torso_2 = 0,
arms = 1,
pants_1 = 77,
pants_2 = 0,
shoes_1 = 55,
shoes_2 = 0,
},

------- ORANGE ------------
['sa'] = { ---- 5
sex = 0,
tshirt_1 = 15,
tshirt_2 = 0,
torso_1 = 178,
torso_2 = 2,
arms = 1,
pants_1 = 77,
pants_2 = 2,
shoes_1 = 55,
shoes_2 = 2,
},

------- ROUGE ------------
['gs'] = { ---- 7
sex = 0,
tshirt_1 = 15,
tshirt_2 = 0,
torso_1 = 178,
torso_2 = 5,
arms = 1,
pants_1 = 77,
pants_2 = 5,
shoes_1 = 55,
shoes_2 = 5,
},
    ---------- FILLES -------------


    ['amf'] = { --- 1
    sex = 1,
    tshirt_1 = 15,
    tshirt_2 = 0,
    torso_1 = 180,
    torso_2 = 1,
    arms = 1,
    pants_1 = 79,
    pants_2 = 1,
    shoes_1 = 58,
    shoes_2 = 1,
    },
    ['gmf'] = { ---- 2
    sex = 1,
    tshirt_1 = 15,
    tshirt_2 = 0,
    torso_1 = 180,
    torso_2 = 4,
    arms = 1,
    pants_1 = 79,
    pants_2 = 4,
    shoes_1 = 58,
    tshoes_2 = 4,
    },
    ['mdf'] = { --- 3
        sex = 1,
        tshirt_1 = 15,
        tshirt_2 = 0,
        torso_1 = 180,
        torso_2 = 3,
        arms = 1,
        pants_1 = 79,
        pants_2 = 3,
        shoes_1 = 58,
        shoes_2 = 3,
    },
    ['adf'] = { ---- 4
        sex = 1,
        tshirt_1 = 15,
        tshirt_2 = 0,
        torso_1 = 180,
        torso_2 = 0,
        arms = 1,
        pants_1 = 79,
        pants_2 = 0,
        shoes_1 = 58,
        shoes_2 = 0,
    },
    ['saf'] = { ---- 5
    sex = 1,
    tshirt_1 = 15,
    tshirt_2 = 0,
    torso_1 = 180,
    torso_2 = 2,
    arms = 1,
    pants_1 = 79,
    pants_2 = 2,
    shoes_1 = 58,
    shoes_2 = 2,
    },
    ['btf'] = { ---- 6
    sex = 1,
    tshirt_1 = 15,
    tshirt_2 = 0,
    torso_1 = 180,
    torso_2 = 5,
    arms = 1,
    pants_1 = 79,
    pants_2 = 5,
    shoes_1 = 58,
    shoes_2 = 5,
    },
    ['gsf'] = { ---- 7
    sex = 1,
    tshirt_1 = 15,
    tshirt_2 = 0,
    torso_1 = 180,
    torso_2 = 5,
    arms = 1,
    pants_1 = 79,
    pants_2 = 5,
    shoes_1 = 58,
    shoes_2 = 5,
    },
    ['cfdf'] = { ---- 8
    sex = 1,
    tshirt_1 = 15,
    tshirt_2 = 0,
    torso_1 = 180,
    torso_2 = 10,
    arms = 1,
    pants_1 = 79,
    pants_2 = 10,
    shoes_1 = 58,
    shoes_2 = 10,
    },
    ['fds'] = { ---- 9
    sex = 1,
    tshirt_1 = 15,
    tshirt_2 = 0,
    torso_1 = 180,
    torso_2 = 9,
    arms = 1,
    pants_1 = 79,
    pants_2 = 9,
    shoes_1 = 58,
    shoes_2 = 9,
    },
}

-- Configuration : Menus et titres
flashdevConfig.MenuTitle = "Administration" ---@return string Retourne le texte affiché sur la bannière du menu RageUI
flashdevConfig.MenuSubTitle = "MENU ADMINISTRATIF" ---@return string Retourne le texte affiché sous la bannière du menu RageUI (Sur la ligne noir par defaut)
ServerConfig.serverName = "Sweatylife" ---@return string Retourne le titre du serveur (Affiché lors de la connexion, lors du ban ou d'une sanction)
ServerConfig.color = "~g~" ---@return string Retourne la couleur de certaines choses dans le menu
flashdevConfig.RightLabel = "→→" ---@return string Retourne la couleur de certaines choses dans le menu

-- Configuration : Jail / Prison
flashdevConfig.PrisonPos = vec3(1642.0, 2570.0, 46.0) ---@return vector3 Retourne la position de la prison de votre serveur (Jail)
flashdevConfig.PrisonExit = vec3(1850.5, 2608.3, 45.5) ---@return vector3 Retourne la position de sorti (Jail)
flashdevConfig.Distance = 20.0 ---@return number Retourne la distance maximal a la quelle le joueur peut partir de la position indiqué au dessus (=> flashdevConfig.PrisonPos)
flashdevConfig.GiveVehicleOnExit = 'faggio' ---@return number Donner un véhicule lorsque la personne sort de jail ? nil = ne pas donner

-- Configuration : Ban
flashdevConfig.BanScreen = {
    bouton = 'Rejoindre le serveur Discord', ---@return string Texte qui apparait sur le bouton
    discord = 'discord.gg/sweatylife', ---@return string Lien qui revoit vers votre Discord pour contester les sanctions
    image = 'https://zupimages.net/up/23/27/kn9n.png', ---@return string Lien de l'image que vous souhaitez afficher sur l'ecran de ban
    image2 = 'https://zupimages.net/up/23/27/kn9n.png', ---@return string Lien de l'image que vous souhaitez afficher sur l'ecran d'échec de connexion lors d'un emoji dans un pseudo !
}

-- Configuration : Téléportations rapide
flashdevConfig.FastTravel = {
    {
        Name = "Parking Central", ---@return string Label sur le RageUI.List
        Position = vec3(216, -810, 30), ---@return vector3 Position lors de la téléportation
    },
    {
        Name = "Poste de police", ---@return string Label sur le RageUI.List
        Position = vec3(420, -1001, 29), ---@return vector3 Position lors de la téléportation
    },
}

flashdevConfig.PoliceStation = { x = 440.84, y = -983.14, z = 30.69 }