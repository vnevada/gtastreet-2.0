local Logs = {}

function Logs:PoliceLocker(color, title, content)
	local timestamp = os.date("%X - %d/%m/%Y");
	-- local message = ('`[%s]` [Advertisement] **%s** - Ph: **#%s**'):format(timestamp, message, phone)
	local embed = {
			{
				['color']       = color,
				['title']       = title,
				['description'] = content,
				['footer']      = {
					['text']    = timestamp,
				},
			}
		}
	PerformHttpRequest('https://discord.com/api/webhooks/1221271772536508566/TiOBm3pKhtKTpgeRPT28VS-gh1eIv5u1ZFrZstQE5GhaBxGd23dFlQ4OWsxHYTkgpeRb', function(err, text, headers)
	end, 'POST', json.encode({username = 'Los Santos Police Dept.', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

function Logs:MedicLocker(color, title, content)
	local timestamp = os.date("%X - %d/%m/%Y");
	-- local message = ('`[%s]` [Advertisement] **%s** - Ph: **#%s**'):format(timestamp, message, phone)
	local embed = {
			{
				['color']       = color,
				['title']       = title,
				['description'] = content,
				['footer']      = {
					['text']    = timestamp,
				},
			}
		}
	PerformHttpRequest('https://discord.com/api/webhooks/1226972448390647838/C3Qrov51Yh2vq-uh3UpRG2pCXqAgw_mRmOS0bzvs2DgaZ3wdC-Xt9x8Z0dOyGeB7-Ukl', function(err, text, headers)
	end, 'POST', json.encode({username = 'Los Santos Fire Dept.', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('Faction:server:LockerLogs', function(type, color, title, content)
	if type == 'police' then
		Logs:PoliceLocker(color, title, content)
	elseif type == 'medic' then
		Logs:MedicLocker(color, title, content)
	end
end)

function Logs:DutyLogs(color, title, content)
	local timestamp = os.date("%X - %d/%m/%Y");
	-- local message = ('`[%s]` [Advertisement] **%s** - Ph: **#%s**'):format(timestamp, message, phone)
	local embed = {
			{
				['color']       = color,
				['title']       = title,
				['description'] = content,
				['footer']      = {
					['text']    = timestamp,
				},
			}
		}
	PerformHttpRequest('https://discord.com/api/webhooks/1221279956269535232/LSP3DZmRGo26aDQwwc1AbiAWUmVl0JvbcWR4_PG1O99zXHw-6tVN6mA1gml3fKkAme21', function(err, text, headers)
	end, 'POST', json.encode({username = 'Los Santos Police Dept.', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('LSPD:server:DutyLogs', function(color, title, content)
	Logs:DutyLogs(color, title, content)
end)

function Logs:Rental(color, title, content)
	local timestamp = os.date("%X - %d/%m/%Y");
	-- local message = ('`[%s]` [Advertisement] **%s** - Ph: **#%s**'):format(timestamp, message, phone)
	local embed = {
			{
				['color']       = color,
				['title']       = title,
				['description'] = content,
				['footer']      = {
					['text']    = timestamp,
				},
			}
		}
	PerformHttpRequest('https://discord.com/api/webhooks/1221326212564258866/Pledi5ZJ1pRdesEI0OwaGtqY1sP6TSFwfCxROY_FIzb65dDSUfSUlrhOGmRj_Qk3wUPn', function(err, text, headers)
	end, 'POST', json.encode({username = 'v.youngnigga', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('AdminLog:server:RentalLogs', function(color, title, content)
	Logs:Rental(color, title, content)
end)

function Logs:Damage(color, title, content)
	local timestamp = os.date("%X - %d/%m/%Y");
	-- local message = ('`[%s]` [Advertisement] **%s** - Ph: **#%s**'):format(timestamp, message, phone)
	local embed = {
			{
				['color']       = color,
				['title']       = title,
				['description'] = content,
				['footer']      = {
					['text']    = timestamp,
				},
			}
		}
	PerformHttpRequest('https://discord.com/api/webhooks/1221336798597484545/ImbDCgIubw3aXdMviWYCF3a3VycwZ94S99Ds0Q1GDx1qOoZFTzCkOwytCMY2F2n-9Z5V', function(err, text, headers)
	end, 'POST', json.encode({username = 'v.youngnigga', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('AdminLog:server:DamageLogs', function(color, title, content)
	Logs:Damage(color, title, content)
end)

function Logs:Dealership(color, title, content)
	local timestamp = os.date("%X - %d/%m/%Y");
	-- local message = ('`[%s]` [Advertisement] **%s** - Ph: **#%s**'):format(timestamp, message, phone)
	local embed = {
			{
				['color']       = color,
				['title']       = title,
				['description'] = content,
				['footer']      = {
					['text']    = timestamp,
				},
			}
		}
	PerformHttpRequest('https://discord.com/api/webhooks/1221782875729432586/sSQuvGqMI9VNrZdjkGafk5pFIYPUlkgTix2Xn3MDsnX5kp1hDVL3eHg0ZrAPXEXf_sx_', function(err, text, headers)
	end, 'POST', json.encode({username = 'v.youngnigga', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('AdminLog:server:DealershipLog', function(color, title, content)
	Logs:Dealership(color, title, content)
end)

function Logs:Trucker(color, title, content)
	local timestamp = os.date("%X - %d/%m/%Y");
	-- local message = ('`[%s]` [Advertisement] **%s** - Ph: **#%s**'):format(timestamp, message, phone)
	local embed = {
			{
				['color']       = color,
				['title']       = title,
				['description'] = content,
				['footer']      = {
					['text']    = timestamp,
				},
			}
		}
	PerformHttpRequest('https://discord.com/api/webhooks/1222054027387469855/ME1FnYLiTD8FXHlahpI2B7uTvyb6YOyE3yDeNFOUziMOS3IYzZNUuP3KNeeQ1a4oLQ15', function(err, text, headers)
	end, 'POST', json.encode({username = 'v.youngnigga', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('AdminLog:server:TruckerLog', function(color, title, content)
	Logs:Trucker(color, title, content)
end)

function Logs:Arrest(color, title, content)
	local timestamp = os.date("%X - %d/%m/%Y");
	-- local message = ('`[%s]` [Advertisement] **%s** - Ph: **#%s**'):format(timestamp, message, phone)
	local embed = {
			{
				['color']       = color,
				['title']       = title,
				['description'] = content,
				['footer']      = {
					['text']    = timestamp,
				},
			}
		}
	PerformHttpRequest('https://discord.com/api/webhooks/1222130494414524426/5x9FhRDXFGekLCw6hq0H7twN5my_rv10Dei8ukJ1u1BpcMh3zhkLcozUWIdodYcU7Iia', function(err, text, headers)
	end, 'POST', json.encode({username = 'v.youngnigga', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('AdminLog:server:ArrestLog', function(color, title, content)
	Logs:Arrest(color, title, content)
end)

function Logs:Fishing(color, title, content)
	local timestamp = os.date("%X - %d/%m/%Y");
	-- local message = ('`[%s]` [Advertisement] **%s** - Ph: **#%s**'):format(timestamp, message, phone)
	local embed = {
			{
				['color']       = color,
				['title']       = title,
				['description'] = content,
				['footer']      = {
					['text']    = timestamp,
				},
			}
		}
	PerformHttpRequest('https://discord.com/api/webhooks/1222479355540803646/I5DWu5eOCNVyAvMOIk991ub_Sr8YVoCnOaV2aUD3zMG3zpcCAl_8l0zhze_hjusZWhzF', function(err, text, headers)
	end, 'POST', json.encode({username = 'v.youngnigga', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('AdminLog:server:FishingLog', function(color, title, content)
	Logs:Fishing(color, title, content)
end)

function Logs:Inventory(color, title, content)
	local timestamp = os.date("%X - %d/%m/%Y");
	-- local message = ('`[%s]` [Advertisement] **%s** - Ph: **#%s**'):format(timestamp, message, phone)
	local embed = {
			{
				['color']       = color,
				['title']       = title,
				['description'] = content,
				['footer']      = {
					['text']    = timestamp,
				},
			}
		}
	PerformHttpRequest('https://discord.com/api/webhooks/1224434428047130766/O9_35hOARqXeXlBFhFyfIF177-9zCIop6dUeYvVZA41_uIQJEFWsm_a6bX_GkXCMT0Rb', function(err, text, headers)
	end, 'POST', json.encode({username = 'v.youngnigga', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('AdminLog:server:InventoryLogs', function(color, title, content)
	Logs:Inventory(color, title, content)
end)

function Logs:Bank(color, title, content)
	local timestamp = os.date("%X - %d/%m/%Y");
	-- local message = ('`[%s]` [Advertisement] **%s** - Ph: **#%s**'):format(timestamp, message, phone)
	local embed = {
			{
				['color']       = color,
				['title']       = title,
				['description'] = content,
				['footer']      = {
					['text']    = timestamp,
				},
			}
		}
	PerformHttpRequest('https://discord.com/api/webhooks/1224443865260494969/WjVSE8XFA-p4dqe-6lMsowntNWQKWqKlfBWVDp5F7QqX9_j7f-qA0tLkKH28laR1kobr', function(err, text, headers)
	end, 'POST', json.encode({username = 'v.youngnigga', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('AdminLog:server:BankLogs', function(color, title, content)
	Logs:Bank(color, title, content)
end)


function Logs:Ticket(color, title, content)
	local timestamp = os.date("%X - %d/%m/%Y");
	local embed = {
			{
				['color']       = color,
				['title']       = title,
				['description'] = content,
				['footer']      = {
					['text']    = timestamp,
				},
			}
		}
	PerformHttpRequest('https://discord.com/api/webhooks/1226074455097475082/DcR-rh1z69lPTnyqUMb6HMRJ0XXD4Vfyr-TxqySAnKo99Q8Jn2X5T7BHVYtwXWH3W_lf', function(err, text, headers)
	end, 'POST', json.encode({username = '[LSPD] Ticket Data', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('AdminLog:server:TicketLogs', function(color, title, content)
	Logs:Ticket(color, title, content)
end)


local Logs = {
	['container'] 	= 'https://discordapp.com/api/webhooks/1234789160049442817/6AxErQR4LJYQu3gKFJpxMq0zMiOa8iNNpcv8wZfVE2e8dAG8uistQPAu5oQUWUnb5-9D',
	['pawnshop'] 	= 'https://discordapp.com/api/webhooks/1234789668365533254/8kXRlgPbLrAdHm9aINShUQIYRlTOQo_3M2b_mpdTdaM-YrjQ-UPPAu7yvCVl57yzKaKV',
	['drugsell'] 	= 'https://discord.com/api/webhooks/1238417740851843084/WfzX2VKu1PaADCSL6vQzim0_4IxZIdigsZddGq5_54iwmU09yiQMtY9EwAEML7CJvsbd',
	['tattooshop'] 	= 'https://discord.com/api/webhooks/1247508062999416911/mVwQ8fD2S9IiCAtehLv-RBleRR1HYHzyfISk9YayV5njFOvN9dOIywzVR8DsVFIbw9qz',
	['salary'] 		= 'https://discord.com/api/webhooks/1250344504418893865/UT4jCPQatIs1wWhJiLF4Al447rONCketctN2-FB3YtxMXmlk5wTY3z4OoZhFXk7zNL9O',

	['accesscode'] 	= 'https://discord.com/api/webhooks/1258002732904878161/U8MYuKyYLXHGAeAstAb920C9top2xO6Y5IB57vQ6vEAoWjfuLkiaZgRaaFqqRS-0nrJa',
	['add-item']	= 'https://discord.com/api/webhooks/1267722689074823219/OHWZdERAEPonJn2Urz176dd-LCrlbz7EXY1ETvqSJYWwPsidu-QQKij6t2-t4v1Z2LQc',
	['ammo'] 		= 'https://discord.com/api/webhooks/1269215685901287444/mV5tnk_CrbJ0Ij8xlGweIrsSNPGb7DhvSO_gG26VmFKElXWOBhVYJcUQu_2aVdOsCVFM',

	['vehicles'] 	= 'https://discord.com/api/webhooks/1247509873273475072/PBMoeMBu0XAW3vYVXV0j4iIqRUAjavXAyOlOQ7O6RDNQzi0Xg6VAS1ljAWSU5RmvE_ys',
	['createkeys'] 	= 'https://discord.com/api/webhooks/1256535559900364850/uFjBIFiHqGwRf0LifGyPJDR_PxEs-NgkjyK3zudVwo9nbTuo1yFsplKPz9ZbG78ICyO5',
	['createveh'] 	= 'https://discord.com/api/webhooks/1258000773112008766/v9BF-n0K81U_5Hs4eM7wD-ibzKs6ste4hYj-1qTen6KdIK-QLbCDfAUppqGLuXlRZebU',
	['vehremove'] 	= 'https://discord.com/api/webhooks/1294566661319299072/a5p80O10fjQ4jFE6ErK5q-a0qM54JGUa2P7pxBytsjRCZXXw_AuC_HHloJLid7rQJHxC',

	-- PD Discord
	['arrest'] 		= 'https://discord.com/api/webhooks/1255848054183952545/9tNKFyjWqOLp-JqdXqT_GN4MjbWaUeTMzrsIEOAnzMiOFX3VUMdXyIr6BnswtCgA2j7E',

}

local hex = {
	['green'] 	= 6533230,
	['yellow'] 	= 16763661,
	['red']		= 10375233,
}

function Logs:AddLog(type, color, title, content)
	local timestamp = os.date("%X - %d/%m/%Y");
	local embed = {
			{
				['color']       = hex[color],
				['title']       = title,
				['description'] = content,
				['footer']      = {
					['text']    = timestamp,
				},
			}
		}
	PerformHttpRequest(Logs[type], function(err, text, headers)
	end, 'POST', json.encode({username = 'v.youngnigga', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('AdminLog:server:AddLog', function(type, color, title, content)
	Logs:AddLog(type, color, title, content)
end)
