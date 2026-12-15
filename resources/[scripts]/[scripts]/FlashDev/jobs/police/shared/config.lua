cfg_policeWebhookRendezVousPolice = "https://discordapp.com/api/webhooks/1352607461592535111/R2P8F7Y-f9nwZ1MNRJ34fcRzN_DUu-iVmmIBXv51RYyQaavI6uyRC53tk5gicYEskFl5" -- Metez le webhook de votre salon disocrd cfg_policeure pour le job ems 

cfg_police = {

    Cellule = {
        [1] = vec3(460.074738, -994.272522, 24.915772),
        [2] = vec3(459.520874, -997.832946, 24.915772),
        [3] = vec3(459.191224, -1001.525268, 24.915772)
    },
    
     MarkerType = 6, -- Pour voir les différents type de marker: https://docs.fivem.net/docs/game-references/markers/
     MarkerSizeLargeur = 0.55, -- Largeur du marker
     MarkerSizeEpaisseur = 0.55, -- Épaisseur du marker
     MarkerSizeHauteur = 0.55, -- Hauteur du marker
     MarkerDistance = 4.0, -- Distane de visibiliter du marker (1.0 = 1 mètre)
     MarkerColorR = 69, -- Voir pour les couleurs RGB: https://www.google.com/search?q=html+color+picker&rlz=1C1GCEA_enFR965FR965&oq=html+color+&aqs=chrome.2.69i59j0i131i433i512j0i512l5j69i60.3367j0j7&sourceid=chrome&ie=UTF-8
     MarkerColorG = 112, -- Voir pour les couleurs RGB: https://www.google.com/search?q=html+color+picker&rlz=1C1GCEA_enFR965FR965&oq=html+color+&aqs=chrome.2.69i59j0i131i433i512j0i512l5j69i60.3367j0j7&sourceid=chrome&ie=UTF-8
     MarkerColorB = 246, -- Voir pour les couleurs RGB: https://www.google.com/search?q=html+color+picker&rlz=1C1GCEA_enFR965FR965&oq=html+color+&aqs=chrome.2.69i59j0i131i433i512j0i512l5j69i60.3367j0j7&sourceid=chrome&ie=UTF-8
     MarkerOpacite = 180, -- Opacité du marker (min: 0, max: 255)
     MarkerSaute = false, -- Si le marker saute (true = oui, false = non)
     MarkerTourne = false, -- Si le marker tourne (true = oui, false = non)

     TextCoffre = "Appuyez sur ~r~[E] ~s~pour accèder au ~r~coffre ~s~!",  -- Text Menu coffre
     TextVestaire = "Appuyez sur ~r~[E] ~s~pour pour accèder au ~r~vestaire ~s~!", -- Text Menu Vestaire
     TextGarageVehicule = "Appuyez sur ~r~[E] ~s~pour accèder au ~r~garage ~s~!",  -- Text Garage Voiture
     TextRentreVehicule = "Appuyez sur ~r~[E] ~s~pour ranger le ~r~véhicule ~s~!",  -- Text Rentré Voiture
     TextGarageHeli = "Appuyez sur ~r~[E] ~s~pour accèder au ~r~garage ~s~!",  -- Text Garage Hélico
     TextAccueil = "Appuyez sur ~r~[E] ~s~pour parler a la secrétaire ~s~!",  -- Text Ascenseur

 VehiculesPolice = { 
 	{buttoname = "                       ↓ Liste des Véhicules ↓                                                ", disc = "Recuit", rightlabel = "→→", spawnname = "", spawnzone = vector3(-1064.02, -861.21, 4.87), headingspawn = 261.5704}, -- Garage Voiture
    {buttoname = "Dodge", disc = "Officier I", rightlabel = "→→", spawnname = "police2", spawnzone = vector3(435.8, -1027.4, 29.1), headingspawn = 261.5704}, -- Garage Voiture
    {buttoname = "Ford Explorer", disc = "Officier I", rightlabel = "→→", spawnname = "police3", spawnzone = vector3(439, -1027.9, 28.8), headingspawn = 261.5704}, -- Garage Voiture
    {buttoname = "Véhicule SWAT", disc = "spécialisation SWAT", rightlabel = "→→", spawnname = "fbi2", spawnzone = vector3(443, -1027.3, 28.7), headingspawn = 261.5704}, -- Garage Voiture
    {buttoname = "Moto Recrue Mary", disc = "spécialisation Mary", rightlabel = "→→", spawnname = "policeb", spawnzone = vector3(446.3, -1027.3, 28.7), headingspawn = 261.5704}
},

HelicoPolice = { 
 	{buttonameheli = "Hélicoptère", rightlabel = "→→", spawnnameheli = "frogger", spawnzoneheli = vector3(449.7, -981.4, 43.7), headingspawnheli = 93.3062}
},

 amende = {
    ["amende "] = {
        {label = 'Usage abusif du klaxon', price = 1500},
        {label = 'Franchir une ligne continue', price = 1500},
        {label = 'Circulation à contresens', price = 1500},
        {label = 'Demi-tour non autorisé', price = 1500},
        {label = 'Circulation hors-route', price = 1500},
        {label = 'Non-respect des distances de sécurité', price = 1500},
        {label = 'Arrêt dangereux / interdit', price = 1500},
        {label = 'Stationnement gênant / interdit', price = 1500},
        {label = 'Non respect  de la priorité à droite', price = 1500},
        {label = 'Non-respect à un véhicule prioritaire', price = 1500},
        {label = 'Non-respect d\'un stop', price = 1500},
        {label = 'Non-respect d\'un feu rouge', price = 1500},
        {label = 'Dépassement dangereux', price = 1500},
        {label = 'Véhicule non en état', price = 1500},
        {label = 'Conduite sans permis', price = 1500},
        {label = 'Délit de fuite', price = 1500},
        {label = 'Excès de vitesse < 5 kmh', price = 1500},
        {label = 'Excès de vitesse 5-15 kmh', price = 1500},
        {label = 'Excès de vitesse 15-30 kmh', price = 1500},
        {label = 'Excès de vitesse > 30 kmh', price = 1500},
        {label = 'Entrave de la circulation', price = 1500},
        {label = 'Dégradation de la voie publique', price = 1500},
        {label = 'Trouble à l\'ordre publique', price = 1500},
        {label = 'Entrave opération de police', price = 1500},
        {label = 'Insulte envers / entre civils', price = 1500},
        {label = 'Outrage à agent de police', price = 1500},
        {label = 'Menace verbale ou intimidation envers civil', price = 1500},
        {label = 'Menace verbale ou intimidation envers policier', price = 1500},
        {label = 'Manifestation illégale', price = 1500},
        {label = 'Tentative de corruption', price = 1500},
        {label = 'Arme blanche sortie en ville', price = 1500},
        {label = 'Arme léthale sortie en ville', price = 1500},
        {label = 'Port d\'arme non autorisé (défaut de license)', price = 1500},
        {label = 'Port d\'arme illégal', price = 1500},
        {label = 'Pris en flag lockpick', price = 1500},
        {label = 'Vol de voiture', price = 1500},
        {label = 'Vente de drogue', price = 1500},
        {label = 'Fabriquation de drogue', price = 1500},
        {label = 'Possession de drogue', price = 1500},
        {label = 'Prise d\'ôtage civil', price = 1500},
        {label = 'Prise d\'ôtage agent de l\'état', price = 1500},
        {label = 'Braquage particulier', price = 1500},
        {label = 'Braquage magasin', price = 1500},
        {label = 'Braquage de banque', price = 1500},
        {label = 'Tir sur civil', price = 1500},
        {label = 'Tir sur agent de l\'état', price = 1500},
        {label = 'Tentative de meurtre sur civil', price = 1500},
        {label = 'Tentative de meurtre sur agent de l\'état', price = 1500},
        {label = 'Meurtre sur civil', price = 1500},
        {label = 'Meurte sur agent de l\'état', price = 1500}, 
        {label = 'Escroquerie à l\'entreprise', price = 1500},
    }
},

PoliceCloak = {
    clothes = {
        specials = {
            [0] = {
                label = "Reprendre sa tenue : ~r~Civile",
                 minimum_grade = 0,
                variations = {male = {}, female = {}},
                onEquip = function()
                    ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin) TriggerEvent('skinchanger:loadSkin', skin) end)
                    SetPedArmour(PlayerPedId(), 0)
                end
            },
        },

        grades = {

            [1] = {
                label = "S'équiper de la tenue : ~r~Cadet",
                minimum_grade = 0,
                variations = {
                    male = {
                        ['tshirt_1'] = 15,  ['tshirt_2'] = 0,
                        ['torso_1'] = 429,   ['torso_2'] = 8,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 140,   ['pants_2'] = 0,
                        ['shoes_1'] = 175,   ['shoes_2'] = 0,
                        ['chain_1'] = 0,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 7,  ['bproof_2'] = 0,
                    },
                    female = {
                        ['tshirt_1'] = 245,  ['tshirt_2'] = 0,
                        ['torso_1'] = 419,   ['torso_2'] = 1,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 150,   ['pants_2'] = 0,
                        ['shoes_1'] = 25,   ['shoes_2'] = 0,
                        ['chain_1'] = 183,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 81,  ['bproof_2'] = 0,
                    }
            },
                onEquip = function()
                end
            },

            [2] = {
                label = "S'équiper de la tenue : ~r~Officier I",
                minimum_grade = 0,
                variations = {
                    male = {
                        ['tshirt_1'] = 15,  ['tshirt_2'] = 0,
                        ['torso_1'] = 429,   ['torso_2'] = 8,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 140,   ['pants_2'] = 0,
                        ['shoes_1'] = 175,   ['shoes_2'] = 0,
                        ['chain_1'] = 0,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 7,  ['bproof_2'] = 0,
                    },
                    female = {
                        ['tshirt_1'] = 245,  ['tshirt_2'] = 0,
                        ['torso_1'] = 419,   ['torso_2'] = 1,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 150,   ['pants_2'] = 0,
                        ['shoes_1'] = 25,   ['shoes_2'] = 0,
                        ['chain_1'] = 183,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 81,  ['bproof_2'] = 0,
                    }
            },
                onEquip = function()
                end
            },

            [3] = {
                label = "S'équiper de la tenue : ~r~Officier II",
                minimum_grade = 0,
                variations = {
                    male = {
                        ['tshirt_1'] = 15,  ['tshirt_2'] = 0,
                        ['torso_1'] = 429,   ['torso_2'] = 8,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 140,   ['pants_2'] = 0,
                        ['shoes_1'] = 175,   ['shoes_2'] = 0,
                        ['chain_1'] = 0,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 7,  ['bproof_2'] = 0,
                    },
                    female = {
                        ['tshirt_1'] = 245,  ['tshirt_2'] = 0,
                        ['torso_1'] = 419,   ['torso_2'] = 1,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 150,   ['pants_2'] = 0,
                        ['shoes_1'] = 25,   ['shoes_2'] = 0,
                        ['chain_1'] = 183,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 81,  ['bproof_2'] = 0,
                    }
            },
                onEquip = function()
                end
            },

            [4] = {
                label = "S'équiper de la tenue : ~r~Major",
                minimum_grade = 0,
                variations = {
                    male = {
                        ['tshirt_1'] = 15,  ['tshirt_2'] = 0,
                        ['torso_1'] = 429,   ['torso_2'] = 8,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 140,   ['pants_2'] = 0,
                        ['shoes_1'] = 175,   ['shoes_2'] = 0,
                        ['chain_1'] = 0,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 7,  ['bproof_2'] = 0,
                    },
                    female = {
                        ['tshirt_1'] = 245,  ['tshirt_2'] = 0,
                        ['torso_1'] = 419,   ['torso_2'] = 1,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 150,   ['pants_2'] = 0,
                        ['shoes_1'] = 25,   ['shoes_2'] = 0,
                        ['chain_1'] = 183,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 81,  ['bproof_2'] = 0,
                    }
            },
                onEquip = function()
                end
            },


            [5] = {
                label = "S'équiper de la tenue : ~r~Sergent",
                minimum_grade = 0,
                variations = {
                    male = {
                        ['tshirt_1'] = 15,  ['tshirt_2'] = 0,
                        ['torso_1'] = 429,   ['torso_2'] = 8,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 140,   ['pants_2'] = 0,
                        ['shoes_1'] = 175,   ['shoes_2'] = 0,
                        ['chain_1'] = 0,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 7,  ['bproof_2'] = 0,
                    },
                    female = {
                        ['tshirt_1'] = 245,  ['tshirt_2'] = 0,
                        ['torso_1'] = 419,   ['torso_2'] = 1,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 150,   ['pants_2'] = 0,
                        ['shoes_1'] = 25,   ['shoes_2'] = 0,
                        ['chain_1'] = 183,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 81,  ['bproof_2'] = 0,
                    }
            },
                onEquip = function()
                end
            },

            [6] = {
                label = "S'équiper de la tenue : ~r~Sergent Chef",
                minimum_grade = 0,
                variations = {
                    male = {
                        ['tshirt_1'] = 15,  ['tshirt_2'] = 0,
                        ['torso_1'] = 429,   ['torso_2'] = 8,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 140,   ['pants_2'] = 0,
                        ['shoes_1'] = 175,   ['shoes_2'] = 0,
                        ['chain_1'] = 0,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 7,  ['bproof_2'] = 0,
                    },
                    female = {
                        ['tshirt_1'] = 245,  ['tshirt_2'] = 0,
                        ['torso_1'] = 419,   ['torso_2'] = 1,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 150,   ['pants_2'] = 0,
                        ['shoes_1'] = 25,   ['shoes_2'] = 0,
                        ['chain_1'] = 183,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 81,  ['bproof_2'] = 0,
                    }
            },
                onEquip = function()
                end
            },

            [7] = {
                label = "S'équiper de la tenue : ~r~Lieutenant",
                minimum_grade = 0,
                variations = {
                    male = {
                        ['tshirt_1'] = 15,  ['tshirt_2'] = 0,
                        ['torso_1'] = 429,   ['torso_2'] = 8,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 140,   ['pants_2'] = 0,
                        ['shoes_1'] = 175,   ['shoes_2'] = 0,
                        ['chain_1'] = 0,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 7,  ['bproof_2'] = 0,
                    },
                    female = {
                        ['tshirt_1'] = 245,  ['tshirt_2'] = 0,
                        ['torso_1'] = 419,   ['torso_2'] = 1,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 150,   ['pants_2'] = 0,
                        ['shoes_1'] = 25,   ['shoes_2'] = 0,
                        ['chain_1'] = 183,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 81,  ['bproof_2'] = 0,
                    }
            },
                onEquip = function()
                end
            },

            [8] = {
                label = "S'équiper de la tenue : ~r~Lieutenant Colonel",
                minimum_grade = 0,
                variations = {
                    male = {
                        ['tshirt_1'] = 15,  ['tshirt_2'] = 0,
                        ['torso_1'] = 429,   ['torso_2'] = 8,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 140,   ['pants_2'] = 0,
                        ['shoes_1'] = 175,   ['shoes_2'] = 0,
                        ['chain_1'] = 0,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 7,  ['bproof_2'] = 0,
                    },
                    female = {
                        ['tshirt_1'] = 245,  ['tshirt_2'] = 0,
                        ['torso_1'] = 419,   ['torso_2'] = 1,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 150,   ['pants_2'] = 0,
                        ['shoes_1'] = 25,   ['shoes_2'] = 0,
                        ['chain_1'] = 183,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 81,  ['bproof_2'] = 0,
                    }
            },
                onEquip = function()
                end
            },

            [9] = {
                label = "S'équiper de la tenue : ~r~Capitaine",
                minimum_grade = 0,
                variations = {
                    male = {
                        ['tshirt_1'] = 15,  ['tshirt_2'] = 0,
                        ['torso_1'] = 429,   ['torso_2'] = 8,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 140,   ['pants_2'] = 0,
                        ['shoes_1'] = 175,   ['shoes_2'] = 0,
                        ['chain_1'] = 0,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 7,  ['bproof_2'] = 0,
                    },
                    female = {
                        ['tshirt_1'] = 245,  ['tshirt_2'] = 0,
                        ['torso_1'] = 419,   ['torso_2'] = 1,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 150,   ['pants_2'] = 0,
                        ['shoes_1'] = 25,   ['shoes_2'] = 0,
                        ['chain_1'] = 183,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 81,  ['bproof_2'] = 0,
                    }
            },
                onEquip = function()
                end
            },

            [10] = {
                label = "S'équiper de la tenue : ~r~Commandant",
                minimum_grade = 0,
                variations = {
                    male = {
                        ['tshirt_1'] = 15,  ['tshirt_2'] = 0,
                        ['torso_1'] = 429,   ['torso_2'] = 8,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 140,   ['pants_2'] = 0,
                        ['shoes_1'] = 175,   ['shoes_2'] = 0,
                        ['chain_1'] = 0,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 7,  ['bproof_2'] = 0,
                    },
                    female = {
                        ['tshirt_1'] = 245,  ['tshirt_2'] = 0,
                        ['torso_1'] = 419,   ['torso_2'] = 1,
                        ['decals_1'] = 0,   ['decals_2'] = 0,
                        ['arms'] = 1,
                        ['pants_1'] = 150,   ['pants_2'] = 0,
                        ['shoes_1'] = 25,   ['shoes_2'] = 0,
                        ['chain_1'] = 183,    ['chain_2'] = 0,
                        ['bags_1'] = 0,     ['bags_2'] = 0,
                        ['bproof_1'] = 81,  ['bproof_2'] = 0,
                    }
            },
                onEquip = function()
                end
            },

        }
    }
},

armurie = {
    {
        grade = "Cadet",
        minimum_grade = 0,
        weapons = {
            "WEAPON_COMBATPISTOL",
            "weapon_flashlight",
            "weapon_stungun",
            "WEAPON_NIGHTSTICK"
        }
    },
    {
        grade = "Officier",
        minimum_grade = 1,
        weapons = {
            "WEAPON_COMBATPISTOL",
            "WEAPON_NIGHTSTICK",
            "WEAPON_STUNGUN",
            "WEAPON_FLASHLIGHT",
        }
    },
    {
        grade = "Officier I",
        minimum_grade = 2,
        weapons = {
            "WEAPON_COMBATPISTOL",
            "WEAPON_NIGHTSTICK",
            "WEAPON_STUNGUN",
            "WEAPON_FLASHLIGHT",
        }
    },
    {
        grade = "Officier II",
        minimum_grade = 3,
        weapons = {
            "WEAPON_COMBATPISTOL",
            "WEAPON_NIGHTSTICK",
            "WEAPON_STUNGUN",
            "WEAPON_FLASHLIGHT",
        }
    },
    {
        grade = "Major",
        minimum_grade = 4,
        weapons = {
            "WEAPON_COMBATPISTOL",
            "WEAPON_PUMPSHOTGUN",
            "WEAPON_NIGHTSTICK",
            "WEAPON_STUNGUN",
            "WEAPON_FLASHLIGHT",
        }
    },
    {
        grade = "Sergent",
        minimum_grade = 5,
        weapons = {
            "WEAPON_PUMPSHOTGUN",
            "WEAPON_NIGHTSTICK",
            "WEAPON_STUNGUN",
            "WEAPON_FLASHLIGHT",
            --"WEAPON_SNIPERRIFLE"
        }
    },
    {
        grade = "Sergent Chef",
        minimum_grade = 6,
        weapons = {
            "WEAPON_COMBATPISTOL",
            "WEAPON_CARBINERIFLE",
            "WEAPON_PUMPSHOTGUN",
            "WEAPON_NIGHTSTICK",
            "WEAPON_STUNGUN",
            "WEAPON_FLASHLIGHT",
            --"WEAPON_SNIPERRIFLE"
        }
    },
    {
        grade = "Lieutenant",
        minimum_grade = 7,
        weapons = {
            "WEAPON_COMBATPISTOL",
            "WEAPON_CARBINERIFLE",
            "WEAPON_PUMPSHOTGUN",
            "WEAPON_NIGHTSTICK",
            "WEAPON_STUNGUN",
            "WEAPON_FLASHLIGHT",
        }
    },
    {
        grade = "Lieutenant Colonel",
        minimum_grade = 8,
        weapons = {
            "WEAPON_COMBATPISTOL",
            "WEAPON_CARBINERIFLE",
            "WEAPON_PUMPSHOTGUN",
            "WEAPON_NIGHTSTICK",
            "WEAPON_STUNGUN",
            "WEAPON_FLASHLIGHT",
    --        "WEAPON_SNIPERRIFLE"
        }
    },
    {
        grade = "Capitaine Adjoint",
        minimum_grade = 9,
        weapons = {
            "WEAPON_COMBATPISTOL",
            "WEAPON_CARBINERIFLE",
            "WEAPON_PUMPSHOTGUN",
            "WEAPON_NIGHTSTICK",
            "WEAPON_STUNGUN",
            "WEAPON_FLASHLIGHT",
            --"WEAPON_SNIPERRIFLE"
        }
    },
    {
        grade = "Capitaine",
        minimum_grade = 10,
        weapons = {
            "WEAPON_COMBATPISTOL",
            "WEAPON_CARBINERIFLE",
            "WEAPON_PUMPSHOTGUN",
            "WEAPON_NIGHTSTICK",
            "WEAPON_STUNGUN",
            "WEAPON_FLASHLIGHT",
            --"WEAPON_SNIPERRIFLE"
        }
    },
    {
        grade = "Commandant Adjoint",
        minimum_grade = 11,
        weapons = {
            "WEAPON_COMBATPISTOL",
            "WEAPON_CARBINERIFLE",
            "WEAPON_PUMPSHOTGUN",
            "WEAPON_NIGHTSTICK",
            "WEAPON_STUNGUN",
            "WEAPON_FLASHLIGHT",
            --"WEAPON_SNIPERRIFLE"
        }
    },
    {
        grade = "Commandant",
        minimum_grade = 12,
        weapons = {
            "WEAPON_COMBATPISTOL",
            "WEAPON_CARBINERIFLE",
            "WEAPON_PUMPSHOTGUN",
            "WEAPON_NIGHTSTICK",
            "WEAPON_STUNGUN",
            "WEAPON_FLASHLIGHT",
            "WEAPON_SNIPERRIFLE"
        }
    }
},

Position = {
 	    Coffre = {vector3(485.7, -997, 30.7)}, -- Menu coffre 
        Vestaire = {vector3(461.7, -996.3, 30.7)}, -- Menu Vestaire 
        Accueil = {vector3(441, -981.7, 30.7)}, -- Menu Pour Accueil 
        GarageVehicule = {vector3(454, -1019.4, 28.4)}, -- Menu Garage Vehicule
        RentreVehicule = {vector3(454.7, -1024.4, 28.5)}, -- Menu Garage Vehicule
 	    GarageHeli = {vector3(450.3, -981.1, 43.7)}, -- Menu Garage Helico
    },

    props = {
        {label = "Police Barrière", prop = "prop_barrier_work05"},
        {label = "Cone", prop = "prop_roadcone02a"},
        {label = "Herse", prop = "p_ld_stinger_s"}
    }
}


function KeyboardInput(entryTitle, textEntry, inputText, maxLength)
    local result = nil

    -- Vérifier si showDialog est bien exportée par an_dialogBox
    if exports.an_dialogBox and exports.an_dialogBox.showDialog then
        -- Utiliser la fonction showDialog exportée
        exports.an_dialogBox:showDialog(entryTitle, textEntry, inputText, nil, 
            function(submittedInput)
                result = submittedInput -- Récupérer le texte soumis
            end, 
            function()
                result = nil -- Annulation
            end, 
            false
        )

        -- Attendre jusqu'à ce que l'utilisateur soumette ou annule
        while result == nil do
            Citizen.Wait(100)
        end
    else
        print("^1Erreur : La fonction showDialog de an_dialogBox n'est pas accessible.")
        result = nil
    end

    return result
end

function CheckQuantity(number)
    number = tonumber(number)
    if type(number) == "number" then
        number = ESX.Math.Round(number)

        if number > 0 then
            return true, number
        end
    end
    return false, number
end


function PlayerMarker(player)
    local ped = GetPlayerPed(player)
    local pos = GetEntityCoords(ped)
    DrawMarker(2, pos.x, pos.y, pos.z+1.0, 0.0, 0.0, 0.0, 179.0, 0.0, 0.0, 0.25, 0.25, 0.25, 81, 203, 231, 200, 0, 1, 2, 1, nil, nil, 0)
end