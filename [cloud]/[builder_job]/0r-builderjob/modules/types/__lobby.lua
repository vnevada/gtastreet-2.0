---@class LobbyMember
---@field source number
---@field level number
---@field score number

---@class Lobby
---@field id number
---@field members LobbyMember[]
---@field owner number
---@field currentTask CurrentTask

---@class CurrentTask
---@field difficulty "easy" | "medium" | "hard"
---@field scenarioId string|number
---@field scenario table
---@field scenarioKey string
