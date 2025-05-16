local self = GetSelf()

exports('Pickaxe', function(data, slot)
	if LocalPlayer.state.Hunger < 1 then return  vlib:Notify(self.id, 6000, 'error', 'Bạn đang rất đói', 'Bạn cần phải ăn thêm trước tiến hành công việc.') end
	if LocalPlayer.state.Thirst < 1 then return  vlib:Notify(self.id, 6000, 'error', 'Bạn đang rất khát', 'Bạn cần phải bổ sung nước trước khi tiến hành công việc.') end
	
	if GetPlayerStamina(PlayerId()) < 35 then return  vlib:Notify(self.id, 6000, 'error', 'Không đủ thể lực', 'Bạn cần phải có thể lực trên 35% để tiến hành công việc.') end
    if not PlayerInMining() then return vlib:Notify(self.id, 6000, 'error', 'Không thể sử dụng Pickaxe', 'Bạn cần phải ở khu vực khai thác để sử dụng vật phẩm này.') end


	local response = lib.callback.await('Miner:callback:CanCarryWeight', source, 100)
	if not response then return vlib:Notify(self.id, 6000, 'error', 'Không thể tiến hành đào', 'Túi đồ của bạn đã quá đầy, bạn không thể tiến hành khai thác thêm khoáng sản.') end


    exports.ox_inventory:useItem(data, function(data)
		if data then
			StartMining('pickaxe')
		end
	end)
end)