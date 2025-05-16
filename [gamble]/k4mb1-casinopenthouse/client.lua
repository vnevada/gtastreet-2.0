Citizen.CreateThread(function()
	RequestIpl("vw_casino_penthouse")
	
	
-- Penthouse Reworked
	local interiorid = GetInteriorAtCoords(976.6364, 70.29476, 115.164131)
	
	ActivateInteriorEntitySet(interiorid, "set_pent_tint_shellx") -- Dont disable.
	ActivateInteriorEntitySet(interiorid, "k4mb1_apart_din_room") -- Diner chairs.
	ActivateInteriorEntitySet(interiorid, "k4mb1_apart_off_room") -- Office decoration.
	
	-- Enable or disable some areas
	ActivateInteriorEntitySet(interiorid, "set_pent_media_bar_openx") -- 
	ActivateInteriorEntitySet(interiorid, "set_pent_spa_bar_openx") -- 
	ActivateInteriorEntitySet(interiorid, "set_pent_dealerx") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_nodealerx") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_media_bar_closedx") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_spa_bar_closedx") -- 

	ActivateInteriorEntitySet(interiorid, "set_pent_arcade_modernx") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_arcade_retrox") -- 
	 
-- Use only 1 (Clutter in the entire penthouse)
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_clutter_03x") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_clutter_02x") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_clutter_01x") -- 
-- 	 
	 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_lounge_blockerx") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_guest_blockerx") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_office_blockerx") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_cine_blockerx") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_spa_blockerx") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_bar_blockerx") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_bar_party_afterx") -- 
	ActivateInteriorEntitySet(interiorid, "set_pent_bar_clutterx") -- 
	
	
-- Use only 1 (Light setup in the bar)
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_bar_party_0x") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_bar_party_1x") -- 
	 ActivateInteriorEntitySet(interiorid, "set_pent_bar_party_2x") -- - 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_bar_light_0x") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_bar_light_01x") -- 
	 -- ActivateInteriorEntitySet(interiorid, "set_pent_bar_light_02x") -- 

-- k4mb1 props (list of current k4mb1 entitysets)
	 ActivateInteriorEntitySet(interiorid, "k4mb1_apart_lounge_room_01") -- Blackjack
	 -- ActivateInteriorEntitySet(interiorid, "k4mb1_apart_lounge_room_02")-- VIP area
	 -- ActivateInteriorEntitySet(interiorid, "k4mb1_apart_lounge_room_03")-- Slots Machines
	 -- ActivateInteriorEntitySet(interiorid, "k4mb1_apart_lounge_room_04") -- Three Card Poker
	 -- ActivateInteriorEntitySet(interiorid, "k4mb1_apart_lounge_room_05") -- Roulette

	RefreshInterior(interiorid)
	
end)
