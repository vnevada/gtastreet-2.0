Config = Config or {}
Config.MaxPayments = 24 -- Max number of payments allowed for a vehicle lease
Config.LateDays = 2 -- After X days the UI will show the payment as late (in yellow).
Config.RepossessDays = 3 -- When the customer has X days (or more) since their last payment the dealership will have a button to auto repossess the vehicle (needs to be higher than Config.LateDays).