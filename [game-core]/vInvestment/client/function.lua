function GetServerTime()
    local res = lib.callback.await('vInvestment:callback:GetServerTime')
    return res
end

function InvestmentMenu()
    local res = GetServerTime()
    if res.hour <= 6 then
        return Notify(6000, 'error', 'Không thể đầu từ ngay bây giờ', 'Khung giờ bạn có thể đầu từ là từ 6 giờ sáng đén 18 giờ tối.')
    end

    OpenNUI(true)
end