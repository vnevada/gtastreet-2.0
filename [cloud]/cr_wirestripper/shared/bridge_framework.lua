-- shared/bridge_framework.lua
Bridge = Bridge or {}
Bridge.FW = Bridge.FW or {}

local function started(name) return GetResourceState(name) == 'started' end

-- Detect framework (lightweight)
local FW_NAME = 'standalone'
if started('qb-core') then
  FW_NAME = 'qb'
elseif started('es_extended') then
  FW_NAME = 'esx'
elseif started('qbx-core') then
  FW_NAME = 'qbox'
end
Bridge.FW.name = FW_NAME

-- Get core handles lazily
local function QB()
  if FW_NAME == 'qb' and started('qb-core') then
    return exports['qb-core']:GetCoreObject()
  end
  if FW_NAME == 'qbox' and started('qbx-core') then
    return exports['qbx-core']:GetCoreObject()
  end
  return nil
end

local function ESX()
  if FW_NAME == 'esx' and started('es_extended') then
    return exports['es_extended']:getSharedObject()
  end
  return nil
end

-- ============== Notify (already used by your server/main) ==============
function Bridge.FW.Notify(src, msg, typ)
  TriggerClientEvent('cr_wirestripper:client:notify', src, msg, typ or 'inform')
end

-- ============== Count on-duty police =================
-- Counts online players matching job ids; honors "onduty" if present and requireOnDuty = true.
function Bridge.FW.CountDuty(jobList, requireOnDuty)
  jobList = jobList or { 'police' }
  local jobSet = {}
  for _, j in ipairs(jobList) do jobSet[tostring(j):lower()] = true end

  local count = 0

  if FW_NAME == 'qb' or FW_NAME == 'qbox' then
    local QBC = QB()
    if QBC and QBC.Functions and QBC.Functions.GetQBPlayers then
      for _, Player in pairs(QBC.Functions.GetQBPlayers()) do
        local job = Player and Player.PlayerData and Player.PlayerData.job
        if job then
          local name = (job.name or job.id or job.type or ''):lower()
          if jobSet[name] then
            local on = (job.onduty ~= nil) and job.onduty or true
            if (not requireOnDuty) or on then
              count = count + 1
            end
          end
        end
      end
      return count
    end
    for _, sid in ipairs(GetPlayers()) do
      local P = QBC and QBC.Functions.GetPlayer(tonumber(sid))
      local job = P and P.PlayerData and P.PlayerData.job
      if job then
        local name = (job.name or job.id or job.type or ''):lower()
        if jobSet[name] then
          local on = (job.onduty ~= nil) and job.onduty or true
          if (not requireOnDuty) or on then
            count = count + 1
          end
        end
      end
    end
    return count
  end

  if FW_NAME == 'esx' then
    local ex = ESX()
    if ex and ex.GetExtendedPlayers then
      for _, xP in pairs(ex.GetExtendedPlayers()) do
        local job = xP and xP.job
        if job then
          local name = (job.name or ''):lower()
          if jobSet[name] then
            local on = (job.onduty ~= nil) and job.onduty or true
            if (not requireOnDuty) or on then
              count = count + 1
            end
          end
        end
      end
      return count
    end
    for _, sid in ipairs(GetPlayers()) do
      local xP = ex and ex.GetPlayerFromId and ex.GetPlayerFromId(tonumber(sid))
      local job = xP and xP.job
      if job then
        local name = (job.name or ''):lower()
        if jobSet[name] then
          local on = (job.onduty ~= nil) and job.onduty or true
          if (not requireOnDuty) or on then
            count = count + 1
          end
        end
      end
    end
    return count
  end

  return 0
end
