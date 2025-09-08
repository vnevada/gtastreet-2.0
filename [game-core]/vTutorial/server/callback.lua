lib.callback.register("vTutorial:callback:GetPlayerTutorial", function(source)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		local response = MySQL.query.await("SELECT * FROM users WHERE identifier = ?", { xPlayer.identifier })
		return response[1]
	end
end)

lib.callback.register("vTutorial:callback:UpdatePlayerTutorial", function(source)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		local res = MySQL.query.await("SELECT * FROM users WHERE identifier = ?", { xPlayer.identifier })
		MySQL.query.await(
			"UPDATE users SET tutorial = ? WHERE identifier = ?",
			{ res[1].tutorial + 1, xPlayer.identifier }
		)
		return true
	end
end)

lib.callback.register("vTutorial:callback:SetPlayerTutorial", function(source, tutorial)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		MySQL.query.await("UPDATE users SET tutorial = ? WHERE identifier = ?", { tutorial, xPlayer.identifier })
		return true
	end
end)

lib.callback.register("vTutorial:callback:ResetTutorial", function(source)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		MySQL.query.await("UPDATE users SET tutorial = 1 WHERE identifier = ?", { xPlayer.identifier })
		return true
	end
end)

lib.callback.register("vTutorial:callback:CheckPlayerTask", function(source, taskid)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		local response = MySQL.query.await("SELECT * FROM users WHERE identifier = ?", { xPlayer.identifier })
		local TutorialData = json.decode(response[1].tutorial_data)
		local Status = false
		for i, v in pairs(TutorialData) do
			for k, data in pairs(v.tasks) do
				if data.id == taskid then
					Status = data.completed
				end
			end
		end
		return Status
	end
end)

lib.callback.register("vTutorial:callback:SetPlayerTask", function(source, taskid, boolen)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer then
		return false
	end

	local response = MySQL.query.await("SELECT tutorial_data FROM users WHERE identifier = ?", { xPlayer.identifier })
	if not response or not response[1] then
		return false
	end

	local TutorialData = {}
	if response[1].tutorial_data and response[1].tutorial_data ~= "" then
		TutorialData = json.decode(response[1].tutorial_data) or {}
	end

	local updated = false
	for _, category in pairs(TutorialData) do
		if category.tasks then
			for _, task in pairs(category.tasks) do
				if task.id == taskid then
					task.completed = boolen and true or false
					updated = true
					break
				end
			end
		end
		if updated then
			break
		end
	end

	if updated then
		-- GHI XUỐNG DB ĐÚNG CÚ PHÁP
		MySQL.query.await(
			"UPDATE users SET tutorial_data = ? WHERE identifier = ?",
			{ json.encode(TutorialData), xPlayer.identifier }
		)
		return true
	end

	return false
end)

lib.callback.register("vTutorial:callback:GetPlayerTask", function(source)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		local response =
			MySQL.query.await("SELECT tutorial_data FROM users WHERE identifier = ?", { xPlayer.identifier })
		local TutorialData = json.decode(response[1].tutorial_data)
		return TutorialData
	end
end)
