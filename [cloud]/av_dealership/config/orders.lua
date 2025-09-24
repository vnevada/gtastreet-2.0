Config = Config or {}
Config.VehiclesPerOrder = 10 -- Max vehicles per order
Config.TruckSpawnDistance = 7 -- Distance for truck zone to show the Text UI and let u spawn it / deliver order
Config.TruckModel = `packer` -- Vehicle used for contracts
Config.TrailerModel = `tr4` -- Trailer model
Config.TruckBlip = { -- https://docs.fivem.net/docs/game-references/blips/
  label = "Spawn vehicle",
  color = 30,
  sprite = 67
}
Config.PickUpBlip = { -- https://docs.fivem.net/docs/game-references/blips/
  label = "Pick up location",
  color = 30,
  sprite = 68
}
Config.ContractCoords = {   -- Coords where to collect the vehicles from contracts, it will pick the nearest to the player
  {
    coords = {1201.2113, -3188.8677, 6.0281}, -- compare player distance with this coords
    locations = { -- if this is the nearest location it will pick a random coord from this table, add as many as u want
      {1201.2113, -3188.8677, 6.0281,  176.8985}, -- {x, y, z, heading}
    }
  },
  {
    coords = {2671.1240, 3517.2488,  52.7084},-- compare player distance with this coords
    locations = { -- if this is the nenearestares location it will pick a coord from this table, add as many as u want
      {2671.1240, 3517.2488,  52.7084, 65.6758}, -- {x, y, z, heading}
    }
  }
}