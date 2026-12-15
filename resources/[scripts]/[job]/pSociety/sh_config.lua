pSocietyCFG = {

    --[[ Script  ]]

    Language = "fr",

    ESX = "esx:getSharedObject",
    AddonAccount = "esx_addonaccount:getSharedAccount",
    BlackMoney = "black_money",

    --[[ Menu  ]]

    Title = "Society",

    SubTitle = "Boss Menu",

    ColorMenu = {10, 10, 10},

    Banner = {
        Display = true,
        Texture = nil,
        Name = nil,
    },

    Marker = {
        Type = 1,
        Scale = {0.5, 0.5, 0.5},
        Color = {0, 150, 200},
    },

    --[[ Zone ]]

    Zone = {

       --[[  EXEMPLE
        {
            pos = vector3(0.0, 0.0, 0.0),
            name = "jobname",
            label = "Label Of Job",
            salary_max = 1200,
            options = {
                money = true, 
                wash = false, 
                employees = true, 
                grades = true
            },
        }, 
        ]]

        {
            pos = vector3(-26.413,-1106.737,27.273),
            name = "carshop",
            label = "Concessionnaire",
            percent = 50,
            salary_max = 2500,
            options = {
                money = true, 
                wash = false, 
                employees = true, 
                grades = true
            },
        },
        {
            pos = vector3(334.9, -593.55, 43.28),
            name = "ambulance",
            label = "Ambulance",
            salary_max = 1200,
            options = {
                money = true, 
                wash = false, 
                employees = true, 
                grades = true
            },
        },
        {
            pos = vector3(-1865.96, 2061.24, 135.43),
            name = "vigne",
            label = "Vigneron",
            salary_max = 1200,
            options = {
                money = true, 
                wash = true, 
                employees = true, 
                grades = true
            },
        },
        {
            pos = vector3(898.08, -165.72, 74.22),
            name = "taxi",
            label = "Taxi",
            salary_max = 1200,
            options = {
                money = true, 
                wash = true, 
                employees = true, 
                grades = true
            },
        },
        {
            pos = vector3(112.51, -877.37, 31.15),
            name = "realestateagent",
            label = "Agent Immobilier",
            salary_max = 1200,
            options = {
                money = true, 
                wash = false, 
                employees = true, 
                grades = true
            },
        },
        {
            pos = vector3(-1386.54, -634.36, 30.83),
            name = "bahamas",
            label = "Bahamas Mamas",
            salary_max = 1200,
            options = {
                money = true, 
                wash = true, 
                employees = true, 
                grades = true
            },
        },
        {
            pos = vector3(95.24, -1293.26, 29.26),
            name = "unicorn",
            label = "Unicorn",
            salary_max = 1200,
            options = {
                money = true, 
                wash = true, 
                employees = true, 
                grades = true
            },
        },
        {
            pos = vector3(-26.98, -1047.22, 32.4),
            name = "mecano",
            label = "Benny's",
            salary_max = 1200,
            options = {
                money = true, 
                wash = false, 
                employees = true, 
                grades = true
            },
        },
        {
            pos = vector3(-438.96, 6012.91, 27.58),
            name = "sheriff",
            label = "BSCO",
            salary_max = 1200,
            options = {
                money = true, 
                wash = false, 
                employees = true, 
                grades = true
            },
        },
        {
            pos = vector3(-384.5945, -359.9088, 48.5329),
            name = "police",
            label = "Police",
            salary_max = 1200,
            options = {
                money = true, 
                wash = false, 
                employees = true, 
                grades = true
            },
        },
        
    },
}