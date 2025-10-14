Config = {}

------------------------------------------------------------------------------------------------------------------
---------------------------------------------- Framework Settings ------------------------------------------------

-- Framework
Config.Framework = "" -- Set you framework "qbcore" or "esx" or "" if you use standalone framework

-- QBCore Framework
Config.QBCoreName = "qb-core" -- You QBCore script name must be correct to work (only if you use QBCore Framework)

-- ESX Framework
Config.IsESXLegacy = false -- Set it true is you're using esx legacy (only if you use ESX Framework)
Config.ESXLegacyName = "es_extended" -- You ESX Legacy script name must be correct to work (only if you use ESX Legacy Framework)

-- Standalone Framework
Config.TortureSceneCommand = "torture_kit" -- You can use this command in a standalone framework. You can find this command code in the client/main.lua file and you can make some changes on it 

-- Torture Kit Item
Config.TortureKitItem = "torture_kit" -- Torture Kil item for inventory item usage. Pre-configured in server/main.lua file for QBCore and ESX frameworks

------------------------------------------------------------------------------------------------------------------
---------------------------------------------- Framework Settings ------------------------------------------------

-- Spawner Controls
Config.Controls = { -- FiveM Controls: https://docs.fivem.net/docs/game-references/controls/
	Spawn				= 24,	-- W for Qwerty / Z for Azerty
	Cancel				= 25,	-- S
	RotateLeft			= 174,	-- A for Qwerty / Q for Azerty
	RotateRight			= 175,	-- D
}

------------------------------------------------------------------------------------------------------------------
------------------------------------------------- Translation ----------------------------------------------------

Config.Transition = {
	-- Spawner
	['spawner_title']                   = 'Bộ sinh bộ công cụ tra tấn',
['spawner_spawn']                   = 'Tạo',
['spawner_cancel']                  = 'Hủy',
['spawner_rotate']                  = 'Xoay',

-- Thông báo
['notif_you_went_far']              = 'Bạn đã đi quá xa khỏi hiện trường tra tấn',
['notif_cant_tort_yourself']        = 'Bạn không thể tự tra tấn mình',
['notif_you_already_in_tort']       = 'Bạn đã ở trong một hiện trường tra tấn',
['notif_other_already_in_tort']     = 'Người chơi mục tiêu đã ở trong một hiện trường tra tấn',
['notif_tort_objs_not_exist']       = 'Các vật phẩm của bộ công cụ tra tấn không tồn tại',

-- Giao diện tương tác
['inter_select_player']             = 'Chọn người chơi',
['inter_remove_tort_kit']           = 'Xóa bộ công cụ tra tấn',
['inter_select_tort_scene']         = 'Chọn hiện trường tra tấn',
['inter_end_tort_player']           = 'Kết thúc tra tấn người chơi',
['inter_closest_players']           = 'Những người chơi gần nhất:',

-- Giao diện cảnh
['scene_wrench']                    = 'Cờ lê',
['scene_syringe']                   = 'Ống tiêm',
['scene_waterboard']                = 'Ngạt nước',
['scene_pulltooth']                 = 'Nhổ răng',
['scene_electrocute']               = 'Điện giật',

['scene_attack_left']               = 'Đánh bên trái',
['scene_attack_mid']                = 'Đánh ở giữa',
['scene_attack_right']              = 'Đánh bên phải',

['scene_drown_player']              = 'Dìm người chơi',
['scene_stop_drown']                = 'Ngừng dìm',

['scene_pull_player_tooth']         = 'Nhổ răng người chơi',
['scene_pull_tooth']                = 'Nhổ răng',

['scene_elect_left']                = 'Điện giật bên trái',
['scene_elect_both']                = 'Điện giật cả hai bên',
['scene_elect_right']               = 'Điện giật bên phải',
['scene_elect_spark']               = 'Tạo tia lửa',
['scene_stop_elect']                = 'Ngừng điện giật',

['scene_exit']                      = 'Thoát khỏi cảnh',
}

------------------------------------------------------------------------------------------------------------------
---------------------------------------------------- Dev Test ----------------------------------------------------

Config.Debug = false