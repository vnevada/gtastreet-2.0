RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local response = MySQL.query.await('SELECT tutorial_data, appearance FROM users WHERE identifier = ?', {xPlayer.identifier})
    
    local TutorialData = json.decode(response[1].tutorial_data)

    local Status = false
    for i, v in pairs(TutorialData) do
        for _, k in pairs(v.tasks) do
            if not k.completed then
                Status = true
            end
        end
    end

    if Status and response[1].appearance then
        TriggerClientEvent('vTutorial:client:StartTutorial', player)
    end
end)

-- Citizen.CreateThread(function()
--     local roadmapData = {
--         {
--             categoryName = "Khởi đầu",
--             tasks = {
--                 { id = "kd1", text = "Thuê phương tiện bất kỳ", completed = false },
--                 { id = "kd2", text = "Mua 1 chiếc điện thoại tại 24/7", completed = false },
--                 { id = "kd3", text = "Đăng ký ID Card tại Los Santos Hall", completed = false },
--                 { id = "kd4", text = "Thi bằng lái", completed = false },
--                 { id = "kd5", text = "Hướng dẫn mua phương tiện cá nhân", completed = false },
--             },
--             isExpanded = true
--         },
--         {
--             categoryName = "Công việc",
--             tasks = {
--                 { id = "cv1", text = "Đến vị trí công việc Pizza Delivery", completed = false },
--                 { id = "cv2", text = "Đến vị trí công việc Go Postal", completed = false },
--                 { id = "cv3", text = "Đến vị trí công việc Garbage Collector", completed = false },
--                 { id = "cv4", text = "Đến vị trí công việc Trucker Delivery", completed = false }
--             },
--             isExpanded = true
--         },
--         {
--             categoryName = "Nâng cao",
--             tasks = {
--                 { id = "nc1", text = "Tìm hiểu về Black Market & Territory (Turf)", completed = false },
--                 { id = "nc2", text = "Tìm hiểu về cách đóng phạt & trình báo với Police", completed = false },
--                 { id = "nc3", text = "Mua bảo hiểm và chữa trị tại bệnh viện", completed = false },
--                 { id = "nc4", text = "Tập luyện & sức khỏe", completed = false },
--                 { id = "nc5", text = "Đầu tư sinh lời", completed = false },
--             },
--             isExpanded = true
--         }
--     }
--     print(type(roadmapData))
--     MySQL.Async.execute([[
--         UPDATE users SET tutorial_data = @tutorial
--     ]], {
--         ['@tutorial'] = roadmapData
--     }, function(affectedRows)
--         print(("Cập nhật tutorial cho %d người chơi."):format(affectedRows))
--     end)
-- end)

RegisterNetEvent('vTutorial:server:debug', function(id)
    local xPlayer = ESX.GetPlayerFromId(source)
    local id = source
    local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    
    local TutorialData = json.decode(response[1].tutorial_data)

    local Status = false
    for i, v in pairs(TutorialData) do
        for k, data in pairs(v.tasks) do
            if Status then break end
            if not data.completed then
                Status = true
                break
            end
        end
    end

    if Status and response[1].appearance then
        TriggerClientEvent('vTutorial:client:ShowTutorial', id)
    end
end)

-- Citizen.CreateThread(function()
--     local response = MySQL.query.await('SELECT identifier, tutorial_data FROM users WHERE firstname = ? AND lastname = ?', {'Dasion', 'Tran'})
    
--     for i, v in pairs(response) do
--         local TutorialData = json.decode(v.tutorial_data)
--                 print(json.encode(TutorialData))

--         for i, v in pairs(TutorialData) do
--             table.insert(v.tasks, #v.tasks+1, { id = "kd11", text = "Hãy đi gặp Smoke và nói chuyện", completed = false })
--         end
--         local Status = true
--         for i, v in pairs(TutorialData) do
--             for k, data in pairs(v.tasks) do
--                 if Status then break end
--                 Status = true
--                 if data.id == 'kd1' then
--                     data.text = 'Thuê 1 phương tiện bất kỳ'
--                 end
--                 if data.id == 'kd2' then
--                     data.text = 'Mua 1 vật phẩm bất kỳ tại Mart'
--                 end
--                 if data.id == 'kd3' then
--                     data.text = 'Đăng ký ID Card tại Mission Row Police Station'
--                 end
--                 if data.id == 'kd4' then
--                     data.text = 'Tiến hành thi bằng lái'
--                 end
--                 if data.id == 'kd5' then
--                     data.text = 'Hãy mua 1 phương tiện bất kỳ'
--                 end
--                 if data.id == 'kd6' then
--                     data.text = 'Tiến hành thao tác đậu phương tiện'
--                 end
--                 if data.id == 'kd7' then
--                     data.text = 'Đăng ký bảo hiểm tại bệnh viện'
--                 end
--                 if data.id == 'kd8' then
--                     data.text = 'Đến Gym và tập một bài bất kỳ'
--                 end
--                 if data.id == 'kd9' then
--                     data.text = 'Tiến hành đầu tư thử một lần'
--                 end
--                 if data.id == 'kd10' then
--                     data.text = 'Tiến hành thuê 1 căn chung cư bất kỳ'
--                 end
--                 if data.id == 'kd11' then
--                     data.text = 'Hãy đi gặp Smoke và nói chuyện'
--                 end
--             end
--         end
--         local results = MySQL.query.await('UPDATE users SET tutorial_data = ? WHERE identifier = ?', {json.encode(TutorialData), v.identifier})
--     end
-- end)