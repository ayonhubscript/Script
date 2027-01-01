local HttpService = game:GetService("HttpService")
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/ayonhubscript/Script/0ed5a55b2fbea6c8bb22f24df918c7e74ed418d4/lib/file.lua"))()

local Api = "https://api.luaprotect.dev/v2/keys/check/"
local Token = "LUAP-rq_jchhSEmIMQrSNN72RIgk9zM31B0Z2VGZlZ7_K9EY"
local File = "ayonhub_key.txt"

local Games = {
	[10771959469] = {
		{ Script = "TaCL-XgQSLwjslTq", Url = "https://cdn.luaprotect.dev/u/776d3a/TaCL-XgQSLwjslTq" },
		{ Script = "5YivaeYuWKZ--Tv2", Url = "https://cdn.luaprotect.dev/u/776d3a/5YivaeYuWKZ--Tv2" },
	},
}

local Game = Games[game.GameId]

if not Game then
	Library:Notify({ Content = "Game not supported" })
	return
end

local Send = request or http_request or (syn and syn.request) or (http and http.request)

local function Check(key, script)
	local ok, response = pcall(Send, {
		Url = Api .. HttpService:UrlEncode(key) .. "?scriptId=" .. script,
		Method = "GET",
		Headers = { Authorization = "Bearer " .. Token },
	})
	if not ok or typeof(response) ~= "table" then
		return nil
	end
	local decoded, data = pcall(HttpService.JSONDecode, HttpService, response.Body)
	if not decoded or typeof(data) ~= "table" then
		return nil
	end
	return data.valid == true
end

local Chosen

local Screen = Library:CreateKeySystem({
	Title = "Ayon Hub",
	Verify = function(key)
		Chosen = nil
		for _, entry in Game do
			local valid = Check(key, entry.Script)
			if valid == nil then
				Library:Notify({ Content = "Couldn't check your key. Try again in a moment." })
				return false
			end
			if valid then
				Chosen = { Key = key, Url = entry.Url }
				return true
			end
		end
		return false
	end,
	Callback = function()
		if typeof(writefile) == "function" then
			pcall(writefile, File, Chosen.Key)
		end
		getgenv().script_key = Chosen.Key
		Library:Destroy()
		loadstring(game:HttpGet(Chosen.Url))()
	end,
})

pcall(function()
	if isfile(File) then
		Screen.Box.Text = readfile(File)
	end
end)
