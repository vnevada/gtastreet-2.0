
finished = false

function Framework()
	if Config.framework == 'ESX' then
		ESX = exports['es_extended']:getSharedObject()
		PlayerData = ESX.GetPlayerData()
	elseif Config.framework == 'QBCORE' then
		QBCore = exports['qb-core']:GetCoreObject()
		QBCore.Functions.GetPlayerData(function(p)
			PlayerData = p
			if PlayerData.job ~= nil then
				PlayerData.job.grade = PlayerData.job.grade.level
			end
        end)
	end
end




function Playerloaded()
	if Config.framework == 'ESX' then
		RegisterNetEvent('esx:playerLoaded')
		AddEventHandler('esx:playerLoaded', function(xPlayer)
			PlayerData = xPlayer
			playerloaded = true
			
		end)
	elseif Config.framework == 'QBCORE' then
		RegisterNetEvent('QBCore:Client:OnPlayerLoaded')
		AddEventHandler('QBCore:Client:OnPlayerLoaded', function()
			playerloaded = true
		
			QBCore.Functions.GetPlayerData(function(p)
				PlayerData = p
				if PlayerData.job ~= nil then
					PlayerData.job.grade = PlayerData.job.grade.level
				end
			end)
		end)
	end
end

function SetJob()
	if Config.framework == 'ESX' then
		RegisterNetEvent('esx:setJob')
		AddEventHandler('esx:setJob', function(job)
			PlayerData.job = job
			playerjob = PlayerData.job.name
			inmark = false
			cancel = true
			markers = {}
		end)
	elseif Config.framework == 'QBCORE' then
		RegisterNetEvent('QBCore:Client:OnJobUpdate')
		AddEventHandler('QBCore:Client:OnJobUpdate', function(job)
			PlayerData.job = job
			PlayerData.job.grade = PlayerData.job.grade.level
			playerjob = PlayerData.job.name
			inmark = false
			cancel = true
			markers = {}
		end)
	end
end

CreateThread(function()
    Wait(500)
	if Config.framework == 'ESX' then
		while ESX == nil do Wait(1) end
		TriggerServerCallback_ = function(...)
			ESX.TriggerServerCallback(...)
		end
	elseif Config.framework == 'QBCORE' then
		while QBCore == nil do Wait(1) end
		TriggerServerCallback_ =  function(...)
			QBCore.Functions.TriggerCallback(...)
		end
	end
end)



function ShowUI(label , key)

	if Config.DrawUi == 'ox' then 

        lib.showTextUI('['..key..'] - '..label) 
	elseif Config.DrawUi == 'qb' then 
		exports['qb-core']:DrawText('['..key..'] - '..label, 'left')
	else
	end


end





function HideUI()
	if Config.DrawUi == 'ox' then 

       lib.hideTextUI()
	elseif Config.DrawUi == 'qb' then 
		exports['qb-core']:HideText()
	else
	end
	
end


function GetVehicleProp(vehicle)
	if Config.framework == 'ESX' then 
		local prop = BP.EX_VX_PX(vehicle)
		return prop
	elseif Config.framework == 'QBCORE' then 
		local prop = BP.QX_VX_PX(vehicle)
		return prop
	else
		local prop = BP.GX_VX_PX(vehicle)
		return prop
	end
end



function SetVehicleProp(vehicle,prop)
	if Config.framework == 'ESX' then 
		BP.SE_VX_PX(vehicle,prop)
	
	elseif Config.framework == 'QBCORE' then 
		BP.SQ_VX_PX(vehicle,prop)
	
	else
		BP.SX_VX_PX(vehicle,prop)
		
	end
end