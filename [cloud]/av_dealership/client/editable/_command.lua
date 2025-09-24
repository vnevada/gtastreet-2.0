local catalogue = lib.addKeybind({
    name = 'togglecursor',
    description = 'Toggle Cursor',
    defaultKey = 'Z',
    onPressed = function(self)
        enableMouse()
    end,
})

local test_drive = lib.addKeybind({
    name = 'testdrive',
    description = 'Test Drive',
    defaultKey = 'H',
    onPressed = function(self)
        testDrive()
    end,
})

catalogue:disable(true)
test_drive:disable(true)

function toggleKeybind(state)
    catalogue:disable(state)
end

function toggleTest(state)
    test_drive:disable(state)
end