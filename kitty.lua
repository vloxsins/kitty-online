--[[
	Kitty Hub | universal public loader
	---------------------------------------
	Run:

		loadstring(game:HttpGet("https://raw.githubusercontent.com/vloxsins/kitty-online/main/kitty.lua"))()

	- No key system, no license server, no HWID, no key prompt. Scripts load
	  straight from GitHub raw (vloxsins/kitty-online/scripts/).
	- The game is auto-detected from game.PlaceId; override with getgenv().KittyGame = "Rivals".
	- In an unmapped place the loader prints guidance and returns a launch function:
		local launch = loadstring(game:HttpGet(".../kitty.lua"))()
		launch("Rivals")
	- After any launch, getgenv().KittyLaunch("Arsenal") works too.
	- News comes from GitHub news.json. After a launch the loader queues this same
	  loadstring with queue_on_teleport so sub-places restart automatically.
]]

local CONFIG = {
	-- GitHub raw base for the built scripts. All 19 scripts live in
	-- vloxsins/kitty-online/scripts/ and are fetched from here at runtime.
	BASE_URL = "https://raw.githubusercontent.com/vloxsins/kitty-online/main/scripts/",
	-- Local fallback folder used with readfile() when the remote fetch fails.
	LOCAL_DIR = "kitty/scripts/",
	-- Public URL of this loader (kitty.lua), queued on teleport.
	LOADER_URL = "https://raw.githubusercontent.com/vloxsins/kitty-online/main/kitty.lua",
	-- Show the latest announcement card when the script starts.
	NEWS = true,
	NEWS_FILE = "kitty/seen_news.txt",
	-- GitHub raw news.json. Format:
	-- { "ok": true, "latest": { "id": "...", "title": "...", "body": "..." } }
	NEWS_URL = "https://raw.githubusercontent.com/vloxsins/kitty-online/main/news.json",
	-- Silent load: the announcement card is skipped unless getgenv().KittySilent = false.
	SILENT = true,
}

-- --- executor-neutral task shims (Volt / Potassium / Delta / Realm / Madium) ---------------
local taskSpawn = (type(task) == "table" and type(task.spawn) == "function") and task.spawn or function(fn)
	if type(fn) == "function" then pcall(fn) end
end
local taskWait = (type(task) == "table" and type(task.wait) == "function") and task.wait or wait
local taskDelay = (type(task) == "table" and type(task.delay) == "function") and task.delay or delay

-- `places` = root place ids; `universes` = universe ids (game.GameId). Rivals queues you into
-- sub-places (FFA, 1v1, ...) that have different PlaceIds but share the universe, so matching
-- on GameId too is what makes the loader detect the game after "Play" teleports you.
local GAMES = {
	{ key = "Rivals",                   file = "Rivals.lua",                   places = { 17625359962 }, universes = { 6035872082 } },
	{ key = "Arsenal",                  file = "Arsenal.lua",                  places = { 286090429 }, universes = { 111958650 } },
	{ key = "Anime Battle Awakening",   file = "ABA.lua",                      places = { 1458767429, 5411459567 }, universes = { 578392296 } },
	{ key = "Attack on Titan Revolution", file = "Attack on Titan Revolution.lua", places = { 13379208636, 112374853034490 }, universes = { 4658598196 } },
	{ key = "Blade Ball",               file = "Blade Ball.lua",               places = { 13772394625 }, universes = { 4777817887 } },
	{ key = "Bloodlines",               file = "Bloodlines.lua",               places = { 5571328985 }, universes = { 1946714362 } },
	{ key = "Blox Fruits",              file = "Blox Fruits.lua",              places = { 2753915549, 4442272183, 7449423635 }, universes = { 994732206 } },
	{ key = "Chop A Forest",            file = "Chop A Forest.lua",            places = { 103363457515322, 77239332768345 }, universes = { 10767386157 } },
	{ key = "Grand Piece Online",       file = "Grand Piece Online.lua",       places = { 1730877806, 116480749200627 }, universes = { 648454481 } },
	{ key = "King Legacy",              file = "King Legacy.lua",              places = { 4520749081, 15759515082 }, universes = { 1451439645 } },
	{ key = "Murder Mystery 2",         file = "Murder Mystery 2.lua",         places = { 142823291 }, universes = { 66654135 } },
	{ key = "Ride A Pet",               file = "Ride A Pet.lua",               places = { 124216119978534 }, universes = { 10035204815 } },
	{ key = "Sheriff VS Murderer",      file = "Sheriff VS Murderer.lua",      places = { 135856908115931 }, universes = { 7219654364 } },
	{ key = "Shindo Life",              file = "Shindo Life.lua",              places = { 4616652839 }, universes = { 1511883870 } },
	{ key = "Shinobi Origins",          file = "Shinobi Origins.lua",          places = { 134359460940511 }, universes = { 10773435967 } },
	{ key = "STAND OUT",                file = "STAND OUT.lua",                places = { 128828638194450 }, universes = { 8172250815 } },
	{ key = "Steal An Egg",             file = "Steal An Egg.lua",             places = { 107778070777162 }, universes = { 10563114921 } },
	{ key = "Teamfight Tactics",        file = "Teamfight Tactics.lua",        places = { 123429916758048 }, universes = { 8855122904 } },
	{ key = "Vox Seas",                 file = "Vox Seas.lua",                 places = { 104067066727140 }, universes = { 7174773198 } },
}

local function getEnv()
	if type(getgenv) == "function" then
		local ok, env = pcall(getgenv)
		if ok and type(env) == "table" then
			return env
		end
	end
	return _G
end

local function trim(value)
	return type(value) == "string" and (string.gsub(value, "^%s*(.-)%s*$", "%1")) or ""
end

local function normalise(value)
	return (string.gsub(string.lower(trim(value)), "[^%w]", ""))
end

local function listGames()
	local names = {}
	for _, gameDef in ipairs(GAMES) do
		names[#names + 1] = gameDef.key
	end
	return table.concat(names, ", ")
end

local function findGame(selector)
	local wanted = normalise(selector)
	for _, gameDef in ipairs(GAMES) do
		if normalise(gameDef.key) == wanted or normalise(gameDef.file) == wanted then
			return gameDef
		end
	end
	return nil
end

local function detectByPlace()
	local placeId = game.PlaceId
	for _, gameDef in ipairs(GAMES) do
		for _, id in ipairs(gameDef.places) do
			if id == placeId then
				return gameDef
			end
		end
	end
	return nil
end

local function detectByUniverse()
	local ok, universeId = pcall(function()
		return game.GameId
	end)
	if not ok or universeId == nil then
		return nil
	end
	for _, gameDef in ipairs(GAMES) do
		for _, id in ipairs(gameDef.universes or {}) do
			if id == universeId then
				return gameDef
			end
		end
	end
	return nil
end

local function detectGame()
	return detectByPlace() or detectByUniverse()
end

local function isSilent()
	local env = getEnv()
	if env and env.KittySilent ~= nil then
		return env.KittySilent == true
	end
	return CONFIG.SILENT == true
end

-- ---------------------------------------------------------------------------
-- HTTP + JSON helpers
-- ---------------------------------------------------------------------------
local function httpService()
	local ok, svc = pcall(function()
		return game:GetService("HttpService")
	end)
	if ok and svc ~= nil then
		return svc
	end
	return nil
end

local function jsonDecode(body)
	if type(body) == "table" then
		return body
	end
	if type(body) ~= "string" or body == "" then
		return nil
	end
	local svc = httpService()
	if svc and type(svc.JSONDecode) == "function" then
		local ok, decoded = pcall(function()
			return svc:JSONDecode(body)
		end)
		if ok and type(decoded) == "table" then
			return decoded
		end
	end
	return nil
end

local function hasRequestTransport()
	if type(request) == "function" or type(http_request) == "function" then
		return true
	end
	if type(syn) == "table" and type(syn.request) == "function" then
		return true
	end
	if type(http) == "table" and type(http.request) == "function" then
		return true
	end
	return false
end

local function doRequest(options)
	if type(request) == "function" then
		return request(options)
	elseif type(http_request) == "function" then
		return http_request(options)
	elseif type(syn) == "table" and type(syn.request) == "function" then
		return syn.request(options)
	elseif type(http) == "table" and type(http.request) == "function" then
		return http.request(options)
	end
	error("no request transport")
end

local function rawGet(url)
	if type(httpget) == "function" then
		local ok, body = pcall(httpget, url)
		if ok and type(body) == "string" and body ~= "" then
			return body
		end
	end
	if type(HttpGet) == "function" then
		local ok, body = pcall(HttpGet, url)
		if ok and type(body) == "string" and body ~= "" then
			return body
		end
	end
	if type(game.HttpGet) == "function" then
		local ok, body = pcall(function()
			return game:HttpGet(url)
		end)
		if ok and type(body) == "string" and body ~= "" then
			return body
		end
	end
	return nil
end

local function fetchRemote(url)
	if hasRequestTransport() then
		local ok, response = pcall(doRequest, {
			Url = url,
			Method = "GET",
			Headers = { ["Accept"] = "text/plain, */*" },
		})
		if ok and type(response) == "table" then
			local body = response.body or response.Body or response.responseBody or response.text or response.data
			local status = tonumber(response.StatusCode or response.Status or response.status)
			if type(body) == "string" and #body > 0 and not string.find(body, "404: Not Found", 1, true) then
				if status == nil or status == 0 or (status >= 200 and status < 300) then
					return body
				end
			end
		end
	end
	local getBody = rawGet(url)
	if type(getBody) == "string" and #getBody > 0 and not string.find(getBody, "404: Not Found", 1, true) then
		return getBody
	end
	return nil
end

local function readLocal(path)
	if type(isfile) ~= "function" or type(readfile) ~= "function" then
		return nil
	end
	local ok, exists = pcall(isfile, path)
	if not ok or not exists then
		return nil
	end
	local ok2, body = pcall(readfile, path)
	if ok2 and type(body) == "string" and #body > 0 then
		return body
	end
	return nil
end

local function getSource(gameDef)
	local url = tostring(CONFIG.BASE_URL or "")
	local remoteConfigured = url ~= ""
		and not string.find(url, "YOUR_GITHUB_USER", 1, true)
		and not string.find(url, "YOUR_REPO", 1, true)
	if remoteConfigured then
		local encoded = (string.gsub(gameDef.file, " ", "%%20"))
		local body = fetchRemote(url .. encoded)
		if body then
			return body, "url"
		end
	end
	for _, path in ipairs({ CONFIG.LOCAL_DIR .. gameDef.file, gameDef.file }) do
		local body = readLocal(path)
		if body then
			return body, "readfile:" .. path
		end
	end
	return nil, "Set CONFIG.BASE_URL or save the scripts under " .. CONFIG.LOCAL_DIR .. " for readfile()."
end

-- ---------------------------------------------------------------------------
-- Auto re-run after teleports + latest announcement card
-- ---------------------------------------------------------------------------
local function spawnTask(fn)
	if type(task) == "table" and type(task.spawn) == "function" then
		task.spawn(fn)
	else
		pcall(fn)
	end
end

local function queueAutoRerun()
	local url = trim(CONFIG.LOADER_URL)
	if url == "" or string.find(url, "__KITTY", 1, true) then
		return false
	end
	local queueFn = nil
	if type(queue_on_teleport) == "function" then
		queueFn = queue_on_teleport
	elseif type(queueonteleport) == "function" then
		queueFn = queueonteleport
	elseif type(syn) == "table" and type(syn.queue_on_teleport) == "function" then
		queueFn = function(code)
			syn.queue_on_teleport(code)
		end
	end
	if not queueFn then
		return false
	end
	local code = ("loadstring(game:HttpGet(%q))()"):format(url)
	return pcall(queueFn, code) == true
end

local function readSeenNews()
	if type(isfile) ~= "function" or type(readfile) ~= "function" then
		return ""
	end
	local ok, exists = pcall(isfile, CONFIG.NEWS_FILE)
	if not ok or not exists then
		return ""
	end
	local ok2, body = pcall(readfile, CONFIG.NEWS_FILE)
	return ok2 and type(body) == "string" and trim(body) or ""
end

local function markSeenNews(id)
	if type(writefile) ~= "function" then
		return
	end
	pcall(writefile, CONFIG.NEWS_FILE, tostring(id or ""))
end

local function rgb(r, g, b)
	return Color3.fromRGB(tonumber(r) or 0, tonumber(g) or 0, tonumber(b) or 0)
end

local function renderNewsCard(news)
	local latest = news and news.latest
	if type(latest) ~= "table" or type(latest.title) ~= "string" or latest.title == "" then
		return false
	end
	if type(Instance) ~= "table" and type(Instance) ~= "userdata" then
		return false
	end
	local parent = nil
	for _, name in ipairs({ "CoreGui", "PlayerGui" }) do
		local ok, svc = pcall(function()
			return game:GetService(name)
		end)
		if ok and svc ~= nil then
			parent = svc
			break
		end
	end
	if parent == nil then
		return false
	end
	local ok = pcall(function()
		local gui = Instance.new("ScreenGui")
		gui.Name = "KittyNews"
		gui.ResetOnSpawn = false
		gui.DisplayOrder = 999998
		gui.Parent = parent

		local card = Instance.new("Frame")
		card.Name = "Card"
		card.AnchorPoint = Vector2.new(1, 0)
		card.Position = UDim2.new(1, -16, 0, 16)
		card.Size = UDim2.new(0, 320, 0, 140)
		card.BackgroundColor3 = rgb(10, 10, 12)
		card.BorderSizePixel = 0
		card.Parent = gui
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 12)
		corner.Parent = card
		local stroke = Instance.new("UIStroke")
		stroke.Color = rgb(236, 72, 153)
		stroke.Thickness = 1.5
		stroke.Transparency = 0.35
		stroke.Parent = card

		local title = Instance.new("TextLabel")
		title.Position = UDim2.new(0, 16, 0, 12)
		title.Size = UDim2.new(1, -32, 0, 22)
		title.BackgroundTransparency = 1
		title.Font = Enum.Font.GothamBold
		title.TextSize = 15
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.TextColor3 = rgb(246, 246, 250)
		title.Text = tostring(latest.title)
		title.Parent = card

		local body = Instance.new("TextLabel")
		body.Position = UDim2.new(0, 16, 0, 40)
		body.Size = UDim2.new(1, -32, 0, 64)
		body.BackgroundTransparency = 1
		body.Font = Enum.Font.Gotham
		body.TextSize = 12
		body.TextWrapped = true
		body.TextXAlignment = Enum.TextXAlignment.Left
		body.TextYAlignment = Enum.TextYAlignment.Top
		body.TextColor3 = rgb(201, 195, 208)
		body.TextTruncate = Enum.TextTruncate.AtEnd
		body.Text = tostring(latest.body or "")
		body.Parent = card

		local byLine = Instance.new("TextLabel")
		byLine.Position = UDim2.new(0, 16, 0, 108)
		byLine.Size = UDim2.new(1, -32, 0, 16)
		byLine.BackgroundTransparency = 1
		byLine.Font = Enum.Font.Gotham
		byLine.TextSize = 11
		byLine.TextXAlignment = Enum.TextXAlignment.Left
		byLine.TextColor3 = rgb(140, 134, 150)
		byLine.Text = (latest.tag and latest.tag ~= "" and (tostring(latest.tag) .. "  ·  ") or "")
			.. "Posted by "
			.. tostring(latest.owner and latest.owner.displayName or "Kitty")
		byLine.Parent = card

		taskDelay(14, function()
			pcall(function()
				gui:Destroy()
			end)
		end)
	end)
	return ok
end

local function showNews()
	if not CONFIG.NEWS then
		return false
	end
	local body = CONFIG.NEWS_URL and rawGet(CONFIG.NEWS_URL) or nil
	if type(body) ~= "string" or not string.match(body, "^%s*{") then
		return false
	end
	local news = jsonDecode(body)
	if type(news) ~= "table" or news.ok ~= true or type(news.latest) ~= "table" then
		return false
	end
	local seen = readSeenNews()
	local latestId = tostring(news.latest.id or news.latest.createdAt or news.latest.title or "")
	if latestId == "" or seen == latestId then
		return false
	end
	if renderNewsCard(news) then
		markSeenNews(latestId)
		return true
	end
	return false
end

-- ---------------------------------------------------------------------------
-- Entry point
-- ---------------------------------------------------------------------------
local function run(selector)
	local gameDef
	if selector ~= nil and tostring(selector) ~= "" then
		gameDef = findGame(selector)
		if not gameDef then
			error(("[Kitty] Unknown game '%s'. Available: %s"):format(tostring(selector), listGames()), 0)
		end
	else
		gameDef = detectGame()
		if not gameDef then
			error(
				"[Kitty] This place ("
					.. tostring(game.PlaceId)
					.. ", universe "
					.. tostring(game.GameId)
					.. ") is not mapped. Call getgenv().KittyLaunch(\"Rivals\") or set getgenv().KittyGame before loading. Available: "
					.. listGames(),
				0
			)
		end
	end

	print(("[kitty] downloading %s ..."):format(gameDef.file))
	local source, via = getSource(gameDef)
	if not source then
		error("[Kitty] Could not load " .. gameDef.file .. ". " .. tostring(via or "The script source was unavailable."), 0)
	end
	print(("[kitty] %s loaded (%d bytes) via %s"):format(gameDef.file, #source, tostring(via or "unknown")))

	local chunk, compileError = loadstring(source, "=Kitty/" .. gameDef.key)
	if not chunk then
		error("[Kitty] Failed to compile " .. gameDef.file .. ": " .. tostring(compileError), 0)
	end

	local env = getEnv()
	if env then
		env.KittyActiveGame = gameDef.key
		env.KittyLaunch = run
		env.KittySourceVia = via
		env.KittyQueuedTeleport = queueAutoRerun()
	end
	if not isSilent() then
		spawnTask(showNews)
	end
	return chunk()
end

local startupEnv = getEnv()
if startupEnv then
	startupEnv.KittyLaunch = run
	if type(startupEnv.KittyGame) == "string" and startupEnv.KittyGame ~= "" then
		return run(startupEnv.KittyGame)
	end
end

local auto = detectGame()
if auto then
	return run(auto.key)
end

print(
	("[Kitty] Place %s is not in the auto-detect map. Call the returned function with a game name, e.g. launch(\"Rivals\"), or set getgenv().KittyGame. Available: %s"):format(
		tostring(game.PlaceId),
		listGames()
	)
)
return run