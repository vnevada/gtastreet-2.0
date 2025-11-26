Config = {}
Config.Debug = false
Config.TruckModel = 'flatbed'
Config.SearchDistance = 6.0

Config.Settings = {
    AttachPos = vector3(0.0, -3.0, 0.7),
    DetectionOffset = vector3(0.0, -8.0, -1.0)
}


Config.Progress = {
    Attach = 7000,
    Detach = 5000
}

Config.ClassOffsets = {
    ['default'] = vector3(0.0, -2.0, 1),
    [8] = vector3(0.0, -2.5, 0.8),
    [13] = vector3(0.0, -2.5, 0.85),
    [2] = vector3(0.0, -2.5, 1),
    [12] = vector3(0.0, -2.5, 1),
}

Config.Blacklist = {
    [10] = true, [14] = true, [15] = true, [16] = true, [17] = true, [21] = true
}

Config.Lang = {
    attach_default = "Đưa xe lên sàn của Flatbed",
    detach_vehicle = "Hạ xe xuống mặt đất",
    attaching = "Đang đưa xe lên...",
    detaching = "Đang đưa xe xuống...",
    no_vehicle_behind = "Không tìm thấy xe nào ở phía sau",
    vehicle_attached = "Đã đưa xe lên sàn",
    vehicle_detached = "Đã hạ xe xuống đất",
    cannot_attach = "Không thể kéo loại xe này",
    blocked = "Phía sau không đủ chỗ để hạ xe"
}
