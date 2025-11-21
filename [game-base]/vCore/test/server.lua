










CreateThread(function()
	while not _G.vCore or not vCore.RegisterModule do
		print("[vCore Test] Server Waiting for vCore...")
		Wait(100)
	end
	print("[vCore Test] Server test script running.")
	print(vCore.Util.format_number(1000))
	
	vCore.Util.dumpTable({test = "test server"})

	-- vCore.esx.GetData(1, function(data)
	-- 	vCore.Util.dumpTable(data)
	-- end)

	-- vCore.Discord.Log({
	-- 	webhook = "https://discord.com/api/webhooks/1437034830104625224/TZvK9ThiJ9vnmQ7VUrCTs0pNR1FXoJ1kcFYW3VnI9SS-ba_w62vJUNWwmgRMzKr4KhLF",
	-- 	name = "user ex",
	-- 	color = "green",
	-- 	title = "Send from Server",
	-- 	content = ("Log has run %s"):format(os.date("%X")),
	-- })


end)