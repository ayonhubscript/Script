local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/ayonhubscript/Script/main/lib/file.lua"))()

local Games = {
	[10771959469] = {
		Free = "https://cdn.luaprotect.dev/u/776d3a/5YivaeYuWKZ--Tv2",
		Premium = "https://cdn.luaprotect.dev/u/776d3a/TaCL-XgQSLwjslTq",
	},
}

local Tiers = {
	{ "AYON-", "Premium" },
	{ "LP-", "Free" },
}

local File = "ayonhub_key.txt"
local Game = Games[game.GameId]

if not Game then
	Library:Notify({ Content = "Game not supported" })
	return
end

local function Tier(key)
	key = key:upper()
	for _, tier in Tiers do
		if key:sub(1, #tier[1]) == tier[1] then
			return tier[2]
		end
	end
	return nil
end

local Chosen

local Screen = Library:CreateKeySystem({
	Title = "Ayon Hub",
	Verify = function(key)
		Chosen = Tier(key) and key or nil
		return Chosen ~= nil
	end,
	Callback = function()
		if typeof(writefile) == "function" then
			pcall(writefile, File, Chosen)
		end
		getgenv().script_key = Chosen
		Library:Destroy()
		loadstring(game:HttpGet(Game[Tier(Chosen)]))()
	end,
})

pcall(function()
	if isfile(File) then
		Screen.Box.Text = readfile(File)
	end
end)
