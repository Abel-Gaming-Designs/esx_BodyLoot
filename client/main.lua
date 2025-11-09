ESX              = nil

Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
		Citizen.Wait(250)
	end
end)

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(1)
		local playerCoords = GetEntityCoords(PlayerPedId())
		local closestPed = ESX.Game.GetClosestPed(playerCoords)

		while #(GetEntityCoords(PlayerPedId()) - GetEntityCoords(closestPed)) <= 1.5 do
			Citizen.Wait(0)
			local closestPedCoords = GetEntityCoords(closestPed)
			if IsEntityDead(closestPed) then
				ESX.Game.Utils.DrawText3D(closestPedCoords, "Press [~b~E~w~] to loot body", 1.0, 1)
				if IsControlJustReleased(0, 51) then
					RequestAnimDict("random@domestic")
					while not HasAnimDictLoaded("random@domestic") do
						Citizen.Wait(1)
					end
					TaskPlayAnim(PlayerPedId(), "random@domestic", "pickup_low", 8.0, -8, 2000, 2, 0, 0, 0, 0)
					Citizen.Wait(2000)
					TriggerServerEvent('esx_BodyLoot:TakeItem')
					DeleteEntity(closestPed)
				end
			end
		end
	end
end)