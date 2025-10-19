local resourceName = GetCurrentResourceName()
local currentVersion = GetResourceMetadata(resourceName, 'version', 0) or "unknown"
local versionURL = "https://raw.githubusercontent.com/ANoXShadow/anox-autotaxi/main/version.txt"
local githubURL = "https://github.com/ANoXShadow/anox-autotaxi"

CreateThread(function()
    Wait(5000) -- đợi resource load hoàn toàn
    print(("^3[%s] Checking for updates...^0"):format(resourceName))

    PerformHttpRequest(versionURL, function(err, responseText, headers)
        -- Bảo vệ: khi request thất bại
        if err ~= 200 or not responseText or responseText == "" then
            print(("^1[%s] Failed to check for updates. HTTP Error: %s^0"):format(resourceName, tostring(err)))
            return
        end

        -- Làm sạch chuỗi
        local latestVersion = responseText:gsub("%s+", "")
        local cur = tostring(currentVersion):gsub("%s+", "")

        -- Nếu không có version trong fxmanifest
        if cur == "" or cur == "unknown" then
            print(("^3[%s] ⚠ No version metadata found in fxmanifest.lua^0"):format(resourceName))
            print(("^3Please add: version '%s'^0"):format(latestVersion))
            return
        end

        -- So sánh
        if cur ~= latestVersion then
            print(("^1[%s] ⚠ Your version (%s) is outdated!^0"):format(resourceName, cur))
            print(("^1Latest version: %s^0"):format(latestVersion))
            print(("^1Download the latest version here: %s^0"):format(githubURL))
        else
            print(("^2[%s] ✅ You are running the latest version (%s)^0"):format(resourceName, cur))
        end
    end, "GET")
end)
