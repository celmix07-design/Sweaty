
cfg_mecano = {

--Marker cfg_mecano--
MarkerType = 22, -- Pour voir les différents type de marker: https://docs.fivem.net/docs/game-references/markers/
MarkerSizeLargeur = 0.3, -- Largeur du marker
MarkerSizeEpaisseur = 0.3, -- Épaisseur du marker
MarkerSizeHauteur = 0.3, -- Hauteur du marker
MarkerDistance = 6.0, -- Distane de visibiliter du marker (1.0 = 1 mètre)
MarkerColorR = 255, -- Voir pour les couleurs RGB: https://www.google.com/search?q=html+color+picker&rlz=1C1GCEA_enFR965FR965&oq=html+color+&aqs=chrome.2.69i59j0i131i433i512j0i512l5j69i60.3367j0j7&sourceid=chrome&ie=UTF-8
MarkerColorG = 175, -- Voir pour les couleurs RGB: https://www.google.com/search?q=html+color+picker&rlz=1C1GCEA_enFR965FR965&oq=html+color+&aqs=chrome.2.69i59j0i131i433i512j0i512l5j69i60.3367j0j7&sourceid=chrome&ie=UTF-8
MarkerColorB = 0, -- Voir pour les couleurs RGB: https://www.google.com/search?q=html+color+picker&rlz=1C1GCEA_enFR965FR965&oq=html+color+&aqs=chrome.2.69i59j0i131i433i512j0i512l5j69i60.3367j0j7&sourceid=chrome&ie=UTF-8
MarkerOpacite = 255, -- Opacité du marker (min: 0, max: 255)
MarkerSaute = false, -- Si le marker saute (true = oui, false = non)
MarkerTourne = false, -- Si le marker tourne (true = oui, false = non)


--cfg_mecano Point--
PositionMecano = {
    Coffre = {vector3(-19.86, -1054.89, 32.4)}, -- Menu coffre  fait
    GarageVehicule = {vector3(-25.32, -1026.09, 28.89)}, -- Menu Garage Vehicule fait
    RangerVehicule = {vector3(-17.57, -1022.53, 28.93)}, -- Menu ranger votre véhicule fait
    FabricationKit = {vector3(-37.38, -1040.09, 28.6)}, -- Menu Fabrication Kit fait
    Vestiaire = {vector3(-39.06, -1055.3, 28.4)}, -- Menu Vestiaire fait
},


--cfg_mecano Texte
TextCoffre = "Appuyez sur ~b~[E] ~s~pour accèder au ~b~Stockage ~s~ Mecano",
TextGarage = "Appuyez sur ~b~[E] ~s~pour accèder au ~b~Garage Mecano",
TextRangerGarage = "Appuyez sur ~b~[E] ~s~pour ranger votre ~b~Véhicule de service Mecano",
TextFabricationKit = "Appuyez sur ~b~[E] ~s~pour accèder à ~b~l'établie Mecano",
TextVestiaire = "Appuyez sur ~b~[E] ~s~pour accèder au ~b~vestiaire Mecano",
TextBoss = "Appuyez sur ~b~[E] ~s~pour accèder au ~b~compte Mecano",


--cfg_mecano Vehicule Benny
VehiculeMecano = { 
	{buttoname = "Dépanneuse à plateau", rightlabel = "→→", spawnname = "flatbed", spawnzone = vector3(-30.6, -1016.29, 28.9), headingspawn = 2.92}, -- Garage Voiture
	{buttoname = "Dépaneuse à cable", rightlabel = "→→", spawnname = "towtruck2", spawnzone = vector3(-30.6, -1016.29, 28.9), headingspawn = 268.61}, -- Garage Voiture
    {buttoname = "SlamVan", rightlabel = "→→", spawnname = "slamvan3", spawnzone = vector3(-30.6, -1016.29, 28.9), headingspawn = 268.61}, -- Garage Voiture
}



}