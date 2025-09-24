Config = Config or {}

-- If the vehicle is financed, we will give the employee a percentage of the down payment and a percentage of the customer's future payments (optional)
-- We can’t give a percentage based on the full vehicle price when it’s financed, 
-- because the customer hasn’t paid in full yet — and there’s no guarantee they will.
Config.SellPlayerCommission = 10 -- Percentage of the sale price automatically given to the employee

-- Percentage of the payment that goes as commission to the seller when a client makes a financing payment.
-- Set to 0 to disable commission
Config.FinancingPaymentCommission = 5 -- 10% commission