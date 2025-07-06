function sendCustomDiscordLog( title, description, license)
    PerformHttpRequest(Config.Webhook, function(err, text, headers) end, 'POST', json.encode({
        username = Config.username, 
        embeds = {{
            ["color"] = 16777215, 
            ["author"] = {
                ["name"] = "Soul Services",
                ["icon_url"] = "https://images-ext-1.discordapp.net/external/yonXXnYaCTGcz5QgOk3UEiWkQwt0FsBLbocL7swlrkQ/%3Fsize%3D1024/https/cdn.discordapp.com/avatars/794523060211548161/ad2c719b12e7f7c0ed9139a867c3840b.png?format=webp&quality=lossless&width=468&height=468"
            },
            ["title"] = title,
            ["description"] = "Kullanılan kod : " ..description.. "  Lisans : " ..license ,
            ["footer"] = {
                ["text"] = "GYM".." • "..os.date("%x %X %p"),
            },
        }}, 
        avatar_url = "https://images-ext-1.discordapp.net/external/yonXXnYaCTGcz5QgOk3UEiWkQwt0FsBLbocL7swlrkQ/%3Fsize%3D1024/https/cdn.discordapp.com/avatars/794523060211548161/ad2c719b12e7f7c0ed9139a867c3840b.png?format=webp&quality=lossless&width=468&height=468"
    }), { 
        ['Content-Type'] = 'application/json' 
    })
end