Config = Config or {}
Config.MaxDaysForRent = 3 -- Max days a dealer can rent a vehicle to a player
Config.MinRentPrice = 10 -- Min rent price (% of vehicle basePrice) / If a veh basePrice is $100,000 min rent price will be $5,000
Config.RentPlayerCommission = 10 -- % of rent price given to the employee automatically
Config.MarkExpiredRentalsAsPreOwned = false -- Rented vehicles will be marked as pre-owned once the rental expires or false to add them back to warehouse stock