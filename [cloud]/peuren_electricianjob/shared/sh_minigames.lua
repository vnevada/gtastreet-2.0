Config.Minigames = {--Basic minigame configuration data, like questions or other parameters
    ['tools'] = {
        tools = {--Tools with their answer id names and labels
            { id = 'pliers',        name = 'Pliers',              icon = 'pi pi-wrench' },
            { id = 'screwdriver',   name = 'Screwdriver',         icon = 'pi pi-cog' },
            { id = 'tape',          name = 'Insulation Tape',     icon = 'pi pi-circle' },
            { id = 'cutter',        name = 'Wire Cutter',         icon = 'pi pi-key' },
            { id = 'tester',        name = 'Voltage Tester',      icon = 'pi pi-bolt' },
            { id = 'wrench',        name = 'Wrench',              icon = 'pi pi-cog' },
        },
        tasks = {--Repair situations and the correct required tool to do it
            { description = 'Connect two wires', id = 'pliers' },
            { description = 'Tighten the screw in the panel', id = 'screwdriver' },
            { description = 'Insulate the damaged wire', id = 'tape' },
            { description = 'Cut the overextended wire', id = 'cutter' },
            { description = 'Check socket voltage', id = 'tester' },
            { description = 'Tighten generator bolt', id = 'wrench' },
            { description = 'Loosen the panel cover', id = 'screwdriver' },
            { description = 'Crimp the wire terminal', id = 'pliers' },
        }
    },
    ['distributor'] = {
        generators = {
            { id = 'g1', name = 'Generator 1', output = { min = 50, max = 100 } },
            { id = 'g', name = 'Generator 2', output = { min = 100, max = 220 } },
            { id = 'g3', name = 'Generator 3', output = { min = 40, max = 90 } },
        },
        consumers = {
            { id = 'c1', name = 'Zone A', demand = { min = 50, max = 90 },  isPowered = false, outageDuration = 0, connectedGenerators = {} },
            { id = 'c2', name = 'Zone B', demand = { min = 80, max = 120 }, isPowered = false, outageDuration = 0, connectedGenerators = {} },
            { id = 'c3', name = 'Zone C', demand = { min = 40, max = 80 },  isPowered = false, outageDuration = 0, connectedGenerators = {} },
            { id = 'c4', name = 'Zone D', demand = { min = 10, max = 50 },  isPowered = false, outageDuration = 0, connectedGenerators = {} },
        }
    },
}