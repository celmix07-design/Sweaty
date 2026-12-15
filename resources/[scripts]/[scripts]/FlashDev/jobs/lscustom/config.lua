
cfg_lscustom = {

--Marker cfg_lscustom--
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


--cfg_lscustom Point--
Position = {
    Coffre = {vector3(-207.07, -1331.49, 34.89)}, -- Menu coffre  fait
    GarageVehicule = {vector3(-354.5, -166.36, 39.02)}, -- Menu Garage Vehicule fait
    RangerVehicule = {vector3(-356.74, -160.28, 38.73)}, -- Menu ranger votre véhicule fait
    FabricationKit = {vector3(-328.1, -157.22, 39.02)}, -- Menu Fabrication Kit fait
    Vestiaire = {vector3(-336.73, -165.53, 44.59)}, -- Menu Vestiaire fait
},


--cfg_lscustom Texte
TextCoffre = "Appuyez sur ~b~[E] ~s~pour accèder au ~b~Stockage ~s~",
TextGarage = "Appuyez sur ~b~[E] ~s~pour accèder au ~b~Garage",
TextRangerGarage = "Appuyez sur ~b~[E] ~s~pour ranger votre ~b~Véhicule de service",
TextFabricationKit = "Appuyez sur ~b~[E] ~s~pour accèder à ~b~l'établie",
TextVestiaire = "Appuyez sur ~b~[E] ~s~pour accèder au ~b~vestiaire",
TextBoss = "Appuyez sur ~b~[E] ~s~pour accèder au ~b~compte",


--cfg_lscustom Vehicule Benny
VehiculeBenny = { 
	{buttoname = "Dépanneuse à plateau", rightlabel = "→→", spawnname = "flatbed", spawnzone = vector3(-356.74, -160.28, 38.73), headingspawn = 28.54}, -- Garage Voiture
	{buttoname = "Dépaneuse à cable", rightlabel = "→→", spawnname = "towtruck2", spawnzone = vector3(-356.74, -160.28, 38.73), headingspawn = 28.54}, -- Garage Voiture
    {buttoname = "SlamVan", rightlabel = "→→", spawnname = "slamvan3", spawnzone = vector3(-356.74, -160.28, 38.73), headingspawn = 28.54}, -- Garage Voiture
}



}