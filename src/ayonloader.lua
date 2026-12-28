local Base = "https://raw.githubusercontent.com/ayonhubscript/Script/main/loader/"

local Games = {}

local File = Games[game.PlaceId]

local function Notify(Text)
	game:GetService("StarterGui"):SetCore("SendNotification", {
		Title = "Ayon Hub",
		Text = Text,
		Duration = 6,
	})
end

if not game:IsLoaded() then
	game.Loaded:Wait()
end

if not File then
	Notify("Game not supported")
	return
end

local Found, Source = pcall(game.HttpGet, game, Base .. File .. ".lua")
local Script = Found and loadstring(Source)

if not Script then
	Notify("Failed to load")
	return
end

Script()
