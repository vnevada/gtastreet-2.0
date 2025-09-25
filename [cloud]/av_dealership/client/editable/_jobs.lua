PlayerJob = nil

function updateJob(job)
    PlayerJob = job
end

function refreshJob()
    while not Core do Wait(10) end
    if Config.Framework == "esx" then
        PlayerJob = Core.GetPlayerData().job
    end
    if Config.Framework == "qb" then
        Core.Functions.GetPlayerData(function(PlayerData)
            PlayerJob = PlayerData.job
        end)
    end
    if Config.Framework == "qbox" then
        PlayerJob = QBX.PlayerData.job
    end
end

-- Is Player boss?
function isBoss()
    if not PlayerJob then refreshJob() end
    if Config.Framework == "qb" then
        return PlayerJob and PlayerJob.isboss or false
    elseif Config.Framework == "qbox" then
        return PlayerJob and PlayerJob.isboss or false
    elseif Config.Framework == "esx" then
		return PlayerJob and Config.BossGrades[PlayerJob.grade_name] or false
    end
    return false
end