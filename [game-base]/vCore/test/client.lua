







CreateThread(function()
	while not _G.vCore or not vCore.RegisterModule do
		print("[vCore Test] Client Waiting for vCore...")
		Wait(100)
	end
	print("[vCore Test] Client test script running.")
	print(vCore.Util.format_number(1000))
	
	vCore.Util.dumpTable({test = "test client"})

	-- vCore.esx.GetData(4, function(data)
	-- 	vCore.Util.dumpTable(data)
	-- end)


	-- vCore.Discord.Log({
	-- 	webhook = "https://discord.com/api/webhooks/1437034830104625224/TZvK9ThiJ9vnmQ7VUrCTs0pNR1FXoJ1kcFYW3VnI9SS-ba_w62vJUNWwmgRMzKr4KhLF",
	-- 	name = "user ex",
	-- 	color = "red",
	-- 	title = "Send from client",
	-- 	content = ("Player %s has joined the server."):format(GetPlayerName(PlayerId())),
	-- })
	print("[vCore Test] Client test script ended.")
end)


RegisterCommand("vcoretest:cl", function()
	local n = vCore.UI.Notify
	n({position = "top", description = "notification from cl!", icon = 'fas fa-thumbs-up'})
end, false)