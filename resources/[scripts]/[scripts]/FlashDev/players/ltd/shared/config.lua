-- Configuration des magasins LTD / 24-7 (chargée côté client et serveur).
ServerConfigLTD = {
    BlipSprite = 52,
    BlipColor = 2,
    BlipScale = 0.7,
    BlipName = "Superette",
    drawDistance = 10.0,
    itrDistance = 1.5,
    TextMarker = "Appuyez sur ~INPUT_CONTEXT~ pour ouvrir le magasin",
    KeyBindOpenMenu = 38, -- E

    PositionShop = {
        vector3(25.74, -1347.30, 29.49),
        vector3(-3038.94, 585.95, 7.90),
        vector3(-3241.92, 1001.46, 12.83),
        vector3(1728.66, 6414.13, 35.03),
        vector3(1697.99, 4924.40, 42.06),
        vector3(1961.46, 3740.67, 32.34),
        vector3(547.43, 2671.71, 42.15),
        vector3(2679.05, 3280.46, 55.24),
        vector3(2557.45, 382.28, 108.62),
        vector3(373.87, 325.89, 103.56),
        vector3(-48.52, -1757.51, 29.42),
        vector3(1163.37, -323.80, 69.20),
        vector3(-707.50, -914.26, 19.21),
        vector3(-1820.52, 792.51, 138.11),
        vector3(1135.80, -982.28, 46.41),
    },

    Nourritures = {
        {nom = "Pain", nameItem = "bread", prix = 10},
    },
    Boissons = {
        {nom = "Eau", nameItem = "water", prix = 10},
    },
    Divers = {
        {nom = "Téléphone", nameItem = "phone", prix = 250},
    },
}
