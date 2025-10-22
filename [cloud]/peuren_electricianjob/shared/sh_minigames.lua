Config.Minigames = {--Basic minigame configuration data, like questions or other parameters
    ['tools'] = {
        tools = {--Tools with their answer id names and labels
            { id = 'pliers',        name = 'Kìm điện',              icon = 'pi pi-wrench' },
            { id = 'screwdriver',   name = 'Tua vít',         icon = 'pi pi-cog' },
            { id = 'tape',          name = 'Băng keo cách điện',     icon = 'pi pi-circle' },
            { id = 'cutter',        name = 'Kéo cắt dây điện',         icon = 'pi pi-key' },
            { id = 'tester',        name = 'Bút thử điện',      icon = 'pi pi-bolt' },
            { id = 'wrench',        name = 'Cờ lê',              icon = 'pi pi-cog' },
        },
        tasks = {--Repair situations and the correct required tool to do it
            { description = 'Nối hai sợi dây điện lại với nhau', id = 'pliers' },
            { description = 'Siết chặt con ốc trong bảng điều khiển', id = 'screwdriver' },
            { description = 'Bọc cách điện cho đoạn dây bị hở', id = 'tape' },
            { description = 'Cắt bớt đoạn dây điện bị dư', id = 'cutter' },
            { description = 'Kiểm tra điện áp ổ cắm', id = 'tester' },
            { description = 'Siết chặt bu-lông của máy phát điện', id = 'wrench' },
            { description = 'Tháo nắp bảng điện', id = 'screwdriver' },
            { description = 'Ép chặt đầu cốt dây điện', id = 'pliers' },
        }
    },
    ['distributor'] = {
        generators = {
            { id = 'g1', name = 'Máy phát 1', output = { min = 50, max = 100 } },
            { id = 'g', name = 'Máy phát 2', output = { min = 100, max = 220 } },
            { id = 'g3', name = 'Máy phát 3', output = { min = 40, max = 90 } },
        },
        consumers = {
            { id = 'c1', name = 'Zone A', demand = { min = 50, max = 90 },  isPowered = false, outageDuration = 0, connectedGenerators = {} },
            { id = 'c2', name = 'Zone B', demand = { min = 80, max = 120 }, isPowered = false, outageDuration = 0, connectedGenerators = {} },
            { id = 'c3', name = 'Zone C', demand = { min = 40, max = 80 },  isPowered = false, outageDuration = 0, connectedGenerators = {} },
            { id = 'c4', name = 'Zone D', demand = { min = 10, max = 50 },  isPowered = false, outageDuration = 0, connectedGenerators = {} },
        }
    },
}