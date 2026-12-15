ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

function OpenBoutiqueWeapon(DynaCoins)
    local BoutiqueSub = RageUI.CreateMenu('Boutique', "Boutique")
    RageUI.Visible(BoutiqueSub, not RageUI.Visible(BoutiqueSub))
    
    while BoutiqueSub do
        Citizen.Wait(5)
        RageUI.IsVisible(BoutiqueSub, function()
            if WeaponBoutique == nil or json.encode(WeaponBoutique) == '[]' then
                RageUI.Separator("~r~Aucune arme disponible")
            else
                for k, v in pairs(WeaponBoutique) do
                    RageUI.Button('~r~[PERM] ' .. v.label, v.description, {RightLabel = "~b~"..v.price.." Sweaty Coins"}, true, {
                        onSelected = function()
                            print("^2[BOUTIQUE CLIENT] Tentative d'achat de l'arme: " .. v.name .. " pour " .. v.price .. " points^7")
                            TriggerServerEvent('bdv:boutique:buyweapon', v.name, v.price, v.label)
                        end
                    })
                end
            end
        end)

        if not RageUI.Visible(BoutiqueSub) then
            BoutiqueSub = RMenu:DeleteType('BoutiqueSub', true)
        end
    end
end
