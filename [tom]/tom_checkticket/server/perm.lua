-- server/perm.lua
local allowed = { police = true, lspd = true, pd = true, leo = true }

local cache = {} -- cache state hiện tại để truy cực nhanh
AddStateBagChangeHandler("factionCategory", nil, function(bag, key, value, _res, replicated)
	-- bag dạng 'player:<serverId>'
	local id = bag:match("^player:(%d+)$")
	local src = id and tonumber(id) or 0
	cache[src] = value and tostring(value):lower():gsub("%s+", "") or nil
end)

AddEventHandler("playerDropped", function()
	cache[source] = nil
end)

local function norm(v)
	return v and tostring(v):lower():gsub("%s+", "") or nil
end

local function stateOf(src)
	-- ưu tiên cache; nếu chưa có (vd: resource restart) thì đọc trực tiếp
	local v = cache[src]
	if v ~= nil then
		return v
	end
	local st = Player(src) and Player(src).state or nil
	return norm(st and st.factionCategory or nil)
end

local Perm = {}

function Perm.isLSPD(src)
	local fac = stateOf(src)
	return fac ~= nil and allowed[fac] == true
end

-- Cho phép bạn thay allowed lúc runtime nếu cần
function Perm.allowFaction(name, yes)
	allowed[norm(name)] = not not yes
end

return Perm
