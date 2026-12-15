flashdevStaffMode = false

RegisterKeyMapping('flashdevAdminmenu', 'Ouvrir le menu de modération', 'keyboard', 'F10')

open = false
player = false
j = json
adminPseudo = false
TpList = nil
Staffs = nil
PlayersList = nil
RanksList = {}
local firstopen = true
spectate = false
delgun = false
LettresItems = {"Aucun", "a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"}
LettresItemsIndex = 1
flashdevTeleportation = {Index = 1, "Vers lui", "Vers moi", "Bring back"}
flashdevGestinventory = {Index = 1, "Prendre", "Supprimer"}
IndexFasttravel = 1
flashdevRechercheSys = {"Pseudo", "ID", "Métier", "UUID"}   
flashdevRechercheSysIndex = 1
flashdevRecherche = 1
paramList = flashdevPermissions
playerGroup = nil
adminReportsWaiting = false
flashdevAdminSanctions = {Index = 1, "Warn", "Kick", "Jail", "Ban"}
sanctionSelectedName = '?'
sanctionSelectedId = '?'
Identifier = ''
flashdevShowInZone = false
flashdevShowStaff = false
c = ServerConfig.color
colorsNb = {
    ["1"] = 'red',
    ["2"] = 'orange',
    ["3"] = 'yellow',
    ["4"] = 'green',
    ["5"] = 'blue',
    ["6"] = 'purple',
    ["7"] = 'gray',
    ["8"] = 'white',
    ["9"] = 'black',
}
colorsText = {
    ['red'] = '~r~',
    ['orange'] = '~b~',
    ['yellow'] = '~y~',
    ['green'] = '~g~',
    ['blue'] = '~b~',
    ['purple'] = '~p~',
    ['gray'] = '~m~',
    ['white'] = '~s~',
    ['black'] = '~u~',
}

paraColorList = {Index = 1, "Rouge", "Orange", "Jaune", "Vert", "Bleu", "Violet", "Gris", "Blanc", "Noir"}
paramRank = {
    rank = nil,
    label = nil,
    power = nil,
    perms = nil,
    color = 'red',
}

RegisterNetEvent('flashdev:receiveStaffInfosRanks')
AddEventHandler('flashdev:receiveStaffInfosRanks', function(group)
    playerGroup = group
    player = playerGroup
end)




RegisterNetEvent('flashdev:RefreshClientInfos')
AddEventHandler('flashdev:RefreshClientInfos', function(perms, desacAll)
    firstopen = true
    flashdevHelper:onStaffModeOFF()
    if noclipActive then
        ExecuteCommand('flashdevNoclip')
    end
    Callback.triggerServerCallback('flashdevAdmin:getRank', function(group)
        playerGroup = group
        player = playerGroup
    end)

    adminStaffmode = false
    flashdevStaffMode = false
    isNameShown = false
    
    adminPseudo = false
    boolPseudo = false
    for i, v in pairs(flashdev.GamerTags) do
        RemoveMpGamerTag(v.tags)
    end
    flashdev.GamerTags = {};
    SetEntityVisible(PlayerPedId(), true)
    boolHuddInfos = false
    boolInvincible = false
    boolSuperjump = false
    boolCoords = false
    boolSupersprint = false

    playerGroup = perms
    player = playerGroup
    RageUI.CloseAll()
    open = false

    flashdevHelper:clientNotification('~g~Vos permissions ont été refresh !')
end)

mainMenu = RageUI.CreateMenu(flashdevConfig.MenuTitle, flashdevConfig.MenuSubTitle)


adminPerso = RageUI.CreateSubMenu(mainMenu, flashdevConfig.MenuTitle, 'MENU GESTION PERSONNEL')


builders = RageUI.CreateSubMenu(mainMenu, flashdevConfig.MenuTitle, 'MENU GESTION DES BUILDERS')


gestionserv = RageUI.CreateSubMenu(mainMenu, flashdevConfig.MenuTitle, 'MENU GESTION SERVEUR')


ranks = RageUI.CreateSubMenu(mainMenu, flashdevConfig.MenuTitle, 'MENU GESTION DES RANKS')


anticheatt = RageUI.CreateSubMenu(mainMenu, flashdevConfig.MenuTitle, 'MENU ANTICHEAT')


propss = RageUI.CreateSubMenu(mainMenu, flashdevConfig.MenuTitle, 'MENU GESTION DES PROPS')


zonelegal = RageUI.CreateSubMenu(mainMenu, flashdevConfig.MenuTitle, 'MENU TP LEGAL')


zoneillegal = RageUI.CreateSubMenu(mainMenu, flashdevConfig.MenuTitle, 'MENU TP ILLEGAL')


legal = RageUI.CreateSubMenu(mainMenu, flashdevConfig.MenuTitle, 'MENU TP ILLEGAL')


adminRankscreate = RageUI.CreateSubMenu(builders, flashdevConfig.MenuTitle, 'MENU GESTION DES RANKS')


adminMyTeleports = RageUI.CreateSubMenu(adminPerso, flashdevConfig.MenuTitle, 'MENU TELEPORTATIONS')

adminReports = RageUI.CreateSubMenu(mainMenu, flashdevConfig.MenuTitle, 'MENU GESTION REPORTS')


adminReportsActions = RageUI.CreateSubMenu(adminReports, flashdevConfig.MenuTitle, 'MENU GESTION DU REPORT')


adminPlayers = RageUI.CreateSubMenu(mainMenu, flashdevConfig.MenuTitle, 'MENU GESTION DES JOUEURS')


infoPlayers = RageUI.CreateSubMenu(mainMenu, flashdevConfig.MenuTitle, 'MENU INFOS DU JOUEURS')


adminStaffs = RageUI.CreateSubMenu(mainMenu, flashdevConfig.MenuTitle, 'MENU GESTION DES STAFFS')


adminVehicle = RageUI.CreateSubMenu(mainMenu, flashdevConfig.MenuTitle, 'MENU GESTION VEHICULE')
adminGestPlayer = RageUI.CreateSubMenu(adminPlayers, flashdevConfig.MenuTitle, 'MENU GESTION DU JOUEUR')
adminGestPlayerSanctions = RageUI.CreateSubMenu(adminGestPlayer, flashdevConfig.MenuTitle, 'MENU GESTION DES SANCTIONS')
adminGestPlayerInventory = RageUI.CreateSubMenu(adminGestPlayer, flashdevConfig.MenuTitle, 'MENU GESTION INVENTAIRE')

adminGestPlayerItems = RageUI.CreateSubMenu(adminGestPlayer, flashdevConfig.MenuTitle, 'MENU GESTION ITEMS')


adminMyTeleports2 = RageUI.CreateSubMenu(adminGestPlayer, flashdevConfig.MenuTitle, 'MENU GESTION ITEMS')



mainMenu.Closed = function()
	open = false
end

adminReportsActions.Closed = function()
	nlcReportList = nil
	TriggerServerEvent('flashdev:GetReportList')
end

RegisterCommand('flashdevAdminmenu', function()
    scaleform = RequestScaleformMovie("INSTRUCTIONAL_BUTTONS")

    while not HasScaleformMovieLoaded(scaleform) do
        Citizen.Wait(1)
    end
    if firstopen then
        Callback.triggerServerCallback('flashdevAdmin:getRank', function(group)
            playerGroup = group
            player = playerGroup
        end)
        while playerGroup == nil do
            Wait(1)
        end
        if flashdevHelper:getAcces(player, 'menu') then
            OpenMenu()
        else
            flashdevHelper:clientNotification("~r~Vous n'avez pas la permission")
        end
        firstopen = false
    else
        if flashdevHelper:getAcces(player, 'menu') then
            OpenMenu()
        else
            flashdevHelper:clientNotification("~r~Vous n'avez pas la permission")
        end
    end
end)



function OpenMenu()
    if open then
        open = false
        RageUI.CloseAll()
        RageUI.Visible(mainMenu, false)
        return
    else
        open = true
        RageUI.Visible(mainMenu, true)
        -- flashdev.Players = flashdev.Helper:OnGetPlayers()
        -- flashdev.PlayersStaff = flashdev.Helper:OnGetStaffPlayers()
        CreateThread(function()
            while open do
                RageUI.IsVisible(mainMenu, function()
                    MenuMain()
                end)
                RageUI.IsVisible(builders, function()
                    MenuBuilders()
                end)
                RageUI.IsVisible(gestionserv, function()
                    MenuGestionServ()
                end)
                RageUI.IsVisible(ranks, function()
                MenuRank()
                end)
                RageUI.IsVisible(anticheatt, function()
                    MenuCheat()
                end)
                RageUI.IsVisible(propss, function()
                    MenuProps()
                end)
                RageUI.IsVisible(zonelegal, function()
                MenuZoneLegal()
                end)
                RageUI.IsVisible(zoneillegal, function()
                MenuZoneIllegal()
                end)
                RageUI.IsVisible(legal, function()
                MenuLegal()
                end)
                RageUI.IsVisible(zoneillegal, function()
                MenuZoneIllegal()
                end)
                RageUI.IsVisible(adminRankscreate, function()
                    MenuCreateRank()                
                end)
                RageUI.IsVisible(adminReports, function()
                    MenuReportsMain()
                end)
                RageUI.IsVisible(adminPlayers, function()
                    MenuPlayers()
                end)
                RageUI.IsVisible(infoPlayers, function()
                    InfosPlayers()
                end)
                RageUI.IsVisible(adminReportsActions, function()
                    MenuReportsActions()
                end)
                RageUI.IsVisible(adminMyTeleports, function()
                    MenuTeleport()
                end)
                RageUI.IsVisible(adminMyTeleports2, function()
                    MenuTeleport2()
                end)
                RageUI.IsVisible(adminPerso, function()
                    MenuPersonnalMain()
                end)
                RageUI.IsVisible(adminStaffs, function()
                    MenuStaffs()
                end)
                RageUI.IsVisible(adminVehicle, function()
                    MenuVehicle()
                end)
                RageUI.IsVisible(adminGestPlayer, function()
                    menuGestPlayer()
                end)
                RageUI.IsVisible(adminGestPlayerSanctions, function()
                    menuGestPlayerSantions()
                end)
                RageUI.IsVisible(adminGestPlayerInventory, function()
                    menuGestPlayerInventory()
                end)
                RageUI.IsVisible(adminGestPlayerItems, function()
                    menuGestPlayerItems()
                end)
                Wait(1)
            end
        end)
    end
end

if flashdevConfig.bypassRename then
end


if flashdevConfig.Authenticator then
    RegisterCommand('auth', function(source, args)
        print('Check server console')
        TriggerServerEvent('flashdev:auth', args[1])
    end)
end