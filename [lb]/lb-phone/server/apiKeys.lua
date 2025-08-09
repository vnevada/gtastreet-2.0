-- Webhook for instapic posts, recommended to be a public channel
INSTAPIC_WEBHOOK = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT"
-- Webhook for birdy posts, recommended to be a public channel
BIRDY_WEBHOOK = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT"

-- Discord webhook for server logs
LOGS = {
    Default = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT", -- set to false to disable
    Calls = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT",
    Messages = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT",
    InstaPic = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT",
    Birdy = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT",
    YellowPages = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT",
    Marketplace = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT",
    Mail = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT",
    Wallet = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT",
    DarkChat = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT",
    Services = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT",
    Crypto = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT",
    Trendy = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT",
    Uploads = "https://discord.com/api/webhooks/1179059356055126137/l5ZE8jDOVRYA_uxFfrP2fwL8nV1KPamcTtqee3HUzdp2b8lTMrH0yAvSrDaRHX5klVIT" -- all camera uploads will go here
}

DISCORD_TOKEN = nil -- you can set a discord bot token here to get the players discord avatar for logs

-- Set your API keys for uploading media here.
-- Please note that the API key needs to match the correct upload method defined in Config.UploadMethod.
-- The default upload method is Fivemanage
-- We STRONGLY discourage using Discord as an upload method, as uploaded files may become inaccessible after a while.
-- You can get your API keys from https://fivemanage.com/
-- A video tutorial for how to set up Fivemanage can be found here: https://www.youtube.com/watch?v=y3bCaHS6Moc
API_KEYS = {
    Video = "6WqGPJ67lEmLwTlDOIrc6qvbv5sgk9CC",
    Image = "TwjWzNsJ31MF1o7x5abU3cFlwFkX1V1i",
    Audio = "EEmvU9F4NWDAtNw4qq59W5Wx23RsVGAc",
}

WEBRTC = {
    -- You can get your credentials from https://dash.cloudflare.com/?to=/:account/realtime/turn/overview
    TokenID = "7b4ba54d954f8f57934ff3ea5ab40fb0",
    APIToken = "75c204139cfa6d975895f50554ad8ec2246313571189a073cbe1213fb8538717",
}
