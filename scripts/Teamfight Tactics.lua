-- Kitty Sploit
-- modern UI | key system | Rivals-ready | 19 games
local OFFLINE_FILES = {}
local offlineDownload, offlineHttpGet, offlineRequest, offlineLoad, offlineScript
do
	local B64 = {}
	for i = 1, 64 do
		B64[string.byte("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", i)] = i - 1
	end
	local function unbase64(s)
		s = string.gsub(s, "[^%w%+/]", "")
		local out, n, acc, bits = buffer.create(#s * 3 // 4), 0, 0, 0
		for i = 1, #s do
			acc = acc * 64 + B64[string.byte(s, i)]
			bits += 6
			if bits >= 8 then
				bits -= 8
				buffer.writeu8(out, n, bit32.rshift(acc, bits))
				acc = bit32.band(acc, bit32.lshift(1, bits) - 1)
				n += 1
			end
		end
		return buffer.readstring(out, 0, n)
	end
	local LIVE = { "roblox.com", "githubusercontent.com" }
	function offlineDownload(url)
		url = tostring(url)
		local key = string.match(url, "^[^?#]*")
		local file = OFFLINE_FILES[key]
		if file ~= nil then
			if type(file) == "table" then
				file = unbase64(file[1])
				OFFLINE_FILES[key] = file
			end
			return file
		end
		local host = string.match(string.lower(url), "^https?://([^/:?#@]+)")
		for _, domain in LIVE do
			if host == domain or (host and string.sub(host, -#domain - 1) == "." .. domain) then
				return game:HttpGet(url)
			end
		end
		error("not downloaded in this build: " .. url, 2)
	end
	function offlineHttpGet(_, url)
		return offlineDownload(url)
	end
	function offlineRequest(options)
		if string.upper(options.Method or "GET") == "GET" then
			local ok, body = pcall(offlineDownload, options.Url)
			if ok then
				return { Success = true, StatusCode = 200, StatusMessage = "OK", Headers = {}, Body = body }
			end
		end
		return { Success = false, StatusCode = 404, StatusMessage = "not in this build", Headers = {}, Body = "" }
	end
	local SCRIPTS = {}
	function offlineScript(url, size, run)
		local source = "return nil -- " .. url
		if getgenv then
			getgenv()["offline " .. url] = run
			source = string.format("return getgenv()[%q](...) -- ", "offline " .. url)
		end
		source ..= string.rep(" ", size)
		OFFLINE_FILES[url] = source
		SCRIPTS[source] = run
	end
	function offlineLoad(source, name)
		local run = SCRIPTS[source]
		if run then
			return run
		end
		return loadstring(source, name)
	end
end

offlineScript("http://url_1/LibraryV2.luau", 518022, function(...)
	if getgenv().Library then
		getgenv().Library:Unload()
	end
	local index
	do
		local tbl = {}
		getgenv().Services = setmetatable({}, {
			__index = function(arg, arg2)
				if not tbl[arg2] then
					tbl[arg2] = cloneref(game:GetService(arg2))
				end
				return tbl[arg2]
			end,
		})
		local tbl2 = {
			[Enum.KeyCode.LeftShift] = "LShift",
			[Enum.KeyCode.RightShift] = "RShift",
			[Enum.KeyCode.LeftControl] = "LCtrl",
			[Enum.KeyCode.RightControl] = "RCtrl",
			[Enum.KeyCode.LeftAlt] = "LAlt",
			[Enum.KeyCode.RightAlt] = "RAlt",
			[Enum.KeyCode.Insert] = "Ins",
			[Enum.KeyCode.Delete] = "Del",
			[Enum.KeyCode.Home] = "Home",
			[Enum.KeyCode.End] = "End",
			[Enum.KeyCode.PageUp] = "PgUp",
			[Enum.KeyCode.PageDown] = "PgDn",
			[Enum.KeyCode.Backspace] = "Back",
			[Enum.KeyCode.Return] = "Enter",
			[Enum.KeyCode.CapsLock] = "Caps",
			[Enum.KeyCode.Tab] = "Tab",
			[Enum.KeyCode.Space] = "Space",
			[Enum.KeyCode.Escape] = "Esc",
			[Enum.KeyCode.One] = "1",
			[Enum.KeyCode.Two] = "2",
			[Enum.KeyCode.Three] = "3",
			[Enum.KeyCode.Four] = "4",
			[Enum.KeyCode.Five] = "5",
			[Enum.KeyCode.Six] = "6",
			[Enum.KeyCode.Seven] = "7",
			[Enum.KeyCode.Eight] = "8",
			[Enum.KeyCode.Nine] = "9",
			[Enum.KeyCode.Zero] = "0",
			[Enum.KeyCode.KeypadOne] = "Num1",
			[Enum.KeyCode.KeypadTwo] = "Num2",
			[Enum.KeyCode.KeypadThree] = "Num3",
			[Enum.KeyCode.KeypadFour] = "Num4",
			[Enum.KeyCode.KeypadFive] = "Num5",
			[Enum.KeyCode.KeypadSix] = "Num6",
			[Enum.KeyCode.KeypadSeven] = "Num7",
			[Enum.KeyCode.KeypadEight] = "Num8",
			[Enum.KeyCode.KeypadNine] = "Num9",
			[Enum.KeyCode.KeypadZero] = "Num0",
			[Enum.KeyCode.Minus] = "-",
			[Enum.KeyCode.Equals] = "=",
			[Enum.KeyCode.Tilde] = "~",
			[Enum.KeyCode.LeftBracket] = "[",
			[Enum.KeyCode.RightBracket] = "]",
			[Enum.KeyCode.RightParenthesis] = ")",
			[Enum.KeyCode.LeftParenthesis] = "(",
			[Enum.KeyCode.Semicolon] = ";",
			[Enum.KeyCode.Quote] = "'",
			[Enum.KeyCode.BackSlash] = "\\",
			[Enum.KeyCode.Comma] = ",",
			[Enum.KeyCode.Period] = ".",
			[Enum.KeyCode.Slash] = "/",
			[Enum.KeyCode.Asterisk] = "*",
			[Enum.KeyCode.Plus] = "+",
			[Enum.KeyCode.Backquote] = "`",
			[Enum.UserInputType.MouseButton1] = "MB1",
			[Enum.UserInputType.MouseButton2] = "MB2",
			[Enum.UserInputType.MouseButton3] = "MB3",
			[Enum.UserInputType.Touch] = "Tap",
		}
		local tbl3 = {
			[Enum.KeyCode.LeftControl] = true,
			[Enum.KeyCode.RightControl] = true,
			[Enum.KeyCode.LeftShift] = true,
			[Enum.KeyCode.RightShift] = true,
			[Enum.KeyCode.LeftAlt] = true,
			[Enum.KeyCode.RightAlt] = true,
		}
		local currentCamera = Services.Workspace.CurrentCamera
		local localPlayer = Services.Players.LocalPlayer
		local y = Services.GuiService:GetGuiInset().Y
		local mobile = Services.UserInputService.TouchEnabled
			and not (Services.UserInputService.KeyboardEnabled and Services.UserInputService.MouseEnabled)
		local function fn(arg, arg2)
			return mobile and arg2 or arg
		end
		local hui = gethui and gethui() or Services.CoreGui
		local numberSequence = NumberSequence.new
		local colorSequence = ColorSequence.new
		local new = NumberSequenceKeypoint.new
		local new2 = ColorSequenceKeypoint.new
		local udim2 = UDim2.new
		local udim22 = UDim2.fromOffset
		local vector2 = Vector2.new
		local color = Color3.fromRGB(255, 255, 255)
		local tbl4 = {
			SemiBold = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
			Medium = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal),
		}
		local tbl5 = {
			Search = "rbxassetid://80186959930090",
			Chevron = "rbxassetid://116462862502988",
			Arrow = "rbxassetid://109614583945453",
			Close = "rbxassetid://83582143495297",
			Cursor = "rbxassetid://76631660114196",
			Checker = "rbxassetid://119103041204024",
			Placeholder = "rbxasset://textures/ui/GuiImagePlaceholder.png",
			Scroll = "rbxasset://textures/ui/Scroll/scroll-middle.png",
			Filter = "rbxassetid://108231609038421",
			Lock = "rbxassetid://108087955148385",
			LockSmall = "rbxassetid://85840758377453",
			Calendar = "rbxassetid://77323668044190",
			Like = "rbxassetid://89807054935210",
			Download = "rbxassetid://86242975996739",
			File = "rbxassetid://80940443538770",
			Tag = "rbxassetid://109580260660242",
			Crown = "rbxassetid://135340032470967",
			CrownSmall = "rbxassetid://99114199496913",
			Left = "rbxassetid://139946818746948",
			Right = "rbxassetid://105194661492493",
			X = "rbxassetid://129214446259227",
			Plus = "rbxassetid://85039641460794",
			SortUp = "rbxassetid://94402930960373",
			SortBoth = "rbxassetid://75757583898118",
			Gear = "rbxassetid://81173289325030",
			Glow = "rbxassetid://110204605000367",
		}
		local tbl6 = {
			Element = colorSequence({ new2(0, color), new2(1, Color3.fromRGB(227, 223, 229)) }),
			Button = colorSequence({ new2(0, color), new2(1, Color3.fromRGB(227, 227, 227)) }),
			Panel = colorSequence({ new2(0, color), new2(1, Color3.fromRGB(215, 215, 215)) }),
			Fill = colorSequence({ new2(0, color), new2(1, Color3.fromRGB(176, 176, 176)) }),
			Bar = colorSequence({ new2(0, color), new2(1, Color3.fromRGB(135, 135, 135)) }),
			Page = colorSequence({ new2(0, color), new2(1, Color3.fromRGB(204, 204, 204)) }),
			Picker = colorSequence({ new2(0, color), new2(1, Color3.fromRGB(219, 219, 219)) }),
			Cursor = colorSequence({ new2(0, color), new2(1, Color3.fromRGB(99, 108, 117)) }),
			Hue = colorSequence({
				new2(0, Color3.fromRGB(255, 0, 0)),
				new2(0.167, Color3.fromRGB(255, 255, 0)),
				new2(0.333, Color3.fromRGB(0, 255, 0)),
				new2(0.5, Color3.fromRGB(0, 255, 255)),
				new2(0.667, Color3.fromRGB(0, 0, 255)),
				new2(0.833, Color3.fromRGB(255, 0, 255)),
				new2(1, Color3.fromRGB(255, 0, 0)),
			}),
			HeaderFade = numberSequence({ new(0, 0.97), new(1, 1) }),
			LineCenter = numberSequence({ new(0, 1), new(0.25, 0), new(0.75, 0), new(1, 1) }),
			LineLeft = numberSequence({ new(0, 0), new(0.6, 0), new(1, 1) }),
			TextFade = numberSequence({ new(0, 0), new(0.85, 0), new(1, 1) }),
		}
		local n, n2 = 10, 24
		local v, v2 = numberSequence(0), colorSequence(color)
		local function fn2()
			return (type(setthreadidentity) == "function" and setthreadidentity)
				or (type(setidentity) == "function" and setidentity)
				or (type(setthreadcontext) == "function" and setthreadcontext)
		end
		local function fn3()
			return (type(getthreadidentity) == "function" and getthreadidentity)
				or (type(getidentity) == "function" and getidentity)
				or (type(getthreadcontext) == "function" and getthreadcontext)
		end
		local function fn4(arg, ...)
			local v3 = fn2()
			local v4 = fn3()
			local n3 = type(v4) == "function" and v4() or 2
			if type(v3) == "function" then
				pcall(v3, 8)
			end
			local v5 = table.pack(pcall(arg, ...))
			if type(v3) == "function" then
				pcall(v3, n3)
			end
			return table.unpack(v5, 1, v5.n)
		end
		local function fn5(arg, ...)
			if type(arg) ~= "function" then
				return
			end
			local v3, v4 = fn4(arg, ...)
			if not v3 then
				local str = tostring(v4)
				if string.find(str, "lacking capability", 1, true) == nil then
					warn("[kitty-ui] " .. str)
				end
			end
		end
		local tbl7 = {
			Batch = 12,
			Records = setmetatable({}, { __mode = "k" }),
			Surfaces = setmetatable({}, { __mode = "k" }),
			Counters = setmetatable({}, { __mode = "k" }),
			Containers = setmetatable({}, { __mode = "k" }),
			Guards = setmetatable({}, { __mode = "k" }),
			Texts = setmetatable({}, { __mode = "k" }),
		}
		do
			local tbl8 = {
				__index = function(arg, arg2)
					local v3 = tbl7.Guards[arg][arg2]
					if v3 then
						v3()
						return rawget(arg, arg2)
					end
					return nil
				end,
			}
			local fn6 = function() end
			tbl7.Guard = function(arg, arg2, arg3)
				local tbl9 = tbl7.Guards[arg]
				if not tbl9 then
					tbl9 = {}
					tbl7.Guards[arg] = tbl9
					setmetatable(arg, tbl8)
				end
				for k, v3 in string.split(arg2, " ") do
					tbl9[v3] = arg3
				end
			end
			tbl7.Run = function(arg)
				local v3, v4 = fn4(arg)
				if not v3 then
					warn("[kitty-ui] " .. tostring(v4))
				end
			end
			tbl7.Realize = function(arg)
				if arg.Built or tbl7.Dead then
					return
				end
				arg.Built = true
				for k, v3 in arg.Steps do
					tbl7.Run(v3)
				end
				table.clear(arg.Steps)
				if arg.Visible ~= nil then
					tbl7.Run(function()
						arg.Root.Items.Object.Instance.Visible = arg.Visible
					end)
				end
			end
			tbl7.Showing = function(arg)
				local currentWindow = index.CurrentWindow
				if not (currentWindow and currentWindow.Open) then
					return false
				end
				if rawget(arg, "IsGear") then
					return currentWindow.GearPanel ~= nil and currentWindow.GearPanel.Active == arg
				end
				local parentTab = arg.ParentTab
				return currentWindow.TabInfo == parentTab and parentTab.PageInfo == arg
			end
			tbl7.CounterFor = function(arg)
				local value = rawget(arg.Items, "Elements")
				return value and tbl7.Containers[value.Instance] or tbl7.Counters[arg.Items]
			end
			tbl7.Row = function(arg, arg2, arg3, arg4, arg5)
				local section = arg2.Section
				local tab = section and (rawget(section, "IsGear") and section or arg2.Tab)
				local parentTab = index.LazyPages and tab and (rawget(tab, "IsGear") or tab.ParentTab) and tbl7.CounterFor(arg)
				if not parentTab then
					arg5()
					return
				end
				parentTab.Next += 1
				local next = parentTab.Next
				local tbl9 = { Steps = {}, Parent = arg, Root = arg2, HasRight = arg4 }
				tbl9.Steps[1] = function()
					tbl7.Slot = next
					arg5()
					tbl7.Slot = nil
				end
				tbl7.Records[arg2] = tbl9
				arg2.UpdateTitle = rawget(arg2, "UpdateTitle") or fn6
				tbl7.Guard(arg2.Items, arg3, function()
					tbl7.Realize(tbl9)
				end)
				if tbl7.Showing(tab) then
					tbl7.Realize(tbl9)
					return
				end
				local tbl10 = tbl7.Surfaces[tab]
				if not tbl10 then
					tbl10 = {}
					tbl7.Surfaces[tab] = tbl10
				end
				table.insert(tbl10, tbl9)
			end
			tbl7.Attach = function(arg, arg2, arg3, arg4)
				local v3 = tbl7.Records[arg]
				if not v3 then
					arg4()
					return
				end
				tbl7.Records[arg2] = v3
				if v3.Built then
					tbl7.Run(arg4)
					return
				end
				tbl7.Guard(arg2.Items, arg3, function()
					tbl7.Realize(v3)
				end)
				table.insert(v3.Steps, arg4)
			end
			tbl7.OnBuilt = function(arg, arg2)
				local v3 = tbl7.Records[arg]
				if v3 and not v3.Built then
					table.insert(v3.Steps, arg2)
				else
					arg2()
				end
			end
			tbl7.HasRow = function(arg)
				local v3 = tbl7.Records[arg]
				if v3 and not v3.Built then
					return v3.HasRight
				end
				return arg.Items.Right ~= nil
			end
			tbl7.SetVisible = function(arg, arg2)
				local v3 = tbl7.Records[arg]
				if v3 and not v3.Built then
					v3.Visible = arg2 ~= false
					return true
				end
				return false
			end
			tbl7.Text = function(arg)
				local value = rawget(arg.Items, "Input")
				if value then
					return value.Instance.Text
				end
				return tbl7.Texts[arg] or ""
			end
			tbl7.Flush = function(arg, arg2)
				local v3 = tbl7.Surfaces[arg]
				if not (v3 and v3[1]) then
					return
				end
				local fn7 = function(arg3)
					local n3 = 0
					while n3 < arg3 and v3[1] and not tbl7.Dead do
						local v4 = table.remove(v3, 1)
						if not v4.Built then
							n3 += 1
							tbl7.Realize(v4)
						end
					end
				end
				if not arg2 then
					fn7(math.huge)
					return
				end
				if v3.Busy then
					return
				end
				fn7(tbl7.Batch)
				if not v3[1] then
					return
				end
				v3.Busy = true
				task.spawn(function()
					repeat
						task.wait()
						if not tbl7.Showing(arg) then
							break
						end
						fn7(tbl7.Batch)

					until not v3[1] or tbl7.Dead
					v3.Busy = false
				end)
			end
			tbl7.Show = function()
				local currentWindow = index.CurrentWindow
				if not (currentWindow and currentWindow.Open) then
					return
				end
				local pageInfo = currentWindow.TabInfo and currentWindow.TabInfo.PageInfo
				if pageInfo then
					tbl7.Flush(pageInfo, true)
				end
				local gearPanel = currentWindow.GearPanel
				if gearPanel and gearPanel.Active then
					tbl7.Flush(gearPanel.Active, false)
				end
			end
		end
		index = {
			Directory = "kittyhub",
			Folders = { "/Configs", "/Themes", "/Fonts", "/Luas", "/Assets" },
			Logo = "rbxassetid://0",
			LogoLayers = { Base = nil, Accent = nil },
			LogoFiles = {
				Base = {
					Name = "LogoBase.png",
					Data = [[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]],
				},
				Accent = {
					Name = "LogoAccent.png",
					Data = [[iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAAnSURBVHhe7cEBDQAAAMKg909tDjegAAAAAAAAAAAAAAAAAAAAgHcDQEAAAVkKewwAAAAASUVORK5CYII=]],
				},
			},
			Debug = false,
			Mobile = mobile,
			ConfigFlags = {},
			PremiumFlags = {},
			FlagCount = 0,
			Connections = {},
			Threads = {},
			Notifications = {},
			NotificationWidth = 260,
			NotificationOrigin = "Top Left",
			NotificationOrigins = { "Top Left", "Top Center", "Top Right", "Bottom Left", "Bottom Center", "Bottom Right" },
			Keybinds = {},
			Spectators = {},
			Marquees = {},
			MarqueeDelta = 0,
			AnimatedColorpickers = {},
			ColorpickerDelta = 0,
			LiveThemes = {},
			FontListeners = {},
			LoadedFaces = {},
			FontSizes = {
				["Tahoma"] = 12,
				["Minecraftia"] = 10,
				["ProggyClean"] = 12,
				["Silkscreen"] = 9,
				["04B 30"] = 11,
				["Kiwi Soda"] = 12,
				["Malam Poek"] = 12,
				["Starborn"] = 12,
			},
			RichLabels = setmetatable({}, { __mode = "k" }),
			EasingStyle = Enum.EasingStyle.Exponential,
			TweeningSpeed = 0.4,
			Listeners = {},
			EasingStyleNames = {
				"Linear",
				"Cubic",
				"Quad",
				"Quart",
				"Quint",
				"Sine",
				"Exponential",
				"Back",
				"Bounce",
				"Elastic",
				"Circular",
			},
			WatermarkRate = 2,
			OptimisedDragging = true,
			OptimisedResizing = true,
			LoadedLuas = {},
			CustomCursor = true,
			Premium = false,
			Paid = false,
			PlusName = "Kitty Premium",
			Icons = {
				crown = "rbxassetid://10709818626",
				key = "rbxassetid://10723416652",
				check = "rbxassetid://10709790644",
				terminal = "rbxassetid://10734982144",
				hourglass = "rbxassetid://10723407498",
				activity = "rbxassetid://10709752035",
				history = "rbxassetid://10723407335",
				megaphone = "rbxassetid://10734887454",
			},
			ShopUrl = "kittysploit.com",
			PremiumText = [[Get <accent>Kitty Premium</accent> from $4.99 (30 days) or $7.99 (lifetime) at <accent>kittysploit.com</accent>, then paste your key on the Home page.]],
			PaidText = [[Get <accent>Kitty Premium</accent> from $4.99 (30 days) or $7.99 (lifetime) at <accent>kittysploit.com</accent>, then paste your key on the Home page.]],
			LockIcons = setmetatable({}, { __mode = "k" }),
			Dragging = false,
			Drags = {},
			DragSnapThreshold = 10,
			DragSnapTargets = {},
			DefaultMenuLayouts = {},
			Bin = {},
			Configs = {},
			FillPool = {},
			Previews = {},
			Elements = {},
			TextObjects = setmetatable({}, { __mode = "k" }),
			FontExempt = setmetatable({}, { __mode = "k" }),
			FontCache = {},
			TextSizes = setmetatable({}, { __mode = "k" }),
			FontSizeOffset = 0,
			PreviewDelta = 0,
			ThemeRefreshHandlers = {},
			LazyPages = false,
		}
		index.__index = index
		index.KittyUiBuild = "kitty_ui_build_20"
		index._kitty_ui_build = "kitty_ui_build_20"
		getgenv().Library = index
		for k, v3 in index.Folders do
			makefolder(index.Directory .. v3)
		end
		if not isfile(index.Directory .. "/Autoload.txt") then
			writefile(index.Directory .. "/Autoload.txt", "")
		end
		if not isfile(index.Directory .. "/ThemeAutoload.txt") then
			writefile(index.Directory .. "/ThemeAutoload.txt", "")
		end
		local tbl8 = {}
		Flags = setmetatable({}, {
			__index = function(arg, arg2)
				return {
					Get = function()
						return tbl8[arg2]
					end,
					Set = function(arg3, arg4)
						local v3 = tbl8[arg2]
						if v3 == arg4 then
							return
						end
						tbl8[arg2] = arg4
						if index.Listeners[arg2] then
							for k, v4 in index.Listeners[arg2] do
								v4(arg4)
							end
						end
					end,
					OnChanged = function(arg3, arg4)
						index.Listeners[arg2] = index.Listeners[arg2] or {}
						table.insert(index.Listeners[arg2], arg4)
					end,
				}
			end,
			__newindex = function(arg, arg2, arg3)
				local v3 = tbl8[arg2]
				if v3 == arg3 then
					return
				end
				tbl8[arg2] = arg3
				if index.Listeners[arg2] then
					for k, v4 in index.Listeners[arg2] do
						v4(arg3)
					end
				end
			end,
		})
		PremiumFlags = index.PremiumFlags
		local configFlags = index.ConfigFlags
		local tbl9 = {
			Preset = {
				["Background"] = Color3.fromRGB(10, 10, 12),
				["SectionBackground"] = Color3.fromRGB(17, 17, 21),
				["OtherBackgrounds"] = Color3.fromRGB(26, 26, 32),
				["LowContrast"] = Color3.fromRGB(22, 22, 27),
				["Outline"] = Color3.fromRGB(36, 36, 44),
				["HighContrast"] = Color3.fromRGB(72, 72, 86),
				["Inactive"] = Color3.fromRGB(100, 100, 114),
				["Unselected"] = Color3.fromRGB(154, 154, 168),
				["Placeholder"] = Color3.fromRGB(140, 140, 154),
				["TextColor"] = Color3.fromRGB(246, 246, 250),
				["Accent"] = Color3.fromRGB(236, 72, 153),
				["Warning"] = Color3.fromRGB(255, 196, 64),
				["Danger"] = Color3.fromRGB(255, 86, 96),
			},
			Order = {
				"Accent",
				"Background",
				"SectionBackground",
				"OtherBackgrounds",
				"LowContrast",
				"Outline",
				"HighContrast",
				"Inactive",
				"Unselected",
				"Placeholder",
				"TextColor",
				"Warning",
				"Danger",
			},
			Utility = {},
		}
		local preset = tbl9.Preset
		do
			for k in preset do
				tbl9.Utility[k] = {}
			end
			index.ColorsEqual = function(arg, arg2, arg3)
				if not arg2 or not arg3 then
					return false
				end
				local v3, v4, v5 = arg:Color3ToRGB(arg2)
				local v6, v7, v8 = arg:Color3ToRGB(arg3)
				return v3 == v6 and v4 == v7 and v5 == v8
			end
			index.Themify = function(arg, arg2, arg3)
				local v3 = tbl9.Utility[arg2]
				if not (v3 and arg.Instance) then
					return arg
				end
				v3[arg3] = v3[arg3] or {}
				if not table.find(v3[arg3], arg.Instance) then
					table.insert(v3[arg3], arg.Instance)
				end
				return arg
			end
			index.RegisterThemeRefresh = function(arg, arg2)
				table.insert(arg.ThemeRefreshHandlers, arg2)
			end
			index.RefreshChangingTheme = function(arg)
				for k, v3 in arg.ThemeRefreshHandlers do
					v3()
				end
			end
		end
		do
			do
				index.Color3ToRGB = function(arg, arg2)
					local v3 = math.round(arg2.R * 255)
					local v4 = math.round(arg2.G * 255)
					local v5 = math.round(arg2.B * 255)
					return v3, v4, v5
				end
				index.ConvertEnum = function(arg, arg2)
					if typeof(arg2) == "EnumItem" then
						return arg2
					end
					local v3, v4 = string.match(tostring(arg2), "([%w_]+)%.([%w_]+)$")
					if not v3 then
						return nil
					end
					for k, v5 in Enum:GetEnums() do
						if tostring(v5) ~= v3 then
							continue
						end
						for k2, v6 in v5:GetEnumItems() do
							if v6.Name == v4 then
								return v6
							end
						end
					end
					return nil
				end
				index.Round = function(arg, arg2, arg3)
					arg2 = tonumber(arg2)
					arg3 = tonumber(arg3)
					if arg2 == nil or arg2 ~= arg2 then
						return 0
					end
					if arg3 == nil or arg3 ~= arg3 or arg3 == 0 then
						arg3 = 1
					end
					local n3 = 1 / arg3
					local n4 = math.floor(arg2 * n3 + 0.5) / n3
					if n4 ~= n4 then
						return arg2
					end
					return n4
				end
				index.Lerp = function(arg, arg2, arg3, arg4)
					return arg2 + (arg3 - arg2) * arg4
				end
				index.GetMousePosition = function(arg)
					local mouseLocation = Services.UserInputService:GetMouseLocation()
					return vector2(mouseLocation.X, mouseLocation.Y - y)
				end
				index.Rich = function(arg, arg2)
					arg2 = tostring(arg2 or "")
					for k, v3 in
						{ accent = "Accent", text = "TextColor", dim = "Unselected", warning = "Warning", danger = "Danger" }
					do
						arg2 = string.gsub(arg2, "<" .. k .. ">(.-)</" .. k .. ">", function(arg3)
							return string.format('<font color="#%s">%s</font>', preset[v3]:ToHex(), arg3)
						end)
					end
					return arg2
				end
				index.SetRich = function(arg, arg2, arg3)
					local instance = arg2.Instance or arg2
					index.RichLabels[instance] = arg3
					instance.Text = index:Rich(arg3)
				end
				index.ColorToRgbString = function(arg, arg2, arg3)
					local v3, v4, v5 = arg:Color3ToRGB(arg2)
					if arg3 then
						return string.format("%d, %d, %d, %s", v3, v4, v5, tostring(math.round(arg3 * 100) / 100))
					end
					return string.format("%d, %d, %d", v3, v4, v5)
				end
				index.ColorFromString = function(arg, arg2)
					local v3 = string.gsub(string.gsub(arg2, "%s", ""), "^#", "")
					if (#v3 == 6 or #v3 == 8) and not string.find(v3, "%X") then
						return Color3.fromHex(string.sub(v3, 1, 6)), #v3 == 8 and tonumber(string.sub(v3, 7, 8), 16) / 255 or nil
					end
					local tbl10 = {}
					for match in string.gmatch(arg2, "[%d%.]+") do
						tbl10[#tbl10 + 1] = tonumber(match) or 0
					end
					if (#tbl10 < 3) or (#tbl10 > 4) then
						return nil
					end
					return Color3.fromRGB(
						math.clamp(tbl10[1], 0, 255),
						math.clamp(tbl10[2], 0, 255),
						math.clamp(tbl10[3], 0, 255)
					),
						tbl10[4] and math.clamp(tbl10[4], 0, 1)
				end
				index.SplitText = function(arg, arg2)
					local tbl10 = {}
					for k, v3 in utf8.codes(arg2) do
						tbl10[#tbl10 + 1] = utf8.char(v3)
					end
					return tbl10
				end
			end
			do
				index.Create = function(arg, arg2, arg3)
					arg3 = arg3 or {}
					local obj = setmetatable({ Instance = Instance.new(arg2) }, index)
					local instance = obj.Instance
					for k, v3 in arg3 do
						if k ~= "Parent" and k ~= "Localize" then
							instance[k] = v3
						end
					end
					if instance:IsA("GuiObject") then
						if not arg3.BackgroundColor3 then
							instance.BackgroundColor3 = color
						end
						if not arg3.BorderSizePixel then
							instance.BorderSizePixel = 0
						end
					end
					if instance:IsA("GuiButton") then
						instance.AutoButtonColor = false
					end
					if arg2 == "TextButton" and not arg3.Text then
						instance.Text = ""
					end
					if arg2 == "ScrollingFrame" and not arg3.ScrollBarImageColor3 then
						instance.ScrollBarImageColor3 = preset.Accent
						obj:Themify("Accent", "ScrollBarImageColor3")
					end
					if arg2 == "TextLabel" or arg2 == "TextBox" or arg2 == "TextButton" then
						if arg3.RichText == nil then
							instance.RichText = true
						end
						local fontFace = arg3.FontFace or tbl4.SemiBold
						if fontFace == tbl4.SemiBold or fontFace == tbl4.Medium then
							index.TextObjects[instance] = fontFace == tbl4.Medium and "Medium" or "SemiBold"
							fontFace = index.MenuFonts and index.MenuFonts[index.TextObjects[instance]] or fontFace
						end
						instance.FontFace = fontFace
						index.TextSizes[instance] = arg3.TextSize or 15
						instance.TextSize = index.TextSizes[instance] + index.FontSizeOffset
						if not arg3.TextColor3 then
							instance.TextColor3 = preset.TextColor
							obj:Themify("TextColor", "TextColor3")
						end
						if arg3.Localize ~= false then
							index:Localize(instance)
						end
					end
					if arg2 == "ScreenGui" then
						instance.ResetOnSpawn = false
					end
					instance.Name = "\0"
					if arg3.Parent then
						local flag = arg3.LayoutOrder == nil and tbl7.Containers[arg3.Parent]
						if flag and instance:IsA("GuiObject") then
							flag.Next += 1
							instance.LayoutOrder = flag.Next
						end
						instance.Parent = arg3.Parent
					end
					table.insert(arg.Bin, instance)
					return obj
				end
				local function fn6(arg, arg2, arg3, arg4)
					return { zh = arg, ko = arg2, es = arg3, ru = arg4 }
				end
				local localization = {
					Locale = "en",
					ForcedLocale = nil,
					SupportedLocales = { "en", "zh", "ko", "es", "ru" },
					Registry = setmetatable({}, { __mode = "k" }),
					CustomStrings = { zh = {}, ko = {}, es = {}, ru = {} },
					BuiltInStrings = {
						["Home"] = fn6(
							"\u{4e3b}\u{9875}",
							"\u{d648}",
							"Inicio",
							"\u{413}\u{43b}\u{430}\u{432}\u{43d}\u{430}\u{44f}"
						),
						["Free plan"] = fn6(
							"\u{514d}\u{8d39}\u{7248}",
							"\u{bb34}\u{b8cc} \u{d50c}\u{b79c}",
							"Plan gratis",
							"\u{411}\u{435}\u{441}\u{43f}\u{43b}\u{430}\u{442}\u{43d}\u{44b}\u{439} \u{43f}\u{43b}\u{430}\u{43d}"
						),
						["Your plan"] = fn6(
							"\u{4f60}\u{7684}\u{5957}\u{9910}",
							"\u{b0b4} \u{d50c}\u{b79c}",
							"Tu plan",
							"\u{412}\u{430}\u{448} \u{43f}\u{43b}\u{430}\u{43d}"
						),
						["Executor"] = fn6(
							"\u{6267}\u{884c}\u{5668}",
							"\u{c2e4}\u{d589}\u{ae30}",
							"Ejecutor",
							"\u{42d}\u{43a}\u{437}\u{435}\u{43a}\u{443}\u{442}\u{43e}\u{440}"
						),
						["Time left"] = fn6(
							"\u{5269}\u{4f59}\u{65f6}\u{95f4}",
							"\u{b0a8}\u{c740} \u{c2dc}\u{ac04}",
							"Tiempo restante",
							"\u{41e}\u{441}\u{442}\u{430}\u{43b}\u{43e}\u{441}\u{44c}"
						),
						["This session"] = fn6(
							"\u{672c}\u{6b21}\u{6e38}\u{73a9}",
							"\u{c774}\u{bc88} \u{c138}\u{c158}",
							"Esta sesi\u{f3}n",
							"\u{42d}\u{442}\u{430} \u{441}\u{435}\u{441}\u{441}\u{438}\u{44f}"
						),
						["Total time"] = fn6(
							"\u{603b}\u{65f6}\u{957f}",
							"\u{cd1d} \u{c2dc}\u{ac04}",
							"Tiempo total",
							"\u{412}\u{441}\u{435}\u{433}\u{43e} \u{432}\u{440}\u{435}\u{43c}\u{435}\u{43d}\u{438}"
						),
						["No limit"] = fn6(
							"\u{65e0}\u{9650}\u{5236}",
							"\u{c81c}\u{d55c} \u{c5c6}\u{c74c}",
							"Sin l\u{ed}mite",
							"\u{411}\u{435}\u{437} \u{43b}\u{438}\u{43c}\u{438}\u{442}\u{430}"
						),
						["Lifetime"] = fn6(
							"\u{6c38}\u{4e45}",
							"\u{d3c9}\u{c0dd}",
							"De por vida",
							"\u{41d}\u{430}\u{432}\u{441}\u{435}\u{433}\u{434}\u{430}"
						),
						["Expired"] = fn6(
							"\u{5df2}\u{8fc7}\u{671f}",
							"\u{b9cc}\u{b8cc}\u{b428}",
							"Caducada",
							"\u{418}\u{441}\u{442}\u{451}\u{43a}"
						),
						["Latest updates"] = fn6(
							"\u{6700}\u{65b0}\u{66f4}\u{65b0}",
							"\u{cd5c}\u{c2e0} \u{c5c5}\u{b370}\u{c774}\u{d2b8}",
							"\u{da}ltimas novedades",
							"\u{41f}\u{43e}\u{441}\u{43b}\u{435}\u{434}\u{43d}\u{438}\u{435} \u{43e}\u{431}\u{43d}\u{43e}\u{432}\u{43b}\u{435}\u{43d}\u{438}\u{44f}"
						),
						["Loading updates..."] = fn6(
							"\u{6b63}\u{5728}\u{52a0}\u{8f7d}\u{66f4}\u{65b0}...",
							"\u{c5c5}\u{b370}\u{c774}\u{d2b8} \u{bd88}\u{b7ec}\u{c624}\u{b294} \u{c911}...",
							"Cargando novedades...",
							"\u{417}\u{430}\u{433}\u{440}\u{443}\u{437}\u{43a}\u{430} \u{43e}\u{431}\u{43d}\u{43e}\u{432}\u{43b}\u{435}\u{43d}\u{438}\u{439}..."
						),
						["No updates yet."] = fn6(
							"\u{6682}\u{65e0}\u{66f4}\u{65b0}\u{3002}",
							"\u{c544}\u{c9c1} \u{c5c5}\u{b370}\u{c774}\u{d2b8}\u{ac00} \u{c5c6}\u{c2b5}\u{b2c8}\u{b2e4}.",
							"A\u{fa}n no hay novedades.",
							"\u{41e}\u{431}\u{43d}\u{43e}\u{432}\u{43b}\u{435}\u{43d}\u{438}\u{439} \u{43f}\u{43e}\u{43a}\u{430} \u{43d}\u{435}\u{442}."
						),
						["Couldn't load the updates."] = fn6(
							"\u{65e0}\u{6cd5}\u{52a0}\u{8f7d}\u{66f4}\u{65b0}\u{3002}",
							"\u{c5c5}\u{b370}\u{c774}\u{d2b8}\u{b97c} \u{bd88}\u{b7ec}\u{c624}\u{c9c0} \u{babb}\u{d588}\u{c2b5}\u{b2c8}\u{b2e4}.",
							"No se pudieron cargar las novedades.",
							"\u{41d}\u{435} \u{443}\u{434}\u{430}\u{43b}\u{43e}\u{441}\u{44c} \u{437}\u{430}\u{433}\u{440}\u{443}\u{437}\u{438}\u{442}\u{44c} \u{43e}\u{431}\u{43d}\u{43e}\u{432}\u{43b}\u{435}\u{43d}\u{438}\u{44f}."
						),
						["Try again"] = fn6(
							"\u{91cd}\u{8bd5}",
							"\u{b2e4}\u{c2dc} \u{c2dc}\u{b3c4}",
							"Reintentar",
							"\u{41f}\u{43e}\u{432}\u{442}\u{43e}\u{440}\u{438}\u{442}\u{44c}"
						),
						["You're on the free plan"] = fn6(
							"\u{4f60}\u{6b63}\u{5728}\u{4f7f}\u{7528}\u{514d}\u{8d39}\u{7248}",
							"\u{bb34}\u{b8cc} \u{d50c}\u{b79c}\u{c744} \u{c0ac}\u{c6a9} \u{c911}\u{c785}\u{b2c8}\u{b2e4}",
							"Tienes el plan gratis",
							"\u{423} \u{432}\u{430}\u{441} \u{431}\u{435}\u{441}\u{43f}\u{43b}\u{430}\u{442}\u{43d}\u{44b}\u{439} \u{43f}\u{43b}\u{430}\u{43d}"
						),
						[ [[The basics are free. Kitty Premium unlocks the advanced features, from $1.99.]] ] = fn6(
							"\u{57fa}\u{7840}\u{529f}\u{80fd}\u{514d}\u{8d39}\u{3002}Kitty Premium \u{53ef}\u{89e3}\u{9501}\u{9ad8}\u{7ea7}\u{529f}\u{80fd}\u{ff0c}$1.99 \u{8d77}\u{3002}",
							"\u{ae30}\u{bcf8} \u{ae30}\u{b2a5}\u{c740} \u{bb34}\u{b8cc}\u{c785}\u{b2c8}\u{b2e4}. Kitty Premium\u{b294} $1.99\u{bd80}\u{d130} \u{ace0}\u{ae09} \u{ae30}\u{b2a5}\u{c744} \u{c5f4}\u{c5b4} \u{c90d}\u{b2c8}\u{b2e4}.",
							"Lo b\u{e1}sico es gratis. Kitty Premium desbloquea las funciones avanzadas, desde $1.99.",
							"\u{41e}\u{441}\u{43d}\u{43e}\u{432}\u{43d}\u{43e}\u{435} \u{431}\u{435}\u{441}\u{43f}\u{43b}\u{430}\u{442}\u{43d}\u{43e}. Kitty Premium \u{43e}\u{442}\u{43a}\u{440}\u{44b}\u{432}\u{430}\u{435}\u{442} \u{440}\u{430}\u{441}\u{448}\u{438}\u{440}\u{435}\u{43d}\u{43d}\u{44b}\u{435} \u{444}\u{443}\u{43d}\u{43a}\u{446}\u{438}\u{438}, \u{43e}\u{442} $1.99."
						),
						["Kitty Premium is active"] = fn6(
							"Kitty Premium \u{5df2}\u{6fc0}\u{6d3b}",
							"Kitty Premium \u{c0ac}\u{c6a9} \u{c911}",
							"Kitty Premium est\u{e1} activo",
							"Kitty Premium \u{430}\u{43a}\u{442}\u{438}\u{432}\u{435}\u{43d}"
						),
						[ [[Everything in this script is unlocked. Thanks for supporting Kitty!]] ] = fn6(
							"\u{6b64}\u{811a}\u{672c}\u{7684}\u{6240}\u{6709}\u{529f}\u{80fd}\u{5747}\u{5df2}\u{89e3}\u{9501}\u{3002}\u{611f}\u{8c22}\u{652f}\u{6301} Kitty\u{ff01}",
							"\u{c774} \u{c2a4}\u{d06c}\u{b9bd}\u{d2b8}\u{c758} \u{baa8}\u{b4e0} \u{ae30}\u{b2a5}\u{c774} \u{c5f4}\u{b838}\u{c2b5}\u{b2c8}\u{b2e4}. Kitty\u{b97c} \u{c751}\u{c6d0}\u{d574} \u{c8fc}\u{c154}\u{c11c} \u{ac10}\u{c0ac}\u{d569}\u{b2c8}\u{b2e4}!",
							"Todo en este script est\u{e1} desbloqueado. \u{a1}Gracias por apoyar a Kitty!",
							"\u{412}\u{441}\u{451} \u{432} \u{44d}\u{442}\u{43e}\u{43c} \u{441}\u{43a}\u{440}\u{438}\u{43f}\u{442}\u{435} \u{43e}\u{442}\u{43a}\u{440}\u{44b}\u{442}\u{43e}. \u{421}\u{43f}\u{430}\u{441}\u{438}\u{431}\u{43e} \u{437}\u{430} \u{43f}\u{43e}\u{434}\u{434}\u{435}\u{440}\u{436}\u{43a}\u{443} Kitty!"
						),
						["Paste your key here"] = fn6(
							"\u{5728}\u{6b64}\u{7c98}\u{8d34}\u{5bc6}\u{94a5}",
							"\u{c5ec}\u{ae30}\u{c5d0} \u{d0a4}\u{b97c} \u{bd99}\u{c5ec}\u{b123}\u{c73c}\u{c138}\u{c694}",
							"Pega tu clave aqu\u{ed}",
							"\u{412}\u{441}\u{442}\u{430}\u{432}\u{44c}\u{442}\u{435} \u{43a}\u{43b}\u{44e}\u{447} \u{441}\u{44e}\u{434}\u{430}"
						),
						["Paste a new key to switch"] = fn6(
							"\u{7c98}\u{8d34}\u{65b0}\u{5bc6}\u{94a5}\u{4ee5}\u{66f4}\u{6362}",
							"\u{c0c8} \u{d0a4}\u{b97c} \u{bd99}\u{c5ec}\u{b123}\u{c5b4} \u{bcc0}\u{acbd}",
							"Pega otra clave para cambiar",
							"\u{412}\u{441}\u{442}\u{430}\u{432}\u{44c}\u{442}\u{435} \u{43d}\u{43e}\u{432}\u{44b}\u{439} \u{43a}\u{43b}\u{44e}\u{447} \u{434}\u{43b}\u{44f} \u{437}\u{430}\u{43c}\u{435}\u{43d}\u{44b}"
						),
						["Redeem key"] = fn6(
							"\u{4f7f}\u{7528}\u{5bc6}\u{94a5}",
							"\u{d0a4} \u{c0ac}\u{c6a9}",
							"Canjear clave",
							"\u{410}\u{43a}\u{442}\u{438}\u{432}\u{438}\u{440}\u{43e}\u{432}\u{430}\u{442}\u{44c}"
						),
						["Remove key"] = fn6(
							"\u{79fb}\u{9664}\u{5bc6}\u{94a5}",
							"\u{d0a4} \u{c81c}\u{ac70}",
							"Quitar clave",
							"\u{423}\u{434}\u{430}\u{43b}\u{438}\u{442}\u{44c} \u{43a}\u{43b}\u{44e}\u{447}"
						),
						["Get Kitty Premium"] = fn6(
							"\u{83b7}\u{53d6} Kitty Premium",
							"Kitty Premium \u{ad6c}\u{b9e4}",
							"Obtener Kitty Premium",
							"\u{41a}\u{443}\u{43f}\u{438}\u{442}\u{44c} Kitty Premium"
						),
						["First release"] = fn6(
							"\u{9996}\u{6b21}\u{53d1}\u{5e03}",
							"\u{ccab} \u{cd9c}\u{c2dc}",
							"Primera versi\u{f3}n",
							"\u{41f}\u{435}\u{440}\u{432}\u{44b}\u{439} \u{432}\u{44b}\u{43f}\u{443}\u{441}\u{43a}"
						),
						["%d features unlocked for you"] = fn6(
							"\u{5df2}\u{4e3a}\u{4f60}\u{89e3}\u{9501} %d \u{9879}\u{529f}\u{80fd}",
							"\u{ae30}\u{b2a5} %d\u{ac1c}\u{ac00} \u{c5f4}\u{b838}\u{c5b4}\u{c694}",
							"%d funciones desbloqueadas para ti",
							"\u{41e}\u{442}\u{43a}\u{440}\u{44b}\u{442}\u{43e} \u{444}\u{443}\u{43d}\u{43a}\u{446}\u{438}\u{439}: %d"
						),
						["1 feature unlocked for you"] = fn6(
							"\u{5df2}\u{4e3a}\u{4f60}\u{89e3}\u{9501} 1 \u{9879}\u{529f}\u{80fd}",
							"\u{ae30}\u{b2a5} 1\u{ac1c}\u{ac00} \u{c5f4}\u{b838}\u{c5b4}\u{c694}",
							"1 funci\u{f3}n desbloqueada para ti",
							"\u{41e}\u{442}\u{43a}\u{440}\u{44b}\u{442}\u{430} 1 \u{444}\u{443}\u{43d}\u{43a}\u{446}\u{438}\u{44f}"
						),
						["Unlock %d more features"] = fn6(
							"\u{518d}\u{89e3}\u{9501} %d \u{9879}\u{529f}\u{80fd}",
							"\u{ae30}\u{b2a5} %d\u{ac1c} \u{b354} \u{c5f4}\u{ae30}",
							"Desbloquea %d funciones m\u{e1}s",
							"\u{41e}\u{442}\u{43a}\u{440}\u{43e}\u{439}\u{442}\u{435} \u{435}\u{449}\u{451} \u{444}\u{443}\u{43d}\u{43a}\u{446}\u{438}\u{439}: %d"
						),
						["Unlock 1 more feature"] = fn6(
							"\u{518d}\u{89e3}\u{9501} 1 \u{9879}\u{529f}\u{80fd}",
							"\u{ae30}\u{b2a5} 1\u{ac1c} \u{b354} \u{c5f4}\u{ae30}",
							"Desbloquea 1 funci\u{f3}n m\u{e1}s",
							"\u{41e}\u{442}\u{43a}\u{440}\u{43e}\u{439}\u{442}\u{435} \u{435}\u{449}\u{451} 1 \u{444}\u{443}\u{43d}\u{43a}\u{446}\u{438}\u{44e}"
						),
						["Show all %d"] = fn6(
							"\u{663e}\u{793a}\u{5168}\u{90e8} %d \u{9879}",
							"%d\u{ac1c} \u{baa8}\u{b450} \u{bcf4}\u{ae30}",
							"Mostrar los %d",
							"\u{41f}\u{43e}\u{43a}\u{430}\u{437}\u{430}\u{442}\u{44c} \u{432}\u{441}\u{435}: %d"
						),
						["Show less"] = fn6(
							"\u{6536}\u{8d77}",
							"\u{c811}\u{ae30}",
							"Mostrar menos",
							"\u{421}\u{432}\u{435}\u{440}\u{43d}\u{443}\u{442}\u{44c}"
						),
						["Checking your key..."] = fn6(
							"\u{6b63}\u{5728}\u{68c0}\u{67e5}\u{5bc6}\u{94a5}...",
							"\u{d0a4} \u{d655}\u{c778} \u{c911}...",
							"Comprobando tu clave...",
							"\u{41f}\u{440}\u{43e}\u{432}\u{435}\u{440}\u{44f}\u{435}\u{43c} \u{43a}\u{43b}\u{44e}\u{447}..."
						),
						["Lock"] = fn6("\u{9501}\u{5b9a}", "\u{c7a0}\u{ae08}", "Fijar", "\u{417}\u{430}\u{43c}\u{43e}\u{43a}"),
						["Unlock"] = fn6("\u{89e3}\u{9501}", "\u{d574}\u{c81c}", "Soltar", "\u{421}\u{43d}\u{44f}\u{442}\u{44c}"),
						["Get Kitty Premium from $1.99"] = fn6(
							"\u{83b7}\u{53d6} Kitty Premium\u{ff0c}$1.99 \u{8d77}",
							"Kitty Premium \u{ad6c}\u{b9e4} ($1.99\u{bd80}\u{d130})",
							"Kitty Premium desde $1.99",
							"Kitty Premium \u{43e}\u{442} $1.99"
						),
						["from $1.99"] = fn6("$1.99 \u{8d77}", "$1.99\u{bd80}\u{d130}", "desde $1.99", "\u{43e}\u{442} $1.99"),
						["Included with Kitty Premium"] = fn6(
							"\u{5305}\u{542b}\u{5728} Kitty Premium \u{4e2d}",
							"Kitty Premium\u{c5d0} \u{d3ec}\u{d568}",
							"Incluido en Kitty Premium",
							"\u{412}\u{445}\u{43e}\u{434}\u{438}\u{442} \u{432} Kitty Premium"
						),
						["All the advanced features"] = fn6(
							"\u{6240}\u{6709}\u{9ad8}\u{7ea7}\u{529f}\u{80fd}",
							"\u{baa8}\u{b4e0} \u{ace0}\u{ae09} \u{ae30}\u{b2a5}",
							"Todas las funciones avanzadas",
							"\u{412}\u{441}\u{435} \u{440}\u{430}\u{441}\u{448}\u{438}\u{440}\u{435}\u{43d}\u{43d}\u{44b}\u{435} \u{444}\u{443}\u{43d}\u{43a}\u{446}\u{438}\u{438}"
						),
						["You also unlock"] = fn6(
							"\u{540c}\u{65f6}\u{89e3}\u{9501}",
							"\u{d568}\u{aed8} \u{c5f4}\u{b9ac}\u{b294} \u{ae30}\u{b2a5}",
							"Tambi\u{e9}n desbloqueas",
							"\u{422}\u{430}\u{43a}\u{436}\u{435} \u{43e}\u{442}\u{43a}\u{440}\u{43e}\u{435}\u{442}\u{441}\u{44f}"
						),
						["You unlock"] = fn6(
							"\u{4f60}\u{5c06}\u{89e3}\u{9501}",
							"\u{c5f4}\u{b9ac}\u{b294} \u{ae30}\u{b2a5}",
							"Desbloqueas",
							"\u{41e}\u{442}\u{43a}\u{440}\u{43e}\u{435}\u{442}\u{441}\u{44f}"
						),
						["I have a key"] = fn6(
							"\u{6211}\u{6709}\u{5bc6}\u{94a5}",
							"\u{d0a4}\u{ac00} \u{c788}\u{c5b4}\u{c694}",
							"Tengo una clave",
							"\u{423} \u{43c}\u{435}\u{43d}\u{44f} \u{435}\u{441}\u{442}\u{44c} \u{43a}\u{43b}\u{44e}\u{447}"
						),
						["Link copied. Paste it in your browser."] = fn6(
							"\u{94fe}\u{63a5}\u{5df2}\u{590d}\u{5236}\u{ff0c}\u{8bf7}\u{7c98}\u{8d34}\u{5230}\u{6d4f}\u{89c8}\u{5668}\u{3002}",
							"\u{b9c1}\u{d06c}\u{ac00} \u{bcf5}\u{c0ac}\u{b418}\u{c5c8}\u{c2b5}\u{b2c8}\u{b2e4}. \u{be0c}\u{b77c}\u{c6b0}\u{c800}\u{c5d0} \u{bd99}\u{c5ec}\u{b123}\u{c73c}\u{c138}\u{c694}.",
							"Enlace copiado. P\u{e9}galo en tu navegador.",
							"\u{421}\u{441}\u{44b}\u{43b}\u{43a}\u{430} \u{441}\u{43a}\u{43e}\u{43f}\u{438}\u{440}\u{43e}\u{432}\u{430}\u{43d}\u{430}. \u{412}\u{441}\u{442}\u{430}\u{432}\u{44c}\u{442}\u{435} \u{435}\u{451} \u{432} \u{431}\u{440}\u{430}\u{443}\u{437}\u{435}\u{440}."
						),
						["Paste it in your browser."] = fn6(
							"\u{8bf7}\u{7c98}\u{8d34}\u{5230}\u{6d4f}\u{89c8}\u{5668}\u{3002}",
							"\u{be0c}\u{b77c}\u{c6b0}\u{c800}\u{c5d0} \u{bd99}\u{c5ec}\u{b123}\u{c73c}\u{c138}\u{c694}.",
							"P\u{e9}galo en tu navegador.",
							"\u{412}\u{441}\u{442}\u{430}\u{432}\u{44c}\u{442}\u{435} \u{435}\u{451} \u{432} \u{431}\u{440}\u{430}\u{443}\u{437}\u{435}\u{440}."
						),
						["Key not redeemed"] = fn6(
							"\u{5bc6}\u{94a5}\u{672a}\u{5151}\u{6362}",
							"\u{d0a4}\u{b97c} \u{b4f1}\u{b85d}\u{d558}\u{c9c0} \u{babb}\u{d588}\u{c5b4}\u{c694}",
							"Clave no canjeada",
							"\u{41a}\u{43b}\u{44e}\u{447} \u{43d}\u{435} \u{430}\u{43a}\u{442}\u{438}\u{432}\u{438}\u{440}\u{43e}\u{432}\u{430}\u{43d}"
						),
						["Paste your key first."] = fn6(
							"\u{8bf7}\u{5148}\u{7c98}\u{8d34}\u{5bc6}\u{94a5}\u{3002}",
							"\u{ba3c}\u{c800} \u{d0a4}\u{b97c} \u{bd99}\u{c5ec}\u{b123}\u{c73c}\u{c138}\u{c694}.",
							"Primero pega tu clave.",
							"\u{421}\u{43d}\u{430}\u{447}\u{430}\u{43b}\u{430} \u{432}\u{441}\u{442}\u{430}\u{432}\u{44c}\u{442}\u{435} \u{43a}\u{43b}\u{44e}\u{447}."
						),
						["Key removed"] = fn6(
							"\u{5bc6}\u{94a5}\u{5df2}\u{79fb}\u{9664}",
							"\u{d0a4} \u{c81c}\u{ac70}\u{b428}",
							"Clave quitada",
							"\u{41a}\u{43b}\u{44e}\u{447} \u{443}\u{434}\u{430}\u{43b}\u{451}\u{43d}"
						),
						["The free plan starts the next time you run Kitty."] = fn6(
							"\u{4e0b}\u{6b21}\u{8fd0}\u{884c} Kitty \u{65f6}\u{5c06}\u{4f7f}\u{7528}\u{514d}\u{8d39}\u{7248}\u{3002}",
							"\u{b2e4}\u{c74c}\u{c5d0} Kitty\u{b97c} \u{c2e4}\u{d589}\u{d558}\u{ba74} \u{bb34}\u{b8cc} \u{d50c}\u{b79c}\u{c774} \u{c2dc}\u{c791}\u{b3fc}\u{c694}.",
							"El plan gratis empieza la pr\u{f3}xima vez que ejecutes Kitty.",
							"\u{411}\u{435}\u{441}\u{43f}\u{43b}\u{430}\u{442}\u{43d}\u{44b}\u{439} \u{43f}\u{43b}\u{430}\u{43d} \u{43d}\u{430}\u{447}\u{43d}\u{451}\u{442}\u{441}\u{44f} \u{43f}\u{440}\u{438} \u{441}\u{43b}\u{435}\u{434}\u{443}\u{44e}\u{449}\u{435}\u{43c} \u{437}\u{430}\u{43f}\u{443}\u{441}\u{43a}\u{435} Kitty."
						),
						["Link copied"] = fn6(
							"\u{94fe}\u{63a5}\u{5df2}\u{590d}\u{5236}",
							"\u{b9c1}\u{d06c} \u{bcf5}\u{c0ac}\u{b428}",
							"Enlace copiado",
							"\u{421}\u{441}\u{44b}\u{43b}\u{43a}\u{430} \u{441}\u{43a}\u{43e}\u{43f}\u{438}\u{440}\u{43e}\u{432}\u{430}\u{43d}\u{430}"
						),
						["Unload"] = fn6(
							"\u{5378}\u{8f7d}",
							"\u{c5b8}\u{b85c}\u{b4dc}",
							"Descargar",
							"\u{412}\u{44b}\u{433}\u{440}\u{443}\u{437}\u{438}\u{442}\u{44c}"
						),
						["Reset Positions"] = fn6(
							"\u{91cd}\u{7f6e}\u{4f4d}\u{7f6e}",
							"\u{c704}\u{ce58} \u{cd08}\u{ae30}\u{d654}",
							"Restablecer posiciones",
							"\u{421}\u{431}\u{440}\u{43e}\u{441}\u{438}\u{442}\u{44c} \u{43f}\u{43e}\u{437}\u{438}\u{446}\u{438}\u{438}"
						),
						["Menu Setting"] = fn6(
							"\u{83dc}\u{5355}\u{8bbe}\u{7f6e}",
							"\u{ba54}\u{b274} \u{c124}\u{c815}",
							"Ajustes del men\u{fa}",
							"\u{41d}\u{430}\u{441}\u{442}\u{440}\u{43e}\u{439}\u{43a}\u{438} \u{43c}\u{435}\u{43d}\u{44e}"
						),
						["Menu Keybind"] = fn6(
							"\u{83dc}\u{5355}\u{5feb}\u{6377}\u{952e}",
							"\u{ba54}\u{b274} \u{d0a4}",
							"Tecla del men\u{fa}",
							"\u{41a}\u{43b}\u{430}\u{432}\u{438}\u{448}\u{430} \u{43c}\u{435}\u{43d}\u{44e}"
						),
						["Background Transparency"] = fn6(
							"\u{80cc}\u{666f}\u{900f}\u{660e}\u{5ea6}",
							"\u{bc30}\u{acbd} \u{d22c}\u{ba85}\u{b3c4}",
							"Transparencia del fondo",
							"\u{41f}\u{440}\u{43e}\u{437}\u{440}\u{430}\u{447}\u{43d}\u{43e}\u{441}\u{442}\u{44c} \u{444}\u{43e}\u{43d}\u{430}"
						),
						["Show Watermark"] = fn6(
							"\u{663e}\u{793a}\u{6c34}\u{5370}",
							"\u{c6cc}\u{d130}\u{b9c8}\u{d06c} \u{d45c}\u{c2dc}",
							"Mostrar marca de agua",
							"\u{41f}\u{43e}\u{43a}\u{430}\u{437}\u{430}\u{442}\u{44c} \u{432}\u{43e}\u{434}\u{44f}\u{43d}\u{43e}\u{439} \u{437}\u{43d}\u{430}\u{43a}"
						),
						["Show Keybind List"] = fn6(
							"\u{663e}\u{793a}\u{6309}\u{952e}\u{5217}\u{8868}",
							"\u{d0a4}\u{bc14}\u{c778}\u{b4dc} \u{baa9}\u{b85d}",
							"Mostrar lista de atajos",
							"\u{41f}\u{43e}\u{43a}\u{430}\u{437}\u{430}\u{442}\u{44c} \u{441}\u{43f}\u{438}\u{441}\u{43e}\u{43a} \u{43a}\u{43b}\u{430}\u{432}\u{438}\u{448}"
						),
						["Show Menu Button"] = fn6(
							"\u{663e}\u{793a}\u{83dc}\u{5355}\u{6309}\u{94ae}",
							"\u{ba54}\u{b274} \u{bc84}\u{d2bc} \u{d45c}\u{c2dc}",
							"Mostrar bot\u{f3}n del men\u{fa}",
							"\u{41f}\u{43e}\u{43a}\u{430}\u{437}\u{430}\u{442}\u{44c} \u{43a}\u{43d}\u{43e}\u{43f}\u{43a}\u{443} \u{43c}\u{435}\u{43d}\u{44e}"
						),
						["Background Darken"] = fn6(
							"\u{80cc}\u{666f}\u{53d8}\u{6697}",
							"\u{bc30}\u{acbd} \u{c5b4}\u{b461}\u{ac8c}",
							"Oscurecer fondo",
							"\u{417}\u{430}\u{442}\u{435}\u{43c}\u{43d}\u{435}\u{43d}\u{438}\u{435} \u{444}\u{43e}\u{43d}\u{430}"
						),
						["Background Effect"] = fn6(
							"\u{80cc}\u{666f}\u{6548}\u{679c}",
							"\u{bc30}\u{acbd} \u{d6a8}\u{acfc}",
							"Efecto de fondo",
							"\u{42d}\u{444}\u{444}\u{435}\u{43a}\u{442} \u{444}\u{43e}\u{43d}\u{430}"
						),
						["Safe Mode"] = fn6(
							"\u{5b89}\u{5168}\u{6a21}\u{5f0f}",
							"\u{c548}\u{c804} \u{baa8}\u{b4dc}",
							"Modo seguro",
							"\u{411}\u{435}\u{437}\u{43e}\u{43f}\u{430}\u{441}\u{43d}\u{44b}\u{439} \u{440}\u{435}\u{436}\u{438}\u{43c}"
						),
						["Auto Save Config"] = fn6(
							"\u{81ea}\u{52a8}\u{4fdd}\u{5b58}\u{914d}\u{7f6e}",
							"\u{c790}\u{b3d9} \u{c800}\u{c7a5}",
							"Guardar config auto",
							"\u{410}\u{432}\u{442}\u{43e}\u{441}\u{43e}\u{445}\u{440}\u{430}\u{43d}\u{435}\u{43d}\u{438}\u{435}"
						),
						["Language"] = fn6("\u{8bed}\u{8a00}", "\u{c5b8}\u{c5b4}", "Idioma", "\u{42f}\u{437}\u{44b}\u{43a}"),
						["Themes"] = fn6("\u{4e3b}\u{9898}", "\u{d14c}\u{b9c8}", "Temas", "\u{422}\u{435}\u{43c}\u{44b}"),
						["Configurations"] = fn6(
							"\u{914d}\u{7f6e}",
							"\u{ad6c}\u{c131}",
							"Configuraciones",
							"\u{41a}\u{43e}\u{43d}\u{444}\u{438}\u{433}\u{443}\u{440}\u{430}\u{446}\u{438}\u{438}"
						),
						["Configs"] = fn6(
							"\u{914d}\u{7f6e}",
							"\u{ad6c}\u{c131}",
							"Configs",
							"\u{41a}\u{43e}\u{43d}\u{444}\u{438}\u{433}\u{438}"
						),
						["Menu"] = fn6("\u{83dc}\u{5355}", "\u{ba54}\u{b274}", "Men\u{fa}", "\u{41c}\u{435}\u{43d}\u{44e}"),
						["General"] = fn6("\u{5e38}\u{89c4}", "\u{c77c}\u{bc18}", "General", "\u{41e}\u{431}\u{449}\u{435}\u{435}"),
						["Appearance"] = fn6(
							"\u{5916}\u{89c2}",
							"\u{c678}\u{ad00}",
							"Apariencia",
							"\u{412}\u{43d}\u{435}\u{448}\u{43d}\u{438}\u{439} \u{432}\u{438}\u{434}"
						),
						["Colors"] = fn6("\u{989c}\u{8272}", "\u{c0c9}\u{c0c1}", "Colores", "\u{426}\u{432}\u{435}\u{442}\u{430}"),
						["Manage"] = fn6(
							"\u{7ba1}\u{7406}",
							"\u{ad00}\u{b9ac}",
							"Gestionar",
							"\u{423}\u{43f}\u{440}\u{430}\u{432}\u{43b}\u{435}\u{43d}\u{438}\u{435}"
						),
						["Settings"] = fn6(
							"\u{8bbe}\u{7f6e}",
							"\u{c124}\u{c815}",
							"Ajustes",
							"\u{41d}\u{430}\u{441}\u{442}\u{440}\u{43e}\u{439}\u{43a}\u{438}"
						),
						["None"] = fn6("\u{65e0}", "\u{c5c6}\u{c74c}", "Ninguno", "\u{41d}\u{435}\u{442}"),
						["Snow"] = fn6("\u{96ea}", "\u{b208}", "Nieve", "\u{421}\u{43d}\u{435}\u{433}"),
						["Rain"] = fn6("\u{96e8}", "\u{be44}", "Lluvia", "\u{414}\u{43e}\u{436}\u{434}\u{44c}"),
						["Servers"] = fn6(
							"\u{670d}\u{52a1}\u{5668}",
							"\u{c11c}\u{bc84}",
							"Servidores",
							"\u{421}\u{435}\u{440}\u{432}\u{435}\u{440}\u{44b}"
						),
						["Fonts"] = fn6(
							"\u{5b57}\u{4f53}",
							"\u{ae00}\u{af34}",
							"Fuentes",
							"\u{428}\u{440}\u{438}\u{444}\u{442}\u{44b}"
						),
						["Premium"] = fn6(
							"\u{9ad8}\u{7ea7}",
							"\u{d504}\u{b9ac}\u{bbf8}\u{c5c4}",
							"Premium",
							"\u{41f}\u{440}\u{435}\u{43c}\u{438}\u{443}\u{43c}"
						),
						["Auto"] = fn6("\u{81ea}\u{52a8}", "\u{c790}\u{b3d9}", "Autom\u{e1}tico", "\u{410}\u{432}\u{442}\u{43e}"),
						["English"] = fn6(
							"\u{82f1}\u{8bed}",
							"\u{c601}\u{c5b4}",
							"Ingl\u{e9}s",
							"\u{410}\u{43d}\u{433}\u{43b}\u{438}\u{439}\u{441}\u{43a}\u{438}\u{439}"
						),
						["Chinese"] = fn6(
							"\u{4e2d}\u{6587}",
							"\u{c911}\u{ad6d}\u{c5b4}",
							"Chino",
							"\u{41a}\u{438}\u{442}\u{430}\u{439}\u{441}\u{43a}\u{438}\u{439}"
						),
						["Korean"] = fn6(
							"\u{97e9}\u{8bed}",
							"\u{d55c}\u{ad6d}\u{c5b4}",
							"Coreano",
							"\u{41a}\u{43e}\u{440}\u{435}\u{439}\u{441}\u{43a}\u{438}\u{439}"
						),
						["Spanish"] = fn6(
							"\u{897f}\u{73ed}\u{7259}\u{8bed}",
							"\u{c2a4}\u{d398}\u{c778}\u{c5b4}",
							"Espa\u{f1}ol",
							"\u{418}\u{441}\u{43f}\u{430}\u{43d}\u{441}\u{43a}\u{438}\u{439}"
						),
						["Russian"] = fn6(
							"\u{4fc4}\u{8bed}",
							"\u{b7ec}\u{c2dc}\u{c544}\u{c5b4}",
							"Ruso",
							"\u{420}\u{443}\u{441}\u{441}\u{43a}\u{438}\u{439}"
						),
						["Search.."] = fn6(
							"\u{641c}\u{7d22}..",
							"\u{ac80}\u{c0c9}..",
							"Buscar..",
							"\u{41f}\u{43e}\u{438}\u{441}\u{43a}.."
						),
						["Are you sure?"] = fn6(
							"\u{786e}\u{5b9a}\u{5417}\u{ff1f}",
							"\u{d655}\u{c2e4}\u{d569}\u{b2c8}\u{ae4c}?",
							"\u{bf}Est\u{e1}s seguro?",
							"\u{412}\u{44b} \u{443}\u{432}\u{435}\u{440}\u{435}\u{43d}\u{44b}?"
						),
						["Yes"] = fn6("\u{662f}", "\u{c608}", "S\u{ed}", "\u{414}\u{430}"),
						["No"] = fn6("\u{5426}", "\u{c544}\u{b2c8}\u{c624}", "No", "\u{41d}\u{435}\u{442}"),
					},
				}
				index.Localization = localization
				index.LanguagePreset = "Auto"
				index.LanguageNames = { "Auto", "English", "Chinese", "Korean", "Spanish", "Russian" }
				index.LanguageToCode =
					{ Auto = "Auto", English = "en", Chinese = "zh", Korean = "ko", Spanish = "es", Russian = "ru" }
				index.NormalizeLocaleId = function(arg, arg2)
					if type(arg2) ~= "string" then
						return "en"
					end
					arg2 = string.lower(arg2)
					for k, v3 in { "zh", "ko", "es", "ru" } do
						if string.find(arg2, v3, 1, true) then
							return v3
						end
					end
					return "en"
				end
				index.GetLanguage = function(arg)
					return localization.ForcedLocale or localization.Locale
				end
				index.ShouldTranslate = function(arg, arg2)
					if type(arg2) ~= "string" or arg2 == "" or arg2 == "..." or #arg2 == 1 then
						return false
					end
					if
						string.find(arg2, "rbxassetid:", 1, true)
						or string.find(arg2, "<font", 1, true)
						or string.find(arg2, "<Font", 1, true)
					then
						return false
					end
					return not string.match(arg2, "^%b[]$") and not string.match(arg2, "^[%d%.%-%+%%%s:/]+$")
				end
				index.LookupTranslation = function(arg, arg2)
					local language = index:GetLanguage()
					if type(arg2) ~= "string" or language == "en" then
						return arg2
					end
					local v3 = localization.CustomStrings[language]
					if v3 and v3[arg2] then
						return v3[arg2]
					end
					local v4 = localization.BuiltInStrings[arg2]
					return v4 and v4[language] or nil
				end
				index.Translate = function(arg, arg2)
					if arg ~= index then
						arg2 = arg
					end
					if type(arg2) ~= "string" or arg2 == "" or index:GetLanguage() == "en" then
						return arg2
					end
					if (#arg2 > 10) and string.sub(arg2, -10) == " (Premium)" then
						return (index:LookupTranslation(string.sub(arg2, 1, -11)) or string.sub(arg2, 1, -11))
							.. " ("
							.. (index:LookupTranslation("Premium") or "Premium")
							.. ")"
					end
					local v3 = index:LookupTranslation(arg2)
					local flag = not v3 and string.match(arg2, "%d+")
					if flag then
						v3 = index:LookupTranslation((string.gsub(arg2, "%d+", "%%d", 1)))
						v3 = v3 and string.gsub(v3, "%%d", flag)
					end
					return v3 or arg2
				end
				index.TranslateText = function(arg, arg2)
					return index:ShouldTranslate(arg2) and index:Translate(arg2) or arg2
				end
				index.Localize = function(arg, arg2)
					local str = arg2:IsA("TextBox") and "PlaceholderText" or "Text"
					local tbl10 = { Property = str }
					local setthreadidentity_ = (type(setthreadidentity) == "function" and setthreadidentity)
						or (type(setidentity) == "function" and setidentity)
						or (type(setthreadcontext) == "function" and setthreadcontext)
					local getthreadidentity_ = (type(getthreadidentity) == "function" and getthreadidentity)
						or (type(getidentity) == "function" and getidentity)
						or (type(getthreadcontext) == "function" and getthreadcontext)
					local fn7 = function()
						local n3 = type(getthreadidentity_) == "function" and getthreadidentity_() or 2
						if type(setthreadidentity_) == "function" then
							pcall(setthreadidentity_, 8)
						end
						local ok, result = pcall(function()
							local v3 = arg2[str]
							if v3 == tbl10.Shown then
								return
							end
							tbl10.Source = v3
							tbl10.Shown = index:TranslateText(v3)
							if tbl10.Shown ~= v3 then
								arg2[str] = tbl10.Shown
							end
						end)
						if type(setthreadidentity_) == "function" then
							pcall(setthreadidentity_, n3)
						end
						if
							ok ~= true
							and type(result) == "string"
							and string.find(result, "lacking capability", 1, true) == nil
						then
							warn(result)
						end
					end
					arg2.AutoLocalize = false
					localization.Registry[arg2] = tbl10
					fn7()
					arg2:GetPropertyChangedSignal(str):Connect(fn7)
				end
				index.RefreshTranslations = function(arg)
					local setthreadidentity_ = (type(setthreadidentity) == "function" and setthreadidentity)
						or (type(setidentity) == "function" and setidentity)
						or (type(setthreadcontext) == "function" and setthreadcontext)
					local getthreadidentity_ = (type(getthreadidentity) == "function" and getthreadidentity)
						or (type(getidentity) == "function" and getidentity)
						or (type(getthreadcontext) == "function" and getthreadcontext)
					local n3 = type(getthreadidentity_) == "function" and getthreadidentity_() or 2
					if type(setthreadidentity_) == "function" then
						pcall(setthreadidentity_, 8)
					end
					for k, v3 in localization.Registry do
						pcall(function()
							local v4 = k[v3.Property]
							if v4 ~= v3.Shown then
								v3.Source = v4
							end
							if v3.Source ~= nil then
								v3.Shown = index:TranslateText(v3.Source)
								k[v3.Property] = v3.Shown
							end
						end)
					end
					if type(setthreadidentity_) == "function" then
						pcall(setthreadidentity_, n3)
					end
				end
				index.SetLanguage = function(arg, arg2)
					if arg ~= index then
						arg2 = arg
					end
					localization.ForcedLocale = (arg2 ~= nil and arg2 ~= "Auto") and index:NormalizeLocaleId(arg2) or nil
					index:RefreshTranslations()
				end
				index.ApplyLanguagePreset = function(arg, languagePreset)
					languagePreset = index.LanguageToCode[languagePreset] and languagePreset or "Auto"
					index.LanguagePreset = languagePreset
					writefile(index.Directory .. "/Language.txt", languagePreset)
					index:SetLanguage(index.LanguageToCode[languagePreset])
				end
				index.AddStrings = function(arg, arg2, arg3)
					if type(arg2) ~= "string" or type(arg3) ~= "table" then
						return
					end
					arg2 = index:NormalizeLocaleId(arg2)
					localization.CustomStrings[arg2] = localization.CustomStrings[arg2] or {}
					for k, v3 in arg3 do
						if type(k) == "string" and type(v3) == "string" then
							localization.CustomStrings[arg2][k] = v3
						end
					end
				end
				index.LoadTable = function(arg, arg2)
					if type(arg2) ~= "table" then
						return false
					end
					for k, v3 in arg2 do
						index:AddStrings(k, v3)
					end
					index:RefreshTranslations()
					return true
				end
				index.LoadTranslations = function(arg, arg2)
					local ok, result = pcall(function()
						return Services.HttpService:JSONDecode(offlineDownload(arg2))
					end)
					return ok and index:LoadTable(result) or false
				end
				index.ClearCustomStrings = function(arg)
					localization.CustomStrings = { zh = {}, ko = {}, es = {}, ru = {} }
					index:RefreshTranslations()
				end
				do
					local ok, result = pcall(function()
						return Services.LocalizationService.RobloxLocaleId
					end)
					if ok then
						localization.Locale = index:NormalizeLocaleId(result)
					end
					local str = index.Directory .. "/Language.txt"
					local str2 = isfile(str) and string.match(readfile(str), "^%s*(.-)%s*$") or "Auto"
					index.LanguagePreset = index.LanguageToCode[str2] and str2 or "Auto"
					localization.ForcedLocale = index.LanguagePreset ~= "Auto" and index.LanguageToCode[index.LanguagePreset]
						or nil
				end
				index.DecodeBase64 = function(arg, arg2)
					local str = [[ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/]]
					local tbl10 = {}
					local tbl11 = {}
					local n3, n4 = 0, 0
					for i = 1, 64 do
						tbl10[string.byte(str, i)] = i - 1
					end
					for i = 1, #arg2 do
						local v3 = tbl10[string.byte(arg2, i)]
						if not v3 then
							continue
						end
						n3 = n3 * 64 + v3
						n4 += 6
						if n4 >= 8 then
							n4 -= 8
							tbl11[#tbl11 + 1] = string.char(math.floor(n3 / 2 ^ n4) % 256)
							n3 %= 2 ^ n4
						end
					end
					return table.concat(tbl11)
				end
				index.GetLogoLayers = function(arg)
					local logoLayers = index.LogoLayers
					if logoLayers.Base and logoLayers.Accent then
						return logoLayers
					end
					if not getcustomasset then
						return nil
					end
					local ok = pcall(function()
						for k, v3 in index.LogoFiles do
							local str = index.Directory .. "/Assets/" .. v3.Name
							local v4 = index:DecodeBase64(v3.Data)
							if not isfile(str) or readfile(str) ~= v4 then
								writefile(str, v4)
							end
							logoLayers[k] = getcustomasset(str)
						end
					end)
					if not (ok and logoLayers.Base and logoLayers.Accent) then
						logoLayers.Base, logoLayers.Accent = nil, nil
						return nil
					end
					return logoLayers
				end
				index.ApplyLogo = function(arg, arg2)
					local logoLayers = arg2 == index.Logo and index:GetLogoLayers()
					if not logoLayers then
						return arg
					end
					arg.Instance.Image = logoLayers.Base
					index
						:Create("ImageLabel", {
							Parent = arg.Instance,
							Image = logoLayers.Accent,
							ImageColor3 = preset.Accent,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 1, 0),
						})
						:Themify("Accent", "ImageColor3")
					return arg
				end
				index.Box = function(arg, arg2)
					arg2 = arg2 or {}
					local instance = arg.Instance
					local tbl10 = {}
					tbl10.UICorner = index:Create("UICorner", { Parent = instance, CornerRadius = UDim.new(0, arg2.Corner or 4) })
					if arg2.Gradient ~= false then
						tbl10.UIGradient = index:Create(
							"UIGradient",
							{ Parent = instance, Rotation = arg2.Rotation or 90, Color = arg2.Gradient or tbl6.Element }
						)
					end
					if arg2.Shadow ~= false then
						tbl10.UIShadow = index:Create(
							"UIShadow",
							{ Parent = instance, BlurRadius = UDim.new(0, arg2.Blur or 20), Transparency = arg2.Shadow or 0.86 }
						)
					end
					if arg2.Stroke ~= false then
						tbl10.Stroke = index
							:Create("UIStroke", {
								Parent = instance,
								ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
								BorderOffset = UDim.new(0, -1),
								Color = preset.Outline,
								Transparency = arg2.Stroke or 0.5,
							})
							:Themify("Outline", "Color")
					end
					if arg2.Inline ~= false and arg2.Stroke ~= false then
						tbl10.Inline = index
							:Create("UIStroke", {
								Parent = instance,
								ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
								BorderOffset = UDim.new(0, -2),
								Color = preset.Outline,
								Transparency = 0.88,
							})
							:Themify("Outline", "Color")
					end
					return tbl10
				end
				index.Panel = function(arg, arg2)
					arg2 = arg2 or {}
					local instance = arg.Instance
					local tbl10 = {}
					tbl10.UICorner = index:Create("UICorner", { Parent = instance, CornerRadius = UDim.new(0, arg2.Corner or 6) })
					tbl10.UIGradient = index:Create("UIGradient", { Parent = instance, Rotation = 90, Color = tbl6.Panel })
					tbl10.UIStroke = index
						:Create("UIStroke", {
							Parent = instance,
							ApplyStrokeMode = arg2.Border and Enum.ApplyStrokeMode.Border or Enum.ApplyStrokeMode.Contextual,
							Color = preset.Outline,
							Transparency = 0.5,
						})
						:Themify("Outline", "Color")
					tbl10.UIShadow =
						index:Create("UIShadow", { Parent = instance, BlurRadius = UDim.new(0, 20), Transparency = 0.82 })
					return tbl10
				end
				index.SearchBox = function(arg, arg2)
					local tbl10 = {}
					tbl10.Search = index
						:Create("Frame", {
							Parent = arg.Instance,
							LayoutOrder = arg2.LayoutOrder or 0,
							Size = arg2.Size or udim2(1, 0, 0, 34),
							BackgroundColor3 = preset[arg2.Background or "SectionBackground"],
						})
						:Themify(arg2.Background or "SectionBackground", "BackgroundColor3")
					index:Create("UICorner", { Parent = tbl10.Search.Instance, CornerRadius = UDim.new(0, 4) })
					index:Create("UIListLayout", {
						Parent = tbl10.Search.Instance,
						Padding = UDim.new(0, 10),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					index:Create("UIPadding", { Parent = tbl10.Search.Instance, PaddingLeft = UDim.new(0, 11) })
					tbl10.IconHolder = index:Create(
						"Frame",
						{ Parent = tbl10.Search.Instance, LayoutOrder = 1, BackgroundTransparency = 1, Size = udim2(0, 14, 1, 0) }
					)
					tbl10.Icon = index
						:Create("ImageLabel", {
							Parent = tbl10.IconHolder.Instance,
							Image = tbl5.Search,
							ImageColor3 = preset.Unselected,
							BackgroundTransparency = 1,
							AnchorPoint = vector2(0, 0.5),
							Position = udim2(0, 0, 0.5, 0),
							Size = udim22(14, 14),
						})
						:Themify("Unselected", "ImageColor3")
						:Themify("Accent", "ImageColor3")
					tbl10.Input = index
						:Create("TextBox", {
							Parent = tbl10.Search.Instance,
							LayoutOrder = 2,
							ClearTextOnFocus = false,
							PlaceholderText = arg2.Placeholder or "Search...",
							PlaceholderColor3 = preset.Placeholder,
							Text = "",
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							Size = udim2(0, 0, 1, 0),
							ClipsDescendants = true,
							RichText = false,
						})
						:Themify("Placeholder", "PlaceholderColor3")
					index:Create("UIFlexItem", { Parent = tbl10.Input.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create(
						"UIPadding",
						{ Parent = tbl10.Input.Instance, PaddingBottom = UDim.new(0, 2), PaddingRight = UDim.new(0, 10) }
					)
					index:Create(
						"UIFlexItem",
						{ Parent = tbl10.Search.Instance, FlexMode = arg2.Fill and Enum.UIFlexMode.Fill or Enum.UIFlexMode.None }
					)
					index:Create(
						"UIShadow",
						{ Parent = tbl10.Search.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.82 }
					)
					index
						:Create("UIStroke", {
							Parent = tbl10.Search.Instance,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							BorderOffset = UDim.new(0, -1),
							Color = preset.Outline,
							Transparency = 0.75,
						})
						:Themify("Outline", "Color")
					index:Create("UIGradient", { Parent = tbl10.Search.Instance, Rotation = 90, Color = tbl6.Button })
					local flag = false
					local fn7 = function(arg3)
						tbl10.Icon:Apply({ ImageColor3 = flag and preset.Accent or preset.Unselected }, arg3)
					end
					tbl10.Search:OnClick(function()
						tbl10.Input.Instance:CaptureFocus()
					end)
					index:Connect(tbl10.Input.Instance.Focused, function()
						flag = true
						fn7()
					end)
					index:Connect(tbl10.Input.Instance.FocusLost, function()
						flag = false
						fn7()
					end)
					index:RegisterThemeRefresh(function()
						fn7(true)
					end)
					if arg2.Callback then
						tbl10.Input:OnPropertyChange("Text", function()
							arg2.Callback(tbl10.Input.Instance.Text)
						end)
					end
					return tbl10
				end
				index.AccentBox = function(arg)
					local instance = arg.Instance
					index:Create("UICorner", { Parent = instance, CornerRadius = UDim.new(0, 4) })
					index:Create("UIShadow", { Parent = instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
					index:Create("UIGradient", { Parent = instance, Rotation = 90, Color = tbl6.Fill })
					arg.Glow = index
						:Create(
							"UIShadow",
							{ Parent = instance, BlurRadius = UDim.new(0, 10), Color = preset.Accent, Transparency = 0.85 }
						)
						:Themify("Accent", "Color")
					return arg
				end
				index.CenterContent = function(arg, arg2)
					local fn7 = function()
						local absoluteSize = arg.Instance.AbsoluteSize
						local absoluteSize2 = arg2.Instance.AbsoluteSize
						arg2.Instance.Position = udim22(
							math.ceil((absoluteSize.X - absoluteSize2.X) / 2),
							math.ceil((absoluteSize.Y - absoluteSize2.Y) / 2)
						)
					end
					arg:OnPropertyChange("AbsoluteSize", fn7)
					arg2:OnPropertyChange("AbsoluteSize", fn7)
					fn7()
					return arg
				end
				index.CreateActionButton = function(arg, arg2)
					arg2 = arg2 or {}
					local v3 = index
						:Create("TextButton", {
							Parent = arg.Instance,
							LayoutOrder = arg2.LayoutOrder or 0,
							BackgroundColor3 = arg2.Accent and preset.Accent or preset.OtherBackgrounds,
							Size = arg2.Size or udim2(0, 0, 1, 0),
						})
						:Themify(arg2.Accent and "Accent" or "OtherBackgrounds", "BackgroundColor3")
					if arg2.Accent then
						v3:AccentBox()
						v3.Sweep = index
							:Create("Frame", {
								Parent = v3.Instance,
								BackgroundColor3 = preset.TextColor,
								AnchorPoint = vector2(0.5, 0.5),
								BackgroundTransparency = 1,
								Position = udim2(0.5, 0, 0.5, 0),
								Size = udim2(1, 0, 1, 0),
							})
							:Themify("TextColor", "BackgroundColor3")
						index:Create("UICorner", { Parent = v3.Sweep.Instance, CornerRadius = UDim.new(0, 4) })
					else
						v3.Box = v3:Box()
					end
					v3.Content = index:Create(
						"Frame",
						{ Parent = v3.Instance, BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY }
					)
					index:Create("UIListLayout", {
						Parent = v3.Content.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					index:Create("UIPadding", { Parent = v3.Content.Instance, PaddingRight = UDim.new(0, 1) })
					if arg2.Icon then
						v3.Icon = index
							:Create("ImageLabel", {
								Parent = v3.Content.Instance,
								LayoutOrder = 1,
								Image = index.Icons[arg2.Icon],
								ImageColor3 = preset.TextColor,
								BackgroundTransparency = 1,
								Size = udim22(15, 15),
							})
							:Themify("TextColor", "ImageColor3")
					end
					v3.Title = index
						:Create("TextLabel", {
							Parent = v3.Content.Instance,
							LayoutOrder = 2,
							Text = arg2.Text or "",
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
							RichText = false,
						})
						:Themify("Accent", "TextColor3")
					index:Create("UIPadding", { Parent = v3.Title.Instance, PaddingBottom = UDim.new(0, 1) })
					v3:CenterContent(v3.Content)
					v3.Press = function()
						if arg2.Accent then
							v3.PressIdx = (v3.PressIdx or 0) + 1
							local pressIdx = v3.PressIdx
							if v3.SweepTween then
								v3.SweepTween:Cancel()
							end
							v3.Sweep.Instance.Size = udim2(1, 0, 1, 0)
							v3.Sweep.Instance.BackgroundTransparency = 0.65
							v3.SweepTween = v3.Sweep:Tween(
								{ Size = udim2(0, 0, 1, 0) },
								TweenInfo.new(index.TweeningSpeed * 1.25, index.EasingStyle, Enum.EasingDirection.InOut)
							)
							v3.Glow
								:Tween(
									{ Transparency = 0.55 },
									TweenInfo.new(index.TweeningSpeed * 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
								).Completed
								:Connect(function()
									if v3.PressIdx == pressIdx then
										v3.Glow:Tween({ Transparency = 0.85 })
									end
								end)
							return
						end
						local fill = index:GetFill()
						local instance = v3.Instance
						fill.Title.Instance.Text = v3.Title.Instance.Text
						fill.Title.Instance.Size = udim22(instance.AbsoluteSize.X, instance.AbsoluteSize.Y)
						fill.Frame.Instance.Size = udim2(1, 0, 1, 0)
						fill.Frame.Instance.Parent = instance
						fill.Frame
							:Tween(
								{ Size = udim2(0, 0, 1, 0) },
								TweenInfo.new(index.TweeningSpeed * 1.25, index.EasingStyle, Enum.EasingDirection.InOut)
							).Completed
							:Connect(function()
								if not fill.Frame.Instance.Parent then
									return
								end
								fill.Frame.Instance.Parent = index.Other.Instance
								table.insert(index.FillPool, fill)
							end)
					end
					if arg2.Callback then
						v3:OnClick(function()
							v3.Press()
							arg2.Callback()
						end)
					end
					return v3
				end
				local fn7 = function(arg)
					return {
						X = arg.Position.X.Offset,
						Y = arg.Position.Y.Offset,
						XScale = arg.Position.X.Scale,
						YScale = arg.Position.Y.Scale,
						Width = arg.Size.X.Offset,
						Height = arg.Size.Y.Offset,
						WidthScale = arg.Size.X.Scale,
						HeightScale = arg.Size.Y.Scale,
						AnchorX = arg.AnchorPoint.X,
						AnchorY = arg.AnchorPoint.Y,
					}
				end
				index.CheckLayoutFlag = function(arg, arg2, arg3, arg4)
					tbl8[arg2] = tbl8[arg2] or fn7(arg3)
					index.DefaultMenuLayouts[arg2] = index.DefaultMenuLayouts[arg2] or fn7(arg3)
					if configFlags[arg2] then
						return
					end
					configFlags[arg2] = function(arg5)
						if type(arg5) ~= "table" then
							return
						end
						if arg5.AnchorX and arg5.AnchorY then
							arg3.AnchorPoint = vector2(arg5.AnchorX, arg5.AnchorY)
						end
						if ((arg5.Width or 0) > 0) and ((arg5.Height or 0) > 0) and not (mobile and arg2 == "Menu Position") then
							arg3.Size = UDim2.new(
								arg5.WidthScale or arg3.Size.X.Scale,
								arg5.Width,
								arg5.HeightScale or arg3.Size.Y.Scale,
								arg5.Height
							)
						end
						if arg5.X and arg5.Y then
							local udim23 =
								UDim2.new(arg5.XScale or arg3.Position.X.Scale, arg5.X, arg5.YScale or arg3.Position.Y.Scale, arg5.Y)
							arg3.Position = arg4 and arg4(udim23) or udim23
						end
						tbl8[arg2] = fn7(arg3)
					end
				end
				index.GetOutlineCorner = function(arg, arg2, arg3)
					local uiCorner = arg2:FindFirstChildOfClass("UICorner")
					if uiCorner and arg3 == 0 then
						return uiCorner.CornerRadius
					end
					local n3 = arg2.AbsoluteSize - vector2(arg3 * 2, arg3 * 2)
					for k, v3 in arg2:GetDescendants() do
						if v3:IsA("UICorner") and v3.Parent:IsA("GuiObject") and ((v3.Parent.AbsoluteSize - n3).Magnitude < 2) then
							return v3.CornerRadius
						end
					end
					return uiCorner and uiCorner.CornerRadius or UDim.new(0, 0)
				end
				index.GetOutline = function(arg, parent, arg2, arg3)
					if not index.ResizeOutline then
						index.ResizeOutline =
							index:Create("Frame", { Parent = parent, Visible = false, BackgroundTransparency = 1, ZIndex = 99999 })
						index.ResizeOutlineCorner =
							index:Create("UICorner", { Parent = index.ResizeOutline.Instance, CornerRadius = UDim.new(0, 6) })
						index
							:Create("UIStroke", { Parent = index.ResizeOutline.Instance, Color = preset.Accent, Thickness = 1 })
							:Themify("Accent", "Color")
					end
					index.ResizeOutline.Instance.Parent = parent
					if arg2 then
						index.ResizeOutlineCorner.Instance.CornerRadius = index:GetOutlineCorner(arg2, arg3 or 0)
					end
					return index.ResizeOutline
				end
				index.OutlineInfo = function(arg)
					return TweenInfo.new(index.TweeningSpeed * 0.5, index.EasingStyle, Enum.EasingDirection.Out)
				end
				index.Resizify = function(arg, arg2, arg3)
					local instance = arg.Instance
					arg3 = arg3 or udim22(math.max(50, instance.Size.X.Offset - 100), math.max(50, instance.Size.Y.Offset - 100))
					if arg2 then
						arg:CheckLayoutFlag(arg2, instance)
					end
					local flag = false
					local v3 = nil
					local mouseLocation = nil
					local v4 = nil
					local v5 = nil
					local tbl10 = nil
					local n3 = 4
					local fn8 = function(arg4, arg5)
						return index:Create(
							"TextButton",
							{ Parent = instance, Size = arg5, Position = arg4, BackgroundTransparency = 1, ZIndex = 99999 }
						)
					end
					local tbl11 = {
						{ Button = fn8(udim2(0, 0, 0, 0), udim2(0, n3, 1, 0)), Side = "L" },
						{ Button = fn8(udim2(1, -n3, 0, 0), udim2(0, n3, 1, 0)), Side = "R" },
						{ Button = fn8(udim2(0, 0, 0, 0), udim2(1, 0, 0, n3)), Side = "T" },
						{ Button = fn8(udim2(0, 0, 1, -n3), udim2(1, 0, 0, n3)), Side = "B" },
						{ Button = fn8(udim2(0, 0, 1, -12), udim22(12, 12)), Side = "BL" },
						{ Button = fn8(udim2(1, -12, 1, -12), udim22(12, 12)), Side = "BR" },
						{ Button = fn8(udim2(0, 0, 0, 0), udim22(12, 12)), Side = "TL" },
						{ Button = fn8(udim2(1, -12, 0, 0), udim22(12, 12)), Side = "TR" },
					}
					local fn9 = function()
						return index:GetOutline(instance.Parent, instance, 0).Instance
					end
					local fn10 = function(arg4)
						flag = true
						v3 = arg4
						mouseLocation = Services.UserInputService:GetMouseLocation()
						v4 = vector2(instance.Position.X.Offset, instance.Position.Y.Offset)
						v5 = vector2(instance.Size.X.Offset, instance.Size.Y.Offset)
						tbl10 = nil
						if index.OptimisedResizing then
							local _ = fn9()
							_.Parent = instance.Parent
							_.AnchorPoint = instance.AnchorPoint
							_.Position = instance.Position
							_.Size = instance.Size
							_.Visible = true
						end
					end
					local _ = function()
						flag = false
						v3 = nil
						if index.ResizeOutline then
							index.ResizeOutline.Instance.Visible = false
						end
						if tbl10 then
							instance.Position = tbl10.Position
							instance.Size = tbl10.Size
						end
						if arg2 then
							tbl8[arg2] = fn7(instance)
						end
					end
					for k, v6 in tbl11 do
						v6.Button:OnDrag(nil, function(arg4)
							if not arg4 or index.UiLocked then
								return
							end
							fn10(v6.Side)
						end)
					end
					index:Connect(Services.UserInputService.InputEnded, function(arg4)
						if not flag then
							return
						end
						if
							arg4.UserInputType == Enum.UserInputType.MouseButton1 or arg4.UserInputType == Enum.UserInputType.Touch
						then
							_()
						end
					end)
					index:Connect(Services.RunService.RenderStepped, function()
						if not (flag and v3) then
							return
						end
						local mouseLocation2 = Services.UserInputService:GetMouseLocation()
						local n4 = mouseLocation2.X - mouseLocation.X
						local n5 = mouseLocation2.Y - mouseLocation.Y
						local x, y2 = v4.X, v4.Y
						local x2, y3 = v5.X, v5.Y
						local anchorPoint = instance.AnchorPoint
						if string.find(v3, "L") then
							x = v4.X + n4 * (1 - anchorPoint.X)
							x2 = v5.X - n4
						elseif string.find(v3, "R") then
							x = v4.X + n4 * anchorPoint.X
							x2 = v5.X + n4
						end
						if string.find(v3, "T") then
							y2 = v4.Y + n5 * (1 - anchorPoint.Y)
							y3 = v5.Y - n5
						elseif string.find(v3, "B") then
							y2 = v4.Y + n5 * anchorPoint.Y
							y3 = v5.Y + n5
						end
						if x2 < arg3.X.Offset then
							if string.find(v3, "L") then
								x -= (arg3.X.Offset - x2) * (1 - anchorPoint.X)
							else
								x -= (arg3.X.Offset - x2) * anchorPoint.X
							end
							x2 = arg3.X.Offset
						end
						if y3 < arg3.Y.Offset then
							if string.find(v3, "T") then
								y2 -= (arg3.Y.Offset - y3) * (1 - anchorPoint.Y)
							else
								y2 -= (arg3.Y.Offset - y3) * anchorPoint.Y
							end
							y3 = arg3.Y.Offset
						end
						local v6 = udim2(instance.Position.X.Scale, math.round(x), instance.Position.Y.Scale, math.round(y2))
						local v7 = udim22(math.round(x2), math.round(y3))
						if index.OptimisedResizing then
							if not tbl10 or tbl10.Position ~= v6 or tbl10.Size ~= v7 then
								fn9()
								index.ResizeOutline:Tween({ Position = v6, Size = v7 }, index:OutlineInfo())
							end
							tbl10 = { Position = v6, Size = v7 }
						else
							tbl10 = nil
							instance.Position = v6
							instance.Size = v7
						end
					end)
					return arg
				end
				index.IsPointInside = function(arg, arg2)
					local absolutePosition = arg.Instance.AbsolutePosition
					local absoluteSize = arg.Instance.AbsoluteSize
					return arg2.X >= absolutePosition.X
						and arg2.X <= absolutePosition.X + absoluteSize.X
						and arg2.Y >= absolutePosition.Y
						and arg2.Y <= absolutePosition.Y + absoluteSize.Y
				end
				index.IsDragSnapTargetVisible = function(arg, arg2)
					if not arg2.Parent or not arg2.Visible then
						return false
					end
					if arg2:IsA("CanvasGroup") and (arg2.GroupTransparency >= 1) then
						return false
					end
					if arg2.Parent == index.MenuGroup.Instance and not index.MenuGroup.Instance.Visible then
						return false
					end
					return true
				end
				index.GetDragAbsoluteBounds = function(arg, arg2, arg3)
					local parent = arg2.Parent
					local absolutePosition = parent.AbsolutePosition
					local absoluteSize = parent.AbsoluteSize
					local absoluteSize2 = arg2.AbsoluteSize
					local anchorPoint = arg2.AnchorPoint
					local n3 = absolutePosition.X
						+ absoluteSize.X * arg3.X.Scale
						+ arg3.X.Offset
						- absoluteSize2.X * anchorPoint.X
					local n4 = absolutePosition.Y
						+ absoluteSize.Y * arg3.Y.Scale
						+ arg3.Y.Offset
						- absoluteSize2.Y * anchorPoint.Y
					return vector2(n3, n4), absoluteSize2
				end
				index.PositionFromAbsolute = function(arg, arg2, arg3, arg4, arg5)
					local parent = arg2.Parent
					local absolutePosition = parent.AbsolutePosition
					local absoluteSize = parent.AbsoluteSize
					local absoluteSize2 = arg2.AbsoluteSize
					local anchorPoint = arg2.AnchorPoint
					local n3 = arg3.X - absolutePosition.X - absoluteSize.X * arg4 + absoluteSize2.X * anchorPoint.X
					local n4 = arg3.Y - absolutePosition.Y - absoluteSize.Y * arg5 + absoluteSize2.Y * anchorPoint.Y
					return UDim2.new(arg4, n3, arg5, n4)
				end
				index.EnsureDragSnapLines = function(arg)
					if index.DragSnapLineH then
						return
					end
					index.DragSnapOverlay = index:Create(
						"Frame",
						{
							Parent = index.Overlay.Instance,
							BackgroundTransparency = 1,
							ZIndex = 99998,
							Size = UDim2.fromScale(1, 1),
						}
					)
					local fn8 = function()
						return index
							:Create("Frame", {
								Visible = false,
								Parent = index.DragSnapOverlay.Instance,
								BackgroundColor3 = preset.Accent,
								BackgroundTransparency = 0.35,
								ZIndex = 99999,
							})
							:Themify("Accent", "BackgroundColor3")
					end
					index.DragSnapLineH = fn8()
					index.DragSnapLineV = fn8()
				end
				index.UpdateDragSnapLines = function(arg, arg2)
					index:EnsureDragSnapLines()
					local instance = index.DragSnapLineH.Instance
					local instance2 = index.DragSnapLineV.Instance
					if not arg2 then
						instance.Visible = false
						instance2.Visible = false
						return
					end
					local absolutePosition = instance.Parent.AbsolutePosition
					local viewportSize = currentCamera.ViewportSize
					instance.Visible = arg2.Y ~= nil
					instance2.Visible = arg2.X ~= nil
					if arg2.Y then
						instance.Position = udim22(-absolutePosition.X, arg2.Y - absolutePosition.Y)
						instance.Size = udim22(viewportSize.X, 1)
					end
					if arg2.X then
						instance2.Position = udim22(arg2.X - absolutePosition.X, -absolutePosition.Y)
						instance2.Size = udim22(1, viewportSize.Y)
					end
				end
				index.ApplyDragSnap = function(arg, arg2, arg3)
					local dragSnapThreshold = index.DragSnapThreshold
					local v3 = index.DragSnapTargets[arg2]
					local scale = arg3.X.Scale
					local scale2 = arg3.Y.Scale
					local dragAbsoluteBounds, v4 = index:GetDragAbsoluteBounds(arg2, arg3)
					dragAbsoluteBounds += vector2(v3, v3)
					v4 -= vector2(v3 * 2, v3 * 2)
					local n3 = dragAbsoluteBounds.X + v4.X
					local n4 = dragAbsoluteBounds.Y + v4.Y
					local n5 = dragAbsoluteBounds.X + v4.X * 0.5
					local n6 = dragAbsoluteBounds.Y + v4.Y * 0.5
					local viewportSize = currentCamera.ViewportSize
					local v5, v6
					local v7, v8
					local n7 = dragSnapThreshold + 1
					local n8 = dragSnapThreshold + 1
					local fn8 = function(arg4, arg5, arg6)
						local n9 = math.abs(arg4 - arg5)
						if (n9 <= dragSnapThreshold) and (n9 < n7) then
							n7 = n9
							v5 = arg6
							v7 = arg5
						end
					end
					local fn9 = function(arg4, arg5, arg6)
						local n9 = math.abs(arg4 - arg5)
						if (n9 <= dragSnapThreshold) and (n9 < n8) then
							n8 = n9
							v6 = arg6
							v8 = arg5
						end
					end
					fn8(n5, viewportSize.X * 0.5, viewportSize.X * 0.5 - v4.X * 0.5)
					for k, v9 in index.DragSnapTargets do
						if k ~= arg2 and index:IsDragSnapTargetVisible(k) then
							local n9 = k.AbsolutePosition + vector2(v9, v9)
							local _ = k.AbsoluteSize - vector2(v9 * 2, v9 * 2)
							local n10 = n9.X + _.X
							local n11 = n9.Y + _.Y
							fn8(dragAbsoluteBounds.X, n9.X, n9.X)
							fn8(n3, n10, n10 - v4.X)
							fn8(dragAbsoluteBounds.X, n10, n10)
							fn8(n3, n9.X, n9.X - v4.X)
							fn9(dragAbsoluteBounds.Y, n9.Y, n9.Y)
							fn9(n4, n11, n11 - v4.Y)
							fn9(n4, n9.Y, n9.Y - v4.Y)
							fn9(dragAbsoluteBounds.Y, n11, n11)
						end
					end
					fn9(n6, viewportSize.Y * 0.5, viewportSize.Y * 0.5 - v4.Y * 0.5)
					if not v5 and not v6 then
						return arg3, nil
					end
					return index:PositionFromAbsolute(
						arg2,
						vector2(v5 or dragAbsoluteBounds.X, v6 or dragAbsoluteBounds.Y) - vector2(v3, v3),
						scale,
						scale2
					),
						{ X = v5 and v7 or nil, Y = v6 and v8 or nil }
				end
				index.Draggify = function(arg, arg2, arg3, arg4, arg5)
					local instance = arg.Instance
					local flag = false
					local position = nil
					local v3 = nil
					local v4 = nil
					local v5 = nil
					arg4 = arg4 or 0
					local fn8 = function(arg6)
						if not arg3 then
							return arg6
						end
						local viewportSize = currentCamera.ViewportSize
						local absoluteSize = instance.AbsoluteSize
						local anchorPoint = instance.AnchorPoint
						return UDim2.new(
							arg6.X.Scale,
							math.clamp(
								arg6.X.Offset,
								anchorPoint.X * absoluteSize.X - arg4,
								math.max(
									anchorPoint.X * absoluteSize.X - arg4,
									viewportSize.X - (1 - anchorPoint.X) * absoluteSize.X + arg4
								)
							),
							arg6.Y.Scale,
							math.clamp(
								arg6.Y.Offset,
								anchorPoint.Y * absoluteSize.Y - arg4,
								math.max(
									anchorPoint.Y * absoluteSize.Y - arg4,
									viewportSize.Y - (1 - anchorPoint.Y) * absoluteSize.Y + arg4
								)
							)
						)
					end
					local fn9 = function(arg6)
						local tbl10 = tbl8[arg2] or {}
						return {
							X = arg6.X.Offset,
							Y = arg6.Y.Offset,
							XScale = arg6.X.Scale,
							YScale = arg6.Y.Scale,
							Width = tbl10.Width or instance.Size.X.Offset,
							Height = tbl10.Height or instance.Size.Y.Offset,
							WidthScale = tbl10.WidthScale or instance.Size.X.Scale,
							HeightScale = tbl10.HeightScale or instance.Size.Y.Scale,
							AnchorX = instance.AnchorPoint.X,
							AnchorY = instance.AnchorPoint.Y,
						}
					end
					if arg2 then
						arg:CheckLayoutFlag(arg2, instance, fn8)
					end
					local fn10 = function()
						if not flag then
							return
						end
						flag = false
						position = nil
						v3 = nil
						index:UpdateDragSnapLines(nil)
						index.Dragging = false
						if v5 then
							v5 = nil
							if index.ResizeOutline then
								index.ResizeOutline.Instance.Visible = false
							end
							if v4 then
								arg:Tween({ Position = v4 })
							end
						end
						if arg2 and v4 then
							tbl8[arg2] = fn9(v4)
						end
					end
					local fn11 = function(arg6)
						if not flag then
							return
						end
						local udim23 = UDim2.new(
							instance.Position.X.Scale,
							v3.X + (arg6.Position.X - position.X),
							instance.Position.Y.Scale,
							v3.Y + (arg6.Position.Y - position.Y)
						)
						local v6, v7 = index:ApplyDragSnap(instance, udim23)
						local v8 = fn8(v6)
						index:UpdateDragSnapLines(v7)
						v4 = v8
						if v5 then
							index.ResizeOutline:Tween({ Position = v8 + v5 }, index:OutlineInfo())
						else
							arg:Tween({ Position = v8 })
						end
					end
					local fn12 = function(arg6, arg7)
						if not arg6 then
							fn10()
							return
						end
						if arg.Shown == false or index.UiLocked then
							return
						end
						if index.Dragging then
							return
						end
						flag = true
						index.Dragging = true
						position = arg7.Position
						v3 = vector2(instance.Position.X.Offset, instance.Position.Y.Offset)
						if not (index.OptimisedDragging and instance.Parent) then
							return
						end
						local value = rawget(arg, "OutlineTarget")
						local anchorPoint = instance.AnchorPoint
						local instance2
						if value then
							value = value.Instance
							local n3 = (value.AbsolutePosition + anchorPoint * value.AbsoluteSize)
								- (instance.AbsolutePosition + anchorPoint * instance.AbsoluteSize)
							instance2 = index:GetOutline(instance.Parent, value, 0).Instance
							v5 = udim22(math.round(n3.X), math.round(n3.Y))
							instance2.Size = udim22(math.round(value.AbsoluteSize.X), math.round(value.AbsoluteSize.Y))
						else
							instance2 = index:GetOutline(instance.Parent, instance, arg4).Instance
							v5 = udim22(math.round(arg4 * (1 - 2 * anchorPoint.X)), math.round(arg4 * (1 - 2 * anchorPoint.Y)))
							instance2.Size =
								udim22(math.round(instance.AbsoluteSize.X - arg4 * 2), math.round(instance.AbsoluteSize.Y - arg4 * 2))
						end
						instance2.AnchorPoint = anchorPoint
						instance2.Position = instance.Position + v5
						instance2.Visible = true
					end
					index.DragSnapTargets[instance] = arg4
					local v6 = arg5 or arg
					v6:OnDrag(fn11, fn12)
					return arg
				end
				index.ClampToScreen = function(arg)
					local instance = arg.Instance
					local viewportSize = currentCamera.ViewportSize
					local v3 = udim22(
						math.clamp(instance.Position.X.Offset, 0, math.max(0, viewportSize.X - instance.Size.X.Offset)),
						math.clamp(instance.Position.Y.Offset, 0, math.max(0, viewportSize.Y - instance.Size.Y.Offset))
					)
					if instance.Position ~= v3 then
						instance.Position = v3
					end
				end
				index.OnClick = function(arg, arg2)
					if mobile then
						return arg:OnTap(arg2)
					end
					index:Connect(arg.Instance.InputBegan, function(arg3)
						if
							arg3.UserInputType == Enum.UserInputType.MouseButton1 or arg3.UserInputType == Enum.UserInputType.Touch
						then
							arg2()
						end
					end)
					return arg
				end
				index.OnTap = function(arg, arg2)
					if not mobile then
						return arg:OnClick(arg2)
					end
					if not index.Taps then
						index.Taps = {}
						index:Connect(Services.UserInputService.InputEnded, function(arg3)
							if
								#index.Taps == 0
								or (
									arg3.UserInputType ~= Enum.UserInputType.MouseButton1
									and arg3.UserInputType ~= Enum.UserInputType.Touch
								)
							then
								return
							end
							local taps = index.Taps
							local v3 = vector2(arg3.Position.X, arg3.Position.Y)
							index.Taps = {}
							for k, v4 in taps do
								if ((v3 - v4.Start).Magnitude <= 10) and v4.Object:IsPointInside(v3) then
									task.spawn(fn4, v4.Callback)
								end
							end
						end)
					end
					index:Connect(arg.Instance.InputBegan, function(arg3)
						if
							arg3.UserInputType == Enum.UserInputType.MouseButton1 or arg3.UserInputType == Enum.UserInputType.Touch
						then
							table.insert(
								index.Taps,
								{ Object = arg, Start = vector2(arg3.Position.X, arg3.Position.Y), Callback = arg2 }
							)
						end
					end)
					return arg
				end
				index.OnSwipe = function(arg, arg2, arg3, arg4)
					local v3, v4, flag
					local tbl10 = {}
					local fn8 = function()
						for k, v5 in tbl10 do
							v5.ScrollingEnabled = true
						end
						table.clear(tbl10)
						v3, v4, flag = nil, nil, nil
					end
					local fn9 = function(arg5)
						if
							arg5.UserInputType ~= Enum.UserInputType.MouseButton1 and arg5.UserInputType ~= Enum.UserInputType.Touch
						then
							return
						end
						local v5 = vector2(arg5.Position.X, arg5.Position.Y)
						if v4 or arg4(v5) then
							return
						end
						v3, v4 = arg5, v5
					end
					index:Connect(arg.Instance.InputBegan, fn9)
					index:Connect(arg2.Instance.InputBegan, fn9)
					index:Connect(Services.UserInputService.InputChanged, function(arg5)
						if not v4 or (arg5 ~= v3 and arg5.UserInputType ~= Enum.UserInputType.MouseMovement) then
							return
						end
						if not flag then
							local n3 = vector2(arg5.Position.X, arg5.Position.Y) - v4
							if math.max(math.abs(n3.X), math.abs(n3.Y)) < 6 then
								return
							end
							if math.abs(n3.Y) >= math.abs(n3.X) then
								fn8()
								return
							end
							flag = true
							local parent = arg.Instance.Parent
							while parent and parent:IsA("GuiObject") do
								if parent:IsA("ScrollingFrame") and parent.ScrollingEnabled then
									parent.ScrollingEnabled = false
									table.insert(tbl10, parent)
								end
								parent = parent.Parent
							end
						end
						arg3(arg5)
					end)
					index:Connect(Services.UserInputService.InputEnded, function(arg5)
						if not v4 or (arg5 ~= v3 and arg5.UserInputType ~= Enum.UserInputType.MouseButton1) then
							return
						end
						local flag2 = not flag
						fn8()
						if flag2 then
							arg3(arg5, true)
						end
					end)
					return arg
				end
				index.OnRightClick = function(arg, arg2)
					index:Connect(arg.Instance.InputBegan, function(arg3)
						if arg3.UserInputType == Enum.UserInputType.MouseButton2 then
							arg2()
						end
					end)
					return arg
				end
				index.OnHover = function(arg, arg2, arg3)
					index:Connect(arg.Instance.MouseEnter, arg2)
					index:Connect(arg.Instance.MouseLeave, arg3)
					return arg
				end
				index.OnDrag = function(arg, arg2, arg3)
					arg3 = arg3 or function() end
					arg2 = arg2 or function() end
					local flag = false
					local connection
					local connection2
					index:Connect(arg.Instance.InputBegan, function(arg4)
						if flag then
							return
						end
						local userInputType = arg4.UserInputType
						if userInputType ~= Enum.UserInputType.MouseButton1 and userInputType ~= Enum.UserInputType.Touch then
							return
						end
						flag = true
						arg3(true, arg4)
						connection = Services.UserInputService.InputChanged:Connect(function(input)
							local userInputType2 = input.UserInputType
							if userInputType2 == Enum.UserInputType.MouseMovement or userInputType2 == Enum.UserInputType.Touch then
								arg2(input)
							end
						end)
						connection2 = Services.UserInputService.InputEnded:Connect(function(input)
							local userInputType2 = input.UserInputType
							if userInputType2 ~= Enum.UserInputType.MouseButton1 and userInputType2 ~= Enum.UserInputType.Touch then
								return
							end
							flag = false
							connection:Disconnect()
							connection2:Disconnect()
							index.Drags[connection] = nil
							index.Drags[connection2] = nil
							arg3(false, input)
						end)
						index.Drags[connection] = true
						index.Drags[connection2] = true
					end)
					return arg
				end
				index.Reparent = function(arg, arg2)
					index:Connect(arg.Instance:GetPropertyChangedSignal("Visible"), function()
						arg.Instance.Parent = arg.Instance.Visible and arg2 or index.Other.Instance
					end)
					return arg
				end
				index.OnPropertyChange = function(arg, arg2, arg3)
					index:Connect(arg.Instance:GetPropertyChangedSignal(arg2), arg3)
					return arg
				end
				index.Spread = function(arg, arg2, arg3)
					local instance = arg.Instance
					local flag = false
					local updateSpread = function()
						if flag then
							return
						end
						flag = true
						local tbl10 = {}
						for k, v3 in instance:GetChildren() do
							if v3:IsA("GuiObject") and v3.Visible then
								tbl10[#tbl10 + 1] = v3
							end
						end
						if #tbl10 > 0 then
							table.sort(tbl10, function(arg4, arg5)
								return arg4.LayoutOrder < arg5.LayoutOrder
							end)
							local flag2 = arg3 ~= nil and arg3(instance.AbsoluteSize.X)
							if arg3 then
								instance:FindFirstChildOfClass("UIListLayout").FillDirection = flag2 and Enum.FillDirection.Vertical
									or Enum.FillDirection.Horizontal
							end
							if flag2 then
								for k, v3 in tbl10 do
									v3.Size = udim2(0, math.floor(instance.AbsoluteSize.X), v3.Size.Y.Scale, v3.Size.Y.Offset)
								end
								flag = false
								return
							end
							local n3 = math.max(math.floor(instance.AbsoluteSize.X) - arg2 * (#tbl10 - 1), 0)
							local n4 = math.floor(n3 / #tbl10)
							local n5 = n3 - n4 * #tbl10
							for k, v3 in tbl10 do
								v3.Size = udim2(0, n4 + (k <= n5 and 1 or 0), v3.Size.Y.Scale, v3.Size.Y.Offset)
							end
						end
						flag = false
					end
					local fn8 = function(arg4)
						if arg4:IsA("GuiObject") then
							index:Connect(arg4:GetPropertyChangedSignal("Visible"), updateSpread)
						end
						updateSpread()
					end
					for k, v3 in instance:GetChildren() do
						fn8(v3)
					end
					index:Connect(instance.ChildAdded, fn8)
					arg.UpdateSpread = updateSpread
					return arg:OnPropertyChange("AbsoluteSize", updateSpread)
				end
			end
			do
				local function fn6(arg)
					return setmetatable({
						Completed = {
							Connect = function(arg2, arg3)
								return arg.Completed:Connect(function(...)
									fn4(arg3, ...)
								end)
							end,
							Once = function(arg2, arg3)
								return arg.Completed:Once(function(...)
									fn4(arg3, ...)
								end)
							end,
							Wait = function(arg2)
								return arg.Completed:Wait()
							end,
						},
					}, {
						__index = function(arg2, arg3)
							local v3 = arg[arg3]
							if type(v3) == "function" then
								return function(arg4, ...)
									return v3(arg, ...)
								end
							end
							return v3
						end,
						__newindex = function(arg2, arg3, arg4)
							arg[arg3] = arg4
						end,
					})
				end
				index.Tween = function(arg, arg2, arg3)
					local v3, v4 = fn4(function()
						local tween = Services.TweenService:Create(
							arg.Instance,
							arg3 or TweenInfo.new(index.TweeningSpeed, index.EasingStyle, Enum.EasingDirection.Out, 0, false, 0),
							arg2
						)
						tween:Play()
						return tween
					end)
					if v3 ~= true then
						warn("[kitty-ui] tween: " .. tostring(v4))
						return nil
					end
					return fn6(v4)
				end
				index.Apply = function(arg, arg2, arg3)
					if arg.ApplyTween then
						arg.ApplyTween:Cancel()
						arg.ApplyTween = nil
					end
					if not arg3 then
						arg.ApplyTween = arg:Tween(arg2)
						return
					end
					for k, v3 in arg2 do
						arg.Instance[k] = v3
					end
				end
				index.Fade = function(arg, shown, arg2)
					arg.Shown = shown
					if shown or arg.KeepVisible then
						arg.Instance.Visible = true
					end
					if arg.FadeTween then
						arg.FadeTween:Cancel()
						arg.FadeTween = nil
					end
					if arg2 then
						arg.Instance.GroupTransparency = shown and 0 or 1
						arg.Instance.Visible = shown or arg.KeepVisible == true
						return
					end
					arg.FadeTween = arg:Tween(
						{ GroupTransparency = shown and 0 or 1 },
						TweenInfo.new(
							index.TweeningSpeed,
							index.EasingStyle,
							shown and Enum.EasingDirection.Out or Enum.EasingDirection.In
						)
					)
					arg.FadeTween.Completed:Connect(function(playbackState)
						if playbackState == Enum.PlaybackState.Completed and not arg.Shown and not arg.KeepVisible then
							arg.Instance.Visible = false
						end
					end)
				end
				local tbl10 = {
					Frame = { "BackgroundTransparency" },
					ScrollingFrame = { "BackgroundTransparency", "ScrollBarImageTransparency" },
					TextLabel = { "BackgroundTransparency", "TextTransparency" },
					TextButton = { "BackgroundTransparency", "TextTransparency" },
					TextBox = { "BackgroundTransparency", "TextTransparency" },
					ImageLabel = { "BackgroundTransparency", "ImageTransparency" },
					ImageButton = { "BackgroundTransparency", "ImageTransparency" },
					UIStroke = { "Transparency" },
					UIShadow = { "Transparency" },
				}
				index.FadeFrame = function(arg, arg2, arg3)
					local fadeState = arg.FadeState
					if not fadeState then
						fadeState =
							{ Objects = setmetatable({}, { __mode = "k" }), Alpha = arg2 and 1 or 0, Tracking = false, Id = 0 }
						fadeState.Value = index:Create("NumberValue", { Parent = arg.Instance, Value = fadeState.Alpha })
						fadeState.Render = function(alpha)
							fadeState.Alpha = alpha
							for k, v3 in fadeState.Objects do
								for k2, v4 in v3 do
									local v5 = k[k2]
									if v5 ~= v4.Last then
										v4.Base = v5
									end
									k[k2] = v4.Base + (1 - v4.Base) * alpha
									v4.Last = k[k2]
								end
							end
						end
						fadeState.Track = function(arg4)
							local v3 = tbl10[arg4.ClassName]
							if not v3 or fadeState.Objects[arg4] then
								return
							end
							local tbl11 = {}
							for k, v4 in v3 do
								local v5 = arg4[v4]
								arg4[v4] = v5 + (1 - v5) * fadeState.Alpha
								tbl11[v4] = { Base = v5, Last = arg4[v4] }
							end
							fadeState.Objects[arg4] = tbl11
						end
						arg.Instance.DescendantAdded:Connect(function(descendant)
							if fadeState.Tracking then
								fadeState.Track(descendant)
							end
						end)
						fadeState.Value.Instance.Changed:Connect(function()
							if fadeState.Tracking then
								fadeState.Render(fadeState.Value.Instance.Value)
							end
						end)
						arg.FadeState = fadeState
					end
					fadeState.Id += 1
					local id = fadeState.Id
					local value = arg2 and 0 or 1
					if fadeState.Tween then
						fadeState.Tween:Cancel()
						fadeState.Tween = nil
					end
					if not fadeState.Tracking then
						fadeState.Tracking = true
						for k, v3 in arg.Instance:GetDescendants() do
							fadeState.Track(v3)
						end
					end
					if arg2 then
						arg.Instance.Visible = true
					end
					local fn7 = function()
						fadeState.Render(value)
						if arg2 then
							fadeState.Tracking = false
							table.clear(fadeState.Objects)
						else
							arg.Instance.Visible = false
						end
					end
					if arg3 then
						fadeState.Value.Instance.Value = value
						fn7()
						return
					end
					fadeState.Tween = fadeState.Value:Tween(
						{ Value = value },
						TweenInfo.new(
							index.TweeningSpeed,
							index.EasingStyle,
							arg2 and Enum.EasingDirection.Out or Enum.EasingDirection.In
						)
					)
					fadeState.Tween.Completed:Connect(function(playbackState)
						if playbackState == Enum.PlaybackState.Completed and fadeState.Id == id then
							fn7()
						end
					end)
					return fadeState.Tween
				end
				index.Swipe = function(arg, arg2)
					local holder = arg.Holder
					local pad = arg.Pad or 20
					arg.SwipeIdx = (arg.SwipeIdx or 0) + 1
					arg.Swiping = true
					local swipeIdx = arg.SwipeIdx
					local fn7 = function()
						if arg.SwipeIdx ~= swipeIdx then
							return
						end
						if arg2 and arg.Place then
							arg.Place()
						end
						local absoluteSize = arg.Popup.Instance.AbsoluteSize
						holder.Instance.Size = udim22(absoluteSize.X + pad * 2, holder.Instance.Size.Y.Offset)
						holder
							:Tween({ Size = udim22(absoluteSize.X + pad * 2, arg2 and absoluteSize.Y + pad * 2 or 0) }).Completed
							:Connect(function()
								if arg.SwipeIdx ~= swipeIdx then
									return
								end
								arg.Swiping = false
								if not arg2 then
									holder.Instance.Visible = false
								end
							end)
					end
					if arg2 then
						if not holder.Instance.Visible then
							holder.Instance.Size = udim22(holder.Instance.Size.X.Offset, 0)
							holder.Instance.Visible = true
						end
						task.defer(fn7)
					else
						fn7()
					end
				end
				index.FitPopup = function(arg)
					if not arg.Open or arg.Swiping then
						return
					end
					local pad = arg.Pad or 20
					local absoluteSize = arg.Popup.Instance.AbsoluteSize
					arg.Holder.Instance.Size = udim22(absoluteSize.X + pad * 2, absoluteSize.Y + pad * 2)
				end
				index.PlacePopup = function(arg, arg2, arg3)
					local pad = arg.Pad or 20
					local viewportSize = currentCamera.ViewportSize
					local absoluteSize = arg.Popup.Instance.AbsoluteSize
					local absolutePosition = arg2.AbsolutePosition
					local absoluteSize2 = arg2.AbsoluteSize
					local n3 = math.clamp(absolutePosition.X, 4, math.max(4, viewportSize.X - absoluteSize.X - 4))
					local n4 = absolutePosition.Y + absoluteSize2.Y + y + (arg3 or 6)
					if n4 + absoluteSize.Y > viewportSize.Y - 4 then
						n4 = math.max(4, absolutePosition.Y + y - (arg3 or 6) - absoluteSize.Y)
					end
					arg.Holder.Instance.Position = udim22(n3 - pad, n4 - pad)
				end
				index.SetExpanded = function(arg, visible, arg2)
					local instance = arg.Instance
					arg.ExpandIdx = (arg.ExpandIdx or 0) + 1
					local expandIdx = arg.ExpandIdx
					local fn7 = function()
						instance.Visible = visible
						instance.ClipsDescendants = false
						instance.AutomaticSize = visible and Enum.AutomaticSize.Y or Enum.AutomaticSize.None
						instance.Size = udim2(1, 0, 0, 0)
					end
					if arg2 then
						fn7()
						return
					end
					local y2 = instance.AbsoluteSize.Y
					instance.AutomaticSize = Enum.AutomaticSize.None
					instance.ClipsDescendants = true
					instance.Size = udim2(1, 0, 0, instance.Visible and y2 or (visible and 1 or 0))
					instance.Visible = true
					task.spawn(function()
						Services.RunService.Heartbeat:Wait()
						if arg.ExpandIdx ~= expandIdx then
							return
						end
						arg
							:Tween({ Size = udim2(1, 0, 0, visible and arg.Content.AbsoluteSize.Y or 0) }).Completed
							:Connect(function()
								if arg.ExpandIdx == expandIdx then
									fn7()
								end
							end)
					end)
				end
				index.CreateRoller = function(arg, arg2)
					arg2 = arg2 or {}
					local obj = setmetatable({
						Items = {},
						Value = "",
						Height = arg2.Height or arg2.TextSize or 15,
						TextSize = arg2.TextSize or 15,
						Theme = arg2.Theme or "TextColor",
					}, index)
					local items = obj.Items
					local fn7 = function()
						return math.max(obj.Height + index.FontSizeOffset, 1)
					end
					items.Holder = index:Create("Frame", {
						Parent = arg.Instance,
						LayoutOrder = arg2.LayoutOrder or 0,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.X,
						Size = udim2(0, 0, 0, fn7()),
					})
					index:Create("UIListLayout", {
						Parent = items.Holder.Instance,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.Static = index
						:Create("TextLabel", {
							Parent = items.Holder.Instance,
							LayoutOrder = 1,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
							Text = "",
							TextSize = obj.TextSize,
							TextColor3 = preset[obj.Theme],
							RichText = false,
						})
						:Themify(obj.Theme, "TextColor3")
					items.Slot = index:Create(
						"Frame",
						{
							Parent = items.Holder.Instance,
							LayoutOrder = 2,
							BackgroundTransparency = 1,
							Size = udim2(0, 0, 0, fn7()),
						}
					)
					obj.GetWidth = function()
						return items.Static.Instance.TextBounds.X + (obj.Current and obj.Current.Instance.TextBounds.X or 0)
					end
					obj.Refit = function()
						items.Holder.Instance.Size = udim2(0, 0, 0, fn7())
						if obj.Current then
							items.Slot.Instance.Size = udim2(0, obj.Current.Instance.TextBounds.X, 0, fn7())
						end
					end
					index:OnFontChanged(function()
						Services.RunService.RenderStepped:Wait()
						obj.Refit()
					end)
					if arg2.Shadow then
						index:Create(
							"UIShadow",
							{ Parent = items.Static.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
						)
					end
					local n3 = math.floor((obj.Height - obj.TextSize) / 2)
					local fn8 = function(arg3)
						local v3 = index
							:Create("TextLabel", {
								Parent = items.Slot.Instance,
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 1, 0),
								Text = arg3,
								TextSize = obj.TextSize,
								TextColor3 = preset[obj.Theme],
								TextXAlignment = Enum.TextXAlignment.Left,
								TextYAlignment = Enum.TextYAlignment.Top,
								RichText = false,
							})
							:Themify(obj.Theme, "TextColor3")
						v3.Padding = index:Create("UIPadding", { Parent = v3.Instance, PaddingTop = UDim.new(0, n3) })
						v3:OnPropertyChange("TextBounds", function()
							if obj.Current == v3 then
								items.Slot:Tween({ Size = udim2(0, v3.Instance.TextBounds.X, 0, fn7()) })
							end
						end)
						return v3
					end
					obj.Set = function(value, arg3, arg4)
						value = tostring(value)
						local value2 = obj.Value
						if value == value2 and obj.Current then
							return
						end
						local v3 = index:SplitText(value2)
						local v4 = index:SplitText(value)
						local n4 = 0
						while n4 < #v3 and n4 < #v4 and v3[n4 + 1] == v4[n4 + 1] do
							n4 += 1
						end
						if not arg3 then
							local num = tonumber((string.gsub(value2, "[^%d%.%-]", "")))
							local num2 = tonumber((string.gsub(value, "[^%d%.%-]", "")))
							if num and num2 and num ~= num2 then
								arg3 = num2 > num and 1 or -1
							else
								arg3 = #v4 >= #v3 and 1 or -1
							end
						end
						obj.Value = value
						local text = table.concat(v4, "", 1, n4)
						local text2 = table.concat(v3, "", n4 + 1)
						local str = table.concat(v4, "", n4 + 1)
						local n5 = math.floor(obj.TextSize * 0.9)
						local tweenInfo = TweenInfo.new(index.TweeningSpeed * 0.75, index.EasingStyle, Enum.EasingDirection.Out)
						items.Static.Instance.Text = text
						if obj.Current then
							local current = obj.Current
							current.Instance.Text = text2
							if arg4 then
								current.Instance:Destroy()
							else
								current:Tween({ TextTransparency = 1 }, tweenInfo)
								current.Padding
									:Tween({ PaddingTop = UDim.new(0, n3 + n5 * arg3) }, tweenInfo).Completed
									:Connect(function()
										current.Instance:Destroy()
									end)
							end
						end
						local v5 = fn8(str)
						obj.Current = v5
						if arg4 then
							items.Slot.Instance.Size = udim2(0, v5.Instance.TextBounds.X, 0, fn7())
						else
							v5.Padding.Instance.PaddingTop = UDim.new(0, n3 - n5 * arg3)
							v5.Instance.TextTransparency = 1
							v5:Tween({ TextTransparency = 0 }, tweenInfo)
							v5.Padding:Tween({ PaddingTop = UDim.new(0, n3) }, tweenInfo)
							items.Slot:Tween({ Size = udim2(0, v5.Instance.TextBounds.X, 0, fn7()) }, tweenInfo)
						end
					end
					obj.SetTheme = function(theme)
						obj.Theme = theme
						for k, v3 in { items.Static, obj.Current } do
							if v3 then
								v3:Apply({ TextColor3 = preset[theme] })
							end
						end
					end
					index:RegisterThemeRefresh(function()
						for k, v3 in { items.Static, obj.Current } do
							if v3 then
								v3.Instance.TextColor3 = preset[obj.Theme]
							end
						end
					end)
					obj.Set(arg2.Text or "", 1, true)
					return obj
				end
			end
			do
				index.GetConfigPath = function(arg, arg2)
					return string.format("%s/Configs/%s.cfg", arg.Directory, arg:DoPathParts(arg2))
				end
				index.GetConfigTable = function(arg)
					local tbl10 = {}
					for k, v3 in tbl8 do
						local kind = typeof(v3)
						if type(k) ~= "string" or string.find(k, "ignore") then
							continue
						end
						if kind ~= "table" and kind ~= "string" and kind ~= "number" and kind ~= "boolean" then
							continue
						end
						if kind == "table" and v3.Key then
							tbl10[k] = { Active = v3.Active, Mode = v3.Mode, Key = tostring(v3.Key), ShowInList = v3.ShowInList }
						elseif kind == "table" and v3.Transparency and v3.Color then
							tbl10[k] = { Transparency = v3.Transparency, Color = v3.Color:ToHex(), Animation = v3.Animation }
						else
							tbl10[k] = v3
						end
					end
					tbl10["Toggle Binds"] = index:GetToggleBinds()
					return tbl10
				end
				index.LoadConfig = function(arg, arg2)
					local data = type(arg2) == "table" and arg2 or Services.HttpService:JSONDecode(arg2)
					index.LoadingConfig = true
					local open = index.CurrentWindow and index.CurrentWindow.Open
					fn4(function()
						for k, v3 in data do
							if string.sub(k, 1, 1) == "_" or string.find(k, "ignore") then
								continue
							end
							local v4 = configFlags[k]
							if v4 then
								if type(v3) ~= "table" and tbl8[k] == v3 then
									continue
								end
								local flag = true
								local result
								if type(v3) == "table" and v3.Transparency ~= nil and v3.Color then
									flag, result = pcall(v4, Color3.fromHex(v3.Color), v3.Transparency, v3.Animation or "None")
								else
									flag, result = pcall(v4, v3)
								end
								if flag ~= true then
									local str = tostring(result)
									if string.find(str, "lacking capability", 1, true) == nil then
										warn("[kitty-ui] config flag " .. tostring(k) .. ": " .. str)
									end
								end
							elseif type(v3) ~= "table" or arg:IsLayoutFlagValue(v3) then
								tbl8[k] = v3
							end
						end
						arg:RefreshChangingTheme()
						if not open then
							return
						end
						local menuBindKeypicker = index.CurrentWindow.MenuBindKeypicker
						index.CurrentWindow:SetMenuVisible(true)
						if menuBindKeypicker then
							menuBindKeypicker.Active = true
							tbl8["Menu Bind"] = {
								Mode = menuBindKeypicker.Mode,
								Key = menuBindKeypicker.Key,
								Active = true,
								ShowInList = menuBindKeypicker.ShowInList,
							}
						end
					end)
					index.LoadingConfig = false
				end
				index.DeleteConfig = function(arg, arg2)
					local configPath = arg:GetConfigPath(arg2)
					if not isfile(configPath) then
						index:Notify({ Title = "Config not found", Description = arg:DoPathParts(arg2), Duration = 2 })
						return false
					end
					delfile(configPath)
					index:Notify({
						Title = "Config Deleted",
						Description = "Deleted config '" .. arg:DoPathParts(arg2) .. "'",
						Duration = 2,
					})
					return true
				end
				index.SaveConfig = function(arg, arg2)
					arg2 = arg:DoPathParts(arg2)
					local configTable = arg:GetConfigTable()
					configTable._author = localPlayer and localPlayer.Name or "Unknown"
					configTable._date = os.date("%d/%m/%Y %H:%M")
					writefile(arg:GetConfigPath(arg2), Services.HttpService:JSONEncode(configTable))
					arg:Notify({ Title = "Config Saved", Description = "Saved config '" .. arg2 .. "'", Duration = 2 })
					if tbl8["Auto Load Config"] then
						arg:SetAutoloadName(arg2)
					end
					return arg2
				end
				index.UpdateConfigs = function(arg)
					arg.Configs = {}
					for k, v3 in listfiles(arg.Directory .. "/Configs") do
						local v4 = string.match(v3, "([^/\\]+)%.cfg$")
						if v4 then
							arg.Configs[v4] = true
						end
					end
				end
				index.UpdateConfigList = function(arg)
					index:UpdateConfigs()
					local tbl10 = {}
					for k in index.Configs do
						tbl10[#tbl10 + 1] = k
					end
					table.sort(tbl10)
					arg.SetValues(tbl10)
				end
				index.GetLuaPath = function(arg, arg2)
					return string.format("%s/Luas/%s.lua", arg.Directory, arg:DoPathParts(arg2))
				end
				index.SaveLua = function(arg, arg2, arg3)
					arg2 = arg:DoPathParts(arg2)
					writefile(arg:GetLuaPath(arg2), arg3 or "")
					arg:Notify({ Title = "Lua Saved", Description = "Saved lua '" .. arg2 .. "'", Duration = 2 })
					return arg2
				end
				index.DeleteLua = function(arg, arg2)
					local luaPath = arg:GetLuaPath(arg2)
					if not isfile(luaPath) then
						arg:Notify({ Title = "Lua not found", Description = arg:DoPathParts(arg2), Duration = 2 })
						return false
					end
					delfile(luaPath)
					arg.LoadedLuas[arg:DoPathParts(arg2)] = nil
					arg:SetLuaAutoload(arg2, false)
					arg:Notify({
						Title = "Lua Deleted",
						Description = "Deleted lua '" .. arg:DoPathParts(arg2) .. "'",
						Duration = 2,
					})
					return true
				end
				index.UpdateLuaList = function(arg)
					local tbl10 = {}
					for k, v3 in listfiles(index.Directory .. "/Luas") do
						local v4 = string.match(v3, "([^/\\]+)%.lua$")
						if v4 then
							tbl10[#tbl10 + 1] = v4
						end
					end
					table.sort(tbl10)
					arg.SetValues(tbl10)
				end
				index.GetLuaAutoloads = function(arg)
					local tbl10 = {}
					local str = arg.Directory .. "/LuaAutoload.txt"
					if isfile(str) then
						for match in string.gmatch(readfile(str), "[^\r\n]+") do
							tbl10[match] = true
						end
					end
					return tbl10
				end
				index.SetLuaAutoload = function(arg, arg2, arg3)
					local luaAutoloads = arg:GetLuaAutoloads()
					local tbl10 = {}
					luaAutoloads[arg:DoPathParts(arg2)] = arg3 == true or nil
					for k in luaAutoloads do
						tbl10[#tbl10 + 1] = k
					end
					table.sort(tbl10)
					writefile(arg.Directory .. "/LuaAutoload.txt", table.concat(tbl10, "\n"))
					arg:RefreshListStatus()
				end
				index.GetLuaElements = function(arg, arg2)
					local luaElements = index.LuaElements
					if not luaElements then
						return nil
					end
					index.LuaGroups = index.LuaGroups or {}
					local v3 = index.LuaGroups[arg2]
					local layoutOrder
					if v3 then
						local instance = v3.Items.Elements.Instance
						local searchElements = index.CurrentWindow and index.CurrentWindow.SearchElements or {}
						layoutOrder = instance.LayoutOrder
						for i = #searchElements, 1, -1 do
							local v4 = tbl7.Records[searchElements[i]]
							local object = not (v4 and not v4.Built) and searchElements[i].Items and searchElements[i].Items.Object
							if object and object.Instance:IsDescendantOf(instance) then
								table.remove(searchElements, i)
							end
						end
						instance:Destroy()
					else
						index.LuaGroupOrder = (index.LuaGroupOrder or 0) + 1
						layoutOrder = index.LuaGroupOrder
					end
					local obj = setmetatable(
						{ Items = {}, Padding = luaElements.Padding, Tab = luaElements.Tab, Section = luaElements },
						index
					)
					local elements = luaElements.Items.Elements:CreateElements({
						LayoutOrder = layoutOrder,
						Padding = luaElements.Padding,
					}).Items.Elements
					tbl7.Containers[elements.Instance] = nil
					elements.Instance.Visible = false
					obj.Items.Elements = elements
					index.LuaGroups[arg2] = obj
					index:Connect(elements.Instance.ChildAdded, function(arg3)
						if arg3:IsA("GuiObject") then
							elements.Instance.Visible = true
						end
					end)
					return obj
				end
				index.ExecuteLua = function(arg, arg2, arg3, arg4)
					local str = arg3 and arg:DoPathParts(arg3) or "Executor"
					local v3, v4 = offlineLoad(arg2, "=" .. str)
					if not v3 then
						arg:Notify({ Title = "Lua Error", Description = tostring(v4), Duration = 4 })
						return false
					end
					if arg3 then
						arg.LoadedLuas[str] = true
						arg:RefreshListStatus()
					end
					local luaElements = arg:GetLuaElements(str)
					if luaElements and setfenv then
						setfenv(v3, setmetatable({ Elements = luaElements }, { __index = getfenv(v3) }))
					end
					task.spawn(v3, luaElements)
					if not arg4 then
						arg:Notify({
							Title = "Lua Executed",
							Description = arg3 and "Executed lua '" .. str .. "'" or "Executed script",
							Duration = 2,
						})
					end
					return true
				end
				index.AutoLoadLuas = function(arg)
					for k in arg:GetLuaAutoloads() do
						local luaPath = arg:GetLuaPath(k)
						if isfile(luaPath) then
							arg:ExecuteLua(readfile(luaPath), k, true)
						end
					end
				end
				index.ExampleLua =
					'\r\nlocal Lighting = game:GetService("Lighting")\r\nlocal Defaults = {Ambient = Lighting.Ambient, Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime}\r\nlocal Ambient = Color3.fromRGB(255, 255, 255)\r\nlocal Bright = false\r\n\r\nlocal Refresh = function()\r\n    Lighting.Ambient = Bright and Ambient or Defaults.Ambient\r\nend\r\n\r\nlocal Fullbright = Elements:AddToggle({Text = "Fullbright", Flag = "Example Fullbright", Callback = function(Value)\r\n    Bright = Value\r\n    Refresh()\r\nend})\r\n\r\nFullbright:AddColorPicker({Flag = "Example Ambient", Default = Ambient, Callback = function(Color)\r\n    Ambient = Color\r\n    Refresh()\r\nend})\r\n\r\nElements:AddSlider({Text = "Brightness", Flag = "Example Brightness", Min = 0, Max = 5, Rounding = 0.1, Default = math.clamp(Defaults.Brightness, 0, 5), Callback = function(Value)\r\n    Lighting.Brightness = Value\r\nend})\r\n\r\nElements:AddDropdown({Text = "Time Of Day", Flag = "Example Time", Options = {"Default", "Morning", "Noon", "Evening", "Night"}, Default = "Default", Callback = function(Option)\r\n    Lighting.ClockTime = ({Morning = 8, Noon = 14, Evening = 18, Night = 0})[Option] or Defaults.ClockTime\r\nend})\r\n\r\nElements:AddInput({Text = "Message", Flag = "Example Message", Placeholder = "Message...", Default = "Hello From Lua"})\r\n\r\nElements:AddButton({Text = "Notify", Callback = function()\r\n    Library:Notify({Title = "Example", Description = Library.Flags["Example Message"], Duration = 3})\r\nend})\r\n'
				index.DoPathParts = function(arg, arg2)
					arg2 = tostring(arg2 or "Unknown")
					arg2 = string.gsub(arg2, '[<>:"/\\|?*%c]', "_")
					arg2 = string.gsub(arg2, "%s+", "_")
					arg2 = string.gsub(arg2, "^_+", "")
					arg2 = string.gsub(arg2, "_+$", "")
					if arg2 == "" then
						return "Unknown"
					end
					return arg2
				end
				index.SetLoaded = function(arg, arg2, arg3)
					arg["Loaded" .. arg2] = arg3 and arg:DoPathParts(arg3) or nil
					arg:RefreshListStatus()
				end
				index.RefreshListStatus = function(arg)
					for k, v3 in { index.ConfigList, index.ThemeList, index.LuaList } do
						if v3 then
							v3.RefreshStatus()
						end
					end
				end
				index.ListStatus = function(arg, arg2, arg3)
					local tbl10 = {}
					if arg2 then
						tbl10[#tbl10 + 1] = "Loaded"
					end
					if arg3 then
						tbl10[#tbl10 + 1] = "Autoload"
					end
					return #tbl10 > 0 and table.concat(tbl10, ", ") or nil
				end
				index.GetAutoloadName = function(arg)
					return string.match(readfile(arg.Directory .. "/Autoload.txt"), "^%s*(.-)%s*$") or ""
				end
				index.SetAutoloadName = function(arg, arg2)
					arg2 = string.match(tostring(arg2 or ""), "^%s*(.-)%s*$") or ""
					if arg2 ~= "" then
						arg2 = arg:DoPathParts(arg2)
					end
					writefile(arg.Directory .. "/Autoload.txt", arg2)
					arg:RefreshListStatus()
					return arg2
				end
				index.AutoLoad = function(arg)
					local autoloadName = arg:GetAutoloadName()
					if autoloadName == "" then
						return false
					end
					local configPath = arg:GetConfigPath(autoloadName)
					if not isfile(configPath) then
						return false
					end
					arg:LoadConfig(readfile(configPath))
					arg:Refresh()
					arg:SetLoaded("Config", autoloadName)
					return true
				end
				index.GetThemePath = function(arg, arg2)
					return string.format("%s/Themes/%s.cfg", arg.Directory, arg:DoPathParts(arg2))
				end
				index.SaveTheme = function(arg, arg2)
					local tbl10 = {}
					for k, v3 in preset do
						local v4 = tbl8[k]
						tbl10[k] =
							{ Transparency = 0, Color = v3:ToHex(), Animation = type(v4) == "table" and v4.Animation or "None" }
					end
					writefile(arg:GetThemePath(arg2), Services.HttpService:JSONEncode(tbl10))
					arg:Notify({
						Title = "Theme Saved",
						Description = "Saved theme '" .. arg:DoPathParts(arg2) .. "'",
						Duration = 2,
					})
				end
				index.DeleteTheme = function(arg, arg2)
					local themePath = arg:GetThemePath(arg2)
					if isfile(themePath) then
						delfile(themePath)
						arg:Notify({
							Title = "Theme Deleted",
							Description = "Deleted theme '" .. arg:DoPathParts(arg2) .. "'",
							Duration = 2,
						})
					end
				end
				index.UpdateThemingList = function(arg)
					local tbl10 = {}
					for k, v3 in listfiles(index.Directory .. "/Themes") do
						local v4 = string.match(v3, "([^/\\]+)%.cfg$")
						if v4 then
							tbl10[#tbl10 + 1] = v4
						end
					end
					table.sort(tbl10)
					arg.SetValues(tbl10)
				end
				index.GetThemeAutoloadName = function(arg)
					local str = arg.Directory .. "/ThemeAutoload.txt"
					return isfile(str) and string.match(readfile(str), "^%s*(.-)%s*$") or ""
				end
				index.SetThemeAutoloadName = function(arg, arg2)
					arg2 = string.match(tostring(arg2 or ""), "^%s*(.-)%s*$") or ""
					if arg2 ~= "" then
						arg2 = arg:DoPathParts(arg2)
					end
					writefile(arg.Directory .. "/ThemeAutoload.txt", arg2)
					arg:RefreshListStatus()
					return arg2
				end
				index.AutoLoadTheme = function(arg)
					local themeAutoloadName = arg:GetThemeAutoloadName()
					if themeAutoloadName == "" then
						return false
					end
					local themePath = arg:GetThemePath(themeAutoloadName)
					if not isfile(themePath) then
						return false
					end
					arg:LoadConfig(readfile(themePath))
					arg:Refresh()
					arg:SetLoaded("Theme", themeAutoloadName)
					return true
				end
				index.Refresh = function(arg, arg2, arg3, arg4)
					if arg2 == nil then
						index.LiveThemes = {}
						for k, v3 in preset do
							for k2, v4 in tbl9.Utility[k] do
								for k3, v5 in v4 do
									if v5.Parent then
										v5[k2] = v3
									end
								end
							end
						end
						arg:RefreshChangingTheme()
						return
					end
					local v3 = tbl9.Utility[arg2]
					if not v3 or not arg3 then
						return
					end
					local v4 = preset[arg2]
					local v5 = arg4 and index.LiveThemes[arg2]
					if v5 then
						local objects, properties, seen = v5.Objects, v5.Properties, v5.Seen
						for i = 1, #objects do
							local v6, v7 = objects[i], properties[i]
							if v6[v7] == v4 then
								v6[v7] = arg3
							end
						end
						for i = 1, v5.Step do
							local v6 = v5.Names[v5.Name]
							local v7 = v3[v6]
							v5.Index += 1
							if not v7 or (v5.Index > #v7) then
								v5.Name = v5.Name % #v5.Names + 1
								v5.Index = 0
							else
								local v8 = v7[v5.Index]
								if not (seen[v8] and seen[v8][v6]) and v8.Parent and arg:ColorsEqual(v8[v6], v4) then
									v8[v6] = arg3
									seen[v8] = seen[v8] or {}
									seen[v8][v6] = true
									objects[#objects + 1] = v8
									properties[#properties + 1] = v6
								end
							end
						end
						preset[arg2] = arg3
						if os.clock() - v5.Handlers > 0.5 then
							v5.Handlers = os.clock()
							arg:RefreshChangingTheme()
						end
						return
					end
					local tbl10, tbl11, tbl12, tbl13, n3 = {}, {}, {}, {}, 0
					for k, v6 in v3 do
						tbl13[#tbl13 + 1] = k
						n3 += #v6
						for k2, v7 in v6 do
							if v7.Parent and arg:ColorsEqual(v7[k], v4) then
								v7[k] = arg3
								tbl12[v7] = tbl12[v7] or {}
								tbl12[v7][k] = true
								tbl10[#tbl10 + 1] = v7
								tbl11[#tbl11 + 1] = k
							end
						end
					end
					index.LiveThemes[arg2] = arg4
							and #tbl13 > 0
							and {
								Objects = tbl10,
								Properties = tbl11,
								Seen = tbl12,
								Names = tbl13,
								Name = 1,
								Index = 0,
								Step = math.max(math.ceil(n3 / 12), 40),
								Handlers = os.clock(),
							}
						or nil
					preset[arg2] = arg3
					arg:RefreshChangingTheme()
				end
				index.NextFlag = function(arg)
					arg.FlagCount += 1
					return "Flag " .. tostring(arg.FlagCount)
				end
				index.IsLayoutFlagValue = function(arg, arg2)
					return type(arg2) == "table"
						and arg2.X ~= nil
						and arg2.Y ~= nil
						and arg2.Key == nil
						and arg2.Transparency == nil
				end
				index.ResetMenuPositions = function(arg)
					for k, v3 in arg.DefaultMenuLayouts do
						tbl8[k] = table.clone(v3)
						configFlags[k](table.clone(v3))
					end
				end
			end
			do
				index.Thread = function(arg, arg2)
					local thread = coroutine.create(arg2)
					coroutine.wrap(function()
						coroutine.resume(thread)
					end)()
					table.insert(arg.Threads, thread)
					return thread
				end
				index.Connect = function(arg, arg2, arg3)
					local tbl10 = {}
					local fn6 = arg3
					if type(arg3) == "function" then
						fn6 = function(...)
							fn4(arg3, ...)
						end
					end
					index:Thread(function()
						tbl10.Connection = arg2:Connect(fn6)
					end)
					table.insert(arg.Connections, tbl10)
					return tbl10
				end
				index.Unload = function(arg)
					tbl7.Dead = true
					repeat
						task.wait()

					until #arg.Notifications == 0
					for k, v3 in arg.Connections do
						if v3.Connection then
							v3.Connection:Disconnect()
						end
					end
					for k in arg.Drags do
						k:Disconnect()
					end
					for k, v3 in arg.Threads do
						coroutine.close(v3)
					end
					if arg.MouseIconState ~= nil then
						Services.UserInputService.MouseIconEnabled = arg.MouseIconState
					end
					for k, v3 in arg.Bin do
						v3:Destroy()
					end
					getgenv().Library = nil
				end
			end
		end
		do
			index.HUD = index:Create(
				"ScreenGui",
				{
					Parent = hui,
					Enabled = true,
					ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
					IgnoreGuiInset = true,
					DisplayOrder = 2,
				}
			)
			index.Items = index:Create(
				"ScreenGui",
				{
					Parent = hui,
					Enabled = true,
					ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
					IgnoreGuiInset = true,
					DisplayOrder = 3,
				}
			)
			index.MenuGroup =
				index:Create("Frame", { Parent = index.Items.Instance, BackgroundTransparency = 1, Size = udim2(1, 0, 1, 0) })
			index.ElementsGui = index:Create(
				"ScreenGui",
				{
					Parent = hui,
					Enabled = true,
					ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
					IgnoreGuiInset = true,
					DisplayOrder = 5,
				}
			)
			index.TopHUD = index:Create(
				"ScreenGui",
				{
					Parent = hui,
					Enabled = true,
					ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
					IgnoreGuiInset = true,
					DisplayOrder = 4,
				}
			)
			index.Overlay = index:Create(
				"ScreenGui",
				{
					Parent = hui,
					Enabled = true,
					ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
					IgnoreGuiInset = true,
					DisplayOrder = 6,
				}
			)
			index.Other = index:Create(
				"ScreenGui",
				{
					Parent = hui,
					Enabled = false,
					ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
					IgnoreGuiInset = true,
					DisplayOrder = 1,
				}
			)
			index.CursorGui = index:Create(
				"ScreenGui",
				{
					Parent = hui,
					Enabled = true,
					ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
					IgnoreGuiInset = true,
					DisplayOrder = 100,
				}
			)
			index.Cursor = index:Create(
				"Frame",
				{
					Parent = index.CursorGui.Instance,
					Visible = false,
					BackgroundTransparency = 1,
					Size = udim22(16, 16),
					ZIndex = 9999,
				}
			)
			index.MouseImage = index
				:Create("ImageLabel", {
					Parent = index.Cursor.Instance,
					Image = tbl5.Cursor,
					ImageColor3 = preset.Accent,
					BackgroundTransparency = 1,
					Size = udim2(1, 0, 1, 0),
					ZIndex = 9999,
				})
				:Themify("Accent", "ImageColor3")
			index:Create("UIGradient", { Parent = index.MouseImage.Instance, Rotation = 90, Color = tbl6.Cursor })
			index.UpdateCursor = function(arg)
				local currentWindow = index.CurrentWindow
				local visible = currentWindow ~= nil and currentWindow.Open == true and index.CustomCursor and not mobile
				if visible then
					if index.MouseIconState == nil then
						index.MouseIconState = Services.UserInputService.MouseIconEnabled
					end
					Services.UserInputService.MouseIconEnabled = false
				elseif index.MouseIconState ~= nil then
					Services.UserInputService.MouseIconEnabled = index.MouseIconState
					index.MouseIconState = nil
				end
				index.Cursor.Instance.Visible = visible
			end
			index.GetSavedMenuBind = function(arg)
				local str = index.Directory .. "/MenuBind.txt"
				if not isfile(str) then
					return nil
				end
				local v3 = index:ConvertEnum(string.match(readfile(str), "^%s*(.-)%s*$"))
				return typeof(v3) == "EnumItem" and v3 or nil
			end
			index.SaveMenuBind = function(arg, savedMenuBind)
				if typeof(savedMenuBind) == "EnumItem" and savedMenuBind ~= index.SavedMenuBind then
					index.SavedMenuBind = savedMenuBind
					writefile(index.Directory .. "/MenuBind.txt", tostring(savedMenuBind))
				end
			end
			index.GetClipboard = function(arg)
				local getclipboard_ = getclipboard or fromclipboard
				if type(getclipboard_) ~= "function" then
					return nil
				end
				local ok, result = pcall(getclipboard_)
				return ok and type(result) == "string" and result ~= "" and result or nil
			end
			index.SetMenuVisible = function(arg, open)
				local currentWindow = index.CurrentWindow
				open = open ~= false
				if currentWindow.Open == open then
					return
				end
				currentWindow.Open = open
				index.MenuGroup.Instance.Visible = open
				index.ElementsGui.Instance.Enabled = open
				if not open then
					index:ClosePopups()
					if currentWindow.CloseSearch then
						currentWindow.CloseSearch(true)
					end
				end
				index:UpdateCursor()
				if open then
					tbl7.Show()
				end
			end
			index.ClosePopups = function(arg, arg2)
				for k, v3 in { index.DropdownPopup, index.ColorpickerPopup, index.KeypickerPopup } do
					if v3 and v3 ~= arg2 and v3.Open then
						v3.Close()
					end
				end
			end
			index.SetKeybindListVisibility = function(arg, arg2)
				index.CurrentWindow.KeybindListVisible = arg2 ~= false
				index:RefreshKeybindList()
			end
			index.SetSpectatorListVisibility = function(arg, arg2)
				index.CurrentWindow.SpectatorListVisible = arg2 ~= false
				index:RefreshSpectators()
			end
			index.SetWatermarkVisibility = function(arg, arg2)
				index.CurrentWindow.WatermarkVisible = arg2 ~= false
				index.CurrentWindow.Items.WatermarkHolder:Fade(index.CurrentWindow.WatermarkVisible)
			end
			index.SetUiLocked = function(arg, arg2)
				index.UiLocked = mobile and arg2 == true
				Flags["Lock UI"]:Set(index.UiLocked)
				if index.CurrentWindow and index.CurrentWindow.UpdateLock then
					index.CurrentWindow.UpdateLock()
				end
			end
			index.SetMobileButtonVisibility = function(arg, arg2)
				index.CurrentWindow.MobileButtonVisible = arg2 ~= false
				index.CurrentWindow.Items.MobileHolder:Fade(index.CurrentWindow.MobileButtonVisible)
			end
			index.Snow =
				{ Enabled = false, Amount = 150, Speed = 1, Size = 6, Sway = 30, Opacity = 100, Time = 0, Flakes = {} }
			local fn6 = function(arg, arg2)
				local snow = index.Snow
				local viewportSize = currentCamera.ViewportSize
				local n3 = math.max(1, math.round(snow.Size * arg.Scale))
				arg.X = math.random() * viewportSize.X
				arg.Y = arg2 and -n3 or math.random() * viewportSize.Y
				arg.Fall = 30 + math.random() * 50
				arg.Phase = math.random() * math.pi * 2
				arg.Frequency = 0.3 + math.random() * 0.6
				arg.Drift = 0.4 + math.random() * 0.6
				arg.Frame.Size = udim22(n3, n3)
				arg.Frame.BackgroundTransparency = 1 - arg.Alpha * snow.Opacity / 100
			end
			index.SetSnow = function(arg, arg2)
				local snow = index.Snow
				for k, v3 in arg2 do
					snow[k] = v3
				end
				if not index.SnowLayer then
					index.SnowLayer = index:Create(
						"Frame",
						{ Parent = index.HUD.Instance, BackgroundTransparency = 1, Size = udim2(1, 0, 1, 0), ZIndex = 0 }
					)
				end
				local enabled = snow.Enabled and math.round(snow.Amount) or 0
				while #snow.Flakes < enabled do
					local frame = Instance.new("Frame")
					frame.AnchorPoint = vector2(0.5, 0.5)
					frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					frame.BorderSizePixel = 0
					Instance.new("UICorner", frame).CornerRadius = UDim.new(1, 0)
					local tbl10 = { Frame = frame, Scale = 0.3 + math.random() * 0.7, Alpha = 0.3 + math.random() * 0.7 }
					fn6(tbl10, false)
					frame.Parent = index.SnowLayer.Instance
					table.insert(snow.Flakes, tbl10)
				end
				while #snow.Flakes > enabled do
					table.remove(snow.Flakes).Frame:Destroy()
				end
				if arg2.Size or arg2.Opacity then
					for k, v3 in snow.Flakes do
						local n3 = math.max(1, math.round(snow.Size * v3.Scale))
						v3.Frame.Size = udim22(n3, n3)
						v3.Frame.BackgroundTransparency = 1 - v3.Alpha * snow.Opacity / 100
					end
				end
				index.SnowLayer.Instance.Visible = snow.Enabled
			end
			index.UpdateSnow = function(arg, arg2)
				local snow = index.Snow
				if not snow.Enabled then
					return
				end
				snow.Time += arg2
				local y2 = currentCamera.ViewportSize.Y
				for k, v3 in snow.Flakes do
					v3.Y += v3.Fall * (0.5 + v3.Scale) * snow.Speed * arg2
					if v3.Y > y2 + snow.Size then
						fn6(v3, true)
					end
					v3.Frame.Position = udim22(v3.X + math.sin(v3.Phase + snow.Time * v3.Frequency) * snow.Sway * v3.Drift, v3.Y)
				end
			end
			index.SetButtonVisual = function(arg, arg2, arg3)
				arg.Items.Title:Apply({ TextColor3 = arg2 and preset.TextColor or preset.Unselected }, arg3)
				if arg.Items.TitlePadding then
					arg.Items.TitlePadding:Apply({ PaddingLeft = UDim.new(0, arg2 and 12 or 4) }, arg3)
				end
				local currentWindow = index.CurrentWindow
				if currentWindow and currentWindow.SettingsTab and currentWindow.LuaTab == arg then
					currentWindow.SettingsTab:SetButtonVisual(arg2, arg3)
				end
			end
			index.OpenTab = function(tabInfo)
				local window = tabInfo.Window
				local tabInfo2 = window.TabInfo
				if tabInfo2 == tabInfo then
					return
				end
				if tabInfo2 then
					tabInfo2:SetButtonVisual(false)
					tabInfo2.Items.TabPage.Instance.Visible = false
				end
				window.TabInfo = tabInfo
				tabInfo:SetButtonVisual(true)
				tabInfo.Items.TabPage.Instance.Visible = true
				window.UpdateIndicator()
				if window.ScrollToTab then
					window.ScrollToTab()
				end
				local pageInfo = tabInfo.PageInfo or tabInfo.Pages[1]
				tabInfo.PageInfo = nil
				pageInfo:OpenPage()
			end
			index.OpenPage = function(pageInfo)
				local parentTab = pageInfo.ParentTab
				local pageInfo2 = parentTab.PageInfo
				if pageInfo2 == pageInfo then
					return
				end
				if pageInfo2 then
					pageInfo2:SetButtonVisual(false)
					pageInfo2.Items.Page.Instance.Visible = false
					pageInfo2.Items.Actions.Instance.Visible = false
				end
				parentTab.PageInfo = pageInfo
				pageInfo:SetButtonVisual(true)
				pageInfo.Items.Actions.Instance.Visible = true
				pageInfo.Items.Page.Instance.Visible = true
				parentTab.UpdateIndicator()
				if parentTab.ScrollToPage then
					parentTab.ScrollToPage(pageInfo2 == nil)
				end
				for k, v3 in pageInfo.Items.ColumnPaddings do
					v3.Instance.PaddingTop = UDim.new(0, 8)
					v3:Tween({ PaddingTop = UDim.new(0, 0) })
				end
				index:ClosePopups()
				local gearPanel = index.CurrentWindow and index.CurrentWindow.GearPanel
				if gearPanel and gearPanel.Active and gearPanel.Active.Tab ~= pageInfo then
					gearPanel.Set(nil)
				end
				tbl7.Show()
			end
			index:RegisterThemeRefresh(function()
				local currentWindow = index.CurrentWindow
				if not currentWindow then
					return
				end
				for k, v3 in currentWindow.Tabs do
					v3:SetButtonVisual(
						currentWindow.TabInfo == v3
							or v3 == currentWindow.SettingsTab and currentWindow.TabInfo == currentWindow.LuaTab,
						true
					)
					for k2, v4 in v3.Pages do
						v4:SetButtonVisual(v3.PageInfo == v4, true)
					end
				end
			end)
			index:RegisterThemeRefresh(function()
				for k, v3 in index.RichLabels do
					if k.Parent then
						k.Text = index:Rich(v3)
					end
				end
			end)
			index.CreateElements = function(arg, arg2)
				arg2 = arg2 or {}
				local tbl10 = { Items = {} }
				local items = tbl10.Items
				do
					if arg2.Scrolling then
						items.Elements = index:Create("ScrollingFrame", {
							Parent = arg.Instance,
							LayoutOrder = arg2.LayoutOrder or (not tbl7.Containers[arg.Instance] and 0 or nil),
							Active = true,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							AutomaticCanvasSize = Enum.AutomaticSize.Y,
							CanvasSize = udim2(0, 0, 0, 0),
							ScrollBarThickness = 3,
							ScrollingDirection = Enum.ScrollingDirection.Y,
							ElasticBehavior = Enum.ElasticBehavior.Never,
							TopImage = tbl5.Scroll,
							MidImage = tbl5.Scroll,
							BottomImage = tbl5.Scroll,
						})
						index:Create("UIFlexItem", { Parent = items.Elements.Instance, FlexMode = Enum.UIFlexMode.Fill })
					else
						items.Elements = index:Create("Frame", {
							Parent = arg.Instance,
							LayoutOrder = arg2.LayoutOrder or (not tbl7.Containers[arg.Instance] and 0 or nil),
							BackgroundTransparency = 1,
							Size = udim2(1, 0, arg2.Fill and 1 or 0, 0),
							AutomaticSize = arg2.Fill and Enum.AutomaticSize.None or Enum.AutomaticSize.Y,
						})
						if arg2.Fill then
							index:Create("UIFlexItem", { Parent = items.Elements.Instance, FlexMode = Enum.UIFlexMode.Fill })
						end
					end
					items.UIListLayout = index:Create("UIListLayout", {
						Parent = items.Elements.Instance,
						Padding = UDim.new(0, arg2.Padding or 8),
						SortOrder = Enum.SortOrder.LayoutOrder,
						HorizontalAlignment = arg2.HorizontalAlignment or Enum.HorizontalAlignment.Left,
						VerticalAlignment = arg2.VerticalAlignment or Enum.VerticalAlignment.Top,
					})
					items.UIPadding = index:Create("UIPadding", {
						Parent = items.Elements.Instance,
						PaddingTop = UDim.new(0, arg2.PaddingTop or 0),
						PaddingBottom = UDim.new(0, arg2.PaddingBottom or 0),
						PaddingRight = UDim.new(0, arg2.PaddingRight or (arg2.Scrolling and 9 or 0)),
						PaddingLeft = UDim.new(0, arg2.PaddingLeft or 0),
					})
					if index.LazyPages then
						tbl7.Containers[items.Elements.Instance] = { Next = 0 }
					end
				end
				return setmetatable(tbl10, index)
			end
			index.TitleColor = function(arg, arg2)
				if arg2.Highlighted then
					return preset.Accent
				end
				if arg2.Danger then
					return preset.Danger
				end
				if arg2.Warning then
					return preset.Warning
				end
				return arg2.Dimmed and preset.Unselected or preset.TextColor
			end
			index.IsLocked = function(arg, arg2)
				if index.Premium or index.Paid then
					return false
				end
				return arg2.Premium == true or arg2.Paid == true
			end
			index.PremiumBlocked = function(arg, arg2)
				if tick() - (arg2.PremiumTick or 0) < 0.5 then
					return
				end
				arg2.PremiumTick = tick()
				local currentWindow = index.CurrentWindow
				if currentWindow and currentWindow.Open and index.ShowPlusOffer then
					index:ShowPlusOffer(arg2)
					return
				end
				local flag = arg2.Premium == true
				local v3 = string.gsub(tostring(arg2.Text or "This"), "<[^>]+>", "")
				index:Notify({
					Title = v3 .. " is a " .. index.PlusName .. " feature",
					Description = flag and index.PremiumText or index.PaidText,
					Duration = 4,
				})
			end
			index.AddLockIcon = function(arg, arg2, arg3)
				if not (arg2.Premium or arg2.Paid) then
					return
				end
				arg3.Parent = arg.Instance
				arg3.BackgroundColor3 = preset.Accent
				arg3.Size = udim22(0, 16)
				arg3.AutomaticSize = Enum.AutomaticSize.X
				arg3.Visible = index:IsLocked(arg2)
				local items = arg2.Items
				items.Lock = index:Create("Frame", arg3):Themify("Accent", "BackgroundColor3")
				index:Create("UICorner", { Parent = items.Lock.Instance, CornerRadius = UDim.new(0, 4) })
				index:Create("UIGradient", { Parent = items.Lock.Instance, Rotation = 90, Color = tbl6.Fill })
				index:Create(
					"UIPadding",
					{ Parent = items.Lock.Instance, PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5) }
				)
				index
					:Create(
						"UIShadow",
						{ Parent = items.Lock.Instance, BlurRadius = UDim.new(0, 10), Color = preset.Accent, Transparency = 0.7 }
					)
					:Themify("Accent", "Color")
				index
					:Create("ImageLabel", {
						Parent = items.Lock.Instance,
						Image = index.Icons.crown,
						ImageColor3 = preset.TextColor,
						AnchorPoint = vector2(0, 0.5),
						BackgroundTransparency = 1,
						Position = udim2(0, -1, 0.5, 0),
						Size = udim22(12, 12),
					})
					:Themify("TextColor", "ImageColor3")
				items.LockText = index
					:Create("TextLabel", {
						Parent = items.Lock.Instance,
						Text = string.upper(string.match(index.PlusName, "(%S+)$") or "Plus"),
						TextSize = 11,
						TextColor3 = preset.TextColor,
						BackgroundTransparency = 1,
						Position = udim22(14, 0),
						Size = udim2(0, 0, 0, 15),
						AutomaticSize = Enum.AutomaticSize.X,
						RichText = false,
						Localize = false,
					})
					:Themify("TextColor", "TextColor3")
				index.LockIcons[items.Lock.Instance] = arg2
			end
			index.FitLockIcon = function(arg, arg2, arg3, arg4)
				if not arg2.Items.Lock then
					return
				end
				local instance = arg2.Items.LockText.Instance
				local title = arg2.Items.Title
				local x, text
				local fn7 = function()
					if x ~= arg3.Instance.AbsoluteSize.X or text ~= title.Instance.Text then
						x, text = arg3.Instance.AbsoluteSize.X, title.Instance.Text
						instance.Visible = true
					end
					if (x > 0) and not arg4(title.Instance, instance) then
						instance.Visible = false
					end
				end
				title:OnPropertyChange("AbsoluteSize", fn7)
				title:OnPropertyChange("TextBounds", fn7)
				fn7()
			end
			index.RefreshLocks = function(arg)
				for k, v3 in index.LockIcons do
					k.Visible = index:IsLocked(v3)
				end
			end
			index.CreateObject = function(arg, arg2)
				local items = arg2.Items
				items.Object = index:Create("TextButton", {
					Parent = arg.Items.Elements.Instance,
					LayoutOrder = tbl7.Slot,
					BackgroundTransparency = index.Debug and 0 or 1,
					BackgroundColor3 = Color3.fromRGB(255, 0, 0),
					Size = udim2(arg.Horizontal and 0 or 1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
				})
				tbl7.Slot = nil
				items.ObjectLayout = index:Create("UIListLayout", {
					Parent = items.Object.Instance,
					Padding = UDim.new(0, arg2.Description and 7 or 5),
					SortOrder = Enum.SortOrder.LayoutOrder,
				})
			end
			index.CreateRow = function(arg, arg2, arg3)
				arg3 = arg3 or {}
				local items = arg2.Items
				arg:CreateObject(arg2)
				items.Row = index:Create("Frame", {
					Parent = items.Object.Instance,
					LayoutOrder = 1,
					Visible = arg2.Text ~= nil or arg2.Description ~= nil,
					BackgroundTransparency = 1,
					Size = udim2(1, 0, 0, arg2.Description and 0 or (arg3.Height or 20)),
					AutomaticSize = Enum.AutomaticSize.Y,
				})
				index:Create("UIListLayout", {
					Parent = items.Row.Instance,
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Center,
				})
				items.Info = index:Create("Frame", {
					Parent = items.Row.Instance,
					LayoutOrder = 1,
					BackgroundTransparency = 1,
					Size = udim2(0, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
				})
				index:Create("UIFlexItem", { Parent = items.Info.Instance, FlexMode = Enum.UIFlexMode.Fill })
				index:Create(
					"UIListLayout",
					{ Parent = items.Info.Instance, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }
				)
				items.Title = index
					:Create("TextLabel", {
						Parent = items.Info.Instance,
						LayoutOrder = 1,
						Text = arg2.Text or "",
						TextXAlignment = Enum.TextXAlignment.Left,
						TextWrapped = arg3.Wrap == true,
						TextTruncate = arg3.Wrap and Enum.TextTruncate.None or Enum.TextTruncate.AtEnd,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, arg2.Description and 15 or (arg3.Height or 20)),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					:Themify("TextColor", "TextColor3")
					:Themify("Unselected", "TextColor3")
					:Themify("Accent", "TextColor3")
					:Themify("Warning", "TextColor3")
					:Themify("Danger", "TextColor3")
				index:Create(
					"UIPadding",
					{ Parent = items.Title.Instance, PaddingBottom = UDim.new(0, arg2.Description and 0 or (arg3.Bottom or 2)) }
				)
				if arg2.Description then
					items.Description = index
						:Create("TextLabel", {
							Parent = items.Info.Instance,
							LayoutOrder = 2,
							Text = arg2.Description,
							TextSize = 13,
							TextColor3 = preset.Unselected,
							TextWrapped = true,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextYAlignment = Enum.TextYAlignment.Top,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						:Themify("Unselected", "TextColor3")
					index:Create("UIPadding", { Parent = items.Info.Instance, PaddingRight = UDim.new(0, 12) })
				end
				items.Right = index:Create("Frame", {
					Parent = items.Row.Instance,
					LayoutOrder = 2,
					BackgroundTransparency = 1,
					Size = udim2(0, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.XY,
				})
				items.RightLayout = index:Create("UIListLayout", {
					Parent = items.Right.Instance,
					FillDirection = Enum.FillDirection.Horizontal,
					Padding = UDim.new(0, 8),
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Center,
				})
				local right = items.Right
				if ((arg3.Bottom or 2) > 2) and (arg2.Premium or arg2.Paid) then
					right = index:Create("Frame", {
						Parent = items.Right.Instance,
						LayoutOrder = -2,
						BackgroundTransparency = 1,
						Visible = index:IsLocked(arg2),
						Size = udim22(0, 13),
						AutomaticSize = Enum.AutomaticSize.X,
					})
					index.LockIcons[right.Instance] = arg2
					right:AddLockIcon(arg2, { Position = udim22(0, -1 - arg3.Bottom / 2) })
				else
					right:AddLockIcon(arg2, { LayoutOrder = -2 })
				end
				index:FitLockIcon(arg2, items.Row, function(arg4)
					return arg4.TextWrapped or arg4.TextFits
				end)
				if arg3.Wrap then
					index:Connect(items.Right.Instance.ChildAdded, function(arg4)
						if arg4:IsA("GuiObject") then
							items.Title.Instance.TextWrapped = false
							items.Title.Instance.TextTruncate = Enum.TextTruncate.AtEnd
						end
					end)
				end
				arg2.UpdateTitle = function(arg4)
					items.Title:Apply({ TextColor3 = index:TitleColor(arg2) }, arg4)
				end
				index:RegisterThemeRefresh(function()
					arg2.UpdateTitle(true)
				end)
				arg2.UpdateTitle(true)
			end
			index.IsFontList = function(arg, arg2)
				if type(arg2) ~= "table" or (#arg2 < 2) then
					return false
				end
				for k, v3 in arg2 do
					if v3 ~= "Inter" and not index.Fonts[v3] then
						return false
					end
				end
				return true
			end
			index.SetupElement = function(arg, arg2)
				index.SetupCount = (rawget(index, "SetupCount") or 0) + 1
				if arg.Flag then
					PremiumFlags[arg.Flag] = arg.Premium == true
				end
				local callback = arg.Callback
				if (arg.Premium == true or arg.Paid == true) and type(callback) == "function" then
					arg.Callback = function(...)
						if index:IsLocked(arg) then
							pcall(callback, ...)
							return
						end
						callback(...)
					end
				end
				if arg.Set and arg.Flag then
					configFlags[arg.Flag] = index:IsLocked(arg) and function() end or arg.Set
					arg.Set(arg2)
				end
				if arg.Section and arg.Text and arg.Type and index.CurrentWindow and not rawget(arg, "Quick") then
					table.insert(index.CurrentWindow.SearchElements, arg)
				end
				if not arg.SetVisible then
					arg.SetVisible = function(arg3)
						if not tbl7.SetVisible(arg, arg3) then
							arg.Items.Object.Instance.Visible = arg3 ~= false
						end
					end
				end
				if arg.Flag then
					index.Elements[arg.Flag] = arg
				end
				for k, v3 in { "Set", "SetVisible" } do
					local value = rawget(arg, v3)
					if type(value) ~= "function" then
						continue
					end
					arg[v3] = function(arg3, ...)
						if arg3 == arg then
							return value(...)
						end
						return value(arg3, ...)
					end
				end
			end
			index.IsElementReachable = function(arg, arg2)
				local v3 = tbl7.Records[arg2]
				local instance
				if v3 and not v3.Built then
					if v3.Visible == false then
						return false
					end
					local value = rawget(v3.Parent.Items, "Elements")
					if not value then
						return true
					end
					instance = value.Instance
				else
					instance = arg2.Items.Object.Instance
				end
				local value = rawget(arg2.Section.Items, "Content")
				if not value then
					return true
				end
				local instance2 = value.Instance
				while instance and instance ~= instance2 do
					if instance:IsA("GuiObject") and not instance.Visible then
						return false
					end
					instance = instance.Parent
				end
				return instance == instance2
			end
			index.GetElementPath = function(arg, arg2)
				local tab = arg2.Tab
				local tbl10 = { index:TranslateText(tab.ParentTab.Text) }
				if not tab.Implicit then
					tbl10[#tbl10 + 1] = index:TranslateText(tab.Text)
				end
				tbl10[#tbl10 + 1] = index:TranslateText(arg2.Section.Text) .. " - " .. arg2.Type
				return (string.gsub(table.concat(tbl10, " / "), "<[^>]+>", ""))
			end
			index.OpenElement = function(arg, arg2)
				local tab = arg2.Tab
				local section = arg2.Section
				local owner = arg2.Owner or arg2
				if not (tab and tab.ParentTab and section) then
					return
				end
				tab.ParentTab:OpenTab()
				tab:OpenPage()
				tbl7.Flush(tab, false)
				if tbl7.Records[owner] then
					tbl7.Realize(tbl7.Records[owner])
				end
				if section.Collapsed then
					section.SetCollapsed(false, true)
				end
				local instance = owner.Items.Object.Instance
				local tbl10 = { { section.Items.Elements.Instance, instance }, { tab.Items.Page.Instance, instance } }
				if section.IsGear then
					local owner2 = section.Owner
					local instance2 = owner2.Items.Object.Instance
					section.OpenGear()
					tbl10 = { { section.Items.Elements.Instance, instance }, { tab.Items.Page.Instance, instance2 } }
					if owner2.Section and owner2.Section.Items and owner2.Section.Items.Elements then
						table.insert(tbl10, 2, { owner2.Section.Items.Elements.Instance, instance2 })
					end
				end
				task.spawn(function()
					Services.RunService.Heartbeat:Wait()
					for k, v3 in tbl10 do
						local v4, v5 = v3[1], v3[2]
						if v4:IsA("ScrollingFrame") then
							local n3 = v5.AbsolutePosition.Y - v4.AbsolutePosition.Y + v4.CanvasPosition.Y
							local n4 = math.max(0, v4.AbsoluteCanvasSize.Y - v4.AbsoluteWindowSize.Y)
							v4.CanvasPosition =
								vector2(0, math.clamp(math.round(n3 - v4.AbsoluteWindowSize.Y / 2 + v5.AbsoluteSize.Y / 2), 0, n4))
						end
					end
					if owner.UpdateTitle then
						owner.Highlighted = true
						owner.UpdateTitle()
						task.wait(1)
						owner.Highlighted = false
						owner.UpdateTitle()
					end
				end)
			end
			index.UpdateSlider = function(arg, arg2)
				local instance = arg.Items.Outline.Instance
				local n3 = math.clamp(
					(arg2.Position.X - instance.AbsolutePosition.X - 4.5) / math.max(instance.AbsoluteSize.X - 9, 1),
					0,
					1
				)
				arg.Set(((arg.Max - arg.Min) * n3) + arg.Min)
			end
			index.UpdateMarquees = function(arg, arg2)
				arg.MarqueeDelta += arg2
				if arg.MarqueeDelta < 1 / 60 then
					return
				end
				local n3 = arg.MarqueeDelta - arg.MarqueeDelta % (1 / 60)
				arg.MarqueeDelta -= n3
				if not (arg.CurrentWindow and arg.CurrentWindow.Open) then
					return
				end
				for k, v3 in arg.Marquees do
					local overflow = (v3.Paused and v3.Paused()) and 0
						or math.max(v3.Label.TextBounds.X - v3.Label.AbsoluteSize.X + (v3.Inset or 0), 0)
					local offset = v3.Offset
					if overflow == 0 then
						offset = 0
						v3.Direction = 1
						v3.Hold = 1
					elseif v3.Hold > 0 then
						v3.Hold -= n3
						offset = math.min(offset, overflow)
					else
						offset = math.clamp(offset + v3.Direction * 25 * n3, 0, overflow)
						if offset == 0 or offset == overflow then
							v3.Direction = offset == 0 and 1 or -1
							v3.Hold = 1
						end
					end
					if offset ~= v3.Offset or overflow ~= v3.Overflow then
						v3.Offset = offset
						v3.Overflow = overflow
						v3.Padding.PaddingLeft = UDim.new(0, (v3.Left or 0) - math.round(offset))
						v3.Gradient.Transparency = overflow > 0
								and numberSequence({
									new(0, math.min(offset / 10, 1)),
									new(0.12, 0),
									new(0.88, 0),
									new(1, math.min((overflow - offset) / 10, 1)),
								})
							or numberSequence({ new(0, 0), new(1, 0) })
					end
				end
			end
			index.Fonts = {
				["Inter"] = {
					Id = "InterSemibold.ttf",
					Url = [[https://raw.githubusercontent.com/sametexe001/luas/main/fonts/InterSemibold.ttf]],
					Weight = 200,
					Style = "normal",
				},
				["Tahoma"] = {
					Id = "Tahoma.ttf",
					Url = [[https://raw.githubusercontent.com/LuckyHub1/LuckyHub/main/zekton_rg.ttf]],
					Weight = 200,
					Style = "normal",
				},
				["Minecraftia"] = {
					Id = "Minecraftia.ttf",
					Url = [[https://raw.githubusercontent.com/LuckyHub1/LuckyHub/refs/heads/main/Minecraftia.ttf]],
					Weight = 200,
					Style = "normal",
				},
				["Silkscreen"] = {
					Id = "Silkscreen.ttf",
					Url = [[https://raw.githubusercontent.com/LuckyHub1/LuckyHub/refs/heads/main/Silkscreen.ttf]],
					Weight = 200,
					Style = "normal",
				},
				["ProggyClean"] = {
					Id = "ProggyClean.ttf",
					Url = [[https://raw.githubusercontent.com/LuckyHub1/LuckyHub/main/ProggyClean.ttf]],
					Weight = 200,
					Style = "normal",
				},
				["Made Bold"] = {
					Id = "MadeBold.otf",
					Url = [[https://raw.githubusercontent.com/ccrrrr1/V3/main/Fonts/Made_Bold%20(1).otf]],
					Weight = 200,
					Style = "normal",
				},
				["Cenobyte"] = {
					Id = "cenobyte.ttf",
					Url = [[https://raw.githubusercontent.com/Ifykyklolololol/duwhjadiuawhdoiuadioajdoiawjdaoijdwoijawd/main/cenobyte.ttf]],
					Weight = 200,
					Style = "normal",
				},
				["04B 30"] = {
					Id = "04B_30__.TTF",
					Url = [[https://raw.githubusercontent.com/Ifykyklolololol/duwhjadiuawhdoiuadioajdoiawjdaoijdwoijawd/main/04B_30__.TTF]],
					Weight = 200,
					Style = "normal",
				},
				["Kiwi Soda"] = {
					Id = "KiwiSoda.ttf",
					Url = [[https://raw.githubusercontent.com/Ifykyklolololol/duwhjadiuawhdoiuadioajdoiawjdaoijdwoijawd/main/KiwiSoda.ttf]],
					Weight = 200,
					Style = "normal",
				},
				["Malam Poek"] = {
					Id = "Malam Poek.ttf",
					Url = [[https://raw.githubusercontent.com/Ifykyklolololol/duwhjadiuawhdoiuadioajdoiawjdaoijdwoijawd/main/Malam%20Poek.ttf]],
					Weight = 200,
					Style = "normal",
				},
				["Starborn"] = {
					Id = "Starborn.ttf",
					Url = [[https://raw.githubusercontent.com/Ifykyklolololol/duwhjadiuawhdoiuadioajdoiawjdaoijdwoijawd/main/Starborn.ttf]],
					Weight = 200,
					Style = "normal",
				},
				["Consolas"] = { Id = "Consolas.ttf", Weight = 400, Style = "normal" },
			}
			index.FontNames = {
				"Inter",
				"Tahoma",
				"Minecraftia",
				"Silkscreen",
				"ProggyClean",
				"Made Bold",
				"Cenobyte",
				"04B 30",
				"Kiwi Soda",
				"Malam Poek",
				"Starborn",
			}
			index.GetFont = function(arg, arg2)
				if typeof(arg2) == "Font" then
					return arg2
				end
				local v3 = index.Fonts[arg2]
				if arg2 == "Inter" or not v3 then
					return tbl4.SemiBold
				end
				if index.FontCache[arg2] then
					return index.FontCache[arg2]
				end
				local str = index.Directory .. "/Fonts/" .. v3.Id
				if not isfile(str) then
					if not v3.Url then
						return tbl4.SemiBold
					end
					local v4 = offlineRequest({ Url = v3.Url, Method = "GET" })
					if not (v4 and v4.StatusCode == 200 and (#v4.Body > 0)) then
						return tbl4.SemiBold
					end
					writefile(str, v4.Body)
				end
				local regular = Enum.FontWeight.Regular
				for k, v4 in Enum.FontWeight:GetEnumItems() do
					if v4.Value == v3.Weight then
						regular = v4
					end
				end
				local str2 = index.Directory .. "/Fonts/" .. arg2 .. ".font"
				writefile(
					str2,
					Services.HttpService:JSONEncode({
						name = arg2,
						faces = { { name = "Regular", weight = v3.Weight, style = v3.Style, assetId = getcustomasset(str) } },
					})
				)
				index.FontCache[arg2] = Font.new(
					getcustomasset(str2),
					regular,
					v3.Style == "italic" and Enum.FontStyle.Italic or Enum.FontStyle.Normal
				)
				return index.FontCache[arg2]
			end
			index.PreloadFont = function(arg, font)
				if typeof(font) ~= "Font" then
					return
				end
				local str = font.Family .. font.Weight.Name .. font.Style.Name
				if index.LoadedFaces[str] then
					return
				end
				local getTextBoundsParams = Instance.new("GetTextBoundsParams")
				getTextBoundsParams.Text = "Ag"
				getTextBoundsParams.Font = font
				getTextBoundsParams.Size = 15
				getTextBoundsParams.Width = 1000
				if pcall(Services.TextService.GetTextBoundsAsync, Services.TextService, getTextBoundsParams) then
					index.LoadedFaces[str] = true
				end
			end
			index.OnFontChanged = function(arg, arg2)
				table.insert(index.FontListeners, arg2)
			end
			index.FireFontListeners = function(arg)
				for k, v3 in index.FontListeners do
					task.spawn(v3)
				end
			end
			index.SetMenuFont = function(arg, menuFont)
				local font = index:GetFont(menuFont)
				index:PreloadFont(font)
				index.MenuFont = menuFont
				index.MenuFonts = font ~= tbl4.SemiBold and { SemiBold = font, Medium = font } or nil
				for k, v3 in index.TextObjects do
					if not index.FontExempt[k] then
						k.FontFace = index.MenuFonts and index.MenuFonts[v3] or tbl4[v3]
					end
				end
				index:FireFontListeners()
			end
			index.SetFontSize = function(arg, arg2)
				index.FontSizeOffset = math.round(tonumber(arg2) or 15) - 15
				for k, v3 in index.TextSizes do
					if not index.FontExempt[k] then
						k.TextSize = v3 + index.FontSizeOffset
					end
				end
				index:FireFontListeners()
			end
			index.UpdatePreviews = function(arg, arg2)
				arg.PreviewDelta += arg2
				if arg.PreviewDelta < 1 / 60 then
					return
				end
				local n3 = arg.PreviewDelta - arg.PreviewDelta % (1 / 60)
				arg.PreviewDelta -= n3
				for k, v3 in arg.Previews do
					v3.Step(n3)
				end
			end
			index.UpdateAnimatedColorpickers = function(arg, arg2)
				arg.ColorpickerDelta += arg2
				if arg.ColorpickerDelta < 1 / 60 then
					return
				end
				arg.ColorpickerDelta %= 1 / 60
				local now = tick()
				for k, v3 in arg.AnimatedColorpickers do
					v3.Animate(now)
				end
			end
			index.CreateOption = function(arg, arg2)
				local obj = setmetatable({ Items = {}, Selected = false, Hovered = false, Height = arg2.Height or 34 }, index)
				local items = obj.Items
				items.Option = index
					:Create("TextButton", {
						Parent = arg.Instance,
						BackgroundColor3 = preset.OtherBackgrounds,
						BackgroundTransparency = 1,
						ClipsDescendants = true,
						Size = udim2(1, 0, 0, obj.Height),
					})
					:Themify("OtherBackgrounds", "BackgroundColor3")
				index:Create("UICorner", { Parent = items.Option.Instance, CornerRadius = UDim.new(0, 4) })
				items.Title = index
					:Create("TextLabel", {
						Parent = items.Option.Instance,
						Text = "",
						TextColor3 = preset.Unselected,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 1, 0),
						RichText = false,
					})
					:Themify("Unselected", "TextColor3")
					:Themify("TextColor", "TextColor3")
				items.TitlePadding = index:Create("UIPadding", {
					Parent = items.Title.Instance,
					PaddingBottom = UDim.new(0, 2),
					PaddingLeft = UDim.new(0, 8),
					PaddingRight = UDim.new(0, 8),
				})
				index:Create(
					"UIGradient",
					{ Parent = items.Option.Instance, Rotation = 90, Color = arg2.Gradient or tbl6.Button }
				)
				items.Shadow =
					index:Create("UIShadow", { Parent = items.Option.Instance, BlurRadius = UDim.new(0, 20), Transparency = 1 })
				if arg2.Accent ~= false then
					items.Accent = index
						:Create("Frame", {
							Parent = items.Option.Instance,
							BackgroundColor3 = preset.Accent,
							Position = udim2(0, -6, 0, math.floor((obj.Height - 15) / 2)),
							Size = udim22(6, 15),
							ZIndex = 2,
						})
						:Themify("Accent", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.Accent.Instance, CornerRadius = UDim.new(0, 2) })
					index
						:Create(
							"UIShadow",
							{
								Parent = items.Accent.Instance,
								BlurRadius = UDim.new(0, 5),
								Color = preset.Accent,
								Transparency = 0.84,
							}
						)
						:Themify("Accent", "Color")
					index:Create("UIGradient", { Parent = items.Accent.Instance, Rotation = 90, Color = tbl6.Bar })
				end
				obj.Update = function(arg3)
					local selected = obj.Selected
					if arg2.Background ~= false then
						items.Option:Apply({ BackgroundTransparency = selected and 0 or 1 }, arg3)
						items.Shadow:Apply({ Transparency = selected and 0.86 or 1 }, arg3)
					end
					items.Title:Apply({ TextColor3 = (selected or obj.Hovered) and preset.TextColor or preset.Unselected }, arg3)
					if arg2.Shift ~= false then
						items.TitlePadding:Apply({ PaddingLeft = UDim.new(0, selected and 11 or 8) }, arg3)
					end
					if items.Accent then
						items.Accent:Apply(
							{ Position = udim2(0, selected and -3 or -6, 0, math.floor((obj.Height - 15) / 2)) },
							arg3
						)
					end
				end
				obj.SetText = function(text)
					obj.Text = text
					items.Title.Instance.Text = text
				end
				obj.SetStatus = function(text)
					if not items.Status then
						if not text then
							return
						end
						items.Status = index
							:Create("TextLabel", {
								Parent = items.Option.Instance,
								Text = "",
								TextColor3 = preset.Inactive,
								TextXAlignment = Enum.TextXAlignment.Right,
								AnchorPoint = vector2(1, 0),
								BackgroundTransparency = 1,
								Position = udim2(1, -8, 0, 0),
								Size = udim2(0, 0, 1, 0),
								AutomaticSize = Enum.AutomaticSize.X,
								RichText = false,
							})
							:Themify("Inactive", "TextColor3")
						index:Create("UIPadding", { Parent = items.Status.Instance, PaddingBottom = UDim.new(0, 2) })
						items.Status:OnPropertyChange("AbsoluteSize", function()
							local instance = items.Status.Instance
							items.TitlePadding.Instance.PaddingRight =
								UDim.new(0, instance.Visible and math.ceil(instance.AbsoluteSize.X) + 16 or 8)
						end)
					end
					items.Status.Instance.Text = text or ""
					items.Status.Instance.Visible = text ~= nil
					items.TitlePadding.Instance.PaddingRight =
						UDim.new(0, text and math.ceil(items.Status.Instance.AbsoluteSize.X) + 16 or 8)
				end
				obj.SetSelected = function(selected, arg3)
					if obj.Selected == selected and not arg3 then
						return
					end
					obj.Selected = selected
					obj.Update(arg3)
				end
				obj.SetHovered = function(hovered)
					if obj.Hovered == hovered then
						return
					end
					obj.Hovered = hovered
					obj.Update()
				end
				items.Option:OnHover(function()
					obj.SetHovered(true)
				end, function()
					obj.SetHovered(false)
				end)
				items.Option:OnClick(function()
					if obj.Callback and obj.Text then
						obj.Callback(obj.Text)
					end
				end)
				index:RegisterThemeRefresh(function()
					obj.Update(true)
				end)
				obj.Update(true)
				return obj
			end
			index.GetDropdownPopup = function(arg)
				if index.DropdownPopup then
					return index.DropdownPopup
				end
				local dropdownPopup = setmetatable({ Open = false, Swiping = false, Items = {}, Options = {}, Pad = 20 }, index)
				local items = dropdownPopup.Items
				index.DropdownPopup = dropdownPopup
				items.Holder = index:Create("Frame", {
					Parent = index.ElementsGui.Instance,
					Visible = false,
					BackgroundTransparency = 1,
					ClipsDescendants = true,
					Size = udim22(0, 0),
					ZIndex = 200,
				})
				items.DropdownHolder = index
					:Create("Frame", {
						Parent = items.Holder.Instance,
						Active = true,
						Position = udim22(20, 20),
						Size = udim2(0, 277, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundColor3 = preset.SectionBackground,
						ZIndex = 200,
					})
					:Themify("SectionBackground", "BackgroundColor3")
				items.DropdownHolder:Panel({ Corner = 4 })
				index:Create("UIPadding", {
					Parent = items.DropdownHolder.Instance,
					PaddingTop = UDim.new(0, 6),
					PaddingBottom = UDim.new(0, 6),
					PaddingLeft = UDim.new(0, 6),
					PaddingRight = UDim.new(0, 6),
				})
				index:Create(
					"UIListLayout",
					{ Parent = items.DropdownHolder.Instance, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }
				)
				local v3 = items.DropdownHolder:SearchBox({
					LayoutOrder = 1,
					Background = "Background",
					Placeholder = "Search...",
					Callback = function()
						if not dropdownPopup.IgnoreSearch and dropdownPopup.Open then
							dropdownPopup.Render()
						end
					end,
				})
				items.Search = v3.Search
				items.Input = v3.Input
				items.OptionsHolder = index:Create("ScrollingFrame", {
					Parent = items.DropdownHolder.Instance,
					LayoutOrder = 2,
					Active = true,
					BackgroundTransparency = 1,
					Size = udim2(1, 0, 0, 0),
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = udim2(0, 0, 0, 0),
					ScrollBarThickness = 3,
					ScrollingDirection = Enum.ScrollingDirection.Y,
					ElasticBehavior = Enum.ElasticBehavior.Never,
					TopImage = tbl5.Scroll,
					MidImage = tbl5.Scroll,
					BottomImage = tbl5.Scroll,
				})
				index:Create(
					"UIListLayout",
					{ Parent = items.OptionsHolder.Instance, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }
				)
				items.OptionsPadding =
					index:Create("UIPadding", { Parent = items.OptionsHolder.Instance, PaddingRight = UDim.new(0, 9) })
				dropdownPopup.Holder = items.Holder
				dropdownPopup.Popup = items.DropdownHolder
				items.DropdownHolder:OnPropertyChange("AbsoluteSize", function()
					dropdownPopup:FitPopup()
				end)
				dropdownPopup.Render = function(arg2)
					local owner = dropdownPopup.Owner
					if not owner then
						return
					end
					local v4 = string.lower(items.Input.Instance.Text)
					local n3 = 0
					for k, v5 in owner.Options do
						local v6 = dropdownPopup.Options[k]
						if not v6 then
							v6 = items.OptionsHolder:CreateOption({ Height = fn(34, 38) })
							v6.Callback = function(arg3)
								if dropdownPopup.Owner then
									dropdownPopup.Owner.Select(arg3)
								end
							end
							dropdownPopup.Options[k] = v6
						end
						local visible = v4 == "" or string.find(string.lower(v5), v4, 1, true) ~= nil
						v6.Items.Option.Instance.LayoutOrder = k
						v6.Items.Option.Instance.Visible = visible
						v6.SetText(v5)
						v6.Hovered = false
						v6.SetSelected(owner.IsSelected(v5), arg2)
						if visible then
							n3 += 1
						end
					end
					for i = #owner.Options + 1, #dropdownPopup.Options do
						dropdownPopup.Options[i].Items.Option.Instance.Visible = false
						dropdownPopup.Options[i].Text = nil
					end
					local maxOptions = owner.MaxOptions or 4
					local n4 = math.min(n3, maxOptions)
					local flag = n3 > maxOptions
					local n5 = n4 > 0 and n4 * fn(34, 38) + (n4 - 1) * 2 or 0
					items.OptionsHolder.Instance.ScrollBarThickness = flag and (owner.ScrollBarThickness or 3) or 0
					items.OptionsPadding.Instance.PaddingRight =
						UDim.new(0, flag and (owner.ScrollBarThickness or 3) > 0 and 9 or 0)
					items.OptionsHolder.Instance.Visible = n3 > 0
					if not flag then
						items.OptionsHolder.Instance.CanvasPosition = Vector2.zero
					end
					items.OptionsHolder:Apply({ Size = udim2(1, 0, 0, n5) }, arg2)
				end
				dropdownPopup.Show = function(owner)
					if
						dropdownPopup.Owner
						and dropdownPopup.Owner ~= owner
						and dropdownPopup.Open
						and dropdownPopup.Owner.OnClose
					then
						dropdownPopup.Owner.OnClose()
					end
					if not owner.KeepPopups then
						index:ClosePopups(dropdownPopup)
					end
					dropdownPopup.Owner = owner
					dropdownPopup.Open = true
					items.DropdownHolder.Instance.Size =
						udim2(0, math.max(math.floor(owner.Items.Outline.Instance.AbsoluteSize.X), owner.MinWidth or 0), 0, 0)
					items.Search.Instance.Visible = owner.Search == true
					dropdownPopup.IgnoreSearch = true
					items.Input.Instance.Text = ""
					dropdownPopup.IgnoreSearch = false
					dropdownPopup.Render(true)
					dropdownPopup.Place = function()
						dropdownPopup:PlacePopup(owner.Items.Outline.Instance, 6)
					end
					dropdownPopup:Swipe(true)
				end
				dropdownPopup.Close = function()
					if not dropdownPopup.Open then
						return
					end
					dropdownPopup.Open = false
					dropdownPopup.ClosedAt = tick()
					dropdownPopup.ClosedPosition = items.DropdownHolder.Instance.AbsolutePosition
					dropdownPopup.ClosedSize = items.DropdownHolder.Instance.AbsoluteSize
					if dropdownPopup.Owner and dropdownPopup.Owner.OnClose then
						dropdownPopup.Owner.OnClose()
					end
					items.Input.Instance:ReleaseFocus()
					dropdownPopup:Swipe(false)
				end
				dropdownPopup.IsHovering = function(arg2)
					if dropdownPopup.Open then
						return items.DropdownHolder:IsPointInside(arg2)
					end
					if dropdownPopup.ClosedAt and (tick() - dropdownPopup.ClosedAt < 0.1) then
						local closedPosition, closedSize = dropdownPopup.ClosedPosition, dropdownPopup.ClosedSize
						return arg2.X >= closedPosition.X
							and arg2.X <= closedPosition.X + closedSize.X
							and arg2.Y >= closedPosition.Y
							and arg2.Y <= closedPosition.Y + closedSize.Y
					end
					return false
				end
				index:Connect(Services.UserInputService.InputBegan, function(arg2)
					if not dropdownPopup.Open then
						return
					end
					if
						arg2.UserInputType ~= Enum.UserInputType.MouseButton1 and arg2.UserInputType ~= Enum.UserInputType.Touch
					then
						return
					end
					local v4 = vector2(arg2.Position.X, arg2.Position.Y)
					if
						items.DropdownHolder:IsPointInside(v4)
						or (
							dropdownPopup.Owner
							and (
								dropdownPopup.Owner.Items.Outline:IsPointInside(v4)
								or dropdownPopup.Owner.Items.Object:IsPointInside(v4)
							)
						)
					then
						return
					end
					dropdownPopup.Close()
				end)
				index:Connect(Services.UserInputService.InputChanged, function(arg2)
					if
						dropdownPopup.Open
						and arg2.UserInputType == Enum.UserInputType.MouseWheel
						and not items.DropdownHolder:IsPointInside(index:GetMousePosition())
						and not (dropdownPopup.Owner and dropdownPopup.Owner.KeepPopups)
					then
						dropdownPopup.Close()
					end
				end)
				return dropdownPopup
			end
			index.NewKey = function(arg)
				if arg.Binding then
					return
				end
				task.wait()
				arg.Listening = true
				arg.UpdateVisual()
				arg.Binding = index:Connect(Services.UserInputService.InputBegan, function(arg2)
					if arg2.UserInputType ~= Enum.UserInputType.Keyboard and not tbl2[arg2.UserInputType] then
						return
					end
					local keyCode = arg2.UserInputType == Enum.UserInputType.Keyboard and arg2.KeyCode or arg2.UserInputType
					local binding = arg.Binding
					local escape = keyCode == Enum.KeyCode.Backspace and Enum.KeyCode.Escape or keyCode
					local flag = arg.Quick and keyCode == Enum.UserInputType.MouseButton1
					if binding and binding.Connection then
						binding.Connection:Disconnect()
					end
					arg.Listening = false
					task.spawn(function()
						if flag then
							arg.UpdateVisual()
						else
							arg.Set(escape)
						end
					end)
					task.defer(function()
						if arg.Binding == binding then
							arg.Binding = nil
						end
					end)
				end)
			end
			index.CreateSwitch = function(arg, arg2)
				arg2 = arg2 or {}
				local obj = setmetatable({ Items = {}, Value = false }, index)
				local items = obj.Items
				local v3, v4, v5 = fn(40, 46), fn(20, 24), fn(14, 18)
				items.Toggle = index
					:Create("Frame", {
						Parent = arg.Instance,
						LayoutOrder = arg2.LayoutOrder or 2,
						BackgroundColor3 = preset.OtherBackgrounds,
						BackgroundTransparency = 0.08,
						Size = udim22(v3, v4),
					})
					:Themify("OtherBackgrounds", "BackgroundColor3")
					:Themify("Accent", "BackgroundColor3")
				index:Create("UICorner", { Parent = items.Toggle.Instance, CornerRadius = UDim.new(0, v4 / 2) })
				items.Knob = index
					:Create("Frame", {
						Parent = items.Toggle.Instance,
						AnchorPoint = vector2(0.5, 0.5),
						BackgroundColor3 = preset.Inactive,
						Position = udim2(0, v4 / 2, 0.5, 0),
						Size = udim22(v5, v5),
					})
					:Themify("Inactive", "BackgroundColor3")
					:Themify("TextColor", "BackgroundColor3")
				index:Create("UICorner", { Parent = items.Knob.Instance, CornerRadius = UDim.new(0, v5 / 2) })
				index:Create("UIShadow", { Parent = items.Knob.Instance, BlurRadius = UDim.new(0, 5), Transparency = 0.86 })
				index:Create("UIGradient", { Parent = items.Knob.Instance, Color = tbl6.Fill })
				items.Gradient =
					index:Create("UIGradient", { Parent = items.Toggle.Instance, Rotation = 90, Color = tbl6.Element })
				index:Create("UIShadow", { Parent = items.Toggle.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
				obj.Set = function(arg3, arg4)
					obj.Value = arg3 == true
					items.Gradient.Instance.Color = obj.Value and tbl6.Fill or tbl6.Element
					items.Gradient.Instance.Rotation = obj.Value and 0 or 90
					items.Toggle:Apply({ BackgroundColor3 = obj.Value and preset.Accent or preset.OtherBackgrounds }, arg4)
					items.Knob:Apply({
						Position = udim2(0, obj.Value and v3 - v4 / 2 or v4 / 2, 0.5, 0),
						BackgroundColor3 = obj.Value and preset.TextColor or preset.Inactive,
					}, arg4)
					if arg4 then
						items.Knob.Instance.Size = udim22(v5, v5)
						return
					end
					obj.StretchIdx = (obj.StretchIdx or 0) + 1
					local stretchIdx = obj.StretchIdx
					items.Knob
						:Tween(
							{ Size = udim22(v5 + 6, v5) },
							TweenInfo.new(index.TweeningSpeed * 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
						).Completed
						:Connect(function()
							if obj.StretchIdx ~= stretchIdx then
								return
							end
							items.Knob:Tween(
								{ Size = udim22(v5, v5) },
								TweenInfo.new(index.TweeningSpeed * 0.7, index.EasingStyle, Enum.EasingDirection.Out)
							)
						end)
				end
				index:RegisterThemeRefresh(function()
					obj.Set(obj.Value, true)
				end)
				obj.Set(arg2.Default == true, true)
				return obj
			end
			index.GetKeypickerPopup = function(arg)
				if index.KeypickerPopup then
					return index.KeypickerPopup
				end
				local keypickerPopup =
					setmetatable({ Open = false, Swiping = false, Items = {}, Options = {}, Pad = 20 }, index)
				local items = keypickerPopup.Items
				index.KeypickerPopup = keypickerPopup
				items.Holder = index:Create("Frame", {
					Parent = index.ElementsGui.Instance,
					Visible = false,
					BackgroundTransparency = 1,
					ClipsDescendants = true,
					Size = udim22(0, 0),
					ZIndex = 210,
				})
				items.KeypickerPopup = index
					:Create("Frame", {
						Parent = items.Holder.Instance,
						Active = true,
						Position = udim22(20, 20),
						Size = udim2(0, 150, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundColor3 = preset.SectionBackground,
						ZIndex = 210,
					})
					:Themify("SectionBackground", "BackgroundColor3")
				items.KeypickerPopup:Panel()
				index:Create("UIPadding", {
					Parent = items.KeypickerPopup.Instance,
					PaddingTop = UDim.new(0, 6),
					PaddingBottom = UDim.new(0, 6),
					PaddingLeft = UDim.new(0, 6),
					PaddingRight = UDim.new(0, 6),
				})
				index:Create(
					"UIListLayout",
					{ Parent = items.KeypickerPopup.Instance, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }
				)
				items.Modes = index:Create(
					"Frame",
					{
						Parent = items.KeypickerPopup.Instance,
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 82),
					}
				)
				items.ModeIndicator = index
					:Create(
						"Frame",
						{ Parent = items.Modes.Instance, BackgroundColor3 = preset.OtherBackgrounds, Size = udim2(1, 0, 0, 26) }
					)
					:Themify("OtherBackgrounds", "BackgroundColor3")
				index:Create("UICorner", { Parent = items.ModeIndicator.Instance, CornerRadius = UDim.new(0, 4) })
				index:Create("UIGradient", { Parent = items.ModeIndicator.Instance, Rotation = 90, Color = tbl6.Element })
				index:Create(
					"UIShadow",
					{ Parent = items.ModeIndicator.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
				)
				items.ModeList = index:Create(
					"Frame",
					{ Parent = items.Modes.Instance, BackgroundTransparency = 1, Size = udim2(1, 0, 1, 0), ZIndex = 2 }
				)
				index:Create(
					"UIListLayout",
					{ Parent = items.ModeList.Instance, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }
				)
				for k, v3 in { "Toggle", "Hold", "Always" } do
					local v4 = items.ModeList:CreateOption({
						Height = 26,
						Accent = false,
						Shift = false,
						Background = false,
						Gradient = tbl6.Element,
					})
					v4.Index = k
					v4.Items.Option.Instance.LayoutOrder = k
					v4.SetText(v3)
					v4.Callback = function(arg2)
						if keypickerPopup.Keypicker then
							keypickerPopup.Keypicker.Set(arg2)
							keypickerPopup.Update()
						end
					end
					keypickerPopup.Options[v3] = v4
				end
				index:Create(
					"Frame",
					{
						Parent = items.KeypickerPopup.Instance,
						LayoutOrder = 4,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 2),
					}
				)
				index
					:Create(
						"Frame",
						{
							Parent = items.KeypickerPopup.Instance,
							LayoutOrder = 5,
							BackgroundColor3 = preset.Outline,
							Size = udim2(1, 0, 0, 1),
						}
					)
					:Themify("Outline", "BackgroundColor3")
				index:Create(
					"Frame",
					{
						Parent = items.KeypickerPopup.Instance,
						LayoutOrder = 6,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 2),
					}
				)
				items.Show = index:Create("TextButton", {
					Parent = items.KeypickerPopup.Instance,
					LayoutOrder = 7,
					BackgroundTransparency = 1,
					Size = udim2(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
				})
				index:Create("UIListLayout", {
					Parent = items.Show.Instance,
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Center,
				})
				index:Create(
					"UIPadding",
					{
						Parent = items.Show.Instance,
						PaddingBottom = UDim.new(0, 4),
						PaddingLeft = UDim.new(0, 8),
						PaddingTop = UDim.new(0, 4),
					}
				)
				items.ShowTitle = index:Create("TextLabel", {
					Parent = items.Show.Instance,
					LayoutOrder = 1,
					Text = "Show in List",
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Size = udim2(0, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
				})
				index:Create("UIFlexItem", { Parent = items.ShowTitle.Instance, FlexMode = Enum.UIFlexMode.Fill })
				index:Create("UIPadding", { Parent = items.ShowTitle.Instance, PaddingBottom = UDim.new(0, 4) })
				items.Switch = items.Show:CreateSwitch({ LayoutOrder = 2 })
				local v3 = items.KeypickerPopup:CreateOption({ Height = 26, Accent = false, Shift = false })
				v3.Items.Option.Instance.LayoutOrder = 8
				v3.SetText("Remove Key")
				v3.Callback = function()
					local keypicker = keypickerPopup.Keypicker
					keypickerPopup.Close()
					if keypicker then
						keypicker.Set(Enum.KeyCode.Escape)
					end
				end
				keypickerPopup.Holder = items.Holder
				keypickerPopup.Popup = items.KeypickerPopup
				items.KeypickerPopup:OnPropertyChange("AbsoluteSize", function()
					keypickerPopup:FitPopup()
				end)
				keypickerPopup.Update = function(arg2)
					local keypicker = keypickerPopup.Keypicker
					if not keypicker then
						return
					end
					for k, v4 in keypickerPopup.Options do
						v4.SetSelected(keypicker.Mode == k, arg2)
					end
					local v4 = keypickerPopup.Options[keypicker.Mode]
					items.ModeIndicator:Apply({ Position = udim22(0, ((v4 and v4.Index or 1) - 1) * 28) }, arg2)
					items.Switch.Set(keypicker.ShowInList, arg2)
				end
				items.Show:OnClick(function()
					local keypicker = keypickerPopup.Keypicker
					if keypicker then
						keypicker.SetShowInList(not keypicker.ShowInList)
						keypickerPopup.Update()
					end
				end)
				keypickerPopup.Show = function(keypicker, anchor)
					if keypickerPopup.Open and keypickerPopup.Keypicker == keypicker then
						keypickerPopup.Close()
						return
					end
					index:ClosePopups(keypickerPopup)
					keypickerPopup.Keypicker = keypicker
					keypickerPopup.Anchor = anchor
					keypickerPopup.Open = true
					keypickerPopup.Update(true)
					keypickerPopup.Place = function()
						keypickerPopup:PlacePopup(anchor.Instance, 6)
					end
					keypickerPopup:Swipe(true)
				end
				keypickerPopup.Close = function()
					if not keypickerPopup.Open then
						return
					end
					keypickerPopup.Open = false
					keypickerPopup:Swipe(false)
				end
				index:Connect(Services.UserInputService.InputBegan, function(arg2)
					if
						not keypickerPopup.Open
						or (
							arg2.UserInputType ~= Enum.UserInputType.MouseButton1
							and arg2.UserInputType ~= Enum.UserInputType.Touch
							and arg2.UserInputType ~= Enum.UserInputType.MouseButton2
						)
					then
						return
					end
					local v4 = vector2(arg2.Position.X, arg2.Position.Y)
					if
						items.KeypickerPopup:IsPointInside(v4)
						or (keypickerPopup.Anchor and keypickerPopup.Anchor:IsPointInside(v4))
					then
						return
					end
					keypickerPopup.Close()
				end)
				index:Connect(Services.UserInputService.InputChanged, function(arg2)
					if
						keypickerPopup.Open
						and arg2.UserInputType == Enum.UserInputType.MouseWheel
						and not items.KeypickerPopup:IsPointInside(index:GetMousePosition())
					then
						keypickerPopup.Close()
					end
				end)
				return keypickerPopup
			end
			index.GetColorpickerPopup = function(arg)
				if index.ColorpickerPopup then
					return index.ColorpickerPopup
				end
				local colorpickerPopup = setmetatable({ Open = false, Swiping = false, Items = {}, Pad = 20 }, index)
				local items = colorpickerPopup.Items
				index.ColorpickerPopup = colorpickerPopup
				items.Holder = index:Create("Frame", {
					Parent = index.ElementsGui.Instance,
					Visible = false,
					BackgroundTransparency = 1,
					ClipsDescendants = true,
					Size = udim22(0, 0),
					ZIndex = 150,
				})
				items.Colorpicker = index
					:Create("Frame", {
						Parent = items.Holder.Instance,
						Active = true,
						Position = udim22(20, 20),
						Size = udim2(0, 230, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundColor3 = preset.SectionBackground,
						ZIndex = 150,
					})
					:Themify("SectionBackground", "BackgroundColor3")
				items.Colorpicker:Panel()
				index:Create("UIPadding", {
					Parent = items.Colorpicker.Instance,
					PaddingTop = UDim.new(0, 8),
					PaddingBottom = UDim.new(0, 8),
					PaddingLeft = UDim.new(0, 8),
					PaddingRight = UDim.new(0, 8),
				})
				index:Create(
					"UIListLayout",
					{ Parent = items.Colorpicker.Instance, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }
				)
				items.SatVal = index:Create("Frame", {
					Parent = items.Colorpicker.Instance,
					LayoutOrder = 1,
					Active = true,
					BackgroundColor3 = Color3.fromRGB(255, 0, 0),
					Size = udim2(1, 0, 0, 150),
				})
				index:Create("UICorner", { Parent = items.SatVal.Instance, CornerRadius = UDim.new(0, 4) })
				index:Create("UIShadow", { Parent = items.SatVal.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
				index
					:Create(
						"UIStroke",
						{
							Parent = items.SatVal.Instance,
							BorderOffset = UDim.new(0, -1),
							Color = preset.Outline,
							Transparency = 0.5,
						}
					)
					:Themify("Outline", "Color")
				items.Saturation = index:Create("Frame", { Parent = items.SatVal.Instance, Size = udim2(1, 0, 1, 0) })
				index:Create("UICorner", { Parent = items.Saturation.Instance, CornerRadius = UDim.new(0, 4) })
				index:Create(
					"UIGradient",
					{ Parent = items.Saturation.Instance, Transparency = numberSequence({ new(0, 0), new(1, 1) }) }
				)
				items.Value = index:Create(
					"Frame",
					{ Parent = items.SatVal.Instance, BackgroundColor3 = Color3.fromRGB(0, 0, 0), Size = udim2(1, 0, 1, 0) }
				)
				index:Create("UICorner", { Parent = items.Value.Instance, CornerRadius = UDim.new(0, 4) })
				index:Create(
					"UIGradient",
					{ Parent = items.Value.Instance, Rotation = 90, Transparency = numberSequence({ new(0, 1), new(1, 0) }) }
				)
				items.SatValDragger =
					index:Create("Frame", { Parent = items.SatVal.Instance, Size = udim22(12, 12), ZIndex = 3 })
				index:Create("UICorner", { Parent = items.SatValDragger.Instance, CornerRadius = UDim.new(1, 0) })
				index:Create(
					"UIStroke",
					{ Parent = items.SatValDragger.Instance, BorderOffset = UDim.new(0, -2), Color = color, Thickness = 2 }
				)
				index:Create(
					"UIShadow",
					{ Parent = items.SatValDragger.Instance, BlurRadius = UDim.new(0, 6), Transparency = 0.7 }
				)
				items.Hue = index:Create(
					"Frame",
					{ Parent = items.Colorpicker.Instance, LayoutOrder = 2, Active = true, Size = udim2(1, 0, 0, 14) }
				)
				index:Create("UICorner", { Parent = items.Hue.Instance, CornerRadius = UDim.new(0, 4) })
				index:Create("UIShadow", { Parent = items.Hue.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
				index
					:Create(
						"UIStroke",
						{ Parent = items.Hue.Instance, BorderOffset = UDim.new(0, -1), Color = preset.Outline, Transparency = 0.5 }
					)
					:Themify("Outline", "Color")
				index:Create("UIGradient", { Parent = items.Hue.Instance, Color = tbl6.Hue })
				items.HueDragger = index:Create("Frame", { Parent = items.Hue.Instance, Size = udim22(14, 14), ZIndex = 3 })
				index:Create("UICorner", { Parent = items.HueDragger.Instance, CornerRadius = UDim.new(1, 0) })
				index:Create(
					"UIStroke",
					{ Parent = items.HueDragger.Instance, BorderOffset = UDim.new(0, -2), Color = color, Thickness = 2 }
				)
				index:Create(
					"UIShadow",
					{ Parent = items.HueDragger.Instance, BlurRadius = UDim.new(0, 8), Transparency = 0.45 }
				)
				items.Alpha = index:Create(
					"Frame",
					{ Parent = items.Colorpicker.Instance, LayoutOrder = 3, Active = true, Size = udim2(1, 0, 0, 14) }
				)
				index:Create("UICorner", { Parent = items.Alpha.Instance, CornerRadius = UDim.new(0, 4) })
				index:Create("UIShadow", { Parent = items.Alpha.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
				index
					:Create(
						"UIStroke",
						{
							Parent = items.Alpha.Instance,
							BorderOffset = UDim.new(0, -1),
							Color = preset.Outline,
							Transparency = 0.5,
						}
					)
					:Themify("Outline", "Color")
				items.AlphaColor =
					index:Create("Frame", { Parent = items.Alpha.Instance, Size = udim2(1, 0, 1, 0), ZIndex = 2 })
				index:Create("UICorner", { Parent = items.AlphaColor.Instance, CornerRadius = UDim.new(0, 4) })
				index:Create(
					"UIGradient",
					{ Parent = items.AlphaColor.Instance, Transparency = numberSequence({ new(0, 0), new(1, 1) }) }
				)
				items.AlphaDragger = index:Create("Frame", { Parent = items.Alpha.Instance, Size = udim22(14, 14), ZIndex = 3 })
				index:Create("UICorner", { Parent = items.AlphaDragger.Instance, CornerRadius = UDim.new(1, 0) })
				index:Create(
					"UIStroke",
					{ Parent = items.AlphaDragger.Instance, BorderOffset = UDim.new(0, -2), Color = color, Thickness = 2 }
				)
				index:Create(
					"UIShadow",
					{ Parent = items.AlphaDragger.Instance, BlurRadius = UDim.new(0, 8), Transparency = 0.45 }
				)
				items.Checker = index:Create("ImageLabel", {
					Parent = items.Alpha.Instance,
					Image = tbl5.Checker,
					ResampleMode = Enum.ResamplerMode.Pixelated,
					ScaleType = Enum.ScaleType.Tile,
					TileSize = udim22(8, 8),
					BackgroundTransparency = 1,
					Size = udim2(1, 0, 1, 0),
				})
				index:Create("UICorner", { Parent = items.Checker.Instance, CornerRadius = UDim.new(0, 4) })
				items.Input = index
					:Create("TextBox", {
						Parent = items.Colorpicker.Instance,
						LayoutOrder = 4,
						ClearTextOnFocus = false,
						PlaceholderText = "...",
						PlaceholderColor3 = preset.Placeholder,
						Text = "",
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundColor3 = preset.OtherBackgrounds,
						Size = udim2(1, 0, 0, 28),
						ClipsDescendants = true,
						RichText = false,
					})
					:Themify("OtherBackgrounds", "BackgroundColor3")
					:Themify("Placeholder", "PlaceholderColor3")
					:Themify("Accent", "TextColor3")
				index:Create("UIPadding", {
					Parent = items.Input.Instance,
					PaddingBottom = UDim.new(0, 2),
					PaddingLeft = UDim.new(0, 8),
					PaddingRight = UDim.new(0, 8),
				})
				items.Input:Box()
				items.Animations = index:Create("Frame", {
					Parent = items.Colorpicker.Instance,
					LayoutOrder = 5,
					BackgroundTransparency = 1,
					Size = udim2(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
				})
				index:Create(
					"UIListLayout",
					{ Parent = items.Animations.Instance, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }
				)
				items.AnimationsTitle = index:Create("TextLabel", {
					Parent = items.Animations.Instance,
					LayoutOrder = 1,
					Text = "Animations",
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Size = udim2(1, 0, 0, 20),
				})
				index:Create("UIPadding", { Parent = items.AnimationsTitle.Instance, PaddingBottom = UDim.new(0, 6) })
				items.AnimationsOutline = index
					:Create("TextButton", {
						Parent = items.Animations.Instance,
						LayoutOrder = 2,
						BackgroundColor3 = preset.OtherBackgrounds,
						Size = udim2(1, 0, 0, fn(28, 34)),
					})
					:Themify("OtherBackgrounds", "BackgroundColor3")
				index:Create("UIListLayout", {
					Parent = items.AnimationsOutline.Instance,
					Padding = UDim.new(0, 8),
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Center,
				})
				index:Create(
					"UIPadding",
					{ Parent = items.AnimationsOutline.Instance, PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 10) }
				)
				items.AnimationsOutline:Box()
				items.AnimationsValue = index:Create("TextLabel", {
					Parent = items.AnimationsOutline.Instance,
					LayoutOrder = 1,
					Text = "None",
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Size = udim2(0, 0, 1, 0),
					RichText = false,
				})
				index:Create("UIFlexItem", { Parent = items.AnimationsValue.Instance, FlexMode = Enum.UIFlexMode.Fill })
				index:Create(
					"UIPadding",
					{ Parent = items.AnimationsValue.Instance, PaddingBottom = UDim.new(0, 2), PaddingLeft = UDim.new(0, -1) }
				)
				items.AnimationsArrowHolder = index:Create(
					"Frame",
					{
						Parent = items.AnimationsOutline.Instance,
						LayoutOrder = 2,
						BackgroundTransparency = 1,
						Size = udim2(0, 7, 1, 0),
					}
				)
				items.AnimationsArrow = index
					:Create("ImageLabel", {
						Parent = items.AnimationsArrowHolder.Instance,
						Image = tbl5.Arrow,
						ImageColor3 = preset.Unselected,
						BackgroundTransparency = 1,
						AnchorPoint = vector2(0.5, 0.5),
						Position = udim2(0.5, 0, 0.5, 0),
						Size = udim22(7, 13),
					})
					:Themify("Unselected", "ImageColor3")
					:Themify("Accent", "ImageColor3")
				index:Create(
					"UIShadow",
					{ Parent = items.AnimationsArrow.Instance, BlurRadius = UDim.new(0, 5), Transparency = 0.86 }
				)
				colorpickerPopup.Holder = items.Holder
				colorpickerPopup.Popup = items.Colorpicker
				items.Colorpicker:OnPropertyChange("AbsoluteSize", function()
					colorpickerPopup:FitPopup()
				end)
				local fn7 = function()
					return TweenInfo.new(index.TweeningSpeed * 0.5, index.EasingStyle, Enum.EasingDirection.Out)
				end
				colorpickerPopup.Sync = function(arg2)
					local owner = colorpickerPopup.Owner
					if not owner then
						return
					end
					local v3, v4, v5 = owner.GetHSV()
					local transparency = owner.Transparency
					local color2 = Color3.fromHSV(v3, v4, v5)
					items.SatVal.Instance.BackgroundColor3 = Color3.fromHSV(v3, 1, 1)
					items.HueDragger.Instance.BackgroundColor3 = Color3.fromHSV(v3, 1, 1)
					items.SatValDragger.Instance.BackgroundColor3 = color2
					items.AlphaDragger.Instance.BackgroundColor3 = color2
					items.AlphaColor.Instance.BackgroundColor3 = color2
					local tbl10 = {
						[items.SatValDragger] = udim2(v4, -math.round(12 * v4), 1 - v5, -math.round(12 * (1 - v5))),
						[items.HueDragger] = udim2(v3, -math.round(14 * v3), 0, 0),
						[items.AlphaDragger] = udim2(transparency, -math.round(14 * transparency), 0, 0),
					}
					for k, v6 in tbl10 do
						if arg2 then
							k.Instance.Position = v6
						else
							if k.SyncTween then
								k.SyncTween:Cancel()
							end
							k.SyncTween = k:Tween({ Position = v6 }, fn7())
						end
					end
					if not colorpickerPopup.Focused then
						items.Input.Instance.Text = index:ColorToRgbString(color2, owner.AlphaEnabled and 1 - transparency or nil)
					end
					items.AnimationsValue.Instance.Text = owner.Animation
				end
				colorpickerPopup.Drag = function()
					local owner = colorpickerPopup.Owner
					if not owner then
						return
					end
					local mousePosition = index:GetMousePosition()
					local n3, n4, n5 = owner.GetHSV()
					local transparency = owner.Transparency
					if colorpickerPopup.Dragging == "SatVal" then
						local instance = items.SatVal.Instance
						n4 = math.clamp(
							(mousePosition.X - instance.AbsolutePosition.X - 6) / math.max(instance.AbsoluteSize.X - 12, 1),
							0,
							1
						)
						n5 = 1
							- math.clamp(
								(mousePosition.Y - instance.AbsolutePosition.Y - 6) / math.max(instance.AbsoluteSize.Y - 12, 1),
								0,
								1
							)
					elseif colorpickerPopup.Dragging == "Hue" then
						local instance = items.Hue.Instance
						n3 = math.clamp(
							(mousePosition.X - instance.AbsolutePosition.X - 7) / math.max(instance.AbsoluteSize.X - 14, 1),
							0,
							1
						)
					elseif colorpickerPopup.Dragging == "Alpha" then
						local instance = items.Alpha.Instance
						transparency = math.clamp(
							(mousePosition.X - instance.AbsolutePosition.X - 7) / math.max(instance.AbsoluteSize.X - 14, 1),
							0,
							1
						)
					end
					owner.SetHSV(n3, n4, n5, transparency, true)
				end
				for k, v3 in { SatVal = items.SatVal, Hue = items.Hue, Alpha = items.Alpha } do
					v3:OnDrag(colorpickerPopup.Drag, function(arg2)
						colorpickerPopup.Dragging = arg2 and k or nil
						if arg2 then
							colorpickerPopup.Drag()
						elseif colorpickerPopup.Owner then
							colorpickerPopup.Owner.Fire()
						end
					end)
				end
				index:Connect(items.Input.Instance.Focused, function()
					colorpickerPopup.Focused = true
					items.Input:Apply({ TextColor3 = preset.Accent })
				end)
				index:Connect(items.Input.Instance.FocusLost, function()
					colorpickerPopup.Focused = false
					items.Input:Apply({ TextColor3 = preset.TextColor })
					local owner = colorpickerPopup.Owner
					if not owner then
						return
					end
					local v3, v4 = index:ColorFromString(items.Input.Instance.Text)
					if v3 then
						owner.Set(v3, owner.AlphaEnabled and v4 and 1 - v4 or nil)
					else
						colorpickerPopup.Sync(true)
					end
				end)
				colorpickerPopup.AnimationDropdown = {
					Options = { "None", "Rainbow", "Breathing", "Rainbow + Fading" },
					MaxOptions = 4,
					ScrollBarThickness = 0,
					KeepPopups = true,
					Items = { Outline = items.AnimationsOutline },
					IsSelected = function(arg2)
						return colorpickerPopup.Owner ~= nil and colorpickerPopup.Owner.Animation == arg2
					end,
					Select = function(arg2)
						if colorpickerPopup.Owner then
							colorpickerPopup.Owner.SetAnimation(arg2)
						end
						index:GetDropdownPopup().Close()
					end,
					OnClose = function()
						items.AnimationsArrow:Apply({ Rotation = 0, ImageColor3 = preset.Unselected })
					end,
				}
				items.AnimationsOutline:OnClick(function()
					local dropdownPopup = index:GetDropdownPopup()
					if dropdownPopup.Open and dropdownPopup.Owner == colorpickerPopup.AnimationDropdown then
						dropdownPopup.Close()
						return
					end
					dropdownPopup.Show(colorpickerPopup.AnimationDropdown)
					items.AnimationsArrow:Apply({ Rotation = 90, ImageColor3 = preset.Accent })
				end)
				colorpickerPopup.Show = function(owner)
					if colorpickerPopup.Open and colorpickerPopup.Owner == owner then
						colorpickerPopup.Close()
						return
					end
					index:ClosePopups(colorpickerPopup)
					colorpickerPopup.Owner = owner
					colorpickerPopup.Open = true
					items.Alpha.Instance.Visible = owner.AlphaEnabled
					items.Animations.Instance.Visible = owner.AnimationsEnabled
					colorpickerPopup.AnimationDropdown.Options = owner.AnimationOptions
						or { "None", "Rainbow", "Breathing", "Rainbow + Fading" }
					colorpickerPopup.Sync(true)
					colorpickerPopup.Place = function()
						colorpickerPopup:PlacePopup(owner.Items.Picker.Instance, 6)
					end
					colorpickerPopup:Swipe(true)
				end
				colorpickerPopup.Close = function()
					if not colorpickerPopup.Open then
						return
					end
					colorpickerPopup.Open = false
					colorpickerPopup.Dragging = nil
					local dropdownPopup = index.DropdownPopup
					if dropdownPopup and dropdownPopup.Open and dropdownPopup.Owner == colorpickerPopup.AnimationDropdown then
						dropdownPopup.Close()
					end
					items.Input.Instance:ReleaseFocus()
					colorpickerPopup:Swipe(false)
				end
				index:Connect(Services.UserInputService.InputBegan, function(arg2)
					if
						not colorpickerPopup.Open
						or (
							arg2.UserInputType ~= Enum.UserInputType.MouseButton1 and arg2.UserInputType ~= Enum.UserInputType.Touch
						)
					then
						return
					end
					local v3 = vector2(arg2.Position.X, arg2.Position.Y)
					local dropdownPopup = index.DropdownPopup
					if
						items.Colorpicker:IsPointInside(v3)
						or (colorpickerPopup.Owner and colorpickerPopup.Owner.Items.Picker:IsPointInside(v3))
						or (dropdownPopup and dropdownPopup.IsHovering(v3))
					then
						return
					end
					colorpickerPopup.Close()
				end)
				index:Connect(Services.UserInputService.InputChanged, function(arg2)
					if
						colorpickerPopup.Open
						and not colorpickerPopup.Dragging
						and arg2.UserInputType == Enum.UserInputType.MouseWheel
						and not items.Colorpicker:IsPointInside(index:GetMousePosition())
					then
						colorpickerPopup.Close()
					end
				end)
				index:RegisterThemeRefresh(function()
					items.Input.Instance.TextColor3 = colorpickerPopup.Focused and preset.Accent or preset.TextColor
				end)
				return colorpickerPopup
			end
			do
				local n3 = 8
				local n4 = 20
				local n5 = 16
				local fn7 = function()
					local v3 = table.clone(index.Notifications)
					table.sort(v3, function(arg, arg2)
						return arg.Index < arg2.Index
					end)
					return v3
				end
				index.Notify = function(arg, arg2)
					arg = index
					arg2 = arg2 or {}
					arg.NotifIdx = (arg.NotifIdx or 0) + 1
					local tbl10 = {
						Title = tostring(arg2.Title or arg2.Text or "Notification"),
						Description = arg2.Description or arg2.Desc,
						Duration = arg2.Duration or arg2.Time or arg2.Lifetime or 3,
						Color = arg2.Color,
						AccentBar = arg2.Accent ~= false and arg2.AccentBar ~= false,
						Bar = arg2.Bar ~= false,
						Items = {},
						Status = true,
						Tick = tick(),
						Index = arg.NotifIdx,
						IsAnim = false,
					}
					local items = tbl10.Items
					do
						items.Canvas = index:Create("CanvasGroup", {
							Parent = index.Overlay.Instance,
							GroupTransparency = 1,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
							ZIndex = 100,
						})
						index:Create("UIPadding", {
							Parent = items.Canvas.Instance,
							PaddingTop = UDim.new(0, n4),
							PaddingBottom = UDim.new(0, n4),
							PaddingRight = UDim.new(0, n4),
							PaddingLeft = UDim.new(0, n4),
						})
						items.Notification = index
							:Create("Frame", {
								Parent = items.Canvas.Instance,
								BackgroundColor3 = preset.SectionBackground,
								Size = udim2(0, index.NotificationWidth, 0, 0),
								AutomaticSize = Enum.AutomaticSize.Y,
							})
							:Themify("SectionBackground", "BackgroundColor3")
						items.Notification:Panel()
						index:Create("UIPadding", {
							Parent = items.Notification.Instance,
							PaddingTop = UDim.new(0, 9),
							PaddingBottom = UDim.new(0, 10),
							PaddingRight = UDim.new(0, 10),
							PaddingLeft = UDim.new(0, 10),
						})
						index:Create(
							"UIListLayout",
							{ Parent = items.Notification.Instance, Padding = UDim.new(0, 9), SortOrder = Enum.SortOrder.LayoutOrder }
						)
						items.Body = index:Create("Frame", {
							Parent = items.Notification.Instance,
							LayoutOrder = 1,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						index:Create("UIListLayout", {
							Parent = items.Body.Instance,
							ItemLineAlignment = Enum.ItemLineAlignment.Stretch,
							Padding = UDim.new(0, 8),
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
						})
						if tbl10.AccentBar then
							items.Accent = index:Create("Frame", {
								Parent = items.Body.Instance,
								LayoutOrder = 1,
								BackgroundColor3 = tbl10.Color or preset.Accent,
								Size = udim2(0, 3, 0, 0),
							})
							index:Create("UICorner", { Parent = items.Accent.Instance, CornerRadius = UDim.new(1, 0) })
							items.AccentGlow = index:Create("UIShadow", {
								Parent = items.Accent.Instance,
								BlurRadius = UDim.new(0, 10),
								Color = tbl10.Color or preset.Accent,
								Transparency = 0.85,
							})
							index:Create("UIGradient", { Parent = items.Accent.Instance, Rotation = 90, Color = tbl6.Bar })
							if not tbl10.Color then
								items.Accent:Themify("Accent", "BackgroundColor3")
								items.AccentGlow:Themify("Accent", "Color")
							end
						end
						items.Info = index:Create("Frame", {
							Parent = items.Body.Instance,
							LayoutOrder = 2,
							BackgroundTransparency = 1,
							Size = udim2(0, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						index:Create("UIFlexItem", { Parent = items.Info.Instance, FlexMode = Enum.UIFlexMode.Fill })
						index:Create(
							"UIListLayout",
							{ Parent = items.Info.Instance, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }
						)
						items.Title = index:Create("TextLabel", {
							Parent = items.Info.Instance,
							LayoutOrder = 1,
							Text = "",
							TextXAlignment = Enum.TextXAlignment.Left,
							TextWrapped = true,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						index:SetRich(items.Title, tbl10.Title)
						if tbl10.Description then
							items.Description = index
								:Create("TextLabel", {
									Parent = items.Info.Instance,
									LayoutOrder = 2,
									Text = "",
									TextSize = 13,
									TextColor3 = preset.Unselected,
									TextXAlignment = Enum.TextXAlignment.Left,
									TextWrapped = true,
									BackgroundTransparency = 1,
									Size = udim2(1, 0, 0, 0),
									AutomaticSize = Enum.AutomaticSize.Y,
								})
								:Themify("Unselected", "TextColor3")
							index:SetRich(items.Description, tostring(tbl10.Description))
						end
						if tbl10.Bar then
							items.Track = index
								:Create("Frame", {
									Parent = items.Notification.Instance,
									LayoutOrder = 2,
									BackgroundColor3 = preset.OtherBackgrounds,
									Size = udim2(1, 0, 0, 3),
								})
								:Themify("OtherBackgrounds", "BackgroundColor3")
							index:Create("UICorner", { Parent = items.Track.Instance, CornerRadius = UDim.new(1, 0) })
							items.Fill = index:Create(
								"Frame",
								{
									Parent = items.Track.Instance,
									BackgroundColor3 = tbl10.Color or preset.Accent,
									Size = udim2(1, 0, 1, 0),
								}
							)
							index:Create("UICorner", { Parent = items.Fill.Instance, CornerRadius = UDim.new(1, 0) })
							index:Create("UIGradient", { Parent = items.Fill.Instance, Color = tbl6.Fill })
							items.FillGlow = index:Create("UIShadow", {
								Parent = items.Fill.Instance,
								BlurRadius = UDim.new(0, 10),
								Color = tbl10.Color or preset.Accent,
								Transparency = 0.85,
							})
							if not tbl10.Color then
								items.Fill:Themify("Accent", "BackgroundColor3")
								items.FillGlow:Themify("Accent", "Color")
							end
						end
					end
					table.insert(arg.Notifications, tbl10)
					task.spawn(function()
						local n6 = tick() + 0.5
						local n7 = 0
						repeat
							n7 = Services.RunService.RenderStepped:Wait() < 0.05 and n7 + 1 or 0

						until n7 == 2 or tick() > n6
						tbl10.Tick = tick()
						tbl10.Ready = true
						if items.Fill then
							items.Fill:Tween({ Size = udim2(0, 0, 1, 0) }, TweenInfo.new(tbl10.Duration, Enum.EasingStyle.Linear))
						end
						task.wait(tbl10.Duration + 1.25)
						tbl10.Status = false
						table.remove(arg.Notifications, table.find(arg.Notifications, tbl10))
						items.Canvas.Instance:Destroy()
					end)
					return setmetatable(tbl10, index)
				end
				index.LerpObjects = function(arg)
					local now = tick()
					local notificationOrigin = arg.NotificationOrigin
					local flag = string.find(notificationOrigin, "Bottom") ~= nil
					local n6 = (string.find(notificationOrigin, "Left") and 0)
						or (string.find(notificationOrigin, "Right") and 1)
						or 0.5
					local animY = 0
					for k, v3 in fn7() do
						if not v3.Ready then
							continue
						end
						local canvas = v3.Items.Canvas
						local instance = canvas.Instance
						if v3.Status and (now - v3.Tick >= v3.Duration) then
							v3.Status = false
						end
						local status = v3.Status
						local animSizeX = math.max(instance.AbsoluteSize.X, 1)
						local fn8 = function(arg2)
							local n7 = (n6 * 2 - 1) * (arg2 and n4 - n5 or animSizeX)
							local n8 = flag and n4 - n5 - animY or (n6 == 0 and 140 or y + 8) - n4 + animY
							if n6 == 0.5 and not arg2 then
								n8 += flag and 24 or -24
							end
							return udim2(n6, n7, flag and 1 or 0, n8)
						end
						if v3.Origin ~= notificationOrigin then
							v3.Origin = notificationOrigin
							v3.IsAnim = nil
							instance.AnchorPoint = vector2(n6, flag and 1 or 0)
							instance.Position = fn8(false)
							instance.GroupTransparency = 1
						end
						if v3.IsAnim ~= status or v3.AnimY ~= animY or (status and v3.AnimSizeX ~= animSizeX) then
							v3.IsAnim = status
							v3.AnimY = animY
							v3.AnimSizeX = animSizeX
							canvas:Tween(
								{ Position = fn8(status), GroupTransparency = status and 0 or 1 },
								TweenInfo.new(1, index.EasingStyle, Enum.EasingDirection.Out)
							)
						end
						if status then
							animY += v3.Items.Notification.Instance.AbsoluteSize.Y + n3
						end
					end
				end
			end
			index.AddPopUp = function(arg, arg2)
				arg2 = arg2 or {}
				local currentWindow = index.CurrentWindow
				local tbl10 = {
					Text = arg2.Title or arg2.Text or arg2.Name or "Popup",
					Description = arg2.Description,
					Width = arg2.Width or 260,
					Open = true,
					Items = {},
				}
				local obj = setmetatable(tbl10, index)
				local dark = currentWindow.Items.Dark
				local items = tbl10.Items
				do
					items.Holder = index:Create("Frame", {
						Parent = dark.Instance,
						AnchorPoint = vector2(0.5, 0.5),
						BackgroundTransparency = 1,
						Position = udim2(0.5, 0, 0.5, -12),
						AutomaticSize = Enum.AutomaticSize.XY,
						ZIndex = 60,
					})
					items.HolderPadding = index:Create("UIPadding", {
						Parent = items.Holder.Instance,
						PaddingTop = UDim.new(0, 20),
						PaddingBottom = UDim.new(0, 20),
						PaddingRight = UDim.new(0, 20),
						PaddingLeft = UDim.new(0, 20),
					})
					items.Popup = index
						:Create("Frame", {
							Parent = items.Holder.Instance,
							Active = true,
							BackgroundColor3 = preset.SectionBackground,
							Size = udim2(0, tbl10.Width, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						:Themify("SectionBackground", "BackgroundColor3")
					items.Popup:Panel()
					index:Create("UIPadding", {
						Parent = items.Popup.Instance,
						PaddingTop = UDim.new(0, 10),
						PaddingBottom = UDim.new(0, 10),
						PaddingRight = UDim.new(0, 10),
						PaddingLeft = UDim.new(0, 10),
					})
					index:Create(
						"UIListLayout",
						{ Parent = items.Popup.Instance, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.Title = index:Create("TextLabel", {
						Parent = items.Popup.Instance,
						LayoutOrder = -1,
						Text = tbl10.Text,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextWrapped = true,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIPadding", { Parent = items.Title.Instance, PaddingLeft = UDim.new(0, -1) })
					items.Line = index
						:Create(
							"Frame",
							{
								Parent = items.Popup.Instance,
								LayoutOrder = 1,
								BackgroundColor3 = preset.Accent,
								Size = udim2(1, 0, 0, 1),
							}
						)
						:Themify("Accent", "BackgroundColor3")
					index:Create("UIGradient", { Parent = items.Line.Instance, Transparency = tbl6.LineCenter })
					index
						:Create(
							"UIShadow",
							{ Parent = items.Line.Instance, BlurRadius = UDim.new(0, 10), Color = preset.Accent, Transparency = 0.85 }
						)
						:Themify("Accent", "Color")
					if tbl10.Description then
						items.Description = index
							:Create("TextLabel", {
								Parent = items.Popup.Instance,
								LayoutOrder = 2,
								Text = tbl10.Description,
								TextSize = 13,
								TextColor3 = preset.Unselected,
								TextXAlignment = Enum.TextXAlignment.Left,
								TextWrapped = true,
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 0, 0),
								AutomaticSize = Enum.AutomaticSize.Y,
							})
							:Themify("Unselected", "TextColor3")
					end
					items.Elements = items.Popup:CreateElements({ LayoutOrder = 3, Padding = 10 }).Items.Elements
					local fn7 = function()
						local absoluteSize, absoluteSize2 = dark.Instance.AbsoluteSize, items.Popup.Instance.AbsoluteSize
						items.HolderPadding.Instance.PaddingRight =
							UDim.new(0, 20 + math.round(absoluteSize.X - absoluteSize2.X) % 2)
						items.HolderPadding.Instance.PaddingBottom =
							UDim.new(0, 20 + math.round(absoluteSize.Y - absoluteSize2.Y) % 2)
					end
					items.Popup:OnPropertyChange("AbsoluteSize", fn7)
					fn7()
				end
				currentWindow.Popups += 1
				index:ClosePopups()
				dark.Instance.Visible = true
				dark:Apply({ BackgroundTransparency = 0.45 })
				items.Holder:Tween({ Position = udim2(0.5, 0, 0.5, 0) })
				items.Holder:FadeFrame(true)
				tbl10.Close = function()
					if not tbl10.Open then
						return
					end
					tbl10.Open = false
					currentWindow.Popups -= 1
					if currentWindow.Popups == 0 and not currentWindow.SearchOpen then
						dark:Apply({ BackgroundTransparency = 1 })
					end
					items.Holder:Tween({ Position = udim2(0.5, 0, 0.5, -12) })
					items.Holder:FadeFrame(false).Completed:Connect(function()
						items.Holder.Instance:Destroy()
						if currentWindow.Popups == 0 and not currentWindow.SearchOpen then
							dark.Instance.Visible = false
						end
					end)
				end
				return obj
			end
			do
				local fn7 = function()
					return TweenInfo.new(index.TweeningSpeed, index.EasingStyle, Enum.EasingDirection.Out)
				end
				index.CreateHudPanel = function(arg, arg2)
					local tbl10 = {}
					tbl10.Holder = index:Create("CanvasGroup", {
						Parent = index.HUD.Instance,
						Visible = arg2.KeepVisible == true,
						GroupTransparency = 1,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.XY,
						Position = arg2.Position,
					})
					tbl10.Holder.KeepVisible = arg2.KeepVisible == true
					index:Create("UIPadding", {
						Parent = tbl10.Holder.Instance,
						PaddingTop = UDim.new(0, 20),
						PaddingBottom = UDim.new(0, 20),
						PaddingRight = UDim.new(0, 20),
						PaddingLeft = UDim.new(0, 20),
					})
					tbl10.Panel = index
						:Create("Frame", {
							Parent = tbl10.Holder.Instance,
							BackgroundColor3 = preset.SectionBackground,
							AutomaticSize = Enum.AutomaticSize.XY,
							Size = arg2.Size or udim22(0, 0),
						})
						:Themify("SectionBackground", "BackgroundColor3")
					tbl10.Panel:Panel({ Border = true })
					tbl10.Holder.OutlineTarget = tbl10.Panel
					if arg2.Header then
						index:Create("UIListLayout", {
							Parent = tbl10.Panel.Instance,
							ItemLineAlignment = Enum.ItemLineAlignment.Stretch,
							HorizontalAlignment = arg2.Center and Enum.HorizontalAlignment.Center or Enum.HorizontalAlignment.Left,
							SortOrder = Enum.SortOrder.LayoutOrder,
						})
						tbl10.Header = index
							:Create("Frame", {
								Parent = tbl10.Panel.Instance,
								LayoutOrder = 1,
								BackgroundColor3 = preset.Accent,
								AutomaticSize = Enum.AutomaticSize.XY,
							})
							:Themify("Accent", "BackgroundColor3")
						index:Create("UIPadding", {
							Parent = tbl10.Header.Instance,
							PaddingBottom = UDim.new(0, 7),
							PaddingLeft = UDim.new(0, arg2.HeaderPadding or 12),
							PaddingRight = UDim.new(0, arg2.HeaderPadding or 12),
							PaddingTop = UDim.new(0, 7),
						})
						index:Create("UICorner", { Parent = tbl10.Header.Instance, CornerRadius = UDim.new(0, 6) })
						index:Create(
							"UIGradient",
							{ Parent = tbl10.Header.Instance, Rotation = 90, Transparency = tbl6.HeaderFade }
						)
						tbl10.Line = index
							:Create(
								"Frame",
								{
									Parent = tbl10.Panel.Instance,
									LayoutOrder = 2,
									BackgroundColor3 = preset.Accent,
									Size = udim2(0, 0, 0, 1),
								}
							)
							:Themify("Accent", "BackgroundColor3")
						index:Create(
							"UIGradient",
							{ Parent = tbl10.Line.Instance, Transparency = arg2.Center and tbl6.LineCenter or tbl6.LineLeft }
						)
						index
							:Create(
								"UIShadow",
								{
									Parent = tbl10.Line.Instance,
									BlurRadius = UDim.new(0, 10),
									Color = preset.Accent,
									Transparency = 0.85,
								}
							)
							:Themify("Accent", "Color")
					end
					return tbl10
				end
				index.CreateChip = function(arg, arg2)
					local OtherBackgrounds = index
						:Create(
							"Frame",
							{
								Parent = arg.Instance,
								BackgroundColor3 = preset.OtherBackgrounds,
								AutomaticSize = Enum.AutomaticSize.XY,
							}
						)
						:Themify("OtherBackgrounds", "BackgroundColor3")
					index:Create("UICorner", { Parent = OtherBackgrounds.Instance, CornerRadius = UDim.new(0, 3) })
					index
						:Create("UIStroke", { Parent = OtherBackgrounds.Instance, Color = preset.Outline })
						:Themify("Outline", "Color")
					index:Create("UIPadding", {
						Parent = OtherBackgrounds.Instance,
						PaddingBottom = UDim.new(0, 2),
						PaddingLeft = UDim.new(0, 6),
						PaddingRight = UDim.new(0, 6),
						PaddingTop = UDim.new(0, 1),
					})
					OtherBackgrounds.Title = index:Create("TextLabel", {
						Parent = OtherBackgrounds.Instance,
						Text = "",
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.XY,
					})
					index:Create(
						"UIShadow",
						{ Parent = OtherBackgrounds.Title.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					index:Create("UIGradient", { Parent = OtherBackgrounds.Instance, Rotation = 90, Color = tbl6.Element })
					index:Create(
						"UIShadow",
						{ Parent = OtherBackgrounds.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					index:SetRich(OtherBackgrounds.Title, arg2)
					return OtherBackgrounds
				end
				index.StackRows = function(arg, arg2, arg3, arg4)
					local n3, n4 = 0, 0
					local v3 = fn7()
					for k, v4 in arg2 do
						local row = v4.Items.Row
						local absoluteSize = v4.Items.Content.Instance.AbsoluteSize
						if v4.Status then
							if not v4.Shown then
								v4.Shown = true
								row.Instance.Position = udim22(-absoluteSize.X - 20, n3)
								row.Instance.GroupTransparency = 1
							end
							if row.StackTween then
								row.StackTween:Cancel()
							end
							row.StackTween = row:Tween({ Position = udim22(0, n3), GroupTransparency = 0 }, v3)
							n3 += absoluteSize.Y + arg4.Spacing
							n4 = math.max(n4, absoluteSize.X)
						elseif v4.Shown then
							v4.Shown = false
							if row.StackTween then
								row.StackTween:Cancel()
							end
							row.StackTween = row:Tween(
								{ Position = udim22(-absoluteSize.X - 20, row.Instance.Position.Y.Offset), GroupTransparency = 1 },
								v3
							)
						end
					end
					if n4 > 0 then
						arg3:Apply(
							{ Size = udim22(n4 + arg4.Left + arg4.Right, math.max(n3 - arg4.Spacing, 0) + arg4.Top + arg4.Bottom) },
							not arg3.Sized
						)
						arg3.Sized = true
					end
					return n4 > 0
				end
				index.AddHotKey = function(arg, arg2)
					local currentWindow = index.CurrentWindow
					local tbl10 = { Items = {}, Status = false, Shown = false, Keypicker = arg2 }
					local items = tbl10.Items
					do
						items.Row = index:Create("CanvasGroup", {
							Parent = currentWindow.Items.KeybindList.Instance,
							GroupTransparency = 1,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
							Position = udim22(-300, 0),
						})
						items.Content = index:Create(
							"Frame",
							{ Parent = items.Row.Instance, BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY }
						)
						index:Create("UIListLayout", {
							Parent = items.Content.Instance,
							Padding = UDim.new(0, 8),
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
						index:Create("UIPadding", { Parent = items.Content.Instance, PaddingTop = UDim.new(0, 2) })
						items.Key = index:Create("Frame", {
							Parent = items.Content.Instance,
							LayoutOrder = 1,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
						})
						index:Create("UIListLayout", {
							Parent = items.Key.Instance,
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
						for k, v3 in { "[", "", "]" } do
							local tween = index:Create("TextLabel", {
								Parent = items.Key.Instance,
								LayoutOrder = k,
								Text = v3,
								TextXAlignment = Enum.TextXAlignment.Left,
								BackgroundTransparency = 1,
								AutomaticSize = Enum.AutomaticSize.XY,
								RichText = false,
							})
							index:Create("UIShadow", { Parent = tween.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
							index:Create("UIPadding", {
								Parent = tween.Instance,
								PaddingBottom = UDim.new(0, k == 2 and 1 or 2),
								PaddingTop = UDim.new(0, k == 2 and -1 or -2),
							})
							if k == 2 then
								items.KeyValue = tween
							end
						end
						for k, v3 in { "Dot", "Name", "Dot", "Mode" } do
							if v3 == "Dot" then
								local HighContrast = index
									:Create("Frame", {
										Parent = items.Content.Instance,
										LayoutOrder = k + 1,
										BackgroundColor3 = preset.HighContrast,
										Size = udim22(3, 3),
									})
									:Themify("HighContrast", "BackgroundColor3")
								index:Create("UICorner", { Parent = HighContrast.Instance, CornerRadius = UDim.new(1, 0) })
								index:Create(
									"UIShadow",
									{ Parent = HighContrast.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
								)
							else
								items[v3] = index
									:Create("TextLabel", {
										Parent = items.Content.Instance,
										LayoutOrder = k + 1,
										Text = v3 == "Name" and arg2.Text or arg2.Mode,
										TextColor3 = preset.Unselected,
										TextXAlignment = Enum.TextXAlignment.Left,
										BackgroundTransparency = 1,
										AutomaticSize = Enum.AutomaticSize.XY,
										RichText = false,
									})
									:Themify("Unselected", "TextColor3")
								index:Create("UIPadding", { Parent = items[v3].Instance, PaddingTop = UDim.new(0, -2) })
								index:Create(
									"UIShadow",
									{ Parent = items[v3].Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
								)
							end
						end
					end
					tbl10.Update = function()
						items.KeyValue.Instance.Text = arg2.KeyName
						items.Mode.Instance.Text = arg2.Mode
						items.Name.Instance.Text = string.gsub(arg2.Text, "<[^>]+>", "")
						local status = arg2.KeyName ~= "None" and arg2.Active == true and arg2.ShowInList == true
						if tbl10.Status ~= status then
							tbl10.Status = status
							index:RefreshKeybindList()
						end
					end
					items.Content:OnPropertyChange("AbsoluteSize", function()
						if tbl10.Status then
							index:RefreshKeybindList()
						end
					end)
					table.insert(index.Keybinds, tbl10)
					return tbl10
				end
				index.RefreshKeybindList = function(arg)
					local currentWindow = index.CurrentWindow
					if not (currentWindow and currentWindow.Items.KeybindList) then
						return
					end
					local v3 = index:StackRows(
						index.Keybinds,
						currentWindow.Items.KeybindList,
						{ Spacing = 5, Left = 10, Right = 12, Top = 7, Bottom = 8 }
					)
					local keybindListVisible = v3 and currentWindow.KeybindListVisible
					local keybindHolder = currentWindow.Items.KeybindHolder
					if keybindHolder.Shown ~= keybindListVisible then
						keybindHolder:Fade(keybindListVisible)
					end
				end
				index.AddSpectator = function(arg, arg2)
					arg2 = arg2 or {}
					local currentWindow = index.CurrentWindow
					local obj = setmetatable({
						Name = arg2.Name or arg2.DisplayName or "Player",
						User = arg2.User or arg2.Username or arg2.Name or "player",
						UserId = arg2.UserId or 1,
						Items = {},
						Chips = {},
						Status = true,
						Shown = false,
					}, index)
					local items = obj.Items
					do
						items.Row = index:Create("CanvasGroup", {
							Parent = currentWindow.Items.SpectatorList.Instance,
							GroupTransparency = 1,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
							Position = udim22(-400, 0),
						})
						items.Content = index:Create(
							"Frame",
							{ Parent = items.Row.Instance, BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY }
						)
						index:Create(
							"UIListLayout",
							{ Parent = items.Content.Instance, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }
						)
						items.Top = index:Create("Frame", {
							Parent = items.Content.Instance,
							LayoutOrder = 1,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
						})
						index:Create("UIListLayout", {
							Parent = items.Top.Instance,
							Padding = UDim.new(0, 8),
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
						items.Avatar = index
							:Create("ImageLabel", {
								Parent = items.Top.Instance,
								LayoutOrder = 1,
								Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(obj.UserId) .. "&w=48&h=48",
								BackgroundColor3 = preset.OtherBackgrounds,
								Size = udim22(18, 18),
							})
							:Themify("OtherBackgrounds", "BackgroundColor3")
						index:Create("UICorner", { Parent = items.Avatar.Instance, CornerRadius = UDim.new(1, 0) })
						index:Create(
							"UIShadow",
							{ Parent = items.Avatar.Instance, BlurRadius = UDim.new(0, 5), Transparency = 0.86 }
						)
						items.Name = index:Create("TextLabel", {
							Parent = items.Top.Instance,
							LayoutOrder = 2,
							Text = "",
							TextXAlignment = Enum.TextXAlignment.Left,
							TextTruncate = Enum.TextTruncate.AtEnd,
							BackgroundTransparency = 1,
							Size = udim2(0, 159, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						index:Create("UIPadding", { Parent = items.Name.Instance, PaddingBottom = UDim.new(0, 3) })
						items.Details = index:Create(
							"Frame",
							{
								Parent = items.Top.Instance,
								LayoutOrder = 3,
								BackgroundTransparency = 1,
								AutomaticSize = Enum.AutomaticSize.XY,
							}
						)
						index:Create("UIListLayout", {
							Parent = items.Details.Instance,
							Padding = UDim.new(0, 4),
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
					end
					obj.SetName = function(name, user)
						obj.Name = name or obj.Name
						obj.User = user or obj.User
						index:SetRich(items.Name, obj.Name .. " <dim>@" .. obj.User .. "</dim>")
					end
					obj.SetChips = function(arg3)
						for k, v3 in obj.Chips do
							v3.Instance:Destroy()
						end
						obj.Chips = {}
						for k, v3 in arg3 or {} do
							local v4 = items.Details:CreateChip(v3)
							v4.Instance.LayoutOrder = k
							obj.Chips[k] = v4
						end
					end
					obj.Remove = function()
						obj.Status = false
						index:RefreshSpectators()
						task.delay(index.TweeningSpeed + 0.1, function()
							local v3 = table.find(index.Spectators, obj)
							if v3 then
								table.remove(index.Spectators, v3)
							end
							items.Row.Instance:Destroy()
							index:RefreshSpectators()
						end)
					end
					items.Content:OnPropertyChange("AbsoluteSize", function()
						if obj.Status then
							index:RefreshSpectators()
						end
					end)
					obj.SetName()
					obj.SetChips(arg2.Chips)
					table.insert(index.Spectators, obj)
					task.defer(function()
						index:RefreshSpectators()
					end)
					return obj
				end
				index.RefreshSpectators = function(arg)
					local currentWindow = index.CurrentWindow
					if not (currentWindow and currentWindow.Items.SpectatorList) then
						return
					end
					local n3 = 0
					for k, v3 in index.Spectators do
						if v3.Status then
							n3 += 1
						end
					end
					currentWindow.SpectatorCount.Set(tostring(n3))
					local v3 = index:StackRows(
						index.Spectators,
						currentWindow.Items.SpectatorList,
						{ Spacing = 10, Left = 10, Right = 12, Top = 12, Bottom = 12 }
					)
					local spectatorListVisible = v3 and currentWindow.SpectatorListVisible
					local spectatorHolder = currentWindow.Items.SpectatorHolder
					if spectatorHolder.Shown ~= spectatorListVisible then
						spectatorHolder:Fade(spectatorListVisible)
					end
				end
				index.Brands = {}
				index.BrandDelta = 0
				index.SetBrand = function(arg, arg2, arg3, arg4, arg5)
					arg3 = string.gsub(tostring(arg3), "<[^>]+>", "")
					local n3, n4 = 1, string.find(string.lower(arg3), "^kitty") and 5 or #string.match(arg3, "^%S*")
					if arg4 then
						n3, n4 = string.find(arg3, arg4, 1, true)
					end
					local v3, tbl10, n5 = index:SplitText(arg3), {}, 1
					for k, v4 in v3 do
						tbl10[k] = n3 ~= nil and n5 >= n3 and n5 <= n4
						n5 += #v4
						v3[k] = string.gsub(
							v4,
							"[&<>\"']",
							{ ["&"] = "&amp;", ["<"] = "&lt;", [">"] = "&gt;", ['"'] = "&quot;", ["'"] = "&apos;" }
						)
					end
					local tbl11 = { Letters = v3, Accents = tbl10, Pieces = table.create(#v3), IsShown = arg5 }
					index.Brands[arg2.Instance] = tbl11
					index:DrawBrand(arg2.Instance, tbl11)
				end
				index.DrawBrand = function(arg, arg2, arg3)
					local pieces, n3 = arg3.Pieces, #arg3.Letters
					local n4 = os.clock() * 0.35
					local v3 = preset.Accent:Lerp(preset.TextColor, 0.5)
					for k, v4 in arg3.Letters do
						if v4 == " " then
							pieces[k] = v4
							continue
						end
						local n5 = (math.sin((k / n3 - n4) * math.pi * 2) + 1) / 2
						local v5 = arg3.Accents[k] and preset.Accent:Lerp(v3, n5) or preset.Unselected:Lerp(preset.TextColor, n5)
						pieces[k] = '<font color="#' .. v5:ToHex() .. '">' .. v4 .. "</font>"
					end
					arg2.Text = table.concat(pieces)
				end
				index.UpdateBrands = function(arg, arg2)
					arg.BrandDelta += arg2
					if arg.BrandDelta < 0.05 then
						return
					end
					arg.BrandDelta = 0
					for k, v3 in arg.Brands do
						if v3.IsShown() then
							arg:DrawBrand(k, v3)
						end
					end
				end
				index.UpdateWatermark = function(arg, arg2)
					local currentWindow = arg.CurrentWindow
					if not (currentWindow and currentWindow.WatermarkVisible) then
						return
					end
					currentWindow.WatermarkFrames += 1
					currentWindow.WatermarkDelta += arg2
					if currentWindow.WatermarkDelta < index.WatermarkRate then
						return
					end
					local watermarkParts = currentWindow.WatermarkParts
					watermarkParts.Fps.Value.Set(
						tostring(math.round(currentWindow.WatermarkFrames / currentWindow.WatermarkDelta))
					)
					watermarkParts.Ping.Value.Set(tostring(math.round(localPlayer:GetNetworkPing() * 1000)))
					watermarkParts.Time.Value.Set(tostring(tonumber(os.date("%I"))) .. os.date(":%M"))
					watermarkParts.Time.Unit.Instance.Text = " " .. os.date("%p")
					currentWindow.WatermarkFrames = 0
					currentWindow.WatermarkDelta = 0
				end
			end
			local fn7 = function(arg, arg2, arg3, arg4, arg5, arg6)
				local v3, v4 = arg.AbsolutePosition[arg6 or "X"], arg.AbsoluteSize[arg6 or "X"]
				if (v4 <= 0) or not (arg4 or arg5) then
					return v, 0, 0
				end
				local fn8 = function(arg7)
					local n3 = 0
					if arg4 then
						n3 = math.max(n3, 1 - (arg7 - arg2) / n2)
					end
					if arg5 then
						n3 = math.max(n3, 1 - (arg3 - arg7) / n2)
					end
					return math.clamp(n3, 0, 1)
				end
				local tbl10 = { v3, v3 + v4 }
				for k, v5 in { arg2, arg2 + n2, arg3 - n2, arg3 } do
					if (v5 > v3) and (v5 < v3 + v4) then
						table.insert(tbl10, v5)
					end
				end
				table.sort(tbl10)
				local tbl11, n3, n4, n5 = {}, -1, 0, 0
				for k, v5 in tbl10 do
					local n6 = (v5 - v3) / v4
					if n6 - n3 > 0.001 then
						tbl11[#tbl11 + 1] = new(n6, fn8(v5))
						n3 = n6
						n4 = math.max(n4, fn8(v5))
					end
				end
				tbl11[1] = new(0, fn8(v3))
				tbl11[#tbl11] = new(1, fn8(v3 + v4))
				for i = 0, 7 do
					n5 += fn8(v3 + v4 * (i + 0.5) / 8)
				end
				return numberSequence(tbl11), n4, n5 / 8
			end
			index.CreateWindow = function(arg, arg2)
				arg2 = arg2 or {}
				local viewportSize = currentCamera.ViewportSize
				if arg2.Mobile ~= nil then
					mobile = arg2.Mobile == true
					index.Mobile = mobile
				end
				local currentWindow = {
					Name = arg2.Title or arg2.Name or arg2.Text or "Kitty",
					Subtitle = arg2.Subtitle or arg2.Description or arg2.GameName or "",
					AccentText = arg2.AccentText or arg2.Accent,
					Logo = arg2.Logo or index.Logo,
					Size = arg2.Size or udim22(870, 626),
					MenuBind = index:GetSavedMenuBind() or arg2.MenuBind or arg2.MenuKey or Enum.KeyCode.LeftControl,
					Open = true,
					KeybindListVisible = arg2.KeybindList ~= false,
					SpectatorListVisible = arg2.SpectatorList ~= false,
					WatermarkVisible = arg2.Watermark ~= false,
					MobileButtonVisible = arg2.MobileButton ~= false,
					WatermarkParts = {},
					WatermarkFrames = 0,
					WatermarkDelta = 0,
					TabOrder = 0,
					Popups = 0,
					Tabs = {},
					SearchElements = {},
					Items = {},
				}
				index.CurrentWindow = currentWindow
				currentWindow.GetPhoneLayout = function()
					local absoluteSize = index.Items.Instance.AbsoluteSize
					if (absoluteSize.X < 1) or (absoluteSize.Y < 1) then
						absoluteSize = currentCamera.ViewportSize
					end
					local flag = absoluteSize.Y > absoluteSize.X
					local flag2 = math.min(absoluteSize.X, absoluteSize.Y) >= 600
					local n3 = flag and 8 or 72
					local n4 = math.max(math.min(flag2 and 800 or 640, math.floor(absoluteSize.X) - n3 - 8), 300)
					local n5 = math.max(math.min(flag2 and 560 or 420, math.floor(absoluteSize.Y) - (flag and 200 or 16)), 200)
					local n6 = math.max(math.floor((absoluteSize.X - n4) / 2), n3)
					local n7 = flag and y + 8 or math.floor((absoluteSize.Y - n5) / 2)
					return udim22(n4, n5),
						udim22(n6, n7),
						flag and udim22(16 - 20, math.floor(absoluteSize.Y) - 80 - 20) or udim22(
							12 - 20,
							math.floor(absoluteSize.Y / 2) - 52 - 20
						),
						flag and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
				end
				local v3, v4, v5
				if mobile then
					currentWindow.Size, v3, v4, v5 = currentWindow.GetPhoneLayout()
				else
					currentWindow.Size = udim22(
						math.max(math.min(currentWindow.Size.X.Offset, math.floor(viewportSize.X) - 20), 300),
						math.max(math.min(currentWindow.Size.Y.Offset, math.floor(viewportSize.Y) - y - 20), 200)
					)
				end
				local v6 = fn(152, 130)
				local obj = setmetatable(currentWindow, index)
				local items = currentWindow.Items
				do
					items.Menu = index:Create("Frame", {
						Parent = index.MenuGroup.Instance,
						BackgroundTransparency = 1,
						Position = v3 or udim22(
							math.floor((viewportSize.X - currentWindow.Size.X.Offset) / 2),
							math.floor((viewportSize.Y - currentWindow.Size.Y.Offset) / 2)
						),
						Size = currentWindow.Size,
					})
					if not mobile then
						items.Menu:Draggify("Menu Position"):Resizify("Menu Position", udim22(620, 420))
					end
					items.Modal = index:Create(
						"TextButton",
						{ Parent = items.Menu.Instance, Modal = true, BackgroundTransparency = 1, Size = udim22(0, 0) }
					)
					items.Backdrop = index
						:Create(
							"Frame",
							{
								Parent = items.Menu.Instance,
								BackgroundColor3 = preset.Background,
								Size = udim2(1, 0, 1, 0),
								ZIndex = 0,
							}
						)
						:Themify("Background", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.Backdrop.Instance, CornerRadius = UDim.new(0, 6) })
					items.BackgroundImage = index:Create("ImageLabel", {
						Parent = items.Backdrop.Instance,
						Visible = false,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 1, 0),
						ScaleType = Enum.ScaleType.Crop,
						ImageTransparency = 0.5,
						Image = "",
						ZIndex = 0,
					})
					index:Create("UICorner", { Parent = items.BackgroundImage.Instance, CornerRadius = UDim.new(0, 6) })
					items.Main = index:Create(
						"Frame",
						{ Parent = items.Menu.Instance, BackgroundTransparency = 1, Size = udim2(1, 0, 1, 0) }
					)
					index:Create("UICorner", { Parent = items.Main.Instance, CornerRadius = UDim.new(0, 6) })
					items.Main:OnPropertyChange("AbsoluteSize", function()
						local absoluteSize = items.Main.Instance.AbsoluteSize
						items.Backdrop.Instance.Size = udim22(absoluteSize.X, absoluteSize.Y)
					end)
					index:Create("UIListLayout", {
						Parent = items.Main.Instance,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					items.Sidebar = index:Create(
						"Frame",
						{ Parent = items.Main.Instance, LayoutOrder = 1, BackgroundTransparency = 1, Size = udim2(0, v6, 1, 0) }
					)
					index:Create(
						"UIListLayout",
						{ Parent = items.Sidebar.Instance, Padding = UDim.new(0, -5), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.Topbar = index:Create("Frame", {
						Parent = items.Sidebar.Instance,
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.XY,
						Size = udim2(1, 0, 0, 30),
					})
					index:Create("UIListLayout", {
						Parent = items.Topbar.Instance,
						Padding = UDim.new(0, 7),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					index:Create("UIPadding", {
						Parent = items.Topbar.Instance,
						PaddingBottom = UDim.new(0, 10),
						PaddingLeft = UDim.new(0, 6),
						PaddingTop = UDim.new(0, 10),
					})
					items.LogoHolder = index:Create(
						"Frame",
						{
							Parent = items.Topbar.Instance,
							LayoutOrder = 1,
							BackgroundTransparency = 1,
							Size = fn(udim22(34, 40), udim22(28, 32)),
						}
					)
					items.Logo = index
						:Create("ImageLabel", {
							Parent = items.LogoHolder.Instance,
							Image = currentWindow.Logo,
							BackgroundTransparency = 1,
							Size = fn(udim22(40, 40), udim22(32, 32)),
						})
						:ApplyLogo(currentWindow.Logo)
					index
						:Create(
							"UIShadow",
							{ Parent = items.Logo.Instance, BlurRadius = UDim.new(0, 20), Color = preset.Accent, Transparency = 0.93 }
						)
						:Themify("Accent", "Color")
					items.TextHolder = index:Create(
						"Frame",
						{
							Parent = items.Topbar.Instance,
							LayoutOrder = 100,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
						}
					)
					index:Create("UIListLayout", { Parent = items.TextHolder.Instance, SortOrder = Enum.SortOrder.LayoutOrder })
					items.Title = index:Create("TextLabel", {
						Parent = items.TextHolder.Instance,
						LayoutOrder = -1,
						TextSize = fn(16, 14),
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						TextTruncate = Enum.TextTruncate.AtEnd,
						Size = udim22(v6 - fn(51, 45), 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						Localize = false,
					})
					index:SetBrand(items.Title, currentWindow.Name, currentWindow.AccentText, function()
						return currentWindow.Open
					end)
					items.Subtitle = index
						:Create("TextLabel", {
							Parent = items.TextHolder.Instance,
							LayoutOrder = 2,
							Text = currentWindow.Subtitle,
							TextSize = 13,
							FontFace = tbl4.Medium,
							TextColor3 = preset.Unselected,
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							ClipsDescendants = true,
							Size = udim22(v6 - fn(57, 51), 14),
							AutomaticSize = Enum.AutomaticSize.Y,
							RichText = false,
							Localize = false,
							Visible = currentWindow.Subtitle ~= "",
						})
						:Themify("Unselected", "TextColor3")
					items.SubtitlePadding = index:Create("UIPadding", { Parent = items.Subtitle.Instance })
					items.SubtitleGradient = index:Create("UIGradient", { Parent = items.Subtitle.Instance })
					table.insert(index.Marquees, {
						Label = items.Subtitle.Instance,
						Padding = items.SubtitlePadding.Instance,
						Gradient = items.SubtitleGradient.Instance,
						Left = 0,
						Inset = 0,
						Offset = 0,
						Overflow = 0,
						Direction = 1,
						Hold = 1,
					})
					if mobile then
						items.Menu:Draggify("Menu Position", true, nil, items.Topbar)
						items.SearchSlot = index:Create(
							"Frame",
							{
								Parent = items.Sidebar.Instance,
								LayoutOrder = 2,
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 0, 43),
							}
						)
						index:Create("UIPadding", {
							Parent = items.SearchSlot.Instance,
							PaddingBottom = UDim.new(0, 9),
							PaddingLeft = UDim.new(0, 10),
							PaddingRight = UDim.new(0, 10),
						})
					end
					items.TabButtonHolder = index:Create(
						"Frame",
						{ Parent = items.Sidebar.Instance, LayoutOrder = 3, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 0) }
					)
					index:Create("UIFlexItem", { Parent = items.TabButtonHolder.Instance, FlexMode = Enum.UIFlexMode.Fill })
					items.TabScroll = index:Create("ScrollingFrame", {
						Parent = items.TabButtonHolder.Instance,
						Active = true,
						BackgroundTransparency = 1,
						Position = udim22(-n, -5),
						Size = udim2(1, n * 2, 1, 5),
						CanvasSize = udim2(0, 0, 0, 0),
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						ScrollBarThickness = 0,
						ScrollingDirection = Enum.ScrollingDirection.Y,
						ElasticBehavior = Enum.ElasticBehavior.Never,
					})
					items.TabContent = index:Create("Frame", {
						Parent = items.TabScroll.Instance,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.Y,
						Position = udim22(n, 5),
						Size = udim2(0, v6, 0, 0),
					})
					items.TabIndicator = index
						:Create("Frame", {
							Parent = items.TabContent.Instance,
							BackgroundColor3 = preset.SectionBackground,
							ClipsDescendants = true,
							Position = udim22(10, 5),
							Size = udim2(1, -20, 0, 35),
						})
						:Themify("SectionBackground", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.TabIndicator.Instance, CornerRadius = UDim.new(0, 4) })
					items.TabIndicatorShadow = index:Create(
						"UIShadow",
						{ Parent = items.TabIndicator.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.82 }
					)
					items.TabIndicatorGradient =
						index:Create("UIGradient", { Parent = items.TabIndicator.Instance, Rotation = 90, Color = tbl6.Button })
					items.TabAccent = index
						:Create("Frame", {
							Parent = items.TabIndicator.Instance,
							BackgroundColor3 = preset.Accent,
							Position = udim22(-3, 10),
							Size = udim22(6, 15),
						})
						:Themify("Accent", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.TabAccent.Instance, CornerRadius = UDim.new(0, 2) })
					items.TabAccentShadow = index
						:Create(
							"UIShadow",
							{
								Parent = items.TabAccent.Instance,
								BlurRadius = UDim.new(0, 5),
								Color = preset.Accent,
								Transparency = 0.84,
							}
						)
						:Themify("Accent", "Color")
					items.TabAccentGradient =
						index:Create("UIGradient", { Parent = items.TabAccent.Instance, Rotation = 90, Color = tbl6.Bar })
					items.TabButtons = index:Create("Frame", {
						Parent = items.TabContent.Instance,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.Y,
						Size = udim2(1, 0, 0, 0),
						ZIndex = 2,
					})
					items.TabButtonsLayout = index:Create(
						"UIListLayout",
						{ Parent = items.TabButtons.Instance, Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					index:Create("UIPadding", {
						Parent = items.TabButtons.Instance,
						PaddingBottom = UDim.new(0, 5),
						PaddingLeft = UDim.new(0, 10),
						PaddingRight = UDim.new(0, 10),
						PaddingTop = UDim.new(0, 5),
					})
					items.Line = index
						:Create(
							"Frame",
							{
								Parent = items.Main.Instance,
								LayoutOrder = 2,
								BackgroundColor3 = preset.Outline,
								Size = udim2(0, 1, 1, 0),
							}
						)
						:Themify("Outline", "BackgroundColor3")
					items.Content = index:Create(
						"Frame",
						{ Parent = items.Main.Instance, LayoutOrder = 3, BackgroundTransparency = 1, Size = udim2(0, 0, 1, 0) }
					)
					index:Create("UIFlexItem", { Parent = items.Content.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create("UIPadding", {
						Parent = items.Content.Instance,
						PaddingLeft = UDim.new(0, 10),
						PaddingRight = UDim.new(0, 10),
						PaddingTop = UDim.new(0, 10),
					})
					index:Create(
						"UIListLayout",
						{ Parent = items.Content.Instance, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.ContentTopbar = index:Create("Frame", {
						Parent = items.Content.Instance,
						LayoutOrder = 1,
						Visible = not mobile,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 35),
					})
					index:Create("UIListLayout", {
						Parent = items.ContentTopbar.Instance,
						Padding = UDim.new(0, 16),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					local v7 = (items.SearchSlot or items.ContentTopbar):SearchBox({
						LayoutOrder = 1,
						Size = udim2(mobile and 1 or 0, 0, 1, 0),
						Fill = true,
						Background = "SectionBackground",
						Placeholder = mobile and "Search..." or "Search... (CTRL + K)",
					})
					items.Searchbar = v7.Search
					items.SearchbarInput = v7.Input
					items.Dark = index:Create("TextButton", {
						Parent = items.Menu.Instance,
						Visible = false,
						BackgroundColor3 = Color3.fromRGB(0, 0, 0),
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 1, 0),
						ZIndex = 50,
					})
					index:Create("UICorner", { Parent = items.Dark.Instance, CornerRadius = UDim.new(0, 6) })
				end
				do
					local v7 = index:CreateHudPanel({
						Header = true,
						Center = true,
						HeaderPadding = 14,
						Position = udim22(16 - 20, y + 8 - 20),
					})
					items.WatermarkHolder = v7.Holder:Draggify("Watermark Position", true, 20)
					if mobile then
						v7.Holder.Instance.Parent = index.TopHUD.Instance
					end
					index:Create("UIListLayout", {
						Parent = v7.Header.Instance,
						Padding = UDim.new(0, 4),
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					local name, accentText = currentWindow.Name, currentWindow.AccentText
					if accentText and string.find(name, accentText, 1, true) then
						name = string.gsub(string.gsub(name, string.gsub(accentText, "%p", "%%%0"), ""), "^%s*(.-)%s*$", "%1")
					end
					items.WatermarkTitle = index:Create("TextLabel", {
						Parent = v7.Header.Instance,
						LayoutOrder = 1,
						TextSize = 16,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.XY,
						Visible = name ~= "",
						Localize = false,
					})
					currentWindow.IsWatermarkShown = function()
						return currentWindow.WatermarkVisible
					end
					index:SetBrand(items.WatermarkTitle, name, accentText, currentWindow.IsWatermarkShown)
					index:Create(
						"UIShadow",
						{ Parent = items.WatermarkTitle.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					items.WatermarkAccent = index
						:Create("TextLabel", {
							Parent = v7.Header.Instance,
							LayoutOrder = 2,
							Text = accentText or "",
							TextSize = 16,
							TextColor3 = preset.Accent,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
							Visible = accentText ~= nil,
						})
						:Themify("Accent", "TextColor3")
					index:Create(
						"UIShadow",
						{ Parent = items.WatermarkAccent.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					items.Stats = index:Create(
						"Frame",
						{
							Parent = v7.Panel.Instance,
							LayoutOrder = 3,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
						}
					)
					index:Create("UIPadding", {
						Parent = items.Stats.Instance,
						PaddingBottom = UDim.new(0, 8),
						PaddingLeft = UDim.new(0, 14),
						PaddingRight = UDim.new(0, 14),
						PaddingTop = UDim.new(0, 8),
					})
					index:Create("UIListLayout", {
						Parent = items.Stats.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					for k, v8 in
						{
							{ "Fps", " fps", "0" },
							{ "Ping", " ms", "0" },
							{ "Time", " " .. os.date("%p"), tostring(tonumber(os.date("%I"))) .. os.date(":%M") },
						}
					do
						local tbl10 = {}
						tbl10.Frame = index:Create("Frame", {
							Parent = items.Stats.Instance,
							LayoutOrder = k * 2,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
						})
						index:Create("UIListLayout", {
							Parent = tbl10.Frame.Instance,
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
						index:Create("UIPadding", { Parent = tbl10.Frame.Instance, PaddingTop = UDim.new(0, -2) })
						tbl10.Value = tbl10.Frame:CreateRoller({ LayoutOrder = 1, Text = v8[3], Shadow = true })
						tbl10.Unit = index
							:Create("TextLabel", {
								Parent = tbl10.Frame.Instance,
								LayoutOrder = 2,
								Text = v8[2],
								TextColor3 = preset.Unselected,
								BackgroundTransparency = 1,
								AutomaticSize = Enum.AutomaticSize.XY,
								RichText = false,
							})
							:Themify("Unselected", "TextColor3")
						index:Create(
							"UIShadow",
							{ Parent = tbl10.Unit.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
						)
						if k < 3 then
							local HighContrast = index
								:Create(
									"Frame",
									{
										Parent = items.Stats.Instance,
										LayoutOrder = k * 2 + 1,
										BackgroundColor3 = preset.HighContrast,
										Size = udim22(3, 3),
									}
								)
								:Themify("HighContrast", "BackgroundColor3")
							index:Create("UICorner", { Parent = HighContrast.Instance, CornerRadius = UDim.new(1, 0) })
							index:Create(
								"UIShadow",
								{ Parent = HighContrast.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
							)
						end
						currentWindow.WatermarkParts[v8[1]] = tbl10
					end
					items.WatermarkHolder:Fade(currentWindow.WatermarkVisible, true)
				end
				do
					local v7 = index:CreateHudPanel({ Header = true, KeepVisible = true, Position = udim22(16 - 20, 360 - 20) })
					items.KeybindHolder = v7.Holder:Draggify("Keybind List Position", true, 20)
					v7.Holder.Instance.Parent = index.TopHUD.Instance
					items.KeybindTitle = index:Create("TextLabel", {
						Parent = v7.Header.Instance,
						Text = "Keybinds",
						TextSize = 16,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.XY,
						Position = udim22(-2, 0),
					})
					index:Create(
						"UIShadow",
						{ Parent = items.KeybindTitle.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					items.KeybindList = index:Create(
						"Frame",
						{ Parent = v7.Panel.Instance, LayoutOrder = 3, BackgroundTransparency = 1, Size = udim22(0, 0) }
					)
					index:Create("UIPadding", {
						Parent = items.KeybindList.Instance,
						PaddingBottom = UDim.new(0, 8),
						PaddingLeft = UDim.new(0, 10),
						PaddingRight = UDim.new(0, 12),
						PaddingTop = UDim.new(0, 7),
					})
				end
				do
					local v7 = index:CreateHudPanel({
						Header = true,
						KeepVisible = true,
						Position = udim22(viewportSize.X - 16 + 20, y + 8 - 20),
					})
					v7.Holder.Instance.AnchorPoint = vector2(1, 0)
					items.SpectatorHolder = v7.Holder:Draggify("Spectator List Position", true, 20)
					v7.Holder.Instance.Parent = index.TopHUD.Instance
					items.SpectatorHeader = index:Create("Frame", {
						Parent = v7.Header.Instance,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.XY,
						Position = udim22(-2, 0),
					})
					index:Create("UIListLayout", {
						Parent = items.SpectatorHeader.Instance,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.SpectatorTitle = index:Create("TextLabel", {
						Parent = items.SpectatorHeader.Instance,
						LayoutOrder = 1,
						Text = "Spectators ",
						TextSize = 16,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.XY,
						RichText = false,
					})
					index:Create(
						"UIShadow",
						{ Parent = items.SpectatorTitle.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					currentWindow.SpectatorCount = items.SpectatorHeader:CreateRoller({
						LayoutOrder = 2,
						TextSize = 16,
						Height = 16,
						Theme = "Unselected",
						Text = "0",
					})
					items.SpectatorList = index:Create(
						"Frame",
						{ Parent = v7.Panel.Instance, LayoutOrder = 3, BackgroundTransparency = 1, Size = udim22(0, 0) }
					)
					index:Create("UIPadding", {
						Parent = items.SpectatorList.Instance,
						PaddingBottom = UDim.new(0, 12),
						PaddingLeft = UDim.new(0, 10),
						PaddingRight = UDim.new(0, 12),
						PaddingTop = UDim.new(0, 12),
					})
				end
				do
					items.MobileHolder = index
						:Create("CanvasGroup", {
							Parent = index.TopHUD.Instance,
							Visible = false,
							GroupTransparency = 1,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
							Position = v4 or udim22(16 - 20, math.floor(viewportSize.Y / 2) - 28 - 20),
						})
						:Draggify("Mobile Toggle Position", true, 20)
					index:Create("UIPadding", {
						Parent = items.MobileHolder.Instance,
						PaddingTop = UDim.new(0, 20),
						PaddingBottom = UDim.new(0, 20),
						PaddingRight = UDim.new(0, 20),
						PaddingLeft = UDim.new(0, 20),
					})
					items.MobileToggle = index
						:Create("Frame", {
							Parent = items.MobileHolder.Instance,
							BackgroundColor3 = preset.Background,
							Size = fn(udim22(56, 56), udim22(48, 48)),
						})
						:Themify("Background", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.MobileToggle.Instance, CornerRadius = UDim.new(0, 14) })
					index:Create("UIGradient", { Parent = items.MobileToggle.Instance, Rotation = 90, Color = tbl6.Panel })
					index
						:Create("UIStroke", {
							Parent = items.MobileToggle.Instance,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							Color = preset.Outline,
							Transparency = 0.5,
						})
						:Themify("Outline", "Color")
					index:Create(
						"UIShadow",
						{ Parent = items.MobileToggle.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.82 }
					)
					items.MobileIcon = index
						:Create("ImageLabel", {
							Parent = items.MobileToggle.Instance,
							Image = currentWindow.Logo,
							AnchorPoint = vector2(0.5, 0.5),
							BackgroundTransparency = 1,
							Position = udim2(0.5, 0, 0.5, 0),
							Size = fn(udim22(32, 32), udim22(30, 30)),
						})
						:ApplyLogo(currentWindow.Logo)
					index
						:Create(
							"UIShadow",
							{
								Parent = items.MobileIcon.Instance,
								BlurRadius = UDim.new(0, 20),
								Color = preset.Accent,
								Transparency = 0.93,
							}
						)
						:Themify("Accent", "Color")
					local v7
					index:Connect(items.MobileToggle.Instance.InputBegan, function(arg3)
						if
							arg3.UserInputType == Enum.UserInputType.Touch or arg3.UserInputType == Enum.UserInputType.MouseButton1
						then
							v7 = vector2(arg3.Position.X, arg3.Position.Y)
						end
					end)
					index:Connect(items.MobileToggle.Instance.InputEnded, function(arg3)
						if v7 and ((vector2(arg3.Position.X, arg3.Position.Y) - v7).Magnitude < 8) then
							if currentWindow.MenuBindKeypicker then
								currentWindow.MenuBindKeypicker.Set(not currentWindow.Open)
							else
								currentWindow:SetMenuVisible(not currentWindow.Open)
							end
						end
						v7 = nil
					end)
					if mobile then
						items.MobileList = index:Create("UIListLayout", {
							Parent = items.MobileHolder.Instance,
							Padding = UDim.new(0, 8),
							FillDirection = v5,
							HorizontalAlignment = Enum.HorizontalAlignment.Center,
							SortOrder = Enum.SortOrder.LayoutOrder,
						})
						items.MobileToggle.Instance.LayoutOrder = 1
						items.MobileLock = index
							:Create("Frame", {
								Parent = items.MobileHolder.Instance,
								LayoutOrder = 2,
								BackgroundColor3 = preset.Background,
								Size = udim22(48, 48),
							})
							:Themify("Background", "BackgroundColor3")
						index:Create("UICorner", { Parent = items.MobileLock.Instance, CornerRadius = UDim.new(0, 14) })
						index:Create("UIGradient", { Parent = items.MobileLock.Instance, Rotation = 90, Color = tbl6.Panel })
						index
							:Create("UIStroke", {
								Parent = items.MobileLock.Instance,
								ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
								Color = preset.Outline,
								Transparency = 0.5,
							})
							:Themify("Outline", "Color")
						index:Create(
							"UIShadow",
							{ Parent = items.MobileLock.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.82 }
						)
						items.LockIcon = index
							:Create("ImageLabel", {
								Parent = items.MobileLock.Instance,
								Image = tbl5.Lock,
								ImageColor3 = preset.Unselected,
								AnchorPoint = vector2(0.5, 0),
								BackgroundTransparency = 1,
								Position = udim2(0.5, 0, 0, 8),
								Size = udim22(16, 16),
							})
							:Themify("Unselected", "ImageColor3")
							:Themify("Accent", "ImageColor3")
						items.LockTitle = index
							:Create("TextLabel", {
								Parent = items.MobileLock.Instance,
								Text = "Lock",
								TextSize = 11,
								TextColor3 = preset.Unselected,
								AnchorPoint = vector2(0.5, 1),
								BackgroundTransparency = 1,
								Position = udim2(0.5, 0, 1, -7),
								AutomaticSize = Enum.AutomaticSize.XY,
								RichText = false,
							})
							:Themify("Unselected", "TextColor3")
							:Themify("TextColor", "TextColor3")
						currentWindow.UpdateLock = function(arg3)
							local flag = index.UiLocked == true
							items.LockTitle.Instance.Text = flag and "Unlock" or "Lock"
							items.LockTitle:Apply({ TextColor3 = flag and preset.TextColor or preset.Unselected }, arg3)
							items.LockIcon:Apply({ ImageColor3 = flag and preset.Accent or preset.Unselected }, arg3)
						end
						index:RegisterThemeRefresh(function()
							currentWindow.UpdateLock(true)
						end)
						items.MobileLock:OnTap(function()
							index:SetUiLocked(not index.UiLocked)
						end)
						configFlags["Lock UI"] = function(arg3)
							index:SetUiLocked(arg3)
						end
					end
					items.MobileHolder:Fade(currentWindow.MobileButtonVisible, true)
				end
				if mobile then
					local absoluteSize = index.Items.Instance.AbsoluteSize
					index.Items:OnPropertyChange("AbsoluteSize", function()
						local absoluteSize2 = index.Items.Instance.AbsoluteSize
						if absoluteSize2 == absoluteSize then
							return
						end
						absoluteSize = absoluteSize2
						local v7, v8, v9, v10 = currentWindow.GetPhoneLayout()
						items.Menu.Instance.Size = v7
						items.Menu.Instance.Position = v8
						items.MobileHolder.Instance.Position = v9
						items.MobileList.Instance.FillDirection = v10
						currentWindow.SearchState.Items.Popup.Instance.Size = udim2(0, math.min(380, v7.X.Offset - 24), 0, 0)
					end)
					local n3 = 0
					local fn8 = function()
						local focusedTextBox = Services.UserInputService:GetFocusedTextBox()
						local flag = Services.UserInputService.OnScreenKeyboardVisible
							and focusedTextBox ~= nil
							and focusedTextBox:IsDescendantOf(index.Items.Instance)
						local n4 = 0
						if flag then
							n4 = math.max(
								focusedTextBox.AbsolutePosition.Y
									+ n3
									+ focusedTextBox.AbsoluteSize.Y
									+ 12
									- Services.UserInputService.OnScreenKeyboardPosition.Y,
								0
							)
						end
						if n4 ~= n3 then
							n3 = n4
							index.MenuGroup:Apply({ Position = udim22(0, -n4) })
						end
					end
					for k, v7 in { "OnScreenKeyboardVisible", "OnScreenKeyboardPosition" } do
						index:Connect(Services.UserInputService:GetPropertyChangedSignal(v7), fn8)
					end
				end
				local searchState = setmetatable({ Open = false, Items = {}, Results = {}, Pool = {}, Selected = 0 }, index)
				currentWindow.SearchState = searchState
				do
					local items2 = searchState.Items
					items2.Holder = index:Create("Frame", {
						Parent = items.Dark.Instance,
						Visible = false,
						AnchorPoint = vector2(0.5, 0.5),
						BackgroundTransparency = 1,
						Position = udim2(0.5, 0, 0.5, -12),
						AutomaticSize = Enum.AutomaticSize.XY,
						ZIndex = 60,
					})
					index:Create("UIPadding", {
						Parent = items2.Holder.Instance,
						PaddingTop = UDim.new(0, 20),
						PaddingBottom = UDim.new(0, 20),
						PaddingRight = UDim.new(0, 20),
						PaddingLeft = UDim.new(0, 20),
					})
					items2.Popup = index
						:Create("Frame", {
							Parent = items2.Holder.Instance,
							Active = true,
							BackgroundColor3 = preset.SectionBackground,
							Size = udim2(0, math.min(380, currentWindow.Size.X.Offset - 24), 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						:Themify("SectionBackground", "BackgroundColor3")
					items2.Popup:Panel()
					index:Create("UIPadding", {
						Parent = items2.Popup.Instance,
						PaddingLeft = UDim.new(0, 8),
						PaddingRight = UDim.new(0, 8),
						PaddingTop = UDim.new(0, 8),
					})
					index:Create(
						"UIListLayout",
						{ Parent = items2.Popup.Instance, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items2.Header = index:Create(
						"Frame",
						{ Parent = items2.Popup.Instance, LayoutOrder = 1, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 22) }
					)
					index:Create("UIPadding", { Parent = items2.Header.Instance, PaddingLeft = UDim.new(0, 2) })
					index:Create("UIListLayout", {
						Parent = items2.Header.Instance,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items2.QueryHolder = index:Create("Frame", {
						Parent = items2.Header.Instance,
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						ClipsDescendants = false,
						Size = udim2(0, 0, 1, 0),
					})
					index:Create("UIFlexItem", { Parent = items2.QueryHolder.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create("UIListLayout", {
						Parent = items2.QueryHolder.Instance,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					index:Create("UIPadding", { Parent = items2.QueryHolder.Instance, PaddingBottom = UDim.new(0, 1) })
					items2.Query =
						items2.QueryHolder:CreateRoller({ TextSize = 16, Height = 16, Theme = "Unselected", Text = "Search" })
					items2.Esc = index
						:Create("Frame", {
							Parent = items2.Header.Instance,
							LayoutOrder = 2,
							Visible = not mobile,
							BackgroundColor3 = preset.OtherBackgrounds,
							AutomaticSize = Enum.AutomaticSize.XY,
						})
						:Themify("OtherBackgrounds", "BackgroundColor3")
					index:Create("UICorner", { Parent = items2.Esc.Instance, CornerRadius = UDim.new(0, 3) })
					index:Create("UIStroke", { Parent = items2.Esc.Instance, Color = preset.Outline }):Themify("Outline", "Color")
					index:Create("UIPadding", {
						Parent = items2.Esc.Instance,
						PaddingBottom = UDim.new(0, 3),
						PaddingLeft = UDim.new(0, 7),
						PaddingRight = UDim.new(0, 7),
						PaddingTop = UDim.new(0, 3),
					})
					items2.EscTitle = index
						:Create("TextLabel", {
							Parent = items2.Esc.Instance,
							Text = "ESC",
							TextSize = 12,
							TextColor3 = preset.Unselected,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
						})
						:Themify("Unselected", "TextColor3")
					index:Create("UIPadding", { Parent = items2.EscTitle.Instance, PaddingBottom = UDim.new(0, 1) })
					local v7 = items2.Popup:SearchBox({
						LayoutOrder = 2,
						Background = "Background",
						Placeholder = "Search for elements...",
						Callback = function()
							if searchState.Open then
								searchState.Refresh()
							end
						end,
					})
					items2.Input = v7.Input
					items2.Results = index:Create("ScrollingFrame", {
						Parent = items2.Popup.Instance,
						LayoutOrder = 3,
						Active = true,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						CanvasSize = udim2(0, 0, 0, 0),
						ScrollBarThickness = 3,
						ScrollingDirection = Enum.ScrollingDirection.Y,
						ElasticBehavior = Enum.ElasticBehavior.Never,
						TopImage = tbl5.Scroll,
						MidImage = tbl5.Scroll,
						BottomImage = tbl5.Scroll,
					})
					index:Create(
						"UIListLayout",
						{ Parent = items2.Results.Instance, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items2.ResultsPadding =
						index:Create("UIPadding", { Parent = items2.Results.Instance, PaddingRight = UDim.new(0, 9) })
					index
						:Create(
							"Frame",
							{
								Parent = items2.Popup.Instance,
								LayoutOrder = 4,
								BackgroundColor3 = preset.Outline,
								Size = udim2(1, 0, 0, 1),
							}
						)
						:Themify("Outline", "BackgroundColor3")
					items2.Footer = index:Create(
						"Frame",
						{ Parent = items2.Popup.Instance, LayoutOrder = 5, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 30) }
					)
					index:Create("UIPadding", {
						Parent = items2.Footer.Instance,
						PaddingBottom = UDim.new(0, 8),
						PaddingLeft = UDim.new(0, 2),
						PaddingRight = UDim.new(0, 2),
					})
					index:Create("UIListLayout", {
						Parent = items2.Footer.Instance,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items2.Count = index
						:Create("TextLabel", {
							Parent = items2.Footer.Instance,
							LayoutOrder = 1,
							Text = "0 results",
							TextSize = 13,
							TextColor3 = preset.Unselected,
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							Size = udim2(0, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							RichText = false,
						})
						:Themify("Unselected", "TextColor3")
					index:Create("UIPadding", { Parent = items2.Count.Instance, PaddingBottom = UDim.new(0, 1) })
					index:Create("UIFlexItem", { Parent = items2.Count.Instance, FlexMode = Enum.UIFlexMode.Fill })
					items2.Hint = index
						:Create("TextLabel", {
							Parent = items2.Footer.Instance,
							LayoutOrder = 2,
							Visible = not mobile,
							Text = "\u{2191}\u{2193} navigate   \u{21b5} open",
							TextSize = 13,
							TextColor3 = preset.Unselected,
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
							RichText = false,
						})
						:Themify("Unselected", "TextColor3")
					index:Create("UIPadding", { Parent = items2.Hint.Instance, PaddingBottom = UDim.new(0, 1) })
					local fn8 = function(arg3)
						local obj2 = setmetatable({ Items = {}, Index = arg3 }, index)
						local items3 = obj2.Items
						items3.Button = index
							:Create("TextButton", {
								Parent = items2.Results.Instance,
								LayoutOrder = arg3,
								BackgroundColor3 = preset.OtherBackgrounds,
								ClipsDescendants = true,
								Size = udim2(1, 0, 0, 44),
							})
							:Themify("OtherBackgrounds", "BackgroundColor3")
						index:Create("UICorner", { Parent = items3.Button.Instance, CornerRadius = UDim.new(0, 4) })
						index:Create("UIGradient", { Parent = items3.Button.Instance, Rotation = 90, Color = tbl6.Button })
						index:Create(
							"UIShadow",
							{ Parent = items3.Button.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
						)
						items3.Accent = index
							:Create("Frame", {
								Parent = items3.Button.Instance,
								BackgroundColor3 = preset.Accent,
								BackgroundTransparency = 0.5,
								Position = udim22(-3, 15),
								Size = udim22(6, 15),
								ZIndex = 2,
							})
							:Themify("Accent", "BackgroundColor3")
						index:Create("UICorner", { Parent = items3.Accent.Instance, CornerRadius = UDim.new(0, 2) })
						index:Create("UIGradient", { Parent = items3.Accent.Instance, Rotation = 90, Color = tbl6.Bar })
						items3.Glow = index
							:Create(
								"UIShadow",
								{
									Parent = items3.Accent.Instance,
									BlurRadius = UDim.new(0, 5),
									Color = preset.Accent,
									Transparency = 1,
								}
							)
							:Themify("Accent", "Color")
						items3.Content = index:Create(
							"Frame",
							{ Parent = items3.Button.Instance, BackgroundTransparency = 1, Size = udim2(1, 0, 1, 0) }
						)
						index:Create(
							"UIPadding",
							{ Parent = items3.Content.Instance, PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 10) }
						)
						index:Create("UIListLayout", {
							Parent = items3.Content.Instance,
							Padding = UDim.new(0, 2),
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
						items3.Title = index:Create("TextLabel", {
							Parent = items3.Content.Instance,
							LayoutOrder = 1,
							Text = "",
							TextXAlignment = Enum.TextXAlignment.Left,
							TextTruncate = Enum.TextTruncate.AtEnd,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							RichText = false,
						})
						index:Create("UIPadding", { Parent = items3.Title.Instance, PaddingBottom = UDim.new(0, 1) })
						items3.Path = index
							:Create("TextLabel", {
								Parent = items3.Content.Instance,
								LayoutOrder = 2,
								Text = "",
								TextSize = 13,
								TextColor3 = preset.Unselected,
								TextXAlignment = Enum.TextXAlignment.Left,
								TextTruncate = Enum.TextTruncate.AtEnd,
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 0, 0),
								AutomaticSize = Enum.AutomaticSize.Y,
								RichText = false,
							})
							:Themify("Unselected", "TextColor3")
						index:Create("UIPadding", { Parent = items3.Path.Instance, PaddingBottom = UDim.new(0, 1) })
						obj2.SetSelected = function(arg4, arg5)
							items3.Accent:Apply({ BackgroundTransparency = arg4 and 0 or 0.5 }, arg5)
							items3.Glow:Apply({ Transparency = arg4 and 0.84 or 1 }, arg5)
						end
						items3.Button:OnHover(function()
							if searchState.Results[arg3] and searchState.Selected ~= arg3 then
								searchState.Select(arg3)
							end
						end, function() end)
						items3.Button:OnClick(function()
							searchState.OpenResult(arg3)
						end)
						return obj2
					end
					searchState.Select = function(selected, arg3)
						local v8 = searchState.Pool[searchState.Selected]
						if v8 then
							v8.SetSelected(false)
						end
						searchState.Selected = selected
						local v9 = searchState.Pool[selected]
						if not v9 then
							return
						end
						v9.SetSelected(true)
						if not arg3 then
							return
						end
						local instance = items2.Results.Instance
						local n3 = (selected - 1) * 50
						local n4 = n3 + 44
						local y2 = instance.CanvasPosition.Y
						local y3 = instance.AbsoluteWindowSize.Y
						if n3 < y2 then
							items2.Results:Tween({ CanvasPosition = vector2(0, n3) }, TweenInfo.new(0.15, Enum.EasingStyle.Quad))
						elseif n4 > y2 + y3 then
							items2.Results:Tween({ CanvasPosition = vector2(0, n4 - y3) }, TweenInfo.new(0.15, Enum.EasingStyle.Quad))
						end
					end
					searchState.Move = function(arg3)
						local n3 = #searchState.Results
						if n3 == 0 then
							return
						end
						searchState.Select((searchState.Selected - 1 + arg3) % n3 + 1, true)
					end
					searchState.Refresh = function()
						local str = string.match(items2.Input.Instance.Text, "^%s*(.-)%s*$") or ""
						local v8 = string.lower(str)
						local tbl10 = {}
						items2.Query.SetTheme(str ~= "" and "TextColor" or "Unselected")
						items2.Query.Set(str ~= "" and str or "Search")
						if v8 ~= "" then
							for k, v9 in currentWindow.SearchElements do
								if not index:IsElementReachable(v9) then
									continue
								end
								local v10 = string.gsub(v9.Text, "<[^>]+>", "")
								local v11 = string.find(string.lower(v10), v8, 1, true)
									or string.find(string.lower(index:TranslateText(v10)), v8, 1, true)
								if v11 then
									tbl10[#tbl10 + 1] = { Element = v9, Score = v11 == 1 and 1 or 2, Order = k }
								end
							end
							table.sort(tbl10, function(arg3, arg4)
								if arg3.Score == arg4.Score then
									return arg3.Order < arg4.Order
								end
								return arg3.Score < arg4.Score
							end)
						end
						searchState.Results = {}
						for i = 1, math.min(#tbl10, 50) do
							local element = tbl10[i].Element
							local v9 = searchState.Pool[i] or fn8(i)
							searchState.Pool[i] = v9
							searchState.Results[i] = element
							v9.Items.Button.Instance.Visible = true
							v9.Items.Title.Instance.Text = string.gsub(element.Text, "<[^>]+>", "")
							v9.Items.Path.Instance.Text = index:GetElementPath(element)
							v9.SetSelected(false, true)
						end
						for i = #searchState.Results + 1, #searchState.Pool do
							searchState.Pool[i].Items.Button.Instance.Visible = false
						end
						local n3 = #searchState.Results
						local n4 = n3 > 0 and n3 * 44 + (n3 - 1) * 6 or 0
						local flag = n4 > 172
						items2.Count.Instance.Text = n3 .. (n3 == 1 and " result" or " results")
						items2.Results.Instance.ScrollBarThickness = flag and 3 or 0
						items2.ResultsPadding.Instance.PaddingRight = UDim.new(0, flag and 9 or 0)
						items2.Results.Instance.CanvasPosition = Vector2.zero
						items2.Results:Apply({ Size = udim2(1, 0, 0, math.min(n4, 172)) })
						searchState.Selected = 0
						if n3 > 0 then
							searchState.Select(1)
						end
					end
					searchState.OpenResult = function(arg3)
						local v8 = searchState.Results[arg3]
						if not v8 then
							return
						end
						searchState.Close()
						index:OpenElement(v8)
					end
					searchState.Show = function()
						if not currentWindow.Open then
							return
						end
						if searchState.Open then
							items2.Input.Instance:CaptureFocus()
							return
						end
						index:ClosePopups()
						searchState.Open = true
						currentWindow.SearchOpen = true
						items.Dark.Instance.Visible = true
						items.Dark:Apply({ BackgroundTransparency = 0.45 })
						items2.Holder:Apply({ Position = udim2(0.5, 0, 0.5, 0) })
						items2.Holder:FadeFrame(true)
						searchState.Refresh()
						task.defer(function()
							items2.Input.Instance:CaptureFocus()
						end)
					end
					searchState.Close = function(arg3)
						if not searchState.Open then
							return
						end
						searchState.Open = false
						currentWindow.SearchOpen = false
						items2.Input.Instance:ReleaseFocus()
						if currentWindow.Popups == 0 then
							items.Dark:Apply({ BackgroundTransparency = 1 }, arg3)
						end
						items2.Holder:Apply({ Position = udim2(0.5, 0, 0.5, -12) }, arg3)
						items2.Holder:FadeFrame(false, arg3)
						task.delay(arg3 and 0 or index.TweeningSpeed, function()
							if searchState.Open then
								return
							end
							items2.Input.Instance.Text = ""
							if currentWindow.Popups == 0 then
								items.Dark.Instance.Visible = false
							end
						end)
					end
					currentWindow.CloseSearch = searchState.Close
					index:Connect(items.SearchbarInput.Instance.Focused, function()
						items.SearchbarInput.Instance:ReleaseFocus()
						searchState.Show()
					end)
					items.Dark:OnClick(function()
						if searchState.Open and not items2.Popup:IsPointInside(index:GetMousePosition()) then
							searchState.Close()
						end
					end)
					if not mobile then
						index:Connect(Services.UserInputService.InputBegan, function(arg3)
							if not currentWindow.Open then
								return
							end
							local keyCode = arg3.KeyCode
							if
								keyCode == Enum.KeyCode.K
								and (
									Services.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
									or Services.UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
								)
							then
								task.defer(searchState.Show)
							elseif searchState.Open then
								if keyCode == Enum.KeyCode.Escape then
									searchState.Close()
								elseif keyCode == Enum.KeyCode.Down then
									searchState.Move(1)
								elseif keyCode == Enum.KeyCode.Up then
									searchState.Move(-1)
								elseif keyCode == Enum.KeyCode.Return or keyCode == Enum.KeyCode.KeypadEnter then
									searchState.OpenResult(searchState.Selected)
								end
							end
						end)
					end
				end
				currentWindow.UpdateIndicator = function(arg3)
					local instance = currentWindow.TabInfo.Items.Button.Instance
					items.TabIndicator:Apply(
						{ Position = udim22(10, instance.AbsolutePosition.Y - items.TabContent.Instance.AbsolutePosition.Y) },
						arg3 or not currentWindow.IndicatorPlaced
					)
					currentWindow.IndicatorPlaced = true
				end
				currentWindow.UpdateTabFade = function()
					local instance = items.TabScroll.Instance
					local y2 = instance.AbsolutePosition.Y
					local n3 = y2 + instance.AbsoluteWindowSize.Y
					local y3 = instance.CanvasPosition.Y
					local n4 = instance.AbsoluteCanvasSize.Y - instance.AbsoluteWindowSize.Y
					local flag, flag2 = y3 > 0.5, y3 < n4 - 0.5
					for k, v7 in currentWindow.Tabs do
						local value = rawget(v7.Items, "TitleFade")
						if value then
							value.Instance.Transparency = (fn7(v7.Items.Title.Instance, y2, n3, flag, flag2, "Y"))
						end
					end
					local v7, v8, v9 = fn7(items.TabIndicator.Instance, y2, n3, flag, flag2, "Y")
					items.TabIndicatorGradient.Instance.Transparency = v7
					items.TabIndicatorShadow.Instance.Transparency = 0.82 + 0.18 * v9
					items.TabAccentGradient.Instance.Transparency = (fn7(items.TabAccent.Instance, y2, n3, flag, flag2, "Y"))
					items.TabAccentShadow.Instance.Transparency = 0.84 + 0.16 * v9
				end
				currentWindow.ScrollToTab = function(arg3)
					local instance = items.TabScroll.Instance
					local y2 = instance.AbsoluteWindowSize.Y
					local n3 = math.max(instance.AbsoluteCanvasSize.Y - y2, 0)
					if not currentWindow.TabInfo or (n3 <= 0) then
						return
					end
					local instance2 = currentWindow.TabInfo.Items.Button.Instance
					local n4 = 5 + instance2.AbsolutePosition.Y - items.TabContent.Instance.AbsolutePosition.Y
					local y3 = instance.CanvasPosition.Y
					local n5 = n2 + 4
					if n4 - n5 < y3 then
						y3 = n4 - n5
					elseif n4 + instance2.AbsoluteSize.Y + n5 > y3 + y2 then
						y3 = n4 + instance2.AbsoluteSize.Y + n5 - y2
					end
					items.TabScroll:Apply({ CanvasPosition = vector2(0, math.clamp(math.round(y3), 0, n3)) }, arg3)
				end
				items.TabButtonsLayout:OnPropertyChange("AbsoluteContentSize", function()
					if currentWindow.TabInfo then
						currentWindow.UpdateIndicator(true)
					end
				end)
				items.TabButtonHolder:OnPropertyChange("AbsoluteSize", function()
					items.TabContent.Instance.Size = udim2(0, items.TabButtonHolder.Instance.AbsoluteSize.X, 0, 0)
				end)
				for k, v7 in { "CanvasPosition", "AbsoluteWindowSize", "AbsoluteCanvasSize" } do
					items.TabScroll:OnPropertyChange(v7, currentWindow.UpdateTabFade)
				end
				for k, v7 in { "AbsolutePosition", "AbsoluteSize" } do
					items.TabIndicator:OnPropertyChange(v7, currentWindow.UpdateTabFade)
				end
				local flag = false
				index:Connect(Services.RunService.RenderStepped, function()
					if flag or not index.Cursor.Instance.Visible then
						return
					end
					flag = true
					local mouseLocation = Services.UserInputService:GetMouseLocation()
					index.Cursor.Instance.Position = udim22(mouseLocation.X, mouseLocation.Y)
					Services.UserInputService.MouseIconEnabled = false
					flag = false
				end)
				index:UpdateCursor()
				return obj
			end
			index.AddTab = function(arg, arg2)
				arg2 = arg2 or {}
				local v3 = arg
				local tbl10 = {
					Text = arg2.Title or arg2.Text or arg2.Name or "Tab",
					Columns = arg2.Columns or 2,
					Items = {},
					Pages = {},
					Window = v3,
				}
				local obj = setmetatable(tbl10, index)
				v3.TabOrder += 1
				local items = tbl10.Items
				do
					items.Button = index:Create(
						"TextButton",
						{
							Parent = v3.Items.TabButtons.Instance,
							LayoutOrder = v3.TabOrder,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 35),
						}
					)
					items.Title = index
						:Create("TextLabel", {
							Parent = items.Button.Instance,
							Text = tbl10.Text,
							TextColor3 = preset.Unselected,
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 1, 0),
						})
						:Themify("Unselected", "TextColor3")
						:Themify("TextColor", "TextColor3")
					items.TitlePadding = index:Create(
						"UIPadding",
						{ Parent = items.Title.Instance, PaddingBottom = UDim.new(0, 2), PaddingLeft = UDim.new(0, 4) }
					)
					items.TitleFade = index:Create("UIGradient", { Parent = items.Title.Instance, Rotation = 90 })
					items.TabPage = index:Create(
						"Frame",
						{
							Parent = v3.Items.Content.Instance,
							LayoutOrder = 2,
							Visible = false,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
						}
					)
					index:Create("UIFlexItem", { Parent = items.TabPage.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create(
						"UIListLayout",
						{ Parent = items.TabPage.Instance, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.PageButtonHolder = index:Create("Frame", {
						Parent = items.TabPage.Instance,
						LayoutOrder = 1,
						Visible = arg2.Pages ~= nil,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 35),
					})
					items.PageScroll = index:Create("ScrollingFrame", {
						Parent = items.PageButtonHolder.Instance,
						Active = true,
						BackgroundTransparency = 1,
						Position = udim22(-n, -n),
						Size = udim2(1, n * 2, 1, n * 2),
						CanvasSize = udim2(0, 0, 1, 0),
						AutomaticCanvasSize = Enum.AutomaticSize.X,
						ScrollBarThickness = 0,
						ScrollingDirection = Enum.ScrollingDirection.X,
						ElasticBehavior = Enum.ElasticBehavior.Never,
					})
					index:Create("UIPadding", {
						Parent = items.PageScroll.Instance,
						PaddingBottom = UDim.new(0, n),
						PaddingLeft = UDim.new(0, n),
						PaddingRight = UDim.new(0, n),
						PaddingTop = UDim.new(0, n),
					})
					items.PageContent = index:Create("Frame", {
						Parent = items.PageScroll.Instance,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.X,
						Size = udim2(0, 0, 1, -n * 2),
					})
					items.PageIndicator = index
						:Create("Frame", {
							Parent = items.PageContent.Instance,
							BackgroundColor3 = preset.SectionBackground,
							ClipsDescendants = true,
							Size = udim2(0, 0, 1, 0),
						})
						:Themify("SectionBackground", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.PageIndicator.Instance, CornerRadius = UDim.new(0, 4) })
					items.PageIndicatorShadow = index:Create(
						"UIShadow",
						{ Parent = items.PageIndicator.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.82 }
					)
					items.PageIndicatorGradient =
						index:Create("UIGradient", { Parent = items.PageIndicator.Instance, Rotation = 90, Color = tbl6.Button })
					items.PageAccent = index
						:Create("Frame", {
							Parent = items.PageIndicator.Instance,
							BackgroundColor3 = preset.Accent,
							Position = udim22(12, -3),
							Size = udim2(1, -24, 0, 6),
						})
						:Themify("Accent", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.PageAccent.Instance, CornerRadius = UDim.new(0, 2) })
					items.PageAccentShadow = index
						:Create(
							"UIShadow",
							{
								Parent = items.PageAccent.Instance,
								BlurRadius = UDim.new(0, 10),
								Color = preset.Accent,
								Transparency = 0.85,
							}
						)
						:Themify("Accent", "Color")
					items.PageAccentGradient =
						index:Create("UIGradient", { Parent = items.PageAccent.Instance, Color = tbl6.Page })
					items.PageButtons = index:Create("Frame", {
						Parent = items.PageContent.Instance,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.X,
						Size = udim2(0, 0, 1, 0),
						ZIndex = 2,
					})
					items.PageButtonsLayout = index:Create("UIListLayout", {
						Parent = items.PageButtons.Instance,
						Padding = UDim.new(0, 4),
						VerticalFlex = Enum.UIFlexAlignment.Fill,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.PageActions = index:Create("Frame", {
						Parent = items.PageButtonHolder.Instance,
						AnchorPoint = vector2(1, 0),
						BackgroundTransparency = 1,
						Position = udim2(1, 0, 0, 0),
						Size = udim2(0, 0, 1, 0),
						AutomaticSize = Enum.AutomaticSize.X,
						ZIndex = 3,
					})
					items.PageHolder = index:Create(
						"Frame",
						{ Parent = items.TabPage.Instance, LayoutOrder = 2, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 0) }
					)
					index:Create("UIFlexItem", { Parent = items.PageHolder.Instance, FlexMode = Enum.UIFlexMode.Fill })
				end
				tbl10.UpdateFade = function()
					local instance = items.PageScroll.Instance
					local x = instance.AbsolutePosition.X
					local n3 = x + instance.AbsoluteWindowSize.X
					local x2 = instance.CanvasPosition.X
					local n4 = instance.AbsoluteCanvasSize.X - instance.AbsoluteWindowSize.X
					local flag, flag2 = x2 > 0.5, x2 < n4 - 0.5
					for k, v4 in tbl10.Pages do
						v4.Items.TitleFade.Instance.Transparency = (fn7(v4.Items.Title.Instance, x, n3, flag, flag2))
					end
					local v4, v5, v6 = fn7(items.PageIndicator.Instance, x, n3, flag, flag2)
					local instance2 = items.PageIndicatorGradient.Instance
					if v5 > 0 then
						instance2.Rotation = 0
						instance2.Color = v2
						instance2.Transparency = v4
					else
						instance2.Rotation = 90
						instance2.Color = tbl6.Button
						instance2.Transparency = v
					end
					items.PageIndicatorShadow.Instance.Transparency = 0.82 + 0.18 * v6
					items.PageAccentGradient.Instance.Transparency = (fn7(items.PageAccent.Instance, x, n3, flag, flag2))
					items.PageAccentShadow.Instance.Transparency = 0.85 + 0.15 * v6
				end
				tbl10.UpdateIndicator = function(arg3)
					local instance = tbl10.PageInfo.Items.Button.Instance
					items.PageIndicator:Apply({
						Position = udim22(instance.AbsolutePosition.X - items.PageButtons.Instance.AbsolutePosition.X, 0),
						Size = udim2(0, instance.AbsoluteSize.X, 1, 0),
					}, arg3 or items.PageIndicator.Instance.AbsoluteSize.X == 0)
				end
				tbl10.ScrollToPage = function(arg3)
					local instance = items.PageScroll.Instance
					local x = instance.AbsoluteWindowSize.X
					local n3 = math.max(instance.AbsoluteCanvasSize.X - x, 0)
					if not tbl10.PageInfo or (n3 <= 0) then
						return
					end
					local instance2 = tbl10.PageInfo.Items.Button.Instance
					local n4 = n + instance2.AbsolutePosition.X - items.PageContent.Instance.AbsolutePosition.X
					local x2 = instance.CanvasPosition.X
					local n5 = n2 + 4
					if n4 - n5 < x2 then
						x2 = n4 - n5
					elseif n4 + instance2.AbsoluteSize.X + n5 > x2 + x then
						x2 = n4 + instance2.AbsoluteSize.X + n5 - x
					end
					items.PageScroll:Apply({ CanvasPosition = vector2(math.clamp(math.round(x2), 0, n3), 0) }, arg3)
				end
				items.PageButtonsLayout:OnPropertyChange("AbsoluteContentSize", function()
					if tbl10.PageInfo then
						tbl10.UpdateIndicator(true)
					end
				end)
				items.PageActions:OnPropertyChange("AbsoluteSize", function()
					local x = items.PageActions.Instance.AbsoluteSize.X
					items.PageScroll.Instance.Size = udim2(1, n * 2 - (x > 0 and x + n or 0), 1, n * 2)
				end)
				for k, v4 in { "CanvasPosition", "AbsoluteWindowSize", "AbsoluteCanvasSize" } do
					items.PageScroll:OnPropertyChange(v4, tbl10.UpdateFade)
				end
				for k, v4 in { "AbsolutePosition", "AbsoluteSize" } do
					items.PageIndicator:OnPropertyChange(v4, tbl10.UpdateFade)
				end
				index:Connect(Services.UserInputService.InputChanged, function(arg3)
					if
						arg3.UserInputType ~= Enum.UserInputType.MouseWheel
						or not (v3.Open and items.TabPage.Instance.Visible and items.PageButtonHolder.Instance.Visible)
					then
						return
					end
					local instance = items.PageScroll.Instance
					local n3 = instance.AbsoluteCanvasSize.X - instance.AbsoluteWindowSize.X
					if (n3 <= 0) or not items.PageButtonHolder:IsPointInside(index:GetMousePosition()) then
						return
					end
					local x = instance.CanvasPosition.X
					local z = arg3.Position.Z
					task.spawn(function()
						Services.RunService.RenderStepped:Wait()
						if instance.CanvasPosition.X == x then
							items.PageScroll:Apply({ CanvasPosition = vector2(math.clamp(x - z * 60, 0, n3), 0) })
						end
					end)
				end)
				table.insert(v3.Tabs, obj)
				tbl10.CreatePage = function(arg3)
					local n3 = #tbl10.Pages + 1
					if type(arg3) ~= "table" then
						arg3 = { Text = tostring(arg3) }
					end
					local tbl11 = {
						Text = arg3.Text or arg3.Name or arg3.Title or ("Page " .. n3),
						Columns = arg3.Columns or tbl10.Columns,
						Implicit = arg2.Pages == nil,
						Items = { ColumnPaddings = {}, ColumnLayouts = {}, Columns = {}, ColumnScrolls = {} },
						Sections = 0,
						ParentTab = obj,
					}
					local obj2 = setmetatable(tbl11, index)
					local items2 = tbl11.Items
					do
						items2.Button = index:Create("TextButton", {
							Parent = items.PageButtons.Instance,
							LayoutOrder = n3,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.X,
							Size = udim2(0, 0, 1, 0),
						})
						index:Create(
							"UIPadding",
							{ Parent = items2.Button.Instance, PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }
						)
						items2.Title = index
							:Create("TextLabel", {
								Parent = items2.Button.Instance,
								Text = tbl11.Text,
								TextColor3 = preset.Unselected,
								TextXAlignment = Enum.TextXAlignment.Left,
								BackgroundTransparency = 1,
								AutomaticSize = Enum.AutomaticSize.X,
								Size = udim2(0, 0, 1, 0),
							})
							:Themify("Unselected", "TextColor3")
							:Themify("TextColor", "TextColor3")
						items2.TitleFade = index:Create("UIGradient", { Parent = items2.Title.Instance })
						items2.Actions = index:Create("Frame", {
							Parent = items.PageActions.Instance,
							Visible = false,
							BackgroundTransparency = 1,
							Size = udim2(0, 0, 1, 0),
							AutomaticSize = Enum.AutomaticSize.X,
						})
						index:Create("UIListLayout", {
							Parent = items2.Actions.Instance,
							Padding = UDim.new(0, 8),
							VerticalFlex = Enum.UIFlexAlignment.Fill,
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
						})
						items2.Page = index:Create("ScrollingFrame", {
							Parent = items.PageHolder.Instance,
							Visible = false,
							Active = true,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 1, 0),
							AutomaticCanvasSize = Enum.AutomaticSize.Y,
							CanvasSize = udim2(0, 0, 0, 0),
							ScrollBarThickness = 0,
							ScrollingDirection = Enum.ScrollingDirection.Y,
						})
						index:Create("UIPadding", { Parent = items2.Page.Instance, PaddingBottom = UDim.new(0, 10) })
						index:Create("UIListLayout", {
							Parent = items2.Page.Instance,
							Padding = UDim.new(0, 10),
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
						})
						local n4 = 10
						for i = 1, tbl11.Columns do
							items2.Columns[i] = index:Create("Frame", {
								Parent = items2.Page.Instance,
								LayoutOrder = i,
								BackgroundTransparency = 1,
								AutomaticSize = Enum.AutomaticSize.Y,
								Size = udim2(0, 0, 0, 0),
							})
							items2.ColumnScrolls[i] = index:Create("ScrollingFrame", {
								Parent = items2.Columns[i].Instance,
								BackgroundTransparency = 1,
								Position = udim22(-n4, 0),
								Size = udim2(1, n4 * 2, 0, 0),
								AutomaticSize = Enum.AutomaticSize.Y,
								AutomaticCanvasSize = Enum.AutomaticSize.Y,
								CanvasSize = udim2(0, 0, 0, 0),
								ScrollBarThickness = 0,
								ScrollingDirection = Enum.ScrollingDirection.Y,
								ElasticBehavior = Enum.ElasticBehavior.Never,
								ScrollingEnabled = false,
							})
							items2.ColumnLayouts[i] = index:Create(
								"UIListLayout",
								{
									Parent = items2.ColumnScrolls[i].Instance,
									Padding = UDim.new(0, 8),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							items2.ColumnPaddings[i] = index:Create(
								"UIPadding",
								{
									Parent = items2.ColumnScrolls[i].Instance,
									PaddingLeft = UDim.new(0, n4),
									PaddingRight = UDim.new(0, n4),
								}
							)
						end
						tbl11.LockScroll = function(arg4)
							local instance = items2.Page.Instance
							instance.AutomaticCanvasSize = Enum.AutomaticSize.None
							instance.CanvasSize = udim2(0, 0, 0, 0)
							instance.ScrollingEnabled = false
							tbl11.FillColumns = tbl11.FillColumns or {}
							if arg4 then
								tbl11.FillColumns[arg4] = true
							end
							for k, v4 in items2.Columns do
								local instance2 = items2.ColumnScrolls[k].Instance
								local flag = tbl11.FillColumns[k] == true
								v4.Instance.AutomaticSize = Enum.AutomaticSize.None
								v4.Instance.Size = udim2(0, v4.Instance.Size.X.Offset, 1, 0)
								instance2.AutomaticSize = Enum.AutomaticSize.None
								instance2.Size = udim2(1, n4 * 2, 1, n4)
								instance2.AutomaticCanvasSize = flag and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
								instance2.CanvasSize = udim2(0, 0, 0, 0)
								instance2.ScrollingEnabled = not flag
								items2.ColumnPaddings[k].Instance.PaddingBottom = UDim.new(0, n4)
								items2.ColumnLayouts[k].Instance.VerticalFlex = flag and Enum.UIFlexAlignment.Fill
									or Enum.UIFlexAlignment.None
							end
							items2.Page.UpdateSpread()
						end
						items2.Page:Spread(10, mobile and function(arg4)
							return arg4 > 0 and arg4 < 420 and tbl11.FillColumns == nil
						end or nil)
					end
					items2.Button:OnClick(function()
						obj2:OpenPage()
					end)
					table.insert(tbl10.Pages, obj2)
					return obj2
				end
				for k, v4 in arg2.Pages or { tbl10.Text } do
					tbl10.CreatePage(v4)
				end
				items.Button:OnClick(function()
					obj:OpenTab()
				end)
				if not v3.TabInfo then
					obj:OpenTab()
				end
				return unpack(tbl10.Pages)
			end
			index.AddSection = function(arg, arg2)
				arg2 = arg2 or {}
				local section = {
					Text = arg2.Title or arg2.Text or arg2.Name or "Section",
					Side = math.clamp(arg2.Side or arg2.Column or 1, 1, arg.Columns),
					Fill = arg2.Fill,
					Scrolling = arg2.Scrolling == true and arg2.Fill ~= nil,
					Collapsible = arg2.Collapsible ~= false and arg2.Fill == nil,
					Collapsed = false,
					Padding = arg2.Padding or 8,
					Items = {},
					Tab = arg,
				}
				section.Section = section
				local v3 = arg.Items.ColumnScrolls[section.Side]
				local none = section.Fill and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
				arg.Sections += 1
				local items = section.Items
				do
					if section.Fill then
						arg.LockScroll(section.Side)
					end
					items.Section = index
						:Create("Frame", {
							Parent = v3.Instance,
							LayoutOrder = arg.Sections,
							BackgroundColor3 = preset.SectionBackground,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = none,
						})
						:Themify("SectionBackground", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.Section.Instance, CornerRadius = UDim.new(0, 4) })
					index:Create(
						"UIPadding",
						{ Parent = items.Section.Instance, PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }
					)
					index:Create("UIListLayout", { Parent = items.Section.Instance, SortOrder = Enum.SortOrder.LayoutOrder })
					index:Create(
						"UIShadow",
						{ Parent = items.Section.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					if section.Fill then
						index:Create("UIFlexItem", {
							Parent = items.Section.Instance,
							FlexMode = Enum.UIFlexMode.Custom,
							GrowRatio = section.Fill,
							ShrinkRatio = section.Fill,
						})
					end
					items.Topbar = index:Create("TextButton", {
						Parent = items.Section.Instance,
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, fn(28, 34)),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIListLayout", {
						Parent = items.Topbar.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					index:Create(
						"UIPadding",
						{ Parent = items.Topbar.Instance, PaddingBottom = UDim.new(0, 6), PaddingTop = UDim.new(0, 7) }
					)
					items.Title = index:Create("TextLabel", {
						Parent = items.Topbar.Instance,
						LayoutOrder = 1,
						Text = section.Text,
						TextTruncate = Enum.TextTruncate.AtEnd,
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						Size = udim2(0, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIFlexItem", { Parent = items.Title.Instance, FlexMode = Enum.UIFlexMode.Fill })
					items.ArrowHolder = index:Create("Frame", {
						Parent = items.Topbar.Instance,
						LayoutOrder = 2,
						Visible = section.Collapsible,
						BackgroundTransparency = 1,
						Size = udim22(13, 15),
					})
					items.Arrow = index
						:Create("ImageLabel", {
							Parent = items.ArrowHolder.Instance,
							Image = tbl5.Chevron,
							ImageColor3 = preset.Accent,
							AnchorPoint = vector2(0.5, 0.5),
							BackgroundTransparency = 1,
							Position = udim2(0.5, 0, 0.5, 0),
							Size = udim22(13, 7),
						})
						:Themify("Accent", "ImageColor3")
					items.Content = index:Create("Frame", {
						Parent = items.Section.Instance,
						LayoutOrder = 2,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = none,
					})
					if section.Fill then
						index:Create("UIFlexItem", { Parent = items.Content.Instance, FlexMode = Enum.UIFlexMode.Fill })
					end
					items.Inner = index:Create("Frame", {
						Parent = items.Content.Instance,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, section.Fill and 1 or 0, 0),
						AutomaticSize = none,
					})
					index:Create("UIListLayout", { Parent = items.Inner.Instance, SortOrder = Enum.SortOrder.LayoutOrder })
					index
						:Create(
							"Frame",
							{
								Parent = items.Inner.Instance,
								LayoutOrder = 1,
								BackgroundColor3 = preset.Outline,
								Size = udim2(1, 0, 0, 1),
							}
						)
						:Themify("Outline", "BackgroundColor3")
					if section.Scrolling then
						index:Create(
							"Frame",
							{ Parent = items.Inner.Instance, LayoutOrder = 2, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 9) }
						)
						index:Create(
							"Frame",
							{ Parent = items.Inner.Instance, LayoutOrder = 4, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 9) }
						)
					end
					local v4 = items.Inner:CreateElements({
						LayoutOrder = 3,
						Fill = section.Fill ~= nil and not section.Scrolling,
						Scrolling = section.Scrolling,
						Padding = section.Padding,
						PaddingTop = section.Scrolling and 0 or 9,
						PaddingBottom = section.Scrolling and 0 or 8,
					})
					items.Elements = v4.Items.Elements
					items.ElementsPadding = v4.Items.UIPadding
					if section.Scrolling then
						local fn8 = function()
							local instance = items.Elements.Instance
							local flag = instance.AbsoluteCanvasSize.Y > instance.AbsoluteWindowSize.Y + 1
							instance.ScrollBarThickness = flag and 3 or 0
							items.ElementsPadding.Instance.PaddingRight = UDim.new(0, flag and 9 or 0)
						end
						items.Elements:OnPropertyChange("AbsoluteCanvasSize", fn8)
						items.Elements:OnPropertyChange("AbsoluteWindowSize", fn8)
						fn8()
					end
					items.Content.Content = items.Inner.Instance
					items.CollapsePad = index:Create(
						"Frame",
						{ Parent = items.Section.Instance, LayoutOrder = 3, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 0) }
					)
				end
				section.SetCollapsed = function(arg3, arg4)
					section.Collapsed = arg3 == true
					items.Arrow:Apply({ Rotation = section.Collapsed and -90 or 0 }, arg4)
					items.Content:SetExpanded(not section.Collapsed, arg4)
					items.CollapsePad:Apply({ Size = udim2(1, 0, 0, section.Collapsed and 3 or 0) }, arg4)
				end
				if section.Collapsible then
					items.Topbar:OnClick(function()
						section.SetCollapsed(not section.Collapsed)
					end)
					if arg2.Collapsed then
						section.SetCollapsed(true, true)
					end
				end
				return setmetatable(section, index)
			end
			index.AddGroupBox = function(arg, arg2)
				arg2 = arg2 or {}
				local tbl10 = {
					Flag = arg2.Flag or arg2.Text or arg2.Title or arg2.Name,
					Value = arg2.Value,
					Padding = arg.Padding,
					Items = {},
					Tab = arg.Tab,
					Section = arg.Section,
				}
				local items = tbl10.Items
				do
					items.GroupBox = index:Create("Frame", {
						Parent = arg.Items.Elements.Instance,
						Visible = false,
						BackgroundTransparency = 1,
						ClipsDescendants = true,
						Size = udim2(1, 0, 0, 0),
					})
					items.Elements = items.GroupBox:CreateElements({ Padding = arg.Padding or 8 }).Items.Elements
					items.GroupBox.Content = items.Elements.Instance
					items.Object = items.GroupBox
				end
				local flag = false
				tbl10.SetVisible = function(arg3)
					items.GroupBox:SetExpanded(arg3, not flag or index.LoadingConfig)
					flag = true
				end
				Flags[tbl10.Flag]:OnChanged(function(arg3)
					tbl10.SetVisible(arg3 == tbl10.Value)
				end)
				tbl10.SetVisible(Flags[tbl10.Flag]:Get() == tbl10.Value)
				return setmetatable(tbl10, index)
			end
			index.AddHorizontalGroup = function(arg, arg2)
				arg2 = arg2 or {}
				local tbl10 = { Padding = arg.Padding, Horizontal = true, Items = {}, Tab = arg.Tab, Section = arg.Section }
				local items = tbl10.Items
				do
					items.Elements = index
						:Create("Frame", {
							Parent = arg.Items.Elements.Instance,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						:Spread(arg2.Padding or 8)
					index:Create("UIListLayout", {
						Parent = items.Elements.Instance,
						Padding = UDim.new(0, arg2.Padding or 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					if index.LazyPages then
						tbl7.Containers[items.Elements.Instance] = { Next = 0 }
					end
					items.Object = items.Elements
				end
				return setmetatable(tbl10, index)
			end
			index.AddDivider = function(arg, arg2)
				local tbl10 = { Items = {} }
				tbl10.Items.Object = index
					:Create(
						"Frame",
						{ Parent = arg.Items.Elements.Instance, BackgroundColor3 = preset.Outline, Size = udim2(1, 0, 0, 1) }
					)
					:Themify("Outline", "BackgroundColor3")
				tbl10.SetVisible = function(arg3)
					tbl10.Items.Object.Instance.Visible = arg3 ~= false
				end
				return setmetatable(tbl10, index)
			end
			do
				local tbl10 = {}
				local tbl11 = {}
				local tbl12 = { Toggle = true, Hold = true, Always = true }
				local fn8 = function(arg)
					local v3 = tbl10[arg.Flag]
					if not v3 then
						v3 = arg:AddKeyPicker({
							Text = arg.Text,
							Flag = arg.Flag .. " Bind_ignore",
							Active = arg.Enabled,
							Quick = true,
							Premium = arg.Premium,
							Paid = arg.Paid,
							Callback = function(arg2)
								local value = rawget(arg, "QuickBind")
								if value and not value.Restoring and arg.Enabled ~= arg2 then
									arg.Set(arg2)
								end
							end,
						})
						tbl10[arg.Flag] = v3
					end
					arg.QuickBind = v3
					return v3
				end
				index.BindToggle = function(arg, arg2)
					if index:IsLocked(arg2) then
						index:PremiumBlocked(arg2)
						return
					end
					local value = rawget(arg2, "AttachedBind") or rawget(arg2, "QuickBind")
					if value then
						local value2 = rawget(value.Items, "Key")
						if
							value.Listening
							or value.Binding
							or (value2 and value2.Instance.Visible and value2:IsPointInside(index:GetMousePosition()))
						then
							return
						end
					elseif string.find(arg2.Flag, "ignore") then
						index:Notify({
							Title = "This toggle can't have a key",
							Description = [[It is not saved in configs, so it can only be changed by hand]],
							Duration = 3,
						})
						return
					end
					task.defer(fn4, function()
						value = value or fn8(arg2)
						if value.KeyName == "None" then
							value:NewKey()
						else
							index:GetKeypickerPopup().Show(value, value.Items.Key)
						end
					end)
				end
				index.RestoreToggleBind = function(arg, arg2)
					local flag = arg2 and rawget(arg2, "Type") == "Toggle" and tbl11[arg2.Flag]
					if not flag or index:IsLocked(arg2) then
						return
					end
					tbl11[arg2.Flag] = nil
					local v3 = fn8(arg2)
					v3.Restoring = true
					v3.Set({
						Key = flag.Key,
						Mode = tbl12[flag.Mode] and flag.Mode or "Toggle",
						ShowInList = flag.ShowInList ~= false,
					})
					v3.Restoring = nil
					v3.Active = arg2.Enabled
					v3.UpdateVisual(true)
				end
				index.GetToggleBinds = function(arg)
					local tbl13 = {}
					for k, v3 in tbl10 do
						if typeof(v3.Key) == "EnumItem" then
							table.insert(tbl13, { Flag = k, Key = tostring(v3.Key), Mode = v3.Mode, ShowInList = v3.ShowInList })
						end
					end
					for k, v3 in tbl11 do
						table.insert(tbl13, v3)
					end
					return tbl13
				end
				configFlags["Toggle Binds"] = function(arg)
					if type(arg) ~= "table" then
						return
					end
					table.clear(tbl11)
					for k, v3 in arg do
						if
							type(v3) == "table"
							and type(v3.Flag) == "string"
							and type(v3.Key) == "string"
							and not string.find(v3.Flag, "ignore")
						then
							tbl11[v3.Flag] = { Flag = v3.Flag, Key = v3.Key, Mode = v3.Mode, ShowInList = v3.ShowInList }
						end
					end
					for k, v3 in tbl10 do
						if not tbl11[k] and typeof(v3.Key) == "EnumItem" then
							v3.Set(Enum.KeyCode.Escape)
						end
					end
					local tbl13 = {}
					for k in tbl11 do
						table.insert(tbl13, k)
					end
					for k, v3 in tbl13 do
						index:RestoreToggleBind(index.Elements[v3])
					end
				end
			end
			index.AddToggle = function(arg, arg2)
				arg2 = arg2 or {}
				local tbl10 = {
					Text = arg2.Text or arg2.Title or arg2.Name or "Toggle",
					Description = arg2.Description,
					Flag = arg2.Flag or arg2.Text or index:NextFlag(),
					Enabled = arg2.Default or false,
					Callback = arg2.Callback or function() end,
					Warning = arg2.Warning or arg2.Risky,
					Danger = arg2.Danger,
					Premium = arg2.Premium == true,
					Paid = arg2.Paid == true,
					Type = "Toggle",
					Items = {},
					Tab = arg.Tab,
					Section = arg.Section,
				}
				local items = tbl10.Items
				local flag = false
				local flag2 = false
				local fn8 = function(arg3)
					tbl10.Dimmed = not tbl10.Enabled or index:IsLocked(tbl10)
					if not flag2 then
						return
					end
					tbl10.UpdateTitle(arg3)
					items.Switch.Set(tbl10.Enabled, arg3)
				end
				tbl10.Set = function(arg3)
					tbl10.Enabled = arg3 == true
					fn8(not flag or index.LoadingConfig)
					flag = true
					Flags[tbl10.Flag]:Set(tbl10.Enabled)
					local value = rawget(tbl10, "QuickBind")
					if value and value.Active ~= tbl10.Enabled then
						value.Active = tbl10.Enabled
						value.UpdateVisual()
					end
					fn5(tbl10.Callback, tbl10.Enabled, tbl10.Premium)
				end
				tbl7.Row(
					arg,
					tbl10,
					[[Object ObjectLayout Row Info Title Description Right RightLayout Switch]],
					true,
					function()
						arg:CreateRow(tbl10, { Height = fn(20, 28) })
						items.Switch = items.Right:CreateSwitch({ LayoutOrder = 10 })
						flag2 = true
						index:RegisterThemeRefresh(function()
							fn8(true)
						end)
						items.Object:OnTap(function()
							if index:IsLocked(tbl10) then
								index:PremiumBlocked(tbl10)
								return
							end
							tbl10.Set(not tbl10.Enabled)
						end)
						if not mobile then
							items.Object:OnRightClick(function()
								index:BindToggle(tbl10)
							end)
						end
						if flag then
							fn8(true)
						end
					end
				)
				local obj = setmetatable(tbl10, index)
				obj:SetupElement(tbl10.Enabled)
				index:RestoreToggleBind(obj)
				return obj
			end
			index.CreateValueRoller = function(arg, arg2)
				arg2 = arg2 or {}
				local tbl10 = { Items = {}, Text = "", Width = 0, Version = 0, Focused = false, Height = arg2.Height or 20 }
				local items = tbl10.Items
				local bottom = arg2.Bottom or 2
				local fn8 = function(arg3)
					return (string.gsub(string.gsub(string.gsub(arg3, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"))
				end
				local fn9 = function(arg3)
					return arg3 ~= "" and ('<font transparency="1">' .. arg3 .. "</font>") or ""
				end
				items.Holder = index:Create("Frame", {
					Parent = arg.Instance,
					LayoutOrder = arg2.LayoutOrder or 0,
					BackgroundTransparency = 1,
					Size = udim2(0, 0, 0, tbl10.Height),
				})
				local fn10 = function()
					local Unselected = index
						:Create("TextLabel", {
							Parent = items.Holder.Instance,
							Text = "",
							TextColor3 = preset.Unselected,
							TextXAlignment = Enum.TextXAlignment.Right,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 1, 0),
							RichText = true,
						})
						:Themify("Unselected", "TextColor3")
					Unselected.Padding =
						index:Create("UIPadding", { Parent = Unselected.Instance, PaddingBottom = UDim.new(0, bottom) })
					Unselected.Tweens = {}
					return Unselected
				end
				local fn11 = function(arg3, arg4, arg5)
					arg3.Padding.Instance.PaddingTop = UDim.new(0, arg5)
					arg3.Padding.Instance.PaddingBottom = UDim.new(0, bottom - arg5)
					arg3.Padding.Instance.PaddingRight = UDim.new(0, -arg4)
				end
				local fn12 = function(arg3, arg4, arg5, arg6)
					local v3 = arg3.Padding:Tween(
						{
							PaddingTop = UDim.new(0, arg5),
							PaddingBottom = UDim.new(0, bottom - arg5),
							PaddingRight = UDim.new(0, -arg4),
						},
						arg6
					)
					table.insert(arg3.Tweens, v3)
					return v3
				end
				local fn13 = function(arg3, arg4, arg5)
					table.insert(arg3.Tweens, arg3:Tween({ TextTransparency = arg4 }, arg5))
				end
				items.Static = fn10()
				items.Incoming = fn10()
				items.Outgoing = fn10()
				items.Input = index
					:Create("TextBox", {
						Parent = items.Holder.Instance,
						ClearTextOnFocus = false,
						Text = "",
						TextEditable = arg2.Editable ~= false,
						TextTransparency = 1,
						TextColor3 = preset.Accent,
						TextXAlignment = Enum.TextXAlignment.Right,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 1, 0),
						ZIndex = 2,
						RichText = false,
					})
					:Themify("Accent", "TextColor3")
				index:Create("UIPadding", { Parent = items.Input.Instance, PaddingBottom = UDim.new(0, bottom) })
				local flag = false
				local fn14 = function(arg3, arg4)
					if flag then
						return
					end
					arg3 = tonumber(arg3)
					if arg3 == nil or arg3 ~= arg3 then
						return
					end
					flag = true
					tbl10.Width = math.max(math.ceil(arg3), 0)
					items.Holder:Apply({ Size = udim2(0, tbl10.Width, 0, tbl10.Height) }, arg4)
					flag = false
				end
				tbl10.SetFocused = function(focused)
					tbl10.Focused = focused
					for k, v3 in { items.Static, items.Incoming, items.Outgoing } do
						v3.Instance.Visible = not focused
					end
					items.Input.Instance.TextTransparency = focused and 0 or 1
					if focused then
						fn14(items.Input.Instance.TextBounds.X, true)
					else
						items.Input.Instance.Text = tbl10.Text
						fn14(items.Static.Instance.TextBounds.X, true)
					end
				end
				items.Input:OnPropertyChange("TextBounds", function()
					if tbl10.Focused then
						fn14(items.Input.Instance.TextBounds.X, true)
					end
				end)
				items.Static:OnPropertyChange("TextBounds", function()
					if not tbl10.Focused and not tbl10.Animating then
						fn14(items.Static.Instance.TextBounds.X, true)
					end
				end)
				tbl10.Set = function(text, arg3, arg4)
					text = tostring(text)
					local text2 = tbl10.Text
					if text == text2 and tbl10.Ready then
						return
					end
					tbl10.Ready = true
					tbl10.Text = text
					tbl10.Version += 1
					if not tbl10.Focused then
						items.Input.Instance.Text = text
					end
					local version = tbl10.Version
					local v3 = index:SplitText(text2)
					local v4 = index:SplitText(text)
					local n3 = 0
					while n3 < #v3 and n3 < #v4 and v3[n3 + 1] == v4[n3 + 1] do
						n3 += 1
					end
					if not arg3 then
						local num = tonumber((string.gsub(text2, "[^%d%.%-]", "")))
						local num2 = tonumber((string.gsub(text, "[^%d%.%-]", "")))
						if num and num2 and num ~= num2 then
							arg3 = num2 > num and 1 or -1
						else
							arg3 = #v4 >= #v3 and 1 or -1
						end
					end
					local v5 = fn8(table.concat(v4, "", 1, n3))
					local v6 = fn8(table.concat(v3, "", n3 + 1))
					local v7 = fn8(table.concat(v4, "", n3 + 1))
					local x = items.Static.Instance.TextBounds.X
					for k, v8 in { items.Incoming, items.Outgoing, items.Static } do
						for k2, _ in v8.Tweens do
							_:Cancel()
						end
						table.clear(v8.Tweens)
					end
					if arg4 or text2 == "" then
						tbl10.Animating = false
						items.Incoming.Instance.Text = ""
						items.Outgoing.Instance.Text = ""
						items.Static.Instance.Text = fn8(text)
						items.Static.Instance.TextTransparency = 0
						fn11(items.Static, 0, 0)
						if not tbl10.Focused then
							fn14(items.Static.Instance.TextBounds.X, true)
						end
						return
					end
					tbl10.Animating = true
					items.Static.Instance.Text = v5 .. fn9(v7)
					local x2 = items.Static.Instance.TextBounds.X
					local n4 = math.floor(items.Static.Instance.TextSize * 0.9) * arg3
					local v8 = math.round(x2 - x)
					local _ = TweenInfo.new(index.TweeningSpeed * 0.75, index.EasingStyle, Enum.EasingDirection.Out)
					items.Outgoing.Instance.Text = fn9(v5) .. v6
					items.Outgoing.Instance.TextTransparency = 0
					fn11(items.Outgoing, 0, 0)
					fn12(items.Outgoing, 0, n4, _)
					fn13(items.Outgoing, 1, _)
					items.Incoming.Instance.Text = fn9(v5) .. v7
					items.Incoming.Instance.TextTransparency = 1
					fn11(items.Incoming, v8, -n4)
					local v9 = fn12(items.Incoming, 0, 0, _)
					fn13(items.Incoming, 0, _)
					items.Static.Instance.TextTransparency = 0
					fn11(items.Static, v8, 0)
					fn12(items.Static, 0, 0, _)
					if not tbl10.Focused then
						fn14(x2)
					end
					v9.Completed:Connect(function()
						if tbl10.Version ~= version then
							return
						end
						tbl10.Animating = false
						items.Static.Instance.Text = fn8(text)
						items.Incoming.Instance.Text = ""
						items.Outgoing.Instance.Text = ""
					end)
				end
				return tbl10
			end
			index.AddSlider = function(arg, arg2)
				arg2 = arg2 or {}
				local tbl10 = {
					Text = arg2.Text or arg2.Title or arg2.Name or "Slider",
					Description = arg2.Description,
					Suffix = arg2.Suffix or "",
					Flag = arg2.Flag or arg2.Text or index:NextFlag(),
					Callback = arg2.Callback or function() end,
					Warning = arg2.Warning or arg2.Risky,
					Danger = arg2.Danger,
					Premium = arg2.Premium == true,
					Paid = arg2.Paid == true,
					Compact = arg2.Compact or arg.Horizontal == true,
					Type = "Slider",
					Strings = arg2.Strings or {},
					Min = tonumber(arg2.Min) or 0,
					Max = tonumber(arg2.Max) or 100,
					Intervals = tonumber(arg2.Decimal or arg2.Rounding or arg2.Interval) or 1,
					Value = tonumber(arg2.Default),
					Items = {},
					Tab = arg.Tab,
					Section = arg.Section,
				}
				tbl10.Dimmed = index:IsLocked(tbl10)
				if tbl10.Intervals == 0 or tbl10.Intervals ~= tbl10.Intervals then
					tbl10.Intervals = 1
				end
				if tbl10.Max < tbl10.Min then
					tbl10.Max = tbl10.Min
				end
				if tbl10.Value == nil or tbl10.Value ~= tbl10.Value then
					tbl10.Value = tbl10.Min
				end
				tbl10.Value = math.clamp(tbl10.Value, tbl10.Min, tbl10.Max)
				local n3 = 0
				local str = tostring(tbl10.Intervals)
				local v3 = string.find(str, ".", 1, true)
				if v3 then
					n3 = #str - v3
				end
				local fontSlider = setmetatable(tbl10, index)
				local items = tbl10.Items
				local flag = false
				local flag2 = false
				local flag3 = false
				local fn8 = function()
					local n4 = tbl10.Max == tbl10.Min and 1 or (tbl10.Value - tbl10.Min) / (tbl10.Max - tbl10.Min)
					local n5 = math.max(math.floor(items.Outline.Instance.AbsoluteSize.X) - 2, 0)
					return udim2(0, math.round(n4 * n5) + math.round(7 * (1 - n4)), 1, 0)
				end
				local fn9 = function()
					for k, v4 in tbl10.Strings do
						if v4 == tbl10.Value then
							return k
						end
					end
					return string.format("%." .. n3 .. "f", tbl10.Value) .. tbl10.Suffix
				end
				local fn10 = function()
					items.Roller.SetFocused(flag3)
				end
				tbl10.Set = function(arg3)
					local num = tonumber(arg3)
					if num == nil or num ~= num then
						num = tbl10.Value
					end
					if num == nil or num ~= num then
						num = tbl10.Min
					end
					tbl10.Value = math.clamp(index:Round(num, tbl10.Intervals), tbl10.Min, tbl10.Max)
					if tbl10.Value ~= tbl10.Value then
						tbl10.Value = tbl10.Min
					end
					if flag then
						if not flag3 then
							items.Roller.Set(fn9(), nil, not flag2 or index.LoadingConfig)
						end
						items.Fill:Apply({ Size = fn8() }, not flag2 or index.LoadingConfig)
					end
					flag2 = true
					Flags[tbl10.Flag]:Set(tbl10.Value)
					fn5(tbl10.Callback, tbl10.Value, tbl10.Premium)
				end
				tbl7.Row(
					arg,
					tbl10,
					[[Object ObjectLayout Row Info Title Description Right RightLayout Roller Value Outline Fill Handle]],
					true,
					function()
						arg:CreateRow(tbl10)
						if tbl10.Compact and items.Title then
							items.Title.Instance.TextWrapped = false
							items.Title.Instance.TextTruncate = Enum.TextTruncate.AtEnd
						end
						if tbl10.Description then
							items.Row.Instance:FindFirstChildOfClass("UIListLayout").VerticalAlignment = Enum.VerticalAlignment.Top
						end
						items.Roller = items.Right:CreateValueRoller({
							LayoutOrder = 100,
							Height = tbl10.Description and 15 or 20,
							Bottom = tbl10.Description and 0 or 2,
							Editable = not index:IsLocked(tbl10),
						})
						items.Value = items.Roller.Items.Input
						items.Outline = index
							:Create("TextButton", {
								Parent = items.Object.Instance,
								LayoutOrder = 2,
								BackgroundColor3 = preset.OtherBackgrounds,
								Size = udim2(1, 0, 0, fn(12, 18)),
							})
							:Themify("OtherBackgrounds", "BackgroundColor3")
						items.Outline:Box()
						index:Create("UIPadding", {
							Parent = items.Outline.Instance,
							PaddingTop = UDim.new(0, 1),
							PaddingBottom = UDim.new(0, 1),
							PaddingLeft = UDim.new(0, 1),
							PaddingRight = UDim.new(0, 1),
						})
						items.Fill = index
							:Create(
								"Frame",
								{ Parent = items.Outline.Instance, BackgroundColor3 = preset.Accent, Size = udim2(0.5, 0, 1, 0) }
							)
							:Themify("Accent", "BackgroundColor3")
						index:Create("UICorner", { Parent = items.Fill.Instance, CornerRadius = UDim.new(0, 3) })
						index:Create("UIGradient", { Parent = items.Fill.Instance, Color = tbl6.Fill })
						index
							:Create(
								"UIShadow",
								{
									Parent = items.Fill.Instance,
									BlurRadius = UDim.new(0, 10),
									Color = preset.Accent,
									Transparency = 0.85,
								}
							)
							:Themify("Accent", "Color")
						items.Handle = index
							:Create("Frame", {
								Parent = items.Fill.Instance,
								AnchorPoint = vector2(1, 0),
								BackgroundColor3 = preset.Unselected,
								Position = udim2(1, 0, 0, 0),
								Size = udim2(0, 7, 1, 0),
							})
							:Themify("Unselected", "BackgroundColor3")
						index:Create("UICorner", { Parent = items.Handle.Instance, CornerRadius = UDim.new(0, 2) })
						index:Create(
							"UIShadow",
							{ Parent = items.Handle.Instance, BlurRadius = UDim.new(0, 5), Transparency = 0.86 }
						)
						flag = true
						index:Connect(items.Value.Instance.Focused, function()
							if index:IsLocked(tbl10) then
								items.Value.Instance:ReleaseFocus()
								index:PremiumBlocked(tbl10)
								return
							end
							flag3 = true
							fn10()
						end)
						index:Connect(items.Value.Instance.FocusLost, function()
							if not flag3 then
								return
							end
							local text = items.Value.Instance.Text
							flag3 = false
							fn10()
							if tbl10.Strings[text] then
								text = tbl10.Strings[text]
							elseif tbl10.Suffix ~= "" and string.sub(text, -#tbl10.Suffix) == tbl10.Suffix then
								text = string.sub(text, 1, -#tbl10.Suffix - 1)
							end
							tbl10.Set(text)
						end)
						items.Outline:OnPropertyChange("AbsoluteSize", function()
							items.Fill:Apply({ Size = fn8() }, true)
						end)
						if mobile then
							items.Object:OnSwipe(items.Outline, function(arg3, arg4)
								if index:IsLocked(tbl10) then
									index:PremiumBlocked(tbl10)
								elseif not arg4 or items.Outline:IsPointInside(vector2(arg3.Position.X, arg3.Position.Y)) then
									fontSlider:UpdateSlider(arg3)
								end
							end, function(arg3)
								return flag3 or items.Right:IsPointInside(arg3)
							end)
						else
							items.Outline:OnDrag(function(arg3)
								if not flag3 and not index:IsLocked(tbl10) then
									fontSlider:UpdateSlider(arg3)
								end
							end, function(arg3, arg4)
								if index:IsLocked(tbl10) then
									if arg3 then
										index:PremiumBlocked(tbl10)
									end
									return
								end
								if arg3 then
									fontSlider:UpdateSlider(arg4)
								end
							end)
							local flag4 = false
							items.Object:OnDrag(function(arg3)
								if flag4 and not flag3 and not index:IsLocked(tbl10) then
									fontSlider:UpdateSlider(arg3)
								end
							end, function(arg3, arg4)
								if not arg3 then
									flag4 = false
									return
								end
								local v4 = vector2(arg4.Position.X, arg4.Position.Y)
								if flag3 or items.Right:IsPointInside(v4) or items.Outline:IsPointInside(v4) then
									return
								end
								if index:IsLocked(tbl10) then
									index:PremiumBlocked(tbl10)
									return
								end
								flag4 = true
								fontSlider:UpdateSlider(arg4)
							end)
						end
						if flag2 then
							items.Roller.Set(fn9(), nil, true)
							items.Fill:Apply({ Size = fn8() }, true)
						end
					end
				)
				local lastFontDropdown = index.LastFontDropdown
				local fontDropdown = arg2.FontDropdown
					or (
						lastFontDropdown
						and lastFontDropdown.Parent == arg
						and lastFontDropdown.Count == index.SetupCount
						and string.find(string.lower(tbl10.Text), "size", 1, true)
						and lastFontDropdown.Dropdown
					)
				if fontDropdown then
					fontDropdown.FontSlider = fontSlider
					index.LastFontDropdown = nil
				end
				tbl10.Default = tbl10.Value
				fontSlider:SetupElement(tbl10.Value)
				return fontSlider
			end
			index.GetGearPanel = function(arg)
				local currentWindow = index.CurrentWindow
				if currentWindow.GearPanel then
					return currentWindow.GearPanel
				end
				local gearPanel = { Items = {}, Gap = 10 }
				local items = gearPanel.Items
				items.Holder = index:Create("Frame", {
					Parent = currentWindow.Items.Menu.Instance,
					Visible = false,
					AnchorPoint = vector2(1, 0),
					BackgroundTransparency = 1,
					Position = udim2(1, 0, 0, 0),
					Size = udim2(0, 200, 0, 0),
					ZIndex = 0,
				})
				gearPanel.Fit = function(arg2)
					local active = gearPanel.Active
					if not active then
						return
					end
					local n3 = math.floor(currentWindow.Items.Menu.Instance.AbsoluteSize.Y)
					local n4 = math.ceil(active.Items.Topbar.Instance.AbsoluteSize.Y)
						+ 1
						+ 9
						+ math.ceil(active.Items.Elements.Instance.AbsoluteCanvasSize.Y)
						+ 8
					local flag = n4 > n3
					local v3 = flag and n3 or n4
					active.SetScrolling(flag)
					items.Holder:Apply(
						{ Size = udim2(0, active.Width, 0, v3), Position = udim2(1, 0, 0, math.floor((n3 - v3) / 2)) },
						arg2
					)
				end
				currentWindow.Items.Menu:OnPropertyChange("AbsoluteSize", function()
					gearPanel.Fit(true)
				end)
				gearPanel.Set = function(active, arg2)
					local active2 = gearPanel.Active
					if active2 == active then
						return
					end
					gearPanel.Active = active
					if active2 then
						active2.Items.Card.Instance.Visible = false
						active2.UpdateGear(arg2)
					end
					if active then
						tbl7.Flush(active, false)
						active.Items.Card.Instance.Visible = true
						active.UpdateGear(arg2)
						items.Holder.Instance.Visible = true
						gearPanel.Fit(arg2 or active2 == nil)
						currentWindow.Items.Main:Apply({ Size = udim2(1, -(active.Width + gearPanel.Gap), 1, 0) }, arg2)
						task.spawn(function()
							Services.RunService.RenderStepped:Wait()
							if gearPanel.Active == active then
								gearPanel.Fit(active2 == nil)
							end
						end)
						return
					end
					currentWindow.Items.Main:Apply({ Size = udim2(1, 0, 1, 0) }, arg2)
					local applyTween = currentWindow.Items.Main.ApplyTween
					if not applyTween then
						items.Holder.Instance.Visible = false
						return
					end
					applyTween.Completed:Connect(function()
						if not gearPanel.Active then
							items.Holder.Instance.Visible = false
						end
					end)
				end
				currentWindow.GearPanel = gearPanel
				return gearPanel
			end
			index.AddGear = function(arg, arg2)
				arg2 = arg2 or {}
				if not tbl7.HasRow(arg) then
					arg =
						arg:AddLabel({ Text = arg2.Text or arg2.Title or arg2.Name or "Settings", Description = arg2.Description })
				end
				local owner = arg.Owner or arg
				local gearPanel = index:GetGearPanel()
				local section = {
					Text = arg2.Title or arg2.Text or arg2.Name or owner.Text or "Settings",
					Width = arg2.Width or 200,
					Padding = arg2.Padding or 8,
					IsGear = true,
					Hovered = false,
					Items = {},
					Tab = arg.Tab,
					Owner = owner,
				}
				section.Section = section
				local obj = setmetatable(section, index)
				local items = section.Items
				local flag = false
				local flag2 = false
				local flag3 = index.LazyPages
					and section.Tab
					and section.Tab.ParentTab
					and not (index.LuaElements and owner.Section == index.LuaElements)
				section.SetScrolling = function(arg3)
					if not flag2 then
						return
					end
					items.Elements.Instance.ScrollBarThickness = arg3 and 3 or 0
					items.ElementsPadding.Instance.PaddingRight = UDim.new(0, arg3 and 9 or 0)
					items.BottomSpacer.Instance.Size = udim2(1, 0, 0, arg3 and 9 or 8)
				end
				section.UpdateGear = function(arg3)
					if not flag then
						return
					end
					local flag4 = gearPanel.Active == section
					items.Gear:Apply({
						ImageColor3 = flag4 and preset.Accent or (section.Hovered and preset.TextColor or preset.Unselected),
						Rotation = flag4 and 90 or 0,
					}, arg3)
				end
				section.OpenGear = function(arg3)
					gearPanel.Set(section, arg3)
				end
				section.CloseGear = function(arg3)
					if gearPanel.Active == section then
						gearPanel.Set(nil, arg3)
					end
				end
				section.ToggleGear = function()
					gearPanel.Set(gearPanel.Active ~= section and section or nil)
				end
				section.SetTitle = function(text)
					section.Text = text
					if flag2 then
						items.Title.Instance.Text = text
					end
				end
				section.SetWidth = function(width)
					section.Width = width
					if gearPanel.Active == section then
						gearPanel.Fit()
						index.CurrentWindow.Items.Main:Apply({ Size = udim2(1, -(width + gearPanel.Gap), 1, 0) })
					end
				end
				local fn8 = function()
					items.GearHolder = index:Create(
						"Frame",
						{ Parent = arg.Items.Right.Instance, LayoutOrder = -2, BackgroundTransparency = 1, Size = udim22(16, 16) }
					)
					items.Gear = index
						:Create("ImageButton", {
							Parent = items.GearHolder.Instance,
							Image = tbl5.Gear,
							ImageColor3 = preset.Unselected,
							AnchorPoint = vector2(0.5, 0.5),
							BackgroundTransparency = 1,
							Position = udim2(0.5, 0, 0.5, 0),
							Size = udim22(16, 16),
						})
						:Themify("Unselected", "ImageColor3")
						:Themify("TextColor", "ImageColor3")
						:Themify("Accent", "ImageColor3")
					flag = true
					items.Gear:OnHover(function()
						section.Hovered = true
						section.UpdateGear()
					end, function()
						section.Hovered = false
						section.UpdateGear()
					end)
					items.Gear:OnClick(section.ToggleGear)
					index:RegisterThemeRefresh(function()
						section.UpdateGear(true)
					end)
					section.UpdateGear(true)
				end
				local fn9 = function()
					items.Card = index
						:Create("Frame", {
							Parent = gearPanel.Items.Holder.Instance,
							Visible = false,
							BackgroundColor3 = preset.SectionBackground,
							Size = udim2(1, 0, 1, 0),
						})
						:Themify("SectionBackground", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.Card.Instance, CornerRadius = UDim.new(0, 4) })
					index:Create(
						"UIPadding",
						{ Parent = items.Card.Instance, PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }
					)
					index:Create("UIListLayout", { Parent = items.Card.Instance, SortOrder = Enum.SortOrder.LayoutOrder })
					index:Create("UIShadow", { Parent = items.Card.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
					items.Topbar = index:Create("Frame", {
						Parent = items.Card.Instance,
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 28),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIListLayout", {
						Parent = items.Topbar.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					index:Create(
						"UIPadding",
						{ Parent = items.Topbar.Instance, PaddingBottom = UDim.new(0, 6), PaddingTop = UDim.new(0, 7) }
					)
					items.Title = index:Create("TextLabel", {
						Parent = items.Topbar.Instance,
						LayoutOrder = 1,
						Text = section.Text,
						TextWrapped = true,
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						Size = udim2(0, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIFlexItem", { Parent = items.Title.Instance, FlexMode = Enum.UIFlexMode.Fill })
					items.CloseHolder = index:Create(
						"Frame",
						{ Parent = items.Topbar.Instance, LayoutOrder = 2, BackgroundTransparency = 1, Size = udim22(10, 15) }
					)
					items.Close = index
						:Create("ImageButton", {
							Parent = items.CloseHolder.Instance,
							Image = tbl5.X,
							ImageColor3 = preset.Unselected,
							BackgroundTransparency = 1,
							Position = udim22(0, 3),
							Size = udim22(10, 10),
						})
						:Themify("Unselected", "ImageColor3")
						:Themify("TextColor", "ImageColor3")
					items.Content = index:Create(
						"Frame",
						{ Parent = items.Card.Instance, LayoutOrder = 2, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 0) }
					)
					index:Create("UIFlexItem", { Parent = items.Content.Instance, FlexMode = Enum.UIFlexMode.Fill })
					items.Inner = index:Create(
						"Frame",
						{ Parent = items.Content.Instance, BackgroundTransparency = 1, Size = udim2(1, 0, 1, 0) }
					)
					index:Create("UIListLayout", { Parent = items.Inner.Instance, SortOrder = Enum.SortOrder.LayoutOrder })
					index
						:Create(
							"Frame",
							{
								Parent = items.Inner.Instance,
								LayoutOrder = 1,
								BackgroundColor3 = preset.Outline,
								Size = udim2(1, 0, 0, 1),
							}
						)
						:Themify("Outline", "BackgroundColor3")
					index:Create(
						"Frame",
						{ Parent = items.Inner.Instance, LayoutOrder = 2, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 9) }
					)
					items.BottomSpacer = index:Create(
						"Frame",
						{ Parent = items.Inner.Instance, LayoutOrder = 4, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 8) }
					)
					local items2 = items.Inner:CreateElements({
						LayoutOrder = 3,
						Scrolling = true,
						Padding = section.Padding,
						PaddingTop = 0,
						PaddingBottom = 0,
						PaddingRight = 0,
					}).Items
					items.Elements = items2.Elements
					items.ElementsPadding = items2.UIPadding
					items.Content.Content = items.Inner.Instance
					local v3 = tbl7.Counters[items]
					if v3 then
						tbl7.Containers[items.Elements.Instance] = v3
					end
					flag2 = true
					items.Elements:OnPropertyChange("AbsoluteCanvasSize", function()
						if gearPanel.Active == section then
							gearPanel.Fit()
						end
					end)
					section.SetScrolling(false)
					items.Close:OnHover(function()
						items.Close:Apply({ ImageColor3 = preset.TextColor })
					end, function()
						items.Close:Apply({ ImageColor3 = preset.Unselected })
					end)
					items.Close:OnClick(function()
						section.CloseGear()
					end)
				end
				local v3 = tbl7.Records[arg]
				if v3 and not v3.Built then
					tbl7.Guard(items, "GearHolder Gear", function()
						tbl7.Realize(v3)
					end)
					table.insert(v3.Steps, fn8)
				elseif v3 then
					tbl7.Run(fn8)
				else
					fn8()
				end
				if flag3 then
					local flag4 = false
					tbl7.Counters[items] = { Next = 0 }
					tbl7.Guard(
						items,
						[[Card Topbar Title CloseHolder Close Content Inner BottomSpacer Elements ElementsPadding]],
						function()
							if not (flag4 or tbl7.Dead) then
								flag4 = true
								tbl7.Run(fn9)
							end
						end
					)
				else
					fn9()
				end
				return obj
			end
			index.AddDropdown = function(arg, arg2)
				arg2 = arg2 or {}
				local fn8 = function(arg3)
					local tbl10 = {}
					for k, v3 in arg3 or {} do
						tbl10[#tbl10 + 1] = type(v3) == "table" and (v3.Text or v3.Name) or tostring(v3)
					end
					return tbl10
				end
				local tbl10 = {
					Text = arg2.Text or arg2.Title or arg2.Name,
					Description = arg2.Description,
					Flag = arg2.Flag or arg2.Text or index:NextFlag(),
					Options = fn8(arg2.Options or arg2.Values),
					Callback = arg2.Callback or function() end,
					Multi = arg2.Multi or false,
					Search = arg2.Search or arg2.Searchable or false,
					MaxOptions = arg2.MaxOptions or 4,
					Warning = arg2.Warning or arg2.Risky,
					Danger = arg2.Danger,
					Premium = arg2.Premium == true,
					Paid = arg2.Paid == true,
					Type = "Dropdown",
					Open = false,
					MultiItems = {},
					Items = {},
					Tab = arg.Tab,
					Section = arg.Section,
				}
				tbl10.Default = arg2.Default or (tbl10.Multi and {} or tbl10.Options[1])
				tbl10.Dimmed = index:IsLocked(tbl10)
				local obj = setmetatable(tbl10, index)
				local items = tbl10.Items
				local flag = false
				tbl10.IsSelected = function(arg3)
					return table.find(tbl10.MultiItems, arg3) ~= nil
				end
				tbl10.Set = function(arg3)
					local multiItems = {}
					local flag2 = type(arg3) == "table"
					for k, v3 in tbl10.Options do
						if v3 == arg3 or (flag2 and table.find(arg3, v3)) then
							table.insert(multiItems, v3)
						end
					end
					if not tbl10.Multi then
						multiItems = { multiItems[1] }
					end
					tbl10.MultiItems = multiItems
					if flag then
						items.Value.Instance.Text = #multiItems > 0 and table.concat(multiItems, ", ") or "None"
					end
					Flags[tbl10.Flag]:Set(tbl10.Multi and multiItems or multiItems[1])
					local dropdownPopup = index.DropdownPopup
					if dropdownPopup and dropdownPopup.Open and dropdownPopup.Owner == tbl10 then
						dropdownPopup.Render(index.LoadingConfig)
					end
					fn5(tbl10.Callback, Flags[tbl10.Flag]:Get(), tbl10.Premium)
				end
				tbl10.Select = function(arg3)
					if index:IsLocked(tbl10) then
						index:PremiumBlocked(tbl10)
						return
					end
					if tbl10.Multi then
						local v3 = table.clone(tbl10.MultiItems)
						local v4 = table.find(v3, arg3)
						if v4 then
							table.remove(v3, v4)
						else
							table.insert(v3, arg3)
						end
						tbl10.Set(v3)
					else
						tbl10.Set(arg3)
						index:GetDropdownPopup().Close()
						local value = rawget(tbl10, "FontSlider")
						if value then
							value.Set(index.FontSizes[arg3] or value.Default)
						end
					end
				end
				tbl10.SetValues = function(arg3)
					tbl10.Options = fn8(arg3)
					tbl10.Set(tbl10.Multi and tbl10.MultiItems or tbl10.MultiItems[1])
					local dropdownPopup = index.DropdownPopup
					if dropdownPopup and dropdownPopup.Open and dropdownPopup.Owner == tbl10 then
						dropdownPopup.Render()
					end
				end
				tbl10.Add = function(arg3)
					local v3 = table.clone(tbl10.Options)
					table.insert(v3, tostring(arg3))
					tbl10.SetValues(v3)
				end
				tbl10.Remove = function(arg3)
					local v3 = table.clone(tbl10.Options)
					local v4 = table.find(v3, tostring(arg3))
					if v4 then
						table.remove(v3, v4)
						tbl10.SetValues(v3)
					end
				end
				tbl10.OnClose = function()
					tbl10.Open = false
					items.Arrow:Apply({ Rotation = 0, ImageColor3 = preset.Unselected })
				end
				tbl10.Toggle = function()
					local dropdownPopup = index:GetDropdownPopup()
					if dropdownPopup.Open and dropdownPopup.Owner == tbl10 then
						dropdownPopup.Close()
						return
					end
					if index:IsLocked(tbl10) then
						index:PremiumBlocked(tbl10)
						return
					end
					dropdownPopup.Show(tbl10)
					tbl10.Open = true
					items.Arrow:Apply({ Rotation = 90, ImageColor3 = preset.Accent })
				end
				tbl7.Row(
					arg,
					tbl10,
					[[Object ObjectLayout Row Info Title Description Right RightLayout Outline Value ValuePadding ValueGradient ArrowHolder Arrow]],
					true,
					function()
						arg:CreateRow(tbl10, { Height = 20, Bottom = 6 })
						items.Outline = index
							:Create("TextButton", {
								Parent = items.Object.Instance,
								LayoutOrder = 2,
								BackgroundColor3 = preset.OtherBackgrounds,
								Size = udim2(1, 0, 0, fn(28, 34)),
							})
							:Themify("OtherBackgrounds", "BackgroundColor3")
						index:Create("UIListLayout", {
							Parent = items.Outline.Instance,
							Padding = UDim.new(0, 8),
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
						index:Create(
							"UIPadding",
							{ Parent = items.Outline.Instance, PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 10) }
						)
						items.Outline:Box()
						items.Value = index:Create("TextLabel", {
							Parent = items.Outline.Instance,
							LayoutOrder = 1,
							Text = #tbl10.MultiItems > 0 and table.concat(tbl10.MultiItems, ", ") or "None",
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							ClipsDescendants = true,
							Size = udim2(0, 0, 1, 0),
							RichText = false,
						})
						index:Create("UIFlexItem", { Parent = items.Value.Instance, FlexMode = Enum.UIFlexMode.Fill })
						items.ValuePadding = index:Create(
							"UIPadding",
							{ Parent = items.Value.Instance, PaddingBottom = UDim.new(0, 2), PaddingLeft = UDim.new(0, 2) }
						)
						items.ValueGradient = index:Create("UIGradient", { Parent = items.Value.Instance })
						items.ArrowHolder = index:Create(
							"Frame",
							{ Parent = items.Outline.Instance, LayoutOrder = 2, BackgroundTransparency = 1, Size = udim2(0, 7, 1, 0) }
						)
						items.Arrow = index
							:Create("ImageLabel", {
								Parent = items.ArrowHolder.Instance,
								Image = tbl5.Arrow,
								ImageColor3 = preset.Unselected,
								AnchorPoint = vector2(0.5, 0.5),
								BackgroundTransparency = 1,
								Position = udim2(0.5, 0, 0.5, 0),
								Size = udim22(7, 13),
							})
							:Themify("Unselected", "ImageColor3")
							:Themify("Accent", "ImageColor3")
						index:Create(
							"UIShadow",
							{ Parent = items.Arrow.Instance, BlurRadius = UDim.new(0, 5), Transparency = 0.86 }
						)
						flag = true
						table.insert(index.Marquees, {
							Label = items.Value.Instance,
							Padding = items.ValuePadding.Instance,
							Gradient = items.ValueGradient.Instance,
							Left = 2,
							Inset = 2,
							Offset = 0,
							Overflow = 0,
							Direction = 1,
							Hold = 1,
						})
						index:RegisterThemeRefresh(function()
							items.Arrow.Instance.ImageColor3 = tbl10.Open and preset.Accent or preset.Unselected
						end)
						local n3 = 0
						local fn9 = function()
							if tick() - n3 < 0.05 then
								return
							end
							n3 = tick()
							tbl10.Toggle()
						end
						local fn10 = function(arg3)
							return arg3.UserInputType == Enum.UserInputType.MouseButton1
								or arg3.UserInputType == Enum.UserInputType.Touch
						end
						if mobile then
							local v3
							local fn11 = function(arg3)
								if not fn10(arg3) then
									return
								end
								local v4 = vector2(arg3.Position.X, arg3.Position.Y)
								if items.Right and items.Right:IsPointInside(v4) then
									return
								end
								v3 = v4
							end
							index:Connect(items.Outline.Instance.InputBegan, fn11)
							index:Connect(items.Object.Instance.InputBegan, fn11)
							index:Connect(Services.UserInputService.InputEnded, function(arg3)
								if not (v3 and fn10(arg3)) then
									return
								end
								local v4 = v3
								local v5 = vector2(arg3.Position.X, arg3.Position.Y)
								v3 = nil
								if ((v5 - v4).Magnitude <= 10) and items.Object:IsPointInside(v5) then
									fn9()
								end
							end)
						else
							items.Outline:OnClick(fn9)
							index:Connect(items.Object.Instance.InputBegan, function(arg3)
								if not fn10(arg3) then
									return
								end
								if items.Right and items.Right:IsPointInside(vector2(arg3.Position.X, arg3.Position.Y)) then
									return
								end
								fn9()
							end)
						end
					end
				)
				obj:SetupElement(tbl10.Default)
				if not tbl10.Multi and index:IsFontList(tbl10.Options) then
					index.LastFontDropdown = { Dropdown = obj, Parent = arg, Count = index.SetupCount }
				end
				return obj
			end
			do
				local tbl10 = {}
				local tbl11 = {}
				local tbl12 = {}
				local tbl13 = { ["true"] = true, ["false"] = true, ["nil"] = true }
				local tbl14 = { ["<"] = "&lt;", [">"] = "&gt;", ["&"] = "&amp;", ['"'] = "&quot;", ["'"] = "&apos;" }
				for k, v3 in
					{
						"and",
						"break",
						"continue",
						"do",
						"else",
						"elseif",
						"end",
						"for",
						"function",
						"if",
						"in",
						"local",
						"not",
						"or",
						"repeat",
						"return",
						"then",
						"until",
						"while",
					}
				do
					tbl10[v3] = true
				end
				for k, v3 in
					{
						"game",
						"workspace",
						"script",
						"shared",
						"_G",
						"_VERSION",
						"print",
						"warn",
						"error",
						"assert",
						"type",
						"typeof",
						"tostring",
						"tonumber",
						"pairs",
						"ipairs",
						"next",
						"select",
						"unpack",
						"rawget",
						"rawset",
						"rawequal",
						"rawlen",
						"setmetatable",
						"getmetatable",
						"pcall",
						"xpcall",
						"require",
						"loadstring",
						"getfenv",
						"setfenv",
						"getgenv",
						"getrenv",
						"getsenv",
						"getgc",
						"getconnections",
						"hookfunction",
						"hookmetamethod",
						"newcclosure",
						"checkcaller",
						"getnamecallmethod",
						"readfile",
						"writefile",
						"appendfile",
						"isfile",
						"isfolder",
						"makefolder",
						"listfiles",
						"delfile",
						"delfolder",
						"request",
						"setclipboard",
						"identifyexecutor",
						"gethui",
						"cloneref",
						"tick",
						"time",
						"wait",
						"delay",
						"spawn",
						"elapsedTime",
					}
				do
					tbl11[v3] = true
				end
				for k, v3 in
					{
						"math",
						"string",
						"table",
						"task",
						"coroutine",
						"os",
						"debug",
						"utf8",
						"bit32",
						"buffer",
						"Enum",
						"Instance",
						"Vector2",
						"Vector3",
						"Vector2int16",
						"Vector3int16",
						"CFrame",
						"Color3",
						"ColorSequence",
						"ColorSequenceKeypoint",
						"NumberSequence",
						"NumberSequenceKeypoint",
						"NumberRange",
						"UDim",
						"UDim2",
						"Rect",
						"Ray",
						"Region3",
						"BrickColor",
						"TweenInfo",
						"Random",
						"DateTime",
						"Font",
						"PhysicalProperties",
						"RaycastParams",
						"OverlapParams",
						"Drawing",
						"crypt",
						"cache",
						"http",
					}
				do
					tbl11[v3] = true
					tbl12[v3] = true
				end
				local fn8 = function(arg)
					return (string.gsub(arg, "[<>&\"']", tbl14))
				end
				index.SyntaxColors = {
					Keyword = Color3.fromRGB(249, 117, 131),
					Operator = Color3.fromRGB(249, 117, 131),
					Number = Color3.fromRGB(121, 184, 255),
					Constant = Color3.fromRGB(121, 184, 255),
					Builtin = Color3.fromRGB(121, 184, 255),
					String = Color3.fromRGB(158, 203, 255),
					Function = Color3.fromRGB(179, 146, 240),
					Self = Color3.fromRGB(179, 146, 240),
					Comment = Color3.fromRGB(106, 115, 125),
				}
				index.HighlightLua = function(arg, arg2)
					local tbl15 = {}
					local tbl16 = {}
					local tbl17 = {}
					local n3 = #arg2
					local n4 = 1
					local str, v3
					for k, v4 in index.SyntaxColors do
						tbl15[k] = '<font color="#' .. v4:ToHex() .. '">'
					end
					local fn9 = function(arg3, arg4)
						local v4 = arg4 and tbl15[arg4]
						local n5 = 1
						while true do
							local v5 = string.find(arg3, "\n", n5, true)
							local str2 = string.sub(arg3, n5, v5 and v5 - 1 or -1)
							if str2 ~= "" then
								str2 = fn8(str2)
								tbl17[#tbl17 + 1] = v4 and v4 .. str2 .. "</font>" or str2
							end
							if not v5 then
								return
							end
							tbl16[#tbl16 + 1] = table.concat(tbl17)
							table.clear(tbl17)
							n5 = v5 + 1
						end
					end
					while n4 <= n3 do
						local str2 = string.sub(arg2, n4, n4)
						local n5 = n4
						local str3 = nil
						local flag = true
						if str2 == "-" and string.sub(arg2, n4 + 1, n4 + 1) == "-" then
							local v4 = string.match(arg2, "^%[(=*)%[", n4 + 2)
							if v4 then
								local v5, v6 = string.find(arg2, "]" .. v4 .. "]", n4 + 4 + #v4, true)
								n5 = v6 or n3
							else
								n5 = (string.find(arg2, "\n", n4, true) or n3 + 1) - 1
							end
							str3 = "Comment"
							flag = false
						elseif str2 == '"' or str2 == "'" or str2 == "`" then
							local str4 = str2 == '"' and '[\\\n"]' or str2 == "'" and "[\\\n']" or "[\\\n`]"
							while true do
								local v4 = string.find(arg2, str4, n5 + 1)
								if not v4 then
									n5 = n3
									break
								end
								local str5 = string.sub(arg2, v4, v4)
								if str5 ~= "\\" then
									if str5 == "\n" then
										n5 = v4 - 1
										break
									end
									n5 = v4
									break
								end
								n5 = v4 + 1
							end
							str3 = "String"
						elseif str2 == "[" and string.find(arg2, "^%[=*%[", n4) then
							local v4 = string.match(arg2, "^%[(=*)%[", n4)
							local v5, v6 = string.find(arg2, "]" .. v4 .. "]", n4 + 2 + #v4, true)
							n5 = v6 or n3
							str3 = "String"
						elseif string.find(str2, "%d") or (str2 == "." and string.find(arg2, "^%.%d", n4)) then
							local v4 = string.match(arg2, "^0[xX][%x_]*", n4)
								or string.match(arg2, "^0[bB][01_]*", n4)
								or string.match(arg2, "^[%d_]*%.?[%d_]*[eE][%+%-]?[%d_]+", n4)
								or string.match(arg2, "^[%d_]*%.?[%d_]*", n4)
							n5 = n4 + #v4 - 1
							str3 = "Number"
						elseif string.find(str2, "[%a_]") then
							local v4 = string.match(arg2, "^[%a_][%w_]*", n4)
							local flag2 = string.find(arg2, "^%s*[%(\"'{`]", n4 + #v4) ~= nil
							n5 = n4 + #v4 - 1
							if str == "." or str == ":" then
								str3 = (str == "." and tbl12[v3] and "Builtin") or (flag2 and "Function") or nil
							elseif tbl10[v4] then
								str3 = "Keyword"
							elseif tbl13[v4] then
								str3 = "Constant"
							elseif v4 == "self" then
								str3 = "Self"
							elseif tbl11[v4] then
								str3 = "Builtin"
							elseif flag2 then
								str3 = "Function"
							end
							str2 = v4
						elseif string.find(str2, "%s") then
							n5 = (string.find(arg2, "%S", n4) or n3 + 1) - 1
							flag = false
						elseif string.byte(str2) >= 128 then
							n5 = (string.find(arg2, "[\1-\127]", n4) or n3 + 1) - 1
						else
							local v4 = string.match(arg2, "^%.%.%.", n4)
								or string.match(arg2, "^%.%.=?", n4)
								or string.match(arg2, "^//=?", n4)
								or string.match(arg2, "^[=~<>]=", n4)
								or string.match(arg2, "^[%+%-%*/%%%^]=?", n4)
								or string.match(arg2, "^[#=<>]", n4)
							if v4 then
								n5 = n4 + #v4 - 1
								str3 = "Operator"
								str2 = v4
							end
						end
						fn9(string.sub(arg2, n4, n5), str3)
						if flag then
							v3 = str
							str = str3 == "String" and '"' or str3 == "Number" and "0" or str2
						end
						n4 = n5 + 1
					end
					tbl16[#tbl16 + 1] = table.concat(tbl17)
					return tbl16
				end
				index.AddCodeEditor = function(arg, arg2)
					arg2 = arg2 or {}
					local tbl15 = {
						Text = arg2.Text or arg2.Title or arg2.Name,
						Description = arg2.Description,
						Callback = arg2.Callback or function() end,
						Source = "",
						Lines = { "" },
						Starts = { 1 },
						Rich = { "" },
						Columns = 0,
						Line = 1,
						Column = 0,
						Focused = false,
						Rects = {},
						Items = {},
						Tab = arg.Tab,
						Section = arg.Section,
					}
					local obj = setmetatable(tbl15, index)
					local font = isfile(index.Directory .. "/Fonts/" .. index.Fonts.Consolas.Id) and index:GetFont("Consolas")
						or Font.fromEnum(Enum.Font.Code)
					local tbl16 = {}
					local fn9 = function(size)
						if not tbl16[size] then
							local getTextBoundsParams = Instance.new("GetTextBoundsParams")
							getTextBoundsParams.Text = string.rep("0", 100)
							getTextBoundsParams.Font = font
							getTextBoundsParams.Size = size
							getTextBoundsParams.Width = 100000
							local ok, result =
								pcall(Services.TextService.GetTextBoundsAsync, Services.TextService, getTextBoundsParams)
							tbl16[size] = { ok and result.X / 100 or size * 0.55, math.round(size * 1.35) }
						end
						return unpack(tbl16[size])
					end
					local codeTextSize, n3, n4 = index.CodeTextSize or 14, 6, 12
					local v3, v4 = fn9(codeTextSize)
					local flag, flag2, flag3 = true, true, false
					local now = os.clock()
					local items = tbl15.Items
					do
						arg:CreateRow(tbl15, { Height = 20, Bottom = 6 })
						items.Object.Instance.AutomaticSize = Enum.AutomaticSize.None
						index:Create("UIFlexItem", { Parent = items.Object.Instance, FlexMode = Enum.UIFlexMode.Fill })
						items.Editor = index
							:Create(
								"Frame",
								{
									Parent = items.Object.Instance,
									LayoutOrder = 2,
									BackgroundColor3 = preset.Background,
									Size = udim2(1, 0, 0, 0),
								}
							)
							:Themify("Background", "BackgroundColor3")
						index:Create("UIFlexItem", { Parent = items.Editor.Instance, FlexMode = Enum.UIFlexMode.Fill })
						index:Create("UICorner", { Parent = items.Editor.Instance, CornerRadius = UDim.new(0, 4) })
						items.Stroke = index
							:Create("UIStroke", {
								Parent = items.Editor.Instance,
								ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
								BorderOffset = UDim.new(0, -1),
								Color = preset.Outline,
								Transparency = 0.75,
							})
							:Themify("Outline", "Color")
							:Themify("Accent", "Color")
						index:Create(
							"UIShadow",
							{ Parent = items.Editor.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.82 }
						)
						items.Viewport = index:Create("Frame", {
							Parent = items.Editor.Instance,
							BackgroundTransparency = 1,
							ClipsDescendants = true,
							Position = udim22(0, n3),
							Size = udim2(1, -n3, 1, -n3 * 2),
						})
						items.Band = index
							:Create("Frame", {
								Parent = items.Viewport.Instance,
								Visible = false,
								BackgroundColor3 = preset.TextColor,
								BackgroundTransparency = 0.97,
								Size = udim2(1, 0, 0, v4),
							})
							:Themify("TextColor", "BackgroundColor3")
						items.Gutter = index:Create("Frame", {
							Parent = items.Viewport.Instance,
							BackgroundTransparency = 1,
							ClipsDescendants = true,
							Size = udim2(0, 0, 1, 0),
							ZIndex = 2,
						})
						items.Numbers = index
							:Create("TextLabel", {
								Parent = items.Gutter.Instance,
								FontFace = font,
								TextSize = codeTextSize,
								LineHeight = v4 / codeTextSize,
								TextColor3 = preset.Inactive,
								TextXAlignment = Enum.TextXAlignment.Right,
								TextYAlignment = Enum.TextYAlignment.Top,
								BackgroundTransparency = 1,
								Size = udim2(1, -n4, 0, 0),
							})
							:Themify("Inactive", "TextColor3")
						items.Scroller = index:Create("ScrollingFrame", {
							Parent = items.Viewport.Instance,
							Active = true,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 1, 0),
							CanvasSize = udim2(0, 0, 0, 0),
							ScrollBarThickness = 3,
							ScrollingDirection = Enum.ScrollingDirection.XY,
							ElasticBehavior = Enum.ElasticBehavior.Never,
							VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
							HorizontalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
							TopImage = tbl5.Scroll,
							MidImage = tbl5.Scroll,
							BottomImage = tbl5.Scroll,
							ZIndex = 2,
						})
						items.Selection = index:Create(
							"Frame",
							{ Parent = items.Scroller.Instance, BackgroundTransparency = 1, Size = udim2(1, 0, 1, 0) }
						)
						items.Code = index:Create("TextLabel", {
							Parent = items.Scroller.Instance,
							Localize = false,
							FontFace = font,
							TextSize = codeTextSize,
							LineHeight = v4 / codeTextSize,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextYAlignment = Enum.TextYAlignment.Top,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							ZIndex = 2,
						})
						items.Caret = index
							:Create("Frame", {
								Parent = items.Scroller.Instance,
								Visible = false,
								BackgroundColor3 = preset.Accent,
								Size = udim22(1, v4 - 2),
								ZIndex = 3,
							})
							:Themify("Accent", "BackgroundColor3")
						items.Input = index:Create("TextBox", {
							Parent = items.Scroller.Instance,
							FontFace = font,
							TextSize = codeTextSize,
							LineHeight = v4 / codeTextSize,
							MultiLine = true,
							ClearTextOnFocus = false,
							RichText = false,
							Text = "",
							TextTransparency = 1,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextYAlignment = Enum.TextYAlignment.Top,
							BackgroundTransparency = 1,
							ZIndex = 4,
						})
						index:Create("UIPadding", { Parent = items.Input.Instance, PaddingTop = UDim.new(0, 2) })
					end
					for k, v5 in { items.Numbers, items.Code, items.Input } do
						index.FontExempt[v5.Instance] = true
						v5.Instance.TextSize = codeTextSize
					end
					local instance = items.Input.Instance
					local instance2 = items.Scroller.Instance
					local fn10 = function()
						local source = tbl15.Source
						local lines, starts = {}, {}
						local columns = 0
						local _ = 1
						while true do
							local v5 = string.find(source, "\n", _, true)
							local str = string.sub(source, _, v5 and v5 - 1 or -1)
							lines[#lines + 1] = str
							starts[#starts + 1] = _
							columns = math.max(columns, #str + select(2, string.gsub(str, "\t", "")) * 3)
							if not v5 then
								break
							end
							_ = v5 + 1
						end
						tbl15.Lines, tbl15.Starts, tbl15.Columns = lines, starts, columns
						if #source > 150000 then
							local v5 = table.create(#lines)
							for k, v6 in lines do
								v5[k] = fn8(v6)
							end
							tbl15.Rich = v5
						else
							tbl15.Rich = index:HighlightLua(source)
						end
					end
					local fn11 = function(arg3)
						return (utf8.len(arg3) or #arg3) + select(2, string.gsub(arg3, "\t", "")) * 3
					end
					local fn12 = function(arg3)
						local starts = tbl15.Starts
						local n5, n6 = 1, #starts
						while n5 < n6 do
							local n7 = math.floor((n5 + n6 + 1) / 2)
							if starts[n7] <= arg3 then
								n5 = n7
							else
								n6 = n7 - 1
							end
						end
						return n5, fn11(string.sub(tbl15.Source, starts[n5], arg3 - 1))
					end
					local fn13 = function()
						local n5 = math.max(#tostring(#tbl15.Lines), 2)
						local v5 = math.ceil(10 + n5 * v3 + n4)
						if tbl15.GutterWidth ~= v5 then
							tbl15.GutterWidth = v5
							items.Gutter.Instance.Size = udim2(0, v5, 1, 0)
							instance2.Position = udim22(v5, 0)
							instance2.Size = udim2(1, -v5, 1, 0)
						end
						local absoluteWindowSize = instance2.AbsoluteWindowSize
						local v6 = udim22(
							math.max(math.floor(absoluteWindowSize.X), math.ceil((tbl15.Columns + 1) * v3 + n3)),
							math.max(math.floor(absoluteWindowSize.Y), #tbl15.Lines * v4)
						)
						instance2.CanvasSize = v6
						instance.Size = v6
					end
					local fn14 = function()
						local absoluteWindowSize = instance2.AbsoluteWindowSize
						local canvasPosition = instance2.CanvasPosition
						local n5, _ = tbl15.Column * v3, (tbl15.Line - 1) * v4
						local x, y2 = canvasPosition.X, canvasPosition.Y
						if _ < y2 then
							y2 = _
						elseif _ + v4 > y2 + absoluteWindowSize.Y then
							y2 = _ + v4 - absoluteWindowSize.Y
						end
						if n5 < x then
							x = math.max(n5 - v3 * 4, 0)
						elseif n5 + v3 > x + absoluteWindowSize.X then
							x = n5 + v3 * 4 - absoluteWindowSize.X
						end
						x = math.clamp(x, 0, math.max(instance2.AbsoluteCanvasSize.X - absoluteWindowSize.X, 0))
						y2 = math.clamp(y2, 0, math.max(instance2.AbsoluteCanvasSize.Y - absoluteWindowSize.Y, 0))
						if x ~= canvasPosition.X or y2 ~= canvasPosition.Y then
							instance2.CanvasPosition = vector2(x, y2)
						end
					end
					local fn15 = function()
						local n5 = #tbl15.Lines
						local y2 = instance2.CanvasPosition.Y
						local n6 = math.clamp(math.floor(y2 / v4) - 4, 0, n5 - 1)
						local n7 = math.clamp(math.floor((y2 + instance2.AbsoluteWindowSize.Y) / v4) + 4, 0, n5 - 1)
						local _ = tbl15.Focused and instance.CursorPosition > 0
						local str = '<font color="#' .. preset.Unselected:ToHex() .. '">'
						local v5 = table.create(n7 - n6 + 1)
						for i = n6 + 1, n7 + 1 do
							v5[#v5 + 1] = (_ and i == tbl15.Line) and str .. i .. "</font>" or tostring(i)
						end
						items.Code.Instance.Position = udim22(0, 2 + n6 * v4)
						items.Code.Instance.Size = udim2(1, 0, 0, (n7 - n6 + 1) * v4)
						items.Code.Instance.Text = table.concat(tbl15.Rich, "\n", n6 + 1, n7 + 1)
						items.Numbers.Instance.Position = udim22(0, 2 + n6 * v4 - y2)
						items.Numbers.Instance.Size = udim2(1, -n4, 0, (n7 - n6 + 1) * v4)
						items.Numbers.Instance.Text = table.concat(v5, "\n")
						items.Band.Instance.Visible = _
						items.Band.Instance.Position = udim22(0, (tbl15.Line - 1) * v4 - y2)
						items.Caret.Instance.Position = udim22(tbl15.Column * v3, (tbl15.Line - 1) * v4 + 1)
						local n8 = 0
						local selectionStart = instance.SelectionStart
						if _ and (selectionStart > 0) and selectionStart ~= instance.CursorPosition then
							local v6, v7 = fn12(math.min(selectionStart, instance.CursorPosition))
							local v8, v9 = fn12(math.max(selectionStart, instance.CursorPosition))
							for i = math.max(v6, n6 + 1), math.min(v8, n7 + 1) do
								local n9 = i == v6 and v7 or 0
								local n10 = i == v8 and v9 or fn11(tbl15.Lines[i]) + 1
								if not (n10 > n9) then
									continue
								end
								n8 += 1
								local Accent = tbl15.Rects[n8]
								if not Accent then
									Accent = index
										:Create(
											"Frame",
											{
												Parent = items.Selection.Instance,
												BackgroundColor3 = preset.Accent,
												BackgroundTransparency = 0.7,
											}
										)
										:Themify("Accent", "BackgroundColor3")
									tbl15.Rects[n8] = Accent
								end
								Accent.Instance.Visible = true
								Accent.Instance.Position = udim22(n9 * v3, (i - 1) * v4)
								Accent.Instance.Size = udim22((n10 - n9) * v3, v4)
							end
						end
						for i = n8 + 1, #tbl15.Rects do
							tbl15.Rects[i].Instance.Visible = false
						end
					end
					index:Connect(instance:GetPropertyChangedSignal("Text"), function()
						local text = instance.Text
						if string.find(text, "\r", 1, true) then
							local cursorPosition = instance.CursorPosition
							local n5 = cursorPosition > 0
									and select(2, string.gsub(string.sub(text, 1, cursorPosition - 1), "\r\n", ""))
								or 0
							instance.Text = string.gsub(string.gsub(text, "\r\n", "\n"), "\r", "\n")
							if cursorPosition > 0 then
								instance.CursorPosition = cursorPosition - n5
							end
							return
						end
						tbl15.Source = text
						flag = true
						flag3 = tbl15.Focused
					end)
					index:Connect(instance:GetPropertyChangedSignal("CursorPosition"), function()
						flag2 = true
						flag3 = tbl15.Focused
						now = os.clock()
					end)
					index:Connect(instance:GetPropertyChangedSignal("SelectionStart"), function()
						flag2 = true
					end)
					index:Connect(instance.Focused, function()
						tbl15.Focused = true
						flag2 = true
						now = os.clock()
						items.Stroke:Apply({ Color = preset.Accent, Transparency = 0.5 })
					end)
					index:Connect(instance.FocusLost, function()
						tbl15.Focused = false
						flag2 = true
						items.Stroke:Apply({ Color = preset.Outline, Transparency = 0.75 })
						fn5(tbl15.Callback, tbl15.Source)
					end)
					index:Connect(Services.UserInputService.InputBegan, function(arg3)
						if arg3.KeyCode ~= Enum.KeyCode.Tab or not instance:IsFocused() then
							return
						end
						local text = instance.Text
						local cursorPosition = instance.CursorPosition
						local selectionStart = instance.SelectionStart
						local n5, n6 = cursorPosition, cursorPosition
						if (selectionStart > 0) and selectionStart ~= cursorPosition then
							n5, n6 = math.min(selectionStart, cursorPosition), math.max(selectionStart, cursorPosition)
						end
						task.defer(function()
							if not instance:IsFocused() then
								instance:CaptureFocus()
							end
							instance.Text = string.sub(text, 1, n5 - 1) .. "    " .. string.sub(text, n6)
							instance.SelectionStart = -1
							instance.CursorPosition = n5 + 4
						end)
					end)
					items.Scroller:OnPropertyChange("CanvasPosition", fn15)
					items.Scroller:OnPropertyChange("AbsoluteWindowSize", function()
						fn13()
						flag2 = true
					end)
					local fn16 = function(codeTextSize2)
						local v5, v6 = fn9(codeTextSize2)
						local canvasPosition = instance2.CanvasPosition
						local n5, n6 = canvasPosition.X / v3, canvasPosition.Y / v4
						codeTextSize, v3, v4 = codeTextSize2, v5, v6
						index.CodeTextSize = codeTextSize2
						for k, v7 in { items.Numbers, items.Code, items.Input } do
							v7.Instance.TextSize = codeTextSize
							v7.Instance.LineHeight = v4 / codeTextSize
						end
						items.Band.Instance.Size = udim2(1, 0, 0, v4)
						items.Caret.Instance.Size = udim22(1, v4 - 2)
						tbl15.GutterWidth = nil
						fn13()
						instance2.CanvasPosition = vector2(n5 * v3, n6 * v4)
						flag2 = true
					end
					local n5
					local flag4 = false
					local fn17 = function(arg3)
						n5 = math.clamp((n5 or codeTextSize) + arg3, 8, 32)
						if flag4 then
							return
						end
						flag4 = true
						while n5 ~= codeTextSize do
							fn16(n5)
						end
						flag4 = false
					end
					local fn18 = function()
						local userInputService = Services.UserInputService
						return userInputService:IsKeyDown(Enum.KeyCode.LeftControl)
							or userInputService:IsKeyDown(Enum.KeyCode.RightControl)
					end
					local fn19 = function(arg3)
						return arg3.KeyCode == Enum.KeyCode.LeftControl or arg3.KeyCode == Enum.KeyCode.RightControl
					end
					index:Connect(Services.UserInputService.InputBegan, function(arg3)
						if not mobile and fn19(arg3) then
							instance2.ScrollingEnabled = false
						end
					end)
					index:Connect(Services.UserInputService.InputEnded, function(arg3)
						if fn19(arg3) and not fn18() then
							instance2.ScrollingEnabled = true
						end
					end)
					local n6 = 30
					local n7, n8, n9 = 0, 0, 0
					local fn20 = function(arg3)
						local absolutePosition, absoluteSize = instance2.AbsolutePosition, instance2.AbsoluteSize
						local n10 = items.Editor.Instance.AbsolutePosition.Y + items.Editor.Instance.AbsoluteSize.Y
						return instance2.AbsoluteCanvasSize.X > instance2.AbsoluteWindowSize.X + 1
							and arg3.X >= absolutePosition.X
							and arg3.X <= absolutePosition.X + absoluteSize.X - 12
							and arg3.Y >= absolutePosition.Y + absoluteSize.Y - n6
							and arg3.Y <= n10
					end
					items.Scroller:OnPropertyChange("CanvasPosition", function()
						local canvasPosition = instance2.CanvasPosition
						if (os.clock() < n9) and canvasPosition.Y ~= n8 then
							instance2.CanvasPosition = vector2(canvasPosition.X, n8)
						end
					end)
					index:Connect(Services.RunService.RenderStepped, function()
						if os.clock() >= n9 then
							n7 = instance2.CanvasPosition.Y
						end
					end)
					index:Connect(Services.UserInputService.InputChanged, function(arg3)
						if mobile or arg3.UserInputType ~= Enum.UserInputType.MouseWheel then
							return
						end
						local currentWindow = index.CurrentWindow
						local tab = tbl15.Tab
						if
							not (
								currentWindow
								and currentWindow.Open
								and tab
								and tab.Items.Page.Instance.Visible
								and tab.ParentTab.Items.TabPage.Instance.Visible
							)
						then
							return
						end
						local mouseLocation = Services.UserInputService:GetMouseLocation()
						local _, absoluteSize = items.Editor.Instance.AbsolutePosition, items.Editor.Instance.AbsoluteSize
						if
							(mouseLocation.X < _.X)
							or (mouseLocation.Y < _.Y)
							or (mouseLocation.X > _.X + absoluteSize.X)
							or (mouseLocation.Y > _.Y + absoluteSize.Y)
						then
							return
						end
						if fn18() then
							fn17(arg3.Position.Z > 0 and 1 or -1)
							return
						end
						if not fn20(mouseLocation) then
							return
						end
						local n10 = math.max(instance2.AbsoluteCanvasSize.X - instance2.AbsoluteWindowSize.X, 0)
						local v5 = math.round(v3 * 8)
						n8, n9 = n7, os.clock() + 0.05
						instance2.CanvasPosition =
							vector2(math.clamp(instance2.CanvasPosition.X - arg3.Position.Z * v5, 0, n10), n8)
					end)
					index:RegisterThemeRefresh(function()
						flag = true
					end)
					index:Connect(Services.RunService.RenderStepped, function()
						if flag then
							flag = false
							flag2 = true
							fn10()
							fn13()
						end
						if flag2 then
							flag2 = false
							if tbl15.Focused and (instance.CursorPosition > 0) then
								tbl15.Line, tbl15.Column = fn12(instance.CursorPosition)
								if flag3 then
									flag3 = false
									fn14()
								end
							end
							fn15()
						end
						items.Caret.Instance.Visible = tbl15.Focused
							and instance.CursorPosition > 0
							and (os.clock() - now) % 1 < 0.55
					end)
					tbl15.Get = function()
						return instance.Text
					end
					tbl15.Set = function(arg3)
						instance.Text = string.gsub(tostring(arg3 or ""), "\r\n?", "\n")
						instance2.CanvasPosition = vector2(0, 0)
					end
					tbl15.Focus = function()
						instance:CaptureFocus()
					end
					tbl15.Set(arg2.Default or arg2.Source or "")
					return obj
				end
			end
			index.AddList = function(arg, arg2)
				arg2 = arg2 or {}
				local tbl10 = {
					Text = arg2.Text or arg2.Title or arg2.Name,
					Description = arg2.Description,
					Flag = arg2.Flag or index:NextFlag(),
					Options = {},
					Callback = arg2.Callback or function() end,
					Multi = arg2.Multi or false,
					Deselect = arg2.Deselect or false,
					MaxOptions = arg2.MaxOptions or 6,
					Fill = arg2.Fill == true,
					Warning = arg2.Warning or arg2.Risky,
					Danger = arg2.Danger,
					Premium = arg2.Premium == true,
					Paid = arg2.Paid == true,
					Status = arg2.Status,
					Rows = {},
					MultiItems = {},
					Items = {},
					Tab = arg.Tab,
					Section = arg.Section,
				}
				tbl10.Dimmed = index:IsLocked(tbl10)
				local obj = setmetatable(tbl10, index)
				local items = tbl10.Items
				do
					arg:CreateRow(tbl10, { Height = 20, Bottom = 6 })
					items.List = index
						:Create("Frame", {
							Parent = items.Object.Instance,
							LayoutOrder = 2,
							BackgroundColor3 = preset.Background,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = tbl10.Fill and Enum.AutomaticSize.None or Enum.AutomaticSize.Y,
						})
						:Themify("Background", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.List.Instance, CornerRadius = UDim.new(0, 4) })
					index
						:Create("UIStroke", {
							Parent = items.List.Instance,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							BorderOffset = UDim.new(0, -1),
							Color = preset.Outline,
							Transparency = 0.75,
						})
						:Themify("Outline", "Color")
					index:Create("UIShadow", { Parent = items.List.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.82 })
					index:Create("UIPadding", {
						Parent = items.List.Instance,
						PaddingTop = UDim.new(0, 6),
						PaddingBottom = UDim.new(0, 6),
						PaddingLeft = UDim.new(0, 6),
						PaddingRight = UDim.new(0, 6),
					})
					items.OptionsHolder = index:Create("ScrollingFrame", {
						Parent = items.List.Instance,
						Active = true,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, tbl10.Fill and 1 or 0, 0),
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						CanvasSize = udim2(0, 0, 0, 0),
						ScrollBarThickness = 3,
						ScrollingDirection = Enum.ScrollingDirection.Y,
						ElasticBehavior = Enum.ElasticBehavior.Never,
						TopImage = tbl5.Scroll,
						MidImage = tbl5.Scroll,
						BottomImage = tbl5.Scroll,
					})
					index:Create(
						"UIListLayout",
						{ Parent = items.OptionsHolder.Instance, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.OptionsPadding =
						index:Create("UIPadding", { Parent = items.OptionsHolder.Instance, PaddingRight = UDim.new(0, 9) })
					if tbl10.Fill then
						items.Object.Instance.AutomaticSize = Enum.AutomaticSize.None
						index:Create("UIFlexItem", { Parent = items.Object.Instance, FlexMode = Enum.UIFlexMode.Fill })
						index:Create("UIFlexItem", { Parent = items.List.Instance, FlexMode = Enum.UIFlexMode.Fill })
					end
				end
				local fn8 = function()
					local n3 = #tbl10.Options
					if not tbl10.Fill then
						local n4 = math.min(n3, tbl10.MaxOptions)
						items.OptionsHolder.Instance.Size = udim2(1, 0, 0, n4 > 0 and n4 * 30 + (n4 - 1) * 2 or 0)
					end
					task.defer(function()
						local flag = items.OptionsHolder.Instance.AbsoluteCanvasSize.Y
							> items.OptionsHolder.Instance.AbsoluteWindowSize.Y + 1
						items.OptionsHolder.Instance.ScrollBarThickness = flag and 3 or 0
						items.OptionsPadding.Instance.PaddingRight = UDim.new(0, flag and 9 or 0)
					end)
				end
				items.OptionsHolder:OnPropertyChange("AbsoluteSize", fn8)
				tbl10.IsSelected = function(arg3)
					return table.find(tbl10.MultiItems, arg3) ~= nil
				end
				tbl10.Set = function(arg3)
					local multiItems = {}
					local flag = type(arg3) == "table"
					for k, v3 in tbl10.Options do
						if v3 == arg3 or (flag and table.find(arg3, v3)) then
							table.insert(multiItems, v3)
						end
					end
					if not tbl10.Multi then
						multiItems = { multiItems[1] }
					end
					tbl10.MultiItems = multiItems
					for k, v3 in tbl10.Rows do
						if v3.Text then
							v3.SetSelected(tbl10.IsSelected(v3.Text), index.LoadingConfig)
						end
					end
					Flags[tbl10.Flag]:Set(tbl10.Multi and multiItems or multiItems[1])
					fn5(tbl10.Callback, Flags[tbl10.Flag]:Get(), tbl10.Premium)
				end
				tbl10.Select = function(arg3)
					if index:IsLocked(tbl10) then
						index:PremiumBlocked(tbl10)
						return
					end
					if tbl10.Multi then
						local v3 = table.clone(tbl10.MultiItems)
						local v4 = table.find(v3, arg3)
						if v4 then
							table.remove(v3, v4)
						else
							table.insert(v3, arg3)
						end
						tbl10.Set(v3)
					elseif tbl10.Deselect and tbl10.IsSelected(arg3) then
						tbl10.Set(nil)
					else
						tbl10.Set(arg3)
					end
				end
				tbl10.SetValues = function(arg3)
					local options = {}
					for k, v3 in arg3 or {} do
						options[#options + 1] = tostring(v3)
					end
					tbl10.Options = options
					for k, v3 in options do
						local v4 = tbl10.Rows[k]
						if not v4 then
							v4 = items.OptionsHolder:CreateOption({ Height = 30 })
							v4.Callback = tbl10.Select
							tbl10.Rows[k] = v4
						end
						v4.Items.Option.Instance.LayoutOrder = k
						v4.Items.Option.Instance.Visible = true
						v4.SetText(v3)
						v4.SetSelected(tbl10.IsSelected(v3), true)
					end
					for i = #options + 1, #tbl10.Rows do
						tbl10.Rows[i].Items.Option.Instance.Visible = false
						tbl10.Rows[i].Text = nil
						tbl10.Rows[i].SetStatus(nil)
					end
					fn8()
					tbl10.RefreshStatus()
					tbl10.Set(tbl10.Multi and tbl10.MultiItems or tbl10.MultiItems[1])
				end
				tbl10.RefreshStatus = function()
					if not tbl10.Status then
						return
					end
					for k, v3 in tbl10.Rows do
						if v3.Text then
							v3.SetStatus(tbl10.Status(v3.Text))
						end
					end
				end
				obj.SetValues(arg2.Options or arg2.Values or {})
				obj:SetupElement(arg2.Default or (tbl10.Multi and {} or nil))
				return obj
			end
			index.AddLabel = function(arg, arg2)
				arg2 = arg2 or {}
				local tbl10 = {
					Text = arg2.Text or arg2.Title or arg2.Name or "Label",
					Description = arg2.Description,
					Warning = arg2.Warning or arg2.Risky,
					Danger = arg2.Danger,
					Items = {},
					Tab = arg.Tab,
					Section = arg.Section,
				}
				local items = tbl10.Items
				local flag = false
				local text
				tbl10.SetText = function(arg3)
					tbl10.Text = tostring(arg3)
					if flag then
						items.Title.Instance.Text = tbl10.Text
					end
				end
				tbl10.SetDescription = function(arg3)
					text = tostring(arg3)
					if flag and items.Description then
						items.Description.Instance.Text = text
					end
				end
				tbl10.SetVisible = function(arg3)
					if not tbl7.SetVisible(tbl10, arg3) then
						items.Object.Instance.Visible = arg3 ~= false
					end
					if tbl10.Seperator then
						tbl10.Seperator.SetVisible(arg3)
					end
				end
				tbl7.Row(arg, tbl10, [[Object ObjectLayout Row Info Title Description Right RightLayout]], true, function()
					arg:CreateRow(tbl10, { Wrap = true })
					flag = true
					if text and items.Description then
						items.Description.Instance.Text = text
					end
				end)
				if arg2.Seperator or arg2.Separator then
					tbl10.Seperator = arg:AddDivider()
				end
				local obj = setmetatable(tbl10, index)
				obj:SetupElement()
				return obj
			end
			index.AddKeyPicker = function(arg, arg2)
				arg2 = arg2 or {}
				local tbl10 = {
					Text = arg2.Text or arg2.Name or arg2.Title or (arg.Owner or arg).Text or "Keybind",
					Flag = arg2.Flag or index:NextFlag(),
					Callback = arg2.Callback or function() end,
					Premium = arg2.Premium == true,
					Paid = arg2.Paid == true,
					Type = "Keybind",
					Key = arg2.Key or arg2.Default or "None",
					KeyName = "None",
					Mode = arg2.Mode or "Toggle",
					Active = arg2.Active or false,
					ShowInList = arg2.ShowInList ~= false,
					TapModifiers = arg2.TapModifiers or arg2.Flag == "Menu Bind",
					Quick = arg2.Quick == true,
					Items = {},
					Tab = arg.Tab,
					Section = arg.Section,
				}
				local attachedBind = setmetatable(tbl10, index)
				local flag = tbl10.Flag ~= "Menu Bind" and index:AddHotKey(tbl10)
				local items = tbl10.Items
				local flag2 = false
				local flag3 = false
				if not tbl7.HasRow(arg) then
					arg = arg:AddLabel({
						Text = tbl10.Text,
						Description = arg2.Description,
						Warning = arg2.Warning,
						Danger = arg2.Danger,
					})
				end
				tbl10.Owner = arg.Owner or arg
				if not tbl10.Quick and rawget(arg, "Type") == "Toggle" and not rawget(arg, "AttachedBind") then
					arg.AttachedBind = attachedBind
				end
				tbl10.UpdateVisual = function(arg3)
					local function fn8()
						if flag2 then
							items.Key.Instance.Visible = not tbl10.Quick or tbl10.Listening == true or tbl10.KeyName ~= "None"
							items.Value.Instance.Text = tbl10.Listening and "..." or tbl10.KeyName
							for k, v3 in { items.Open, items.Value, items.Close } do
								v3:Apply({ TextColor3 = tbl10.Listening and preset.Accent or preset.TextColor }, arg3)
							end
						end
						if flag then
							flag.Update()
						end
					end
					local ok, result = pcall(fn8)
					if ok then
						return
					end
					if string.find(tostring(result), "lacking capability", 1, true) == nil then
						error(result, 0)
					end
					task.spawn(fn8)
				end
				tbl10.Set = function(mode)
					if type(mode) == "boolean" then
						tbl10.Active = tbl10.Mode == "Always" or mode
					elseif typeof(mode) == "EnumItem" then
						tbl10.Key = mode == Enum.KeyCode.Escape and "None" or mode
					elseif type(mode) == "string" then
						tbl10.Mode = mode
						if mode == "Always" then
							tbl10.Active = true
						elseif mode == "Hold" then
							tbl10.Active = false
						end
					elseif type(mode) == "table" then
						local key = type(mode.Key) == "string" and index:ConvertEnum(mode.Key) or mode.Key
						tbl10.Key = typeof(key) == "EnumItem" and key ~= Enum.KeyCode.Escape and key or "None"
						tbl10.Mode = mode.Mode or "Toggle"
						if mode.ShowInList ~= nil then
							tbl10.ShowInList = mode.ShowInList == true
						end
						if tbl10.Mode == "Always" then
							tbl10.Active = true
						elseif tbl10.Mode == "Hold" then
							tbl10.Active = false
						elseif mode.Active ~= nil then
							tbl10.Active = mode.Active
						end
					end
					fn5(tbl10.Callback, tbl10.Active, tbl10.Premium)
					tbl10.KeyName = typeof(tbl10.Key) == "EnumItem" and (tbl2[tbl10.Key] or tbl10.Key.Name) or "None"
					Flags[tbl10.Flag]:Set({
						Mode = tbl10.Mode,
						Key = tbl10.Key,
						Active = tbl10.Active,
						ShowInList = tbl10.ShowInList,
					})
					flag3 = true
					tbl10.UpdateVisual()
				end
				tbl10.SetShowInList = function(arg3)
					tbl10.ShowInList = arg3 == true
					Flags[tbl10.Flag]:Set({
						Mode = tbl10.Mode,
						Key = tbl10.Key,
						Active = tbl10.Active,
						ShowInList = tbl10.ShowInList,
					})
					tbl10.UpdateVisual()
				end
				tbl7.Attach(arg, tbl10, "Object Right Key Open Value Close", function()
					items.Object = arg.Items.Object
					items.Right = arg.Items.Right
					items.Key = index
						:Create("TextButton", {
							Parent = items.Right.Instance,
							LayoutOrder = -1,
							BackgroundColor3 = preset.OtherBackgrounds,
							AutomaticSize = Enum.AutomaticSize.X,
							Size = udim2(0, 0, 0, 18),
						})
						:Themify("OtherBackgrounds", "BackgroundColor3")
					index:Create("UIPadding", {
						Parent = items.Key.Instance,
						PaddingBottom = UDim.new(0, 1),
						PaddingLeft = UDim.new(0, 6),
						PaddingRight = UDim.new(0, 6),
					})
					index:Create("UIListLayout", {
						Parent = items.Key.Instance,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.Key:Box()
					items.Open = index
						:Create("TextLabel", {
							Parent = items.Key.Instance,
							LayoutOrder = 1,
							Text = "[",
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.X,
							Size = udim2(0, 0, 1, 0),
							RichText = false,
						})
						:Themify("Accent", "TextColor3")
					index:Create(
						"UIPadding",
						{ Parent = items.Open.Instance, PaddingBottom = UDim.new(0, 1), PaddingTop = UDim.new(0, -1) }
					)
					items.Value = index
						:Create("TextLabel", {
							Parent = items.Key.Instance,
							LayoutOrder = 2,
							Text = "None",
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.X,
							Size = udim2(0, 0, 1, 0),
							RichText = false,
						})
						:Themify("Accent", "TextColor3")
					items.Close = index
						:Create("TextLabel", {
							Parent = items.Key.Instance,
							LayoutOrder = 3,
							Text = "]",
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.X,
							Size = udim2(0, 0, 1, 0),
							RichText = false,
						})
						:Themify("Accent", "TextColor3")
					index:Create(
						"UIPadding",
						{ Parent = items.Close.Instance, PaddingBottom = UDim.new(0, 1), PaddingTop = UDim.new(0, -1) }
					)
					flag2 = true
					index:RegisterThemeRefresh(function()
						tbl10.UpdateVisual(true)
					end)
					items.Key:OnClick(function()
						if index:IsLocked(tbl10) then
							index:PremiumBlocked(tbl10)
							return
						end
						attachedBind:NewKey()
					end)
					if flag then
						items.Key:OnRightClick(function()
							if not index:IsLocked(tbl10) then
								index:GetKeypickerPopup().Show(attachedBind, items.Key)
							end
						end)
					end
					if flag3 then
						tbl10.UpdateVisual(true)
					end
				end)
				index:Connect(Services.UserInputService.InputBegan, function(arg3, arg4)
					local keyCode = arg3.UserInputType == Enum.UserInputType.Keyboard and arg3.KeyCode or arg3.UserInputType
					if tbl10.ModifierTap and keyCode ~= tbl10.Key then
						tbl10.ModifierTap = nil
					end
					if arg4 or tbl10.Binding or index:IsLocked(tbl10) then
						return
					end
					if keyCode ~= tbl10.Key then
						return
					end
					if tbl10.Mode == "Toggle" and tbl10.Key ~= Enum.UserInputType.Touch then
						if tbl10.TapModifiers and tbl3[tbl10.Key] then
							tbl10.ModifierTap = true
						else
							tbl10.Set(not tbl10.Active)
						end
					elseif tbl10.Mode == "Hold" then
						tbl10.Set(true)
					end
				end)
				index:Connect(Services.UserInputService.TouchTap, function(arg3, arg4)
					if arg4 or tbl10.Binding or index:IsLocked(tbl10) then
						return
					end
					if tbl10.Key == Enum.UserInputType.Touch and tbl10.Mode == "Toggle" then
						tbl10.Set(not tbl10.Active)
					end
				end)
				index:Connect(Services.UserInputService.InputEnded, function(arg3)
					local keyCode = arg3.UserInputType == Enum.UserInputType.Keyboard and arg3.KeyCode or arg3.UserInputType
					if tbl10.ModifierTap and keyCode == tbl10.Key then
						tbl10.ModifierTap = nil
						tbl10.Set(not tbl10.Active)
						return
					end
					if tbl10.Mode ~= "Hold" or not tbl10.Active then
						return
					end
					if keyCode == tbl10.Key then
						tbl10.Set(false)
					end
				end)
				attachedBind:SetupElement({
					Mode = tbl10.Mode,
					Active = tbl10.Active,
					Key = tbl10.Key,
					ShowInList = tbl10.ShowInList,
				})
				return attachedBind
			end
			index.GetFill = function(arg)
				local tbl10 = table.remove(index.FillPool)
				if tbl10 then
					return tbl10
				end
				tbl10 = {}
				tbl10.Frame = index
					:Create("Frame", {
						Parent = index.Other.Instance,
						AnchorPoint = vector2(0.5, 0.5),
						BackgroundColor3 = preset.Accent,
						ClipsDescendants = true,
						Position = udim2(0.5, 0, 0.5, 0),
						Size = udim2(1, 0, 1, 0),
						ZIndex = 2,
					})
					:Themify("Accent", "BackgroundColor3")
				index:Create("UICorner", { Parent = tbl10.Frame.Instance, CornerRadius = UDim.new(0, 4) })
				index:Create("UIGradient", { Parent = tbl10.Frame.Instance, Rotation = 90, Color = tbl6.Element })
				tbl10.Title = index
					:Create("TextLabel", {
						Parent = tbl10.Frame.Instance,
						Text = "",
						TextColor3 = preset.Background,
						AnchorPoint = vector2(0.5, 0.5),
						BackgroundTransparency = 1,
						Position = udim2(0.5, 0, 0.5, 0),
						ZIndex = 3,
						RichText = false,
					})
					:Themify("Background", "TextColor3")
				index:Create("UIPadding", { Parent = tbl10.Title.Instance, PaddingBottom = UDim.new(0, 2) })
				return tbl10
			end
			index.AddButton = function(arg, arg2)
				arg2 = arg2 or {}
				local tbl10 = {
					Text = arg2.Text or arg2.Title or arg2.Name or "Button",
					Callback = arg2.Callback or function() end,
					Confirmation = arg2.Confirmation or false,
					Disabled = arg2.Disabled or false,
					Premium = arg2.Premium == true,
					Paid = arg2.Paid == true,
					Warning = arg2.Warning or arg2.Risky,
					Danger = arg2.Danger,
					Type = "Button",
					Items = {},
					Tab = arg.Tab,
					Section = arg.Section,
				}
				local items = tbl10.Items
				local flag = false
				local flag2 = false
				local updateTitle = function(arg3)
					tbl10.Dimmed = tbl10.Disabled or index:IsLocked(tbl10)
					if not flag2 then
						return
					end
					local accent = index:TitleColor(tbl10)
					if flag and not tbl10.Highlighted then
						accent = preset.Accent
					end
					items.Title:Apply({ TextColor3 = accent }, arg3)
				end
				tbl10.UpdateTitle = updateTitle
				local fn8 = function(text)
					if flag2 then
						items.Title.Instance.Text = text
					end
				end
				local fn9 = function()
					if not flag2 then
						return
					end
					local fill = index:GetFill()
					local instance = items.Outline.Instance
					fill.Title.Instance.Text = items.Title.Instance.Text
					fill.Title.Instance.Size = udim22(instance.AbsoluteSize.X, instance.AbsoluteSize.Y)
					fill.Frame.Instance.Size = udim2(1, 0, 1, 0)
					fill.Frame.Instance.Parent = instance
					fill.Frame
						:Tween(
							{ Size = udim2(0, 0, 1, 0) },
							TweenInfo.new(index.TweeningSpeed * 1.25, index.EasingStyle, Enum.EasingDirection.InOut)
						).Completed
						:Connect(function()
							if not fill.Frame.Instance.Parent then
								return
							end
							fill.Frame.Instance.Parent = index.Other.Instance
							table.insert(index.FillPool, fill)
						end)
				end
				tbl10.Fire = function()
					flag = false
					fn8(tbl10.Text)
					updateTitle()
					fn5(tbl10.Callback, tbl10.Premium)
				end
				tbl10.SetText = function(arg3)
					tbl10.Text = tostring(arg3)
					if not flag then
						fn8(tbl10.Text)
					end
				end
				tbl10.SetDisabled = function(arg3)
					tbl10.Disabled = arg3 == true
					updateTitle()
				end
				tbl10.Click = function()
					if tbl10.Disabled then
						return
					end
					fn9()
					if index:IsLocked(tbl10) then
						index:PremiumBlocked(tbl10)
						return
					end
					if flag or not tbl10.Confirmation then
						tbl10.Fire()
						return
					end
					flag = true
					updateTitle()
					for i = 30, 0, -1 do
						if not flag then
							return
						end
						fn8(string.format("Confirm? (%.1fs)", i / 10))
						task.wait(0.1)
					end
					flag = false
					fn8(tbl10.Text)
					updateTitle()
				end
				local flag3 = arg.Type == "Button"
				local fn10 = function()
					if arg.Type == "Button" then
						items.Object = arg.Items.Object
					else
						arg:CreateObject(tbl10)
						items.Object.Instance.AutomaticSize = Enum.AutomaticSize.None
						items.Object.Instance.Size = udim2(arg.Horizontal and 0 or 1, 0, 0, fn(28, 34))
						items.ObjectLayout.Instance.FillDirection = Enum.FillDirection.Horizontal
						items.Object:Spread(8)
						items.ObjectLayout.Instance.VerticalAlignment = Enum.VerticalAlignment.Center
						items.ObjectLayout.Instance.Padding = UDim.new(0, 8)
					end
					items.Outline = index
						:Create("TextButton", {
							Parent = items.Object.Instance,
							LayoutOrder = #items.Object.Instance:GetChildren(),
							BackgroundColor3 = preset.OtherBackgrounds,
							Size = udim2(0, 0, 1, 0),
						})
						:Themify("OtherBackgrounds", "BackgroundColor3")
					items.Outline:Box()
					items.Title = index
						:Create("TextLabel", {
							Parent = items.Outline.Instance,
							Text = tbl10.Text,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 1, 0),
							TextTruncate = Enum.TextTruncate.AtEnd,
						})
						:Themify("TextColor", "TextColor3")
						:Themify("Unselected", "TextColor3")
						:Themify("Accent", "TextColor3")
						:Themify("Warning", "TextColor3")
						:Themify("Danger", "TextColor3")
					index:Create("UIPadding", {
						Parent = items.Title.Instance,
						PaddingBottom = UDim.new(0, 2),
						PaddingLeft = UDim.new(0, 4),
						PaddingRight = UDim.new(0, 4),
					})
					items.Outline:AddLockIcon(tbl10, { AnchorPoint = vector2(1, 0.5), Position = udim2(1, -7, 0.5, 0) })
					index:FitLockIcon(tbl10, items.Outline, function(arg3, arg4)
						return (arg3.AbsoluteSize.X - arg3.TextBounds.X) / 2 >= arg4.TextBounds.X + 36
					end)
					flag2 = true
					items.Outline:OnClick(tbl10.Click)
					index:RegisterThemeRefresh(function()
						updateTitle(true)
					end)
					updateTitle(true)
				end
				if flag3 then
					tbl7.Attach(arg, tbl10, "Object ObjectLayout Outline Title", fn10)
				else
					tbl7.Row(arg, tbl10, "Object ObjectLayout Outline Title", false, fn10)
				end
				local obj = setmetatable(tbl10, index)
				obj:SetupElement()
				return obj
			end
			index.AddPageButton = function(arg, arg2)
				arg2 = arg2 or {}
				local tbl10 = {
					Text = arg2.Text or arg2.Title or arg2.Name or "Button",
					Callback = arg2.Callback or function() end,
					Items = {},
				}
				local items = tbl10.Items
				do
					items.Outline = index
						:Create("TextButton", {
							Parent = arg.Items.Actions.Instance,
							LayoutOrder = #arg.Items.Actions.Instance:GetChildren(),
							BackgroundColor3 = preset.OtherBackgrounds,
							Size = udim2(0, arg2.Width or 90, 1, 0),
						})
						:Themify("OtherBackgrounds", "BackgroundColor3")
					items.Outline:Box()
					items.Title = index
						:Create("TextLabel", {
							Parent = items.Outline.Instance,
							Text = tbl10.Text,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 1, 0),
							TextTruncate = Enum.TextTruncate.AtEnd,
						})
						:Themify("TextColor", "TextColor3")
					index:Create("UIPadding", {
						Parent = items.Title.Instance,
						PaddingBottom = UDim.new(0, 2),
						PaddingLeft = UDim.new(0, 4),
						PaddingRight = UDim.new(0, 4),
					})
				end
				items.Outline:OnClick(function()
					local fill = index:GetFill()
					local instance = items.Outline.Instance
					fill.Title.Instance.Text = tbl10.Text
					fill.Title.Instance.Size = udim22(instance.AbsoluteSize.X, instance.AbsoluteSize.Y)
					fill.Frame.Instance.Size = udim2(1, 0, 1, 0)
					fill.Frame.Instance.Parent = instance
					fill.Frame
						:Tween(
							{ Size = udim2(0, 0, 1, 0) },
							TweenInfo.new(index.TweeningSpeed * 1.25, index.EasingStyle, Enum.EasingDirection.InOut)
						).Completed
						:Connect(function()
							if not fill.Frame.Instance.Parent then
								return
							end
							fill.Frame.Instance.Parent = index.Other.Instance
							table.insert(index.FillPool, fill)
						end)
					fn5(tbl10.Callback)
				end)
				tbl10.SetText = function(arg3)
					tbl10.Text = tostring(arg3)
					items.Title.Instance.Text = tbl10.Text
				end
				return setmetatable(tbl10, index)
			end
			index.AddInput = function(arg, arg2)
				arg2 = arg2 or {}
				local tbl10 = {
					Text = arg2.Text or arg2.Title or arg2.Name,
					Description = arg2.Description,
					Placeholder = arg2.Placeholder or arg2.PlaceHolder or "...",
					Default = arg2.Default or "",
					Flag = arg2.Flag or arg2.Text or index:NextFlag(),
					Callback = arg2.Callback or function() end,
					FocusLost = arg2.FocusLost or false,
					ClearTextOnFocus = arg2.ClearTextOnFocus == true,
					TextAccent = arg2.TextAccent ~= false,
					Numeric = arg2.Numeric == true,
					MaxLength = arg2.MaxLength,
					Warning = arg2.Warning or arg2.Risky,
					Danger = arg2.Danger,
					Premium = arg2.Premium == true,
					Paid = arg2.Paid == true,
					Type = "Textbox",
					Items = {},
					Focused = false,
					Tab = arg.Tab,
					Section = arg.Section,
				}
				tbl10.Dimmed = index:IsLocked(tbl10)
				local items = tbl10.Items
				local flag = false
				local str = ""
				tbl10.UpdateInput = function(arg3)
					if not flag then
						return
					end
					items.Input:Apply(
						{ TextColor3 = tbl10.Focused and tbl10.TextAccent and preset.Accent or preset.TextColor },
						arg3
					)
					items.Box.Stroke:Apply(
						{ Color = tbl10.Focused and preset.Accent or preset.Outline, Transparency = tbl10.Focused and 0.3 or 0.5 },
						arg3
					)
				end
				tbl10.Set = function(text)
					if type(text) ~= "string" and type(text) ~= "number" then
						return
					end
					text = tostring(text)
					if tbl10.Numeric then
						text = string.match(text, "^%-?%d*%.?%d*") or ""
					end
					if tbl10.MaxLength then
						text = string.sub(text, 1, tbl10.MaxLength)
					end
					Flags[tbl10.Flag]:Set(text)
					str = text
					tbl7.Texts[tbl10] = text
					tbl10.InputIgnore = true
					if flag then
						items.Input.Instance.Text = text
					end
					tbl10.InputIgnore = false
					if not tbl10.CallbackIgnore then
						fn5(tbl10.Callback, text, tbl10.Premium)
					end
				end
				tbl7.Row(
					arg,
					tbl10,
					[[Object ObjectLayout Row Info Title Description Right RightLayout Outline Box Input InputPadding InputGradient]],
					true,
					function()
						arg:CreateRow(tbl10, { Height = 20, Bottom = 6 })
						items.ObjectLayout.Instance.Padding = UDim.new(0, tbl10.Description and 7 or 5)
						items.Outline = index
							:Create("Frame", {
								Parent = items.Object.Instance,
								LayoutOrder = 2,
								Active = true,
								BackgroundColor3 = preset.OtherBackgrounds,
								Size = udim2(1, 0, 0, fn(28, 34)),
							})
							:Themify("OtherBackgrounds", "BackgroundColor3")
						items.Box = items.Outline:Box()
						items.Box.Stroke:Themify("Accent", "Color")
						items.Input = index
							:Create("TextBox", {
								Parent = items.Outline.Instance,
								ClearTextOnFocus = tbl10.ClearTextOnFocus,
								PlaceholderText = tbl10.Placeholder,
								PlaceholderColor3 = preset.Placeholder,
								Text = str,
								TextXAlignment = Enum.TextXAlignment.Left,
								TextEditable = not index:IsLocked(tbl10),
								BackgroundTransparency = 1,
								ClipsDescendants = true,
								Size = udim2(1, 0, 1, 0),
								RichText = false,
							})
							:Themify("Placeholder", "PlaceholderColor3")
							:Themify("Accent", "TextColor3")
						items.InputPadding = index:Create("UIPadding", {
							Parent = items.Input.Instance,
							PaddingBottom = UDim.new(0, 2),
							PaddingLeft = UDim.new(0, 8),
							PaddingRight = UDim.new(0, 8),
						})
						items.InputGradient = index:Create("UIGradient", { Parent = items.Input.Instance })
						table.insert(index.Marquees, {
							Label = items.Input.Instance,
							Padding = items.InputPadding.Instance,
							Gradient = items.InputGradient.Instance,
							Left = 8,
							Inset = 16,
							Paused = function()
								return tbl10.Focused
							end,
							Offset = 0,
							Overflow = 0,
							Direction = 1,
							Hold = 1,
						})
						flag = true
						items.Outline:OnClick(function()
							if index:IsLocked(tbl10) then
								index:PremiumBlocked(tbl10)
								return
							end
							items.Input.Instance:CaptureFocus()
						end)
						index:Connect(items.Input.Instance.Focused, function()
							if index:IsLocked(tbl10) then
								items.Input.Instance:ReleaseFocus()
								return
							end
							tbl10.Focused = true
							tbl10.UpdateInput()
						end)
						index:Connect(items.Input.Instance.FocusLost, function()
							if not tbl10.Focused then
								return
							end
							tbl10.Focused = false
							tbl10.UpdateInput()
							if tbl10.FocusLost then
								tbl10.Set(items.Input.Instance.Text)
							end
						end)
						items.Input:OnPropertyChange("Text", function()
							if not tbl10.InputIgnore and not tbl10.FocusLost and not index:IsLocked(tbl10) then
								tbl10.Set(items.Input.Instance.Text)
							end
						end)
						index:RegisterThemeRefresh(function()
							tbl10.UpdateInput(true)
						end)
						tbl10.UpdateInput(true)
					end
				)
				local obj = setmetatable(tbl10, index)
				tbl10.CallbackIgnore = true
				obj:SetupElement(tbl10.Default)
				tbl10.CallbackIgnore = false
				return obj
			end
			index.AddColorPicker = function(arg, arg2)
				arg2 = arg2 or {}
				local tbl10 = {
					Text = arg2.Text or arg2.Name or arg2.Title or (arg.Owner or arg).Text or "Color",
					Flag = arg2.Flag or arg2.Text or index:NextFlag(),
					Callback = arg2.Callback or function() end,
					Premium = arg2.Premium == true,
					Paid = arg2.Paid == true,
					Type = "Colorpicker",
					Color = arg2.Color or arg2.Default or Color3.new(1, 1, 1),
					Transparency = arg2.Transparency or 0,
					AlphaEnabled = arg2.Alpha ~= false,
					AnimationsEnabled = arg2.Animations ~= false,
					AnimationOptions = arg2.AnimationOptions or { "None", "Rainbow", "Breathing", "Rainbow + Fading" },
					Animation = arg2.Animation or "None",
					Items = {},
					Tab = arg.Tab,
					Section = arg.Section,
				}
				if type(arg2.Alpha) == "number" then
					tbl10.Transparency = 1 - arg2.Alpha
				end
				if not tbl10.AlphaEnabled then
					tbl10.Transparency = 0
				end
				local v3, v4, v5 = tbl10.Color:ToHSV()
				v3 %= 1
				local tbl11 = { h = v3, s = v4, v = v5 }
				local tbl12 = { h = v3, s = v4, v = v5 }
				local transparency = tbl10.Transparency
				local obj = setmetatable(tbl10, index)
				local items = tbl10.Items
				local flag = false
				local flag2 = false
				if not tbl7.HasRow(arg) then
					arg = arg:AddLabel({
						Text = tbl10.Text,
						Description = arg2.Description,
						Warning = arg2.Warning,
						Danger = arg2.Danger,
					})
				end
				tbl10.Owner = arg.Owner or arg
				local fn8 = function(arg3)
					tbl10.Color = Color3.fromHSV(tbl12.h, tbl12.s, tbl12.v)
					flag2 = true
					if flag then
						items.Swatch.Instance.BackgroundColor3 = tbl10.Color
						items.Swatch.Instance.BackgroundTransparency = tbl10.Transparency
					end
					Flags[tbl10.Flag]:Set({ Color = tbl10.Color, Transparency = transparency, Animation = tbl10.Animation })
					local colorpickerPopup = index.ColorpickerPopup
					if colorpickerPopup and colorpickerPopup.Open and colorpickerPopup.Owner == tbl10 then
						colorpickerPopup.Sync(arg3 or tbl10.Animation ~= "None")
					end
					fn5(tbl10.Callback, tbl10.Color, tbl10.Transparency, tbl10.Premium)
				end
				tbl10.GetHSV = function()
					return tbl12.h, tbl12.s, tbl12.v
				end
				tbl10.SetHSV = function(h, s, v6, transparency2)
					tbl11.h, tbl11.s, tbl11.v = h, s, v6
					tbl12.h, tbl12.s, tbl12.v = h, s, v6
					if tbl10.AlphaEnabled and transparency2 then
						tbl10.Transparency = transparency2
						transparency = transparency2
					end
					fn8(false)
				end
				tbl10.Fire = function() end
				tbl10.Animate = function(arg3)
					tbl12.h, tbl12.s, tbl12.v = tbl11.h, tbl11.s, tbl11.v
					tbl10.Transparency = transparency
					if tbl10.Animation == "Rainbow" or tbl10.Animation == "Rainbow + Fading" then
						tbl12.h = (arg3 * 0.25) % 1
					end
					if tbl10.Animation == "Breathing" or tbl10.Animation == "Rainbow + Fading" then
						tbl10.Transparency = transparency + (1 - transparency) * 0.85 * (1 - (math.sin(arg3 * 3) + 1) / 2)
					end
					fn8(true)
				end
				tbl10.SetAnimation = function(arg3)
					tbl10.Animation = table.find(tbl10.AnimationOptions, arg3) and arg3 or "None"
					local v6 = table.find(index.AnimatedColorpickers, tbl10)
					if tbl10.Animation ~= "None" and not v6 then
						table.insert(index.AnimatedColorpickers, tbl10)
					elseif tbl10.Animation == "None" and v6 then
						table.remove(index.AnimatedColorpickers, v6)
					end
					tbl12.h, tbl12.s, tbl12.v = tbl11.h, tbl11.s, tbl11.v
					tbl10.Transparency = transparency
					fn8(true)
				end
				tbl10.Set = function(arg3, arg4, arg5)
					if typeof(arg3) == "Color3" then
						tbl11.h, tbl11.s, tbl11.v = arg3:ToHSV()
						tbl11.h %= 1
						tbl12.h, tbl12.s, tbl12.v = tbl11.h, tbl11.s, tbl11.v
					end
					if tbl10.AlphaEnabled and type(arg4) == "number" then
						tbl10.Transparency = math.clamp(arg4, 0, 1)
						transparency = tbl10.Transparency
					end
					if arg5 ~= nil and tbl10.AnimationsEnabled then
						tbl10.SetAnimation(arg5)
						return
					end
					fn8(index.LoadingConfig)
				end
				tbl7.Attach(arg, tbl10, "Object Right Picker Checker Swatch", function()
					items.Object = arg.Items.Object
					items.Right = arg.Items.Right
					items.Picker = index:Create(
						"TextButton",
						{ Parent = items.Right.Instance, LayoutOrder = -1, BackgroundTransparency = 1, Size = udim22(20, 20) }
					)
					index:Create("UICorner", { Parent = items.Picker.Instance, CornerRadius = UDim.new(0, 5) })
					index:Create(
						"UIShadow",
						{ Parent = items.Picker.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					index
						:Create("UIStroke", {
							Parent = items.Picker.Instance,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							BorderOffset = UDim.new(0, -1),
							Color = preset.Outline,
							Transparency = 0.5,
							ZIndex = 2,
						})
						:Themify("Outline", "Color")
					items.Checker = index:Create("ImageLabel", {
						Parent = items.Picker.Instance,
						Visible = tbl10.AlphaEnabled,
						Image = tbl5.Checker,
						ResampleMode = Enum.ResamplerMode.Pixelated,
						ScaleType = Enum.ScaleType.Tile,
						TileSize = udim22(8, 8),
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 1, 0),
					})
					index:Create("UICorner", { Parent = items.Checker.Instance, CornerRadius = UDim.new(0, 5) })
					items.Swatch = index:Create(
						"Frame",
						{ Parent = items.Picker.Instance, BackgroundColor3 = tbl10.Color, Size = udim2(1, 0, 1, 0) }
					)
					index:Create("UICorner", { Parent = items.Swatch.Instance, CornerRadius = UDim.new(0, 5) })
					index:Create("UIGradient", { Parent = items.Swatch.Instance, Rotation = 90, Color = tbl6.Picker })
					flag = true
					if flag2 then
						items.Swatch.Instance.BackgroundTransparency = tbl10.Transparency
					end
					items.Picker:OnTap(function()
						if index:IsLocked(tbl10) then
							index:PremiumBlocked(tbl10)
							return
						end
						index:GetColorpickerPopup().Show(tbl10)
					end)
				end)
				obj:SetupElement(tbl10.Color)
				if tbl10.Animation ~= "None" and tbl10.AnimationsEnabled then
					tbl10.SetAnimation(tbl10.Animation)
				end
				return obj
			end
			index.CreateSelector = function(arg, arg2)
				local tbl10 = {}
				tbl10.Frame =
					index:Create("Frame", { Parent = arg.Instance, Visible = false, BackgroundTransparency = 1, ZIndex = 3 })
				index:Create("UICorner", { Parent = tbl10.Frame.Instance, CornerRadius = UDim.new(0, 4) })
				index
					:Create("UIStroke", {
						Parent = tbl10.Frame.Instance,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						BorderOffset = UDim.new(0, -1),
						Color = preset.Accent,
						Transparency = 0.2,
					})
					:Themify("Accent", "Color")
				index
					:Create(
						"UIShadow",
						{ Parent = tbl10.Frame.Instance, BlurRadius = UDim.new(0, 10), Color = preset.Accent, Transparency = 0.88 }
					)
					:Themify("Accent", "Color")
				tbl10.Move = function(target)
					local position = target and target.AbsolutePosition - arg2.AbsolutePosition
					local absoluteSize = target and target.AbsoluteSize
					if target == tbl10.Target and position == tbl10.Position and absoluteSize == tbl10.Size then
						return
					end
					local flag = target == tbl10.Target or tbl10.Target == nil
					tbl10.Target = target
					tbl10.Position = position
					tbl10.Size = absoluteSize
					tbl10.Frame.Instance.Visible = target ~= nil
					if target then
						tbl10.Frame:Apply(
							{ Position = udim22(position.X, position.Y), Size = udim22(absoluteSize.X, absoluteSize.Y) },
							flag
						)
					end
				end
				return tbl10
			end
			index.AddWinCounter = function(arg, arg2)
				arg2 = arg2 or {}
				local viewportSize = currentCamera.ViewportSize
				local width = arg2.Width or 236
				local tbl10 = { Wins = 0, Losses = 0, Streak = 0, BestStreak = 0, Columns = {}, Items = {} }
				local obj = setmetatable(tbl10, index)
				local items = tbl10.Items
				local fn8 = function(arg3, arg4, arg5)
					local Unselected = index
						:Create("TextLabel", {
							Parent = arg3.Instance,
							LayoutOrder = arg5,
							Text = arg4,
							TextSize = 14,
							TextColor3 = preset.Unselected,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
							RichText = false,
						})
						:Themify("Unselected", "TextColor3")
					index:Create("UIShadow", { Parent = Unselected.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
					return Unselected
				end
				local fn9 = function(arg3, arg4)
					local tween = index:Create("Frame", {
						Parent = arg3.Instance,
						LayoutOrder = arg4,
						BackgroundTransparency = 1,
						Size = udim22(width - 24, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIListLayout", {
						Parent = tween.Instance,
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					return tween
				end
				local fn10 = function(arg3, arg4, arg5, arg6)
					local tween = index:Create(
						"Frame",
						{
							Parent = arg3.Instance,
							LayoutOrder = arg5,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
						}
					)
					index:Create("UIListLayout", {
						Parent = tween.Instance,
						Padding = UDim.new(0, 5),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					fn8(tween, arg4, arg6 and 1 or 2)
					return tween:CreateRoller({ LayoutOrder = arg6 and 2 or 1, TextSize = 14, Text = "0", Shadow = true })
				end
				do
					local v3 = index:CreateHudPanel({
						Header = true,
						Position = arg2.Position or udim22(viewportSize.X - width - 16 - 20, math.floor(viewportSize.Y * 0.55)),
					})
					items.Holder = v3.Holder:Draggify(arg2.PositionFlag or "Win Counter Position", true, 20)
					v3.Holder.Instance.Parent = index.TopHUD.Instance
					items.Panel = v3.Panel
					items.Glow = index
						:Create(
							"UIShadow",
							{ Parent = items.Panel.Instance, BlurRadius = UDim.new(0, 18), Color = preset.Accent, Transparency = 1 }
						)
						:Themify("Accent", "Color")
					items.HeaderRow = fn9(v3.Header, 1)
					items.Title = index:Create("TextLabel", {
						Parent = items.HeaderRow.Instance,
						LayoutOrder = 1,
						Text = arg2.Text or arg2.Title or "Win Record",
						TextSize = 16,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.XY,
						RichText = false,
					})
					index:Create("UIShadow", { Parent = items.Title.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
					tbl10.StreakRoller = fn10(items.HeaderRow, "win streak", 2, false)
					items.Body = index:Create("Frame", {
						Parent = items.Panel.Instance,
						LayoutOrder = 3,
						BackgroundTransparency = 1,
						Size = udim22(width, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIPadding", {
						Parent = items.Body.Instance,
						PaddingBottom = UDim.new(0, 11),
						PaddingLeft = UDim.new(0, 12),
						PaddingRight = UDim.new(0, 12),
						PaddingTop = UDim.new(0, 12),
					})
					index:Create(
						"UIListLayout",
						{ Parent = items.Body.Instance, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.Numbers = index:Create("Frame", {
						Parent = items.Body.Instance,
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIListLayout", {
						Parent = items.Numbers.Instance,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					for k, v4 in { { "Wins", "Accent" }, { "Losses", "TextColor" }, { "Win Rate", "TextColor" } } do
						local tween = index:Create("Frame", {
							Parent = items.Numbers.Instance,
							LayoutOrder = k,
							BackgroundTransparency = 1,
							Size = udim2(1 / 3, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						index:Create("UIListLayout", {
							Parent = tween.Instance,
							Padding = UDim.new(0, 2),
							HorizontalAlignment = Enum.HorizontalAlignment.Center,
							SortOrder = Enum.SortOrder.LayoutOrder,
						})
						tbl10.Columns[v4[1]] = tween:CreateRoller({
							LayoutOrder = 1,
							TextSize = 26,
							Height = 28,
							Theme = v4[2],
							Text = k == 3 and "0%" or "0",
							Shadow = true,
						})
						fn8(tween, v4[1], 2)
					end
					items.Bar = index
						:Create(
							"Frame",
							{
								Parent = items.Body.Instance,
								LayoutOrder = 2,
								BackgroundColor3 = preset.Background,
								Size = udim2(1, 0, 0, 6),
							}
						)
						:Themify("Background", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.Bar.Instance, CornerRadius = UDim.new(0, 2) })
					index:Create("UIGradient", { Parent = items.Bar.Instance, Rotation = 90, Color = tbl6.Element })
					index:Create("UIShadow", { Parent = items.Bar.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
					items.BarFill = index
						:Create(
							"Frame",
							{ Parent = items.Bar.Instance, BackgroundColor3 = preset.Accent, Size = udim2(0, 0, 1, 0) }
						)
						:Themify("Accent", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.BarFill.Instance, CornerRadius = UDim.new(0, 2) })
					index:Create("UIGradient", { Parent = items.BarFill.Instance, Color = tbl6.Fill })
					index
						:Create(
							"UIShadow",
							{
								Parent = items.BarFill.Instance,
								BlurRadius = UDim.new(0, 10),
								Color = preset.Accent,
								Transparency = 0.85,
							}
						)
						:Themify("Accent", "Color")
					items.Footer = fn9(items.Body, 3)
					tbl10.PlayedRoller = fn10(items.Footer, "Played", 1, true)
					tbl10.BestRoller = fn10(items.Footer, "Best streak", 2, true)
				end
				local fn11 = function(arg3, arg4)
					local flag = arg3.Wins > tbl10.Wins
					tbl10.Wins = arg3.Wins
					tbl10.Losses = arg3.Losses
					tbl10.Streak = arg3.Streak
					tbl10.BestStreak = arg3.BestStreak
					local n3 = tbl10.Wins + tbl10.Losses
					local n4 = n3 > 0 and tbl10.Wins / n3 or 0
					tbl10.Columns.Wins.Set(tbl10.Wins, nil, arg4)
					tbl10.Columns.Losses.Set(tbl10.Losses, nil, arg4)
					tbl10.Columns["Win Rate"].Set(math.round(n4 * 100) .. "%", nil, arg4)
					tbl10.StreakRoller.Set(tbl10.Streak, nil, arg4)
					tbl10.PlayedRoller.Set(n3, nil, arg4)
					tbl10.BestRoller.Set(tbl10.BestStreak, nil, arg4)
					items.BarFill:Apply({ Size = udim2(n4, 0, 1, 0) }, arg4)
					if flag and not arg4 then
						items.Glow.Instance.Transparency = 0.35
						items.Glow:Tween({ Transparency = 1 }, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
					end
				end
				local fn12 = function(arg3, arg4)
					items.Holder:Fade(arg3 == true, arg4)
				end
				tbl10.SetStats = function(arg3, arg4)
					fn5(fn11, arg3, arg4)
				end
				tbl10.SetVisible = function(arg3, arg4)
					fn5(fn12, arg3, arg4)
				end
				tbl10.SetVisible(arg2.Visible == true, true)
				return obj
			end
			index.AddTargetHud = function(arg, arg2)
				arg2 = arg2 or {}
				local viewportSize = currentCamera.ViewportSize
				local tbl10 = {
					Health = 100,
					MaxHealth = 100,
					Dealt = 0,
					Taken = 0,
					Equipped = 1,
					MinWidth = arg2.Width or arg2.MinWidth or 330,
					MaxWidth = arg2.MaxWidth or 480,
					Weapons = {},
					Slots = {},
					Chips = {},
					Items = {},
				}
				tbl10.MaxWidth = math.max(tbl10.MaxWidth, tbl10.MinWidth)
				tbl10.Width = tbl10.MinWidth
				local obj = setmetatable(tbl10, index)
				local n3, n4, n5, n6 = 12, 34, 6, 4
				local items = tbl10.Items
				do
					local v3 = index:CreateHudPanel({
						KeepVisible = true,
						Position = udim22(math.floor(viewportSize.X / 2) - 185, viewportSize.Y - 250),
					})
					items.Holder = v3.Holder:Draggify("Target Hud Position", true, 20)
					v3.Holder.Instance.Parent = index.TopHUD.Instance
					items.Panel = v3.Panel
					items.Panel.Instance.AutomaticSize = Enum.AutomaticSize.Y
					items.Panel.Instance.Size = udim22(tbl10.Width, 0)
					index:Create("UIPadding", {
						Parent = items.Panel.Instance,
						PaddingBottom = UDim.new(0, n3),
						PaddingLeft = UDim.new(0, n3),
						PaddingRight = UDim.new(0, n3),
						PaddingTop = UDim.new(0, n3),
					})
					index:Create(
						"UIListLayout",
						{ Parent = items.Panel.Instance, Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.Measure = index:Create(
						"TextLabel",
						{
							Parent = items.Holder.Instance,
							Text = "",
							TextTransparency = 1,
							BackgroundTransparency = 1,
							Size = udim22(0, 0),
						}
					)
					items.MeasureName = index:Create("TextLabel", {
						Parent = items.Holder.Instance,
						Text = "",
						TextSize = 16,
						TextTransparency = 1,
						BackgroundTransparency = 1,
						Size = udim22(0, 0),
					})
					items.Identity = index:Create("Frame", {
						Parent = items.Panel.Instance,
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 46),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIListLayout", {
						Parent = items.Identity.Instance,
						Padding = UDim.new(0, 12),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					index:Create("UIPadding", { Parent = items.Identity.Instance, PaddingLeft = UDim.new(0, 3) })
					items.Reticle = index:Create(
						"Frame",
						{ Parent = items.Identity.Instance, LayoutOrder = 1, BackgroundTransparency = 1, Size = udim22(46, 46) }
					)
					items.Avatar = index
						:Create("ImageLabel", {
							Parent = items.Reticle.Instance,
							Image = "",
							AnchorPoint = vector2(0.5, 0.5),
							BackgroundColor3 = preset.OtherBackgrounds,
							Position = udim2(0.5, 0, 0.5, 0),
							Size = udim22(52, 52),
						})
						:Themify("OtherBackgrounds", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.Avatar.Instance, CornerRadius = UDim.new(0, 4) })
					index:Create(
						"UIShadow",
						{ Parent = items.Avatar.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					index:Create("UIGradient", { Parent = items.Avatar.Instance, Rotation = 90, Color = tbl6.Element })
					items.Text = index:Create("Frame", {
						Parent = items.Identity.Instance,
						LayoutOrder = 2,
						BackgroundTransparency = 1,
						Size = udim2(0, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIFlexItem", { Parent = items.Text.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create(
						"UIListLayout",
						{ Parent = items.Text.Instance, Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					index:Create("UIPadding", { Parent = items.Text.Instance, PaddingTop = UDim.new(0, -3) })
					items.Name = index:Create("TextLabel", {
						Parent = items.Text.Instance,
						LayoutOrder = 1,
						Text = "",
						TextSize = 16,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create(
						"UIPadding",
						{ Parent = items.Name.Instance, PaddingLeft = UDim.new(0, -1), PaddingTop = UDim.new(0, -2) }
					)
					index:Create("UIShadow", { Parent = items.Name.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
					items.ChipHolder = index:Create(
						"Frame",
						{ Parent = items.Text.Instance, LayoutOrder = 3, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 0) }
					)
					items.Health = index:Create("Frame", {
						Parent = items.Panel.Instance,
						LayoutOrder = 2,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create(
						"UIListLayout",
						{ Parent = items.Health.Instance, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.HealthRow = index:Create("Frame", {
						Parent = items.Health.Instance,
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIListLayout", {
						Parent = items.HealthRow.Instance,
						Padding = UDim.new(0, 6),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.HealthTitle = index
						:Create("TextLabel", {
							Parent = items.HealthRow.Instance,
							LayoutOrder = 1,
							Text = "Health",
							TextColor3 = preset.Unselected,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextTruncate = Enum.TextTruncate.AtEnd,
							BackgroundTransparency = 1,
							Size = udim2(0, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						:Themify("Unselected", "TextColor3")
					index:Create("UIFlexItem", { Parent = items.HealthTitle.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create(
						"UIShadow",
						{ Parent = items.HealthTitle.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					items.HealthValue = index:Create("Frame", {
						Parent = items.HealthRow.Instance,
						LayoutOrder = 2,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.X,
						Size = udim2(0, 0, 0, 15),
					})
					index:Create("UIListLayout", {
						Parent = items.HealthValue.Instance,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.HealthRoller = items.HealthValue:CreateRoller({ LayoutOrder = 1, Text = "100", Shadow = true })
					items.MaxHealth = index
						:Create("TextLabel", {
							Parent = items.HealthValue.Instance,
							LayoutOrder = 2,
							Text = " / 100",
							TextColor3 = preset.Unselected,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
							RichText = false,
						})
						:Themify("Unselected", "TextColor3")
					index:Create(
						"UIShadow",
						{ Parent = items.MaxHealth.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					items.HealthBar = index
						:Create(
							"Frame",
							{
								Parent = items.Health.Instance,
								LayoutOrder = 2,
								BackgroundColor3 = preset.Background,
								Size = udim2(1, 0, 0, 6),
							}
						)
						:Themify("Background", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.HealthBar.Instance, CornerRadius = UDim.new(0, 2) })
					index:Create("UIGradient", { Parent = items.HealthBar.Instance, Rotation = 90, Color = tbl6.Element })
					index:Create(
						"UIShadow",
						{ Parent = items.HealthBar.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					items.HealthFill = index
						:Create(
							"Frame",
							{ Parent = items.HealthBar.Instance, BackgroundColor3 = preset.Accent, Size = udim2(1, 0, 1, 0) }
						)
						:Themify("Accent", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.HealthFill.Instance, CornerRadius = UDim.new(0, 2) })
					index:Create("UIGradient", { Parent = items.HealthFill.Instance, Color = tbl6.Fill })
					index
						:Create(
							"UIShadow",
							{
								Parent = items.HealthFill.Instance,
								BlurRadius = UDim.new(0, 10),
								Color = preset.Accent,
								Transparency = 0.85,
							}
						)
						:Themify("Accent", "Color")
					items.Damage = index:Create("Frame", {
						Parent = items.Panel.Instance,
						LayoutOrder = 3,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create(
						"UIListLayout",
						{ Parent = items.Damage.Instance, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.DamageRow = index:Create("Frame", {
						Parent = items.Damage.Instance,
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIListLayout", {
						Parent = items.DamageRow.Instance,
						Padding = UDim.new(0, 6),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.Dealt = index
						:Create("TextLabel", {
							Parent = items.DamageRow.Instance,
							LayoutOrder = 1,
							Text = "",
							TextColor3 = preset.Unselected,
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
						})
						:Themify("Unselected", "TextColor3")
					items.Ratio = index
						:Create("TextLabel", {
							Parent = items.DamageRow.Instance,
							LayoutOrder = 2,
							Text = "",
							TextColor3 = preset.Unselected,
							BackgroundTransparency = 1,
							Size = udim2(0, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						:Themify("Unselected", "TextColor3")
					index:Create("UIFlexItem", { Parent = items.Ratio.Instance, FlexMode = Enum.UIFlexMode.Fill })
					items.Taken = index
						:Create("TextLabel", {
							Parent = items.DamageRow.Instance,
							LayoutOrder = 3,
							Text = "",
							TextColor3 = preset.Unselected,
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
						})
						:Themify("Unselected", "TextColor3")
					for k, v4 in { items.Dealt, items.Ratio, items.Taken } do
						index:Create("UIShadow", { Parent = v4.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
					end
					items.DamageBar = index:Create(
						"Frame",
						{ Parent = items.Damage.Instance, LayoutOrder = 2, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 6) }
					)
					index:Create("UIListLayout", {
						Parent = items.DamageBar.Instance,
						Padding = UDim.new(0, 3),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					items.DealtFill = index
						:Create(
							"Frame",
							{
								Parent = items.DamageBar.Instance,
								LayoutOrder = 1,
								BackgroundColor3 = preset.Accent,
								Size = udim2(0, 0, 1, 0),
							}
						)
						:Themify("Accent", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.DealtFill.Instance, CornerRadius = UDim.new(0, 2) })
					index:Create("UIGradient", { Parent = items.DealtFill.Instance, Color = tbl6.Fill })
					index
						:Create(
							"UIShadow",
							{
								Parent = items.DealtFill.Instance,
								BlurRadius = UDim.new(0, 10),
								Color = preset.Accent,
								Transparency = 0.85,
							}
						)
						:Themify("Accent", "Color")
					items.TakenFill = index
						:Create(
							"Frame",
							{
								Parent = items.DamageBar.Instance,
								LayoutOrder = 2,
								BackgroundColor3 = preset.Background,
								Size = udim2(0, 0, 1, 0),
							}
						)
						:Themify("Background", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.TakenFill.Instance, CornerRadius = UDim.new(0, 2) })
					index:Create("UIGradient", { Parent = items.TakenFill.Instance, Rotation = 90, Color = tbl6.Element })
					index:Create(
						"UIShadow",
						{ Parent = items.TakenFill.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					items.Loadout = index:Create(
						"Frame",
						{
							Parent = items.Panel.Instance,
							LayoutOrder = 4,
							Visible = false,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, n4),
						}
					)
				end
				local fn8 = function(arg3, arg4)
					local instance = arg4 and items.MeasureName.Instance or items.Measure.Instance
					instance.Text = index:Rich(arg3)
					return math.ceil(instance.TextBounds.X)
				end
				local fn9 = function()
					local tbl11 = {}
					tbl11.Frame = index
						:Create("Frame", {
							Parent = items.Loadout.Instance,
							BackgroundColor3 = preset.OtherBackgrounds,
							ClipsDescendants = true,
							Size = udim22(n4, n4),
						})
						:Themify("OtherBackgrounds", "BackgroundColor3")
					index:Create("UICorner", { Parent = tbl11.Frame.Instance, CornerRadius = UDim.new(0, 4) })
					index:Create("UIGradient", { Parent = tbl11.Frame.Instance, Rotation = 90, Color = tbl6.Element })
					index:Create("UIShadow", { Parent = tbl11.Frame.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
					tbl11.Stroke = index
						:Create(
							"UIStroke",
							{
								Parent = tbl11.Frame.Instance,
								BorderOffset = UDim.new(0, -1),
								Color = preset.Outline,
								Transparency = 0.5,
							}
						)
						:Themify("Outline", "Color")
						:Themify("Accent", "Color")
					tbl11.Glow = index
						:Create(
							"UIShadow",
							{ Parent = tbl11.Frame.Instance, BlurRadius = UDim.new(0, 14), Color = preset.Accent, Transparency = 1 }
						)
						:Themify("Accent", "Color")
					tbl11.Icon = index:Create("ImageLabel", {
						Parent = tbl11.Frame.Instance,
						Image = tbl5.Placeholder,
						ImageTransparency = 0.6,
						ScaleType = Enum.ScaleType.Fit,
						BackgroundTransparency = 1,
						Position = udim22(3, 3),
						Size = udim22(28, 28),
					})
					tbl11.Title = index:Create("TextLabel", {
						Parent = tbl11.Frame.Instance,
						Text = "",
						TextTransparency = 1,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						BackgroundTransparency = 1,
						Position = udim22(36, 8),
						Size = udim22(0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						RichText = false,
					})
					index:Create("UIShadow", { Parent = tbl11.Title.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
					tbl11.Ammo = index:Create("TextLabel", {
						Parent = tbl11.Frame.Instance,
						Text = "",
						TextTransparency = 1,
						AnchorPoint = vector2(1, 0),
						BackgroundTransparency = 1,
						Position = udim2(1, -10, 0, 9),
						AutomaticSize = Enum.AutomaticSize.XY,
					})
					index:Create("UIShadow", { Parent = tbl11.Ammo.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
					return tbl11
				end
				tbl10.GetNaturalWidth = function()
					local n7 = 0
					for k, v3 in tbl10.Chips do
						n7 += fn8(v3.Text) + 12 + (k > 1 and n6 or 0)
					end
					local n8 = 3 + 46 + 12 + math.max(fn8(items.Name.Instance.Text, true), n7)
					local n9 = fn8(items.HealthTitle.Instance.Text)
						+ 6
						+ math.ceil(items.HealthRoller.GetWidth())
						+ fn8(items.MaxHealth.Instance.Text)
					local n10 = fn8(index.RichLabels[items.Dealt.Instance])
						+ fn8(index.RichLabels[items.Ratio.Instance])
						+ fn8(index.RichLabels[items.Taken.Instance])
						+ 6 * 2
						+ 24
					local n11 = 0
					if #tbl10.Weapons > 0 then
						local n12 = 0
						for k, v3 in tbl10.Weapons do
							local v4 = tbl10.Slots[k]
							n12 = math.max(n12, 36 + fn8(v3.Name) + 12 + fn8(index.RichLabels[v4.Ammo.Instance]) + 10)
						end
						n11 = (#tbl10.Weapons - 1) * (n4 + n5) + n12
					end
					return math.max(n8, n9, n10, n11) + n3 * 2
				end
				tbl10.LayoutChips = function()
					local n7 = tbl10.Width - n3 * 2 - 3 - 46 - 12
					local n8, n9, n10 = 0, 0, 0
					for k, v3 in tbl10.Chips do
						local textBounds = v3.Title.Instance.TextBounds
						local n11 = math.ceil(textBounds.X) + 12
						local n12 = math.ceil(textBounds.Y) + 3
						if (n8 > 0) and (n8 + n11 > n7) then
							n8 = 0
							n9 += n10 + n6
							n10 = 0
						end
						v3.Instance.Position = udim22(n8, n9)
						n8 += n11 + n6
						n10 = math.max(n10, n12)
					end
					items.ChipHolder.Instance.Size = udim2(1, 0, 0, n9 + n10)
					items.ChipHolder.Instance.Visible = #tbl10.Chips > 0
				end
				local fn10 = function()
					return math.max(tbl10.Width - n3 * 2 - (#tbl10.Weapons - 1) * (n4 + n5), n4)
				end
				tbl10.LayoutText = function()
					local v3 = fn10()
					for k, v4 in tbl10.Slots do
						if tbl10.Weapons[k] then
							local v5 = math.ceil(v4.Title.Instance.TextBounds.Y)
							local v6 = math.ceil(v4.Ammo.Instance.TextBounds.Y)
							local v7 = fn8(index.RichLabels[v4.Ammo.Instance])
							v4.Title.Instance.Position = udim22(36, math.ceil((n4 - v5) / 2) - 1)
							v4.Title.Instance.Size = udim22(math.max(v3 - 36 - v7 - 22, 0), 0)
							v4.Ammo.Instance.Position = udim2(1, -10, 0, math.ceil((n4 - v6) / 2))
						end
					end
				end
				tbl10.Layout = function(arg3)
					local n7 = #tbl10.Weapons
					local v3 = fn10()
					local n8 = 0
					local tweenInfo = TweenInfo.new(index.TweeningSpeed * 0.5, index.EasingStyle, Enum.EasingDirection.Out)
					items.Loadout.Instance.Visible = n7 > 0
					tbl10.LayoutText()
					for k, v4 in tbl10.Slots do
						local v5 = tbl10.Weapons[k]
						local active = k == tbl10.Equipped
						local flag = v4.Active ~= active
						v4.Active = active
						v4.Frame.Instance.Visible = v5 ~= nil
						if not v5 then
							continue
						end
						local v6 = active and v3 or n4
						local tbl11 = {
							{ v4.Frame, { Position = udim22(n8, 0), Size = udim22(v6, n4) } },
							{
								v4.Stroke,
								{ Color = active and preset.Accent or preset.Outline, Transparency = active and 0.2 or 0.5 },
							},
							{ v4.Glow, { Transparency = active and 0.8 or 1 } },
							{ v4.Icon, { ImageTransparency = v5.Icon and 0 or (active and 0.4 or 0.6) } },
						}
						for k2, v7 in tbl11 do
							v7[1]:Apply(v7[2], arg3)
						end
						if arg3 then
							v4.Title.Instance.TextTransparency = active and 0 or 1
							v4.Ammo.Instance.TextTransparency = active and 0 or 1
						elseif flag then
							for k2, v7 in { v4.Title, v4.Ammo } do
								if v7.FadeTween then
									v7.FadeTween:Cancel()
								end
								v7.FadeTween = v7:Tween(
									{ TextTransparency = active and 0 or 1 },
									active
											and TweenInfo.new(
												index.TweeningSpeed,
												index.EasingStyle,
												Enum.EasingDirection.Out,
												0,
												false,
												index.TweeningSpeed * 0.25
											)
										or tweenInfo
								)
							end
						end
						n8 += v6 + n5
					end
				end
				tbl10.UpdateBars = function(arg3)
					local n7 = tbl10.Width - n3 * 2
					local n8 = tbl10.Dealt + tbl10.Taken
					local n9 = n7 - 3
					local v3 = math.round(n9 * (n8 > 0 and tbl10.Dealt / n8 or 0.5))
					items.HealthFill:Apply(
						{ Size = udim2(0, math.round(n7 * (tbl10.MaxHealth > 0 and tbl10.Health / tbl10.MaxHealth or 0)), 1, 0) },
						arg3
					)
					items.DealtFill:Apply({ Size = udim2(0, v3, 1, 0) }, arg3)
					items.TakenFill:Apply({ Size = udim2(0, n9 - v3, 1, 0) }, arg3)
				end
				local tbl11 = {}
				for k, v3 in items.Panel.Instance:GetDescendants() do
					if v3:IsA("UIListLayout") then
						table.insert(tbl11, v3)
					end
				end
				tbl10.RefreshLayouts = function()
					for k, v3 in tbl11 do
						local padding = v3.Padding
						v3.Padding = padding + UDim.new(0, 1)
						v3.Padding = padding
					end
				end
				local fn11 = function(arg3)
					local width = math.clamp(tbl10.GetNaturalWidth(), tbl10.MinWidth, tbl10.MaxWidth)
					local flag = width ~= tbl10.Width
					if flag then
						tbl10.Width = width
						items.Panel:Apply({ Size = udim22(width, 0) }, arg3)
					end
					items.HealthValue.Instance.Size =
						udim2(0, 0, 0, math.max(math.ceil(items.MaxHealth.Instance.TextBounds.Y), 1))
					tbl10.LayoutChips()
					if flag or arg3 then
						tbl10.UpdateBars(arg3)
						tbl10.Layout(arg3)
					else
						tbl10.LayoutText()
					end
					tbl10.RefreshLayouts()
				end
				tbl10.Fit = function(arg3)
					fn11(arg3)
					if tbl10.RefitQueued then
						return
					end
					tbl10.RefitQueued = true
					task.spawn(function()
						Services.RunService.RenderStepped:Wait()
						tbl10.RefitQueued = false
						fn11()
					end)
				end
				tbl10.SetWidth = function(minWidth, arg3)
					tbl10.MinWidth = minWidth or tbl10.MinWidth
					tbl10.MaxWidth = math.max(arg3 or tbl10.MaxWidth, tbl10.MinWidth)
					tbl10.Fit()
				end
				tbl10.SetWeapons = function(arg3)
					tbl10.Weapons = {}
					for k, v3 in arg3 or {} do
						if type(v3) == "string" then
							v3 = { Name = v3 }
						end
						tbl10.Weapons[k] =
							{ Name = v3.Name or v3.Text or "Weapon", Icon = v3.Icon, Ammo = v3.Ammo, MaxAmmo = v3.MaxAmmo }
						local v4 = tbl10.Slots[k] or fn9()
						tbl10.Slots[k] = v4
						v4.Icon.Instance.Image = v3.Icon or tbl5.Placeholder
						v4.Title.Instance.Text = tbl10.Weapons[k].Name
						index:SetRich(
							v4.Ammo,
							v3.Ammo and (tostring(v3.Ammo) .. (v3.MaxAmmo and " <dim>/ " .. tostring(v3.MaxAmmo) .. "</dim>" or ""))
								or ""
						)
					end
					tbl10.Equipped = math.clamp(tbl10.Equipped, 1, math.max(#tbl10.Weapons, 1))
					tbl10.Fit(true)
				end
				tbl10.EquipWeapon = function(equipped)
					equipped = math.clamp(equipped, 1, math.max(#tbl10.Weapons, 1))
					if equipped == tbl10.Equipped then
						return
					end
					tbl10.Equipped = equipped
					tbl10.Layout(false)
				end
				tbl10.SetAmmo = function(ammo, maxAmmo, arg3)
					arg3 = arg3 or tbl10.Equipped
					local v3 = tbl10.Weapons[arg3]
					local v4 = tbl10.Slots[arg3]
					if not (v3 and v4) then
						return
					end
					v3.Ammo = ammo
					v3.MaxAmmo = maxAmmo or v3.MaxAmmo
					index:SetRich(
						v4.Ammo,
						tostring(ammo) .. (v3.MaxAmmo and " <dim>/ " .. tostring(v3.MaxAmmo) .. "</dim>" or "")
					)
					tbl10.Fit()
				end
				tbl10.ChangeHealth = function(arg3, maxHealth)
					tbl10.MaxHealth = maxHealth or tbl10.MaxHealth
					tbl10.Health = math.clamp(arg3, 0, tbl10.MaxHealth)
					items.HealthRoller.Set(tostring(math.round(tbl10.Health)))
					items.MaxHealth.Instance.Text = " / " .. tostring(math.round(tbl10.MaxHealth))
					tbl10.UpdateBars()
					tbl10.Fit()
				end
				tbl10.SetDamage = function(dealt, taken)
					tbl10.Dealt = dealt or tbl10.Dealt
					tbl10.Taken = taken or tbl10.Taken
					index:SetRich(items.Dealt, "<accent>" .. math.round(tbl10.Dealt) .. "</accent> dealt")
					index:SetRich(
						items.Ratio,
						"ratio <text>"
							.. string.format("%.2f", tbl10.Taken > 0 and tbl10.Dealt / tbl10.Taken or tbl10.Dealt)
							.. "</text>"
					)
					index:SetRich(items.Taken, "taken <text>" .. math.round(tbl10.Taken) .. "</text>")
					tbl10.UpdateBars()
					tbl10.Fit()
				end
				tbl10.AddDamage = function(arg3)
					tbl10.SetDamage(tbl10.Dealt + arg3, tbl10.Taken)
				end
				tbl10.TakeDamage = function(arg3)
					tbl10.SetDamage(tbl10.Dealt, tbl10.Taken + arg3)
				end
				tbl10.SetTarget = function(arg3)
					arg3 = arg3 or {}
					if arg3.Name then
						items.Name.Instance.Text = tostring(arg3.Name)
					end
					local picture = arg3.Picture
						or (arg3.UserId and "rbxthumb://type=AvatarHeadShot&id=" .. tostring(arg3.UserId) .. "&w=150&h=150")
					if picture and picture ~= items.Avatar.Instance.Image then
						items.Avatar.Instance.ImageTransparency = 1
						items.Avatar.Instance.Image = picture
						items.Avatar:Apply({ ImageTransparency = 0 })
					end
					if arg3.Chips then
						for k, v3 in tbl10.Chips do
							v3.Instance:Destroy()
						end
						tbl10.Chips = {}
						for k, v3 in arg3.Chips do
							local v4 = items.ChipHolder:CreateChip(v3)
							v4.Text = v3
							v4.Instance.LayoutOrder = k
							tbl10.Chips[k] = v4
						end
					end
					tbl10.Fit()
				end
				tbl10.SetName = function(arg3)
					tbl10.SetTarget({ Name = arg3 })
				end
				tbl10.AddChip = function(text)
					text = tostring(text)
					local v3 = items.ChipHolder:CreateChip(text)
					v3.Text = text
					v3.Instance.LayoutOrder = #tbl10.Chips + 1
					table.insert(tbl10.Chips, v3)
					tbl10.Fit()
					return v3
				end
				tbl10.RemoveChip = function(arg3)
					if type(arg3) ~= "number" then
						for k, v3 in tbl10.Chips do
							if v3.Text == tostring(arg3) then
								arg3 = k
								break
							end
						end
					end
					local flag = type(arg3) == "number" and tbl10.Chips[arg3]
					if not flag then
						return
					end
					table.remove(tbl10.Chips, arg3)
					flag.Instance:Destroy()
					for k, v3 in tbl10.Chips do
						v3.Instance.LayoutOrder = k
					end
					tbl10.Fit()
				end
				tbl10.ClearChips = function()
					tbl10.SetTarget({ Chips = {} })
				end
				tbl10.AddTag = tbl10.AddChip
				tbl10.RemoveTag = tbl10.RemoveChip
				tbl10.ClearTags = tbl10.ClearChips
				tbl10.SetWeaponName = function(arg3, arg4)
					arg4 = arg4 or tbl10.Equipped
					local v3 = tbl10.Weapons[arg4]
					local v4 = tbl10.Slots[arg4]
					if not (v3 and v4) then
						return
					end
					v3.Name = tostring(arg3)
					v4.Title.Instance.Text = v3.Name
					tbl10.Fit()
				end
				tbl10.SetVisible = function(arg3)
					items.Holder:Fade(arg3 == true)
				end
				index:OnFontChanged(function()
					Services.RunService.RenderStepped:Wait()
					tbl10.Fit(true)
				end)
				tbl10.SetTarget({
					Name = arg2.Name or "Target",
					UserId = arg2.UserId,
					Picture = arg2.Picture,
					Chips = arg2.Chips,
				})
				tbl10.ChangeHealth(arg2.Health or 100, arg2.MaxHealth or 100)
				tbl10.SetDamage(arg2.Dealt or 0, arg2.Taken or 0)
				tbl10.SetWeapons(arg2.Weapons or {})
				tbl10.Equipped = arg2.Equipped or 1
				tbl10.Fit(true)
				tbl10.SetVisible(arg2.Visible ~= false)
				task.spawn(function()
					Services.RunService.RenderStepped:Wait()
					tbl10.Fit(true)
				end)
				return obj
			end
			index.AddCosmeticChanger = function(arg, arg2)
				arg2 = arg2 or {}
				local viewportSize = currentCamera.ViewportSize
				local tbl10 = {
					Text = arg2.Title or arg2.Text or arg2.Name or "Cosmetic Changer",
					Flag = arg2.Flag or index:NextFlag(),
					Categories = arg2.Categories or { "Skin" },
					Cosmetics = arg2.Cosmetics or {},
					Callback = arg2.Callback or function() end,
					Size = arg2.Size or udim22(440, 626),
					CardSize = arg2.CardSize or 92,
					Open = false,
					WeaponQuery = "",
					CosmeticQuery = "",
					Weapons = {},
					Lookup = {},
					Tabs = {},
					Listeners = {},
					Names = setmetatable({}, { __mode = "k" }),
					Items = {},
				}
				tbl10.Size = udim22(
					math.max(math.min(tbl10.Size.X.Offset, math.floor(viewportSize.X) - 40), 300),
					math.max(math.min(tbl10.Size.Y.Offset, math.floor(viewportSize.Y) - y - 40), 300)
				)
				tbl10.Category = tbl10.Categories[1]
				local obj = setmetatable(tbl10, index)
				local instance = index.CurrentWindow.Items.Menu.Instance
				local n3 = 6
				local items = tbl10.Items
				do
					items.Holder = index
						:Create("Frame", {
							Parent = index.MenuGroup.Instance,
							Visible = false,
							BackgroundTransparency = 1,
							Position = udim22(
								math.clamp(
									instance.Position.X.Offset + instance.Size.X.Offset + 16,
									0,
									math.max(0, viewportSize.X - tbl10.Size.X.Offset)
								),
								math.clamp(instance.Position.Y.Offset, 0, math.max(0, viewportSize.Y - tbl10.Size.Y.Offset))
							),
							Size = tbl10.Size,
							ZIndex = 5,
						})
						:Draggify(tbl10.Flag .. " Position", true)
					if not mobile then
						items.Holder:Resizify(tbl10.Flag .. " Position", udim22(380, 420))
					end
					items.Clip = index:Create("Frame", {
						Parent = items.Holder.Instance,
						BackgroundTransparency = 1,
						ClipsDescendants = true,
						Position = udim22(-20, -20),
						Size = udim2(1, 40, 0, 0),
						ZIndex = 5,
					})
					items.Changer = index
						:Create("Frame", {
							Parent = items.Clip.Instance,
							BackgroundColor3 = preset.Background,
							Position = udim22(20, 20),
							Size = tbl10.Size,
							ZIndex = 5,
						})
						:Themify("Background", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.Changer.Instance, CornerRadius = UDim.new(0, 6) })
					index:Create(
						"UIShadow",
						{ Parent = items.Changer.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.82 }
					)
					index:Create("UIPadding", {
						Parent = items.Changer.Instance,
						PaddingBottom = UDim.new(0, 10),
						PaddingLeft = UDim.new(0, 10),
						PaddingRight = UDim.new(0, 10),
						PaddingTop = UDim.new(0, 10),
					})
					index:Create(
						"UIListLayout",
						{ Parent = items.Changer.Instance, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.Topbar = index:Create(
						"Frame",
						{ Parent = items.Changer.Instance, LayoutOrder = 1, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 20) }
					)
					index:Create("UIListLayout", {
						Parent = items.Topbar.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.Logo = index
						:Create("ImageLabel", {
							Parent = items.Topbar.Instance,
							LayoutOrder = 1,
							Image = index.CurrentWindow.Logo,
							BackgroundTransparency = 1,
							Size = udim22(18, 18),
						})
						:ApplyLogo(index.CurrentWindow.Logo)
					index
						:Create(
							"UIShadow",
							{ Parent = items.Logo.Instance, BlurRadius = UDim.new(0, 20), Color = preset.Accent, Transparency = 0.93 }
						)
						:Themify("Accent", "Color")
					items.Title = index:Create("TextLabel", {
						Parent = items.Topbar.Instance,
						LayoutOrder = 2,
						Text = tbl10.Text,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						BackgroundTransparency = 1,
						Size = udim2(0, 0, 1, 0),
					})
					index:Create("UIPadding", { Parent = items.Title.Instance, PaddingBottom = UDim.new(0, 2) })
					index:Create("UIFlexItem", { Parent = items.Title.Instance, FlexMode = Enum.UIFlexMode.Fill })
					items.Close = index:Create(
						"TextButton",
						{ Parent = items.Topbar.Instance, LayoutOrder = 3, BackgroundTransparency = 1, Size = udim2(0, 9, 1, 0) }
					)
					items.CloseIcon = index
						:Create("ImageLabel", {
							Parent = items.Close.Instance,
							Image = tbl5.Close,
							ImageColor3 = preset.Unselected,
							AnchorPoint = vector2(0.5, 0.5),
							BackgroundTransparency = 1,
							Position = udim2(0.5, 0, 0.5, 0),
							Size = udim22(9, 9),
						})
						:Themify("Unselected", "ImageColor3")
						:Themify("TextColor", "ImageColor3")
					local v3 = items.Changer:SearchBox({
						LayoutOrder = 2,
						Background = "SectionBackground",
						Placeholder = "Search weapons...",
						Callback = function(arg3)
							tbl10.WeaponQuery = string.lower(arg3)
							tbl10.UpdateVisuals()
						end,
					})
					items.WeaponSearch = v3.Search
					items.Weapons = index
						:Create("Frame", {
							Parent = items.Changer.Instance,
							LayoutOrder = 3,
							BackgroundColor3 = preset.SectionBackground,
							Size = udim2(1, 0, 0, 158),
						})
						:Themify("SectionBackground", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.Weapons.Instance, CornerRadius = UDim.new(0, 4) })
					index:Create(
						"UIShadow",
						{ Parent = items.Weapons.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					index:Create("UIPadding", {
						Parent = items.Weapons.Instance,
						PaddingBottom = UDim.new(0, 8),
						PaddingLeft = UDim.new(0, 8),
						PaddingRight = UDim.new(0, 8),
						PaddingTop = UDim.new(0, 8),
					})
					items.Tabs = index:Create(
						"Frame",
						{ Parent = items.Changer.Instance, LayoutOrder = 4, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 34) }
					)
					index:Create("UIListLayout", {
						Parent = items.Tabs.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.TabHolder = index:Create("Frame", {
						Parent = items.Tabs.Instance,
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.X,
						Size = udim2(0, 0, 1, 0),
					})
					items.TabIndicator = index
						:Create("Frame", {
							Parent = items.TabHolder.Instance,
							BackgroundColor3 = preset.SectionBackground,
							ClipsDescendants = true,
							Size = udim2(0, 0, 1, 0),
						})
						:Themify("SectionBackground", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.TabIndicator.Instance, CornerRadius = UDim.new(0, 4) })
					index:Create(
						"UIShadow",
						{ Parent = items.TabIndicator.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.82 }
					)
					index:Create("UIGradient", { Parent = items.TabIndicator.Instance, Rotation = 90, Color = tbl6.Button })
					items.TabAccent = index
						:Create("Frame", {
							Parent = items.TabIndicator.Instance,
							BackgroundColor3 = preset.Accent,
							Position = udim22(12, -3),
							Size = udim2(1, -24, 0, 6),
						})
						:Themify("Accent", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.TabAccent.Instance, CornerRadius = UDim.new(0, 2) })
					index
						:Create(
							"UIShadow",
							{
								Parent = items.TabAccent.Instance,
								BlurRadius = UDim.new(0, 10),
								Color = preset.Accent,
								Transparency = 0.85,
							}
						)
						:Themify("Accent", "Color")
					index:Create("UIGradient", { Parent = items.TabAccent.Instance, Color = tbl6.Page })
					items.TabButtons = index:Create("Frame", {
						Parent = items.TabHolder.Instance,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.X,
						Size = udim2(0, 0, 1, 0),
						ZIndex = 2,
					})
					items.TabLayout = index:Create("UIListLayout", {
						Parent = items.TabButtons.Instance,
						Padding = UDim.new(0, 4),
						VerticalFlex = Enum.UIFlexAlignment.Fill,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					for k, v4 in tbl10.Categories do
						local tbl11 = {}
						tbl11.Button = index:Create("TextButton", {
							Parent = items.TabButtons.Instance,
							LayoutOrder = k,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.X,
							Size = udim2(0, 0, 1, 0),
						})
						index:Create(
							"UIPadding",
							{ Parent = tbl11.Button.Instance, PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }
						)
						tbl11.Title = index
							:Create("TextLabel", {
								Parent = tbl11.Button.Instance,
								Text = v4,
								TextColor3 = preset.Unselected,
								TextXAlignment = Enum.TextXAlignment.Left,
								BackgroundTransparency = 1,
								AutomaticSize = Enum.AutomaticSize.X,
								Size = udim2(0, 0, 1, 0),
								RichText = false,
							})
							:Themify("Unselected", "TextColor3")
							:Themify("TextColor", "TextColor3")
						tbl11.Button:OnClick(function()
							tbl10.SetCategory(v4)
						end)
						tbl10.Tabs[v4] = tbl11
					end
					items.Randomize = index
						:Create(
							"TextButton",
							{
								Parent = items.Tabs.Instance,
								LayoutOrder = 2,
								BackgroundColor3 = preset.OtherBackgrounds,
								Size = udim2(0, 0, 0, 30),
							}
						)
						:Themify("OtherBackgrounds", "BackgroundColor3")
					index:Create("UIFlexItem", { Parent = items.Randomize.Instance, FlexMode = Enum.UIFlexMode.Fill })
					items.Randomize:Box()
					index:Create("UIPadding", {
						Parent = index:Create(
							"TextLabel",
							{
								Parent = items.Randomize.Instance,
								Text = "Randomize",
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 1, 0),
							}
						).Instance,
						PaddingBottom = UDim.new(0, 2),
					})
					items.Cosmetics = index
						:Create("Frame", {
							Parent = items.Changer.Instance,
							LayoutOrder = 5,
							BackgroundColor3 = preset.SectionBackground,
							Size = udim2(1, 0, 0, 0),
						})
						:Themify("SectionBackground", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.Cosmetics.Instance, CornerRadius = UDim.new(0, 4) })
					index:Create(
						"UIShadow",
						{ Parent = items.Cosmetics.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					index:Create("UIPadding", {
						Parent = items.Cosmetics.Instance,
						PaddingBottom = UDim.new(0, 8),
						PaddingLeft = UDim.new(0, 8),
						PaddingRight = UDim.new(0, 8),
						PaddingTop = UDim.new(0, 8),
					})
					index:Create("UIFlexItem", { Parent = items.Cosmetics.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create(
						"UIListLayout",
						{ Parent = items.Cosmetics.Instance, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					local v4 = items.Cosmetics:SearchBox({
						LayoutOrder = 1,
						Background = "Background",
						Size = udim2(1, 0, 0, 30),
						Placeholder = "Search " .. string.lower(tbl10.Category) .. "s...",
						Callback = function(arg3)
							tbl10.CosmeticQuery = string.lower(arg3)
							tbl10.UpdateVisuals()
						end,
					})
					items.CosmeticInput = v4.Input
					items.CosmeticArea = index:Create(
						"Frame",
						{ Parent = items.Cosmetics.Instance, LayoutOrder = 2, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 0) }
					)
					index:Create("UIFlexItem", { Parent = items.CosmeticArea.Instance, FlexMode = Enum.UIFlexMode.Fill })
					items.Buttons = index:Create(
						"Frame",
						{ Parent = items.Changer.Instance, LayoutOrder = 6, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 30) }
					)
				end
				local fn8 = function(arg3, arg4)
					local tbl11 = {
						Entries = {},
						Cards = {},
						Free = {},
						Columns = 1,
						CellWidth = tbl10.CardSize,
						CellHeight = tbl10.CardSize,
					}
					tbl11.Scroll = index:Create("ScrollingFrame", {
						Parent = arg3.Instance,
						Active = true,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 1, 0),
						CanvasSize = udim2(0, 0, 0, 0),
						ScrollBarThickness = 0,
						ScrollingDirection = Enum.ScrollingDirection.Y,
						ElasticBehavior = Enum.ElasticBehavior.Never,
						TopImage = tbl5.Scroll,
						MidImage = tbl5.Scroll,
						BottomImage = tbl5.Scroll,
					})
					tbl11.Holder = index:Create(
						"Frame",
						{ Parent = tbl11.Scroll.Instance, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 0) }
					)
					tbl11.Selector = index:Create(
						"Frame",
						{ Parent = tbl11.Holder.Instance, Visible = false, BackgroundTransparency = 1, ZIndex = 3 }
					)
					index:Create("UICorner", { Parent = tbl11.Selector.Instance, CornerRadius = UDim.new(0, 4) })
					index
						:Create("UIStroke", {
							Parent = tbl11.Selector.Instance,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							BorderOffset = UDim.new(0, -1),
							Color = preset.Accent,
							Transparency = 0.2,
						})
						:Themify("Accent", "Color")
					index
						:Create(
							"UIShadow",
							{
								Parent = tbl11.Selector.Instance,
								BlurRadius = UDim.new(0, 10),
								Color = preset.Accent,
								Transparency = 0.88,
							}
						)
						:Themify("Accent", "Color")
					tbl11.Hint = index
						:Create("TextLabel", {
							Parent = arg3.Instance,
							Visible = false,
							Text = arg4 or "",
							TextColor3 = preset.Unselected,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 1, 0),
						})
						:Themify("Unselected", "TextColor3")
					local fn9 = function()
						local tbl12 = { Hovered = false }
						tbl12.Frame = index
							:Create(
								"TextButton",
								{ Parent = tbl11.Holder.Instance, Visible = false, BackgroundColor3 = preset.OtherBackgrounds }
							)
							:Themify("OtherBackgrounds", "BackgroundColor3")
						index:Create("UICorner", { Parent = tbl12.Frame.Instance, CornerRadius = UDim.new(0, 4) })
						index:Create("UIGradient", { Parent = tbl12.Frame.Instance, Rotation = 90, Color = tbl6.Element })
						index:Create(
							"UIShadow",
							{ Parent = tbl12.Frame.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
						)
						index
							:Create("UIStroke", {
								Parent = tbl12.Frame.Instance,
								ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
								BorderOffset = UDim.new(0, -1),
								Color = preset.Outline,
								Transparency = 0.5,
							})
							:Themify("Outline", "Color")
						tbl12.Icon = index:Create("ImageLabel", {
							Parent = tbl12.Frame.Instance,
							Image = tbl5.Placeholder,
							ImageTransparency = 0.6,
							ScaleType = Enum.ScaleType.Fit,
							BackgroundTransparency = 1,
						})
						tbl12.Title = index
							:Create("TextLabel", {
								Parent = tbl12.Frame.Instance,
								Text = "",
								TextSize = 13,
								TextColor3 = preset.Unselected,
								TextTruncate = Enum.TextTruncate.AtEnd,
								AnchorPoint = vector2(0, 1),
								BackgroundTransparency = 1,
								Position = udim2(0, 0, 1, 0),
								Size = udim2(1, 0, 0, 24),
								RichText = false,
							})
							:Themify("Unselected", "TextColor3")
							:Themify("TextColor", "TextColor3")
						index:Create("UIPadding", {
							Parent = tbl12.Title.Instance,
							PaddingBottom = UDim.new(0, 5),
							PaddingLeft = UDim.new(0, 6),
							PaddingRight = UDim.new(0, 6),
						})
						tbl12.Update = function(arg5)
							local flag = tbl12.Entry ~= nil and tbl12.Entry == tbl11.Selected
							tbl12.Title:Apply(
								{ TextColor3 = (flag or tbl12.Hovered) and preset.TextColor or preset.Unselected },
								arg5
							)
						end
						tbl12.Bind = function(entry)
							tbl12.Entry = entry
							tbl12.Title.Instance.Text = entry.Name
							tbl12.Icon.Instance.Image = entry.Icon or tbl5.Placeholder
							tbl12.Icon.Instance.ImageTransparency = entry.Icon and 0 or 0.6
							tbl12.Frame.Instance.Visible = true
							tbl12.Update(true)
						end
						tbl12.Frame:OnHover(function()
							tbl12.Hovered = true
							tbl12.Update()
						end, function()
							tbl12.Hovered = false
							tbl12.Update()
						end)
						tbl12.Frame:OnClick(function()
							if tbl12.Entry and tbl11.OnClick and tbl11.Scroll:IsPointInside(index:GetMousePosition()) then
								tbl11.OnClick(tbl12.Entry)
							end
						end)
						return tbl12
					end
					tbl11.Release = function(arg5)
						local v3 = tbl11.Cards[arg5]
						if v3 then
							tbl11.Cards[arg5] = nil
							v3.Entry = nil
							v3.Hovered = false
							v3.Frame.Instance.Visible = false
							table.insert(tbl11.Free, v3)
						end
					end
					tbl11.Measure = function()
						local instance2 = tbl11.Scroll.Instance
						local n4 = #tbl11.Entries
						local n5 = math.floor(instance2.AbsoluteSize.Y)
						local n6, columns, cellWidth, v3, n7
						for k, v4 in { 0, 11 } do
							n6 = math.floor(instance2.AbsoluteSize.X) - 2 - v4
							columns = math.max(1, math.floor((n6 + n3) / (tbl10.CardSize + n3)))
							cellWidth = math.max(math.floor((n6 - (columns - 1) * n3) / columns), 1)
							v3 = math.ceil(n4 / columns)
							n7 = v3 > 0 and v3 * (cellWidth + n3) - n3 + 2 or 0
							if n7 <= n5 then
								break
							end
						end
						local flag = columns ~= tbl11.Columns or cellWidth ~= tbl11.CellWidth
						tbl11.Columns, tbl11.CellWidth, tbl11.CellHeight = columns, cellWidth, cellWidth
						tbl11.Holder.Instance.Size = udim2(1, 0, 0, n7)
						instance2.CanvasSize = udim2(0, 0, 0, n7)
						instance2.ScrollBarThickness = n7 > n5 and 3 or 0
						if flag then
							for k in table.clone(tbl11.Cards) do
								tbl11.Release(k)
							end
						end
					end
					tbl11.PositionOf = function(arg5)
						local n4 = (arg5 - 1) % tbl11.Columns
						local n5 = math.floor((arg5 - 1) / tbl11.Columns)
						return 1 + n4 * (tbl11.CellWidth + n3), 1 + n5 * (tbl11.CellHeight + n3)
					end
					tbl11.Render = function(arg5)
						if not tbl10.Open then
							return
						end
						local instance2 = tbl11.Scroll.Instance
						local n4 = tbl11.CellHeight + n3
						local y2 = instance2.CanvasPosition.Y
						local n5 = math.max(math.floor(y2 / n4) - 1, 0) * tbl11.Columns + 1
						local n6 = math.min((math.floor((y2 + instance2.AbsoluteSize.Y) / n4) + 2) * tbl11.Columns, #tbl11.Entries)
						local n7 = math.max(math.min(tbl11.CellWidth - 24, tbl11.CellHeight - 38), 16)
						for k, card in table.clone(tbl11.Cards) do
							if (k < n5) or (k > n6) or tbl11.Entries[k] ~= card.Entry then
								tbl11.Release(k)
							end
						end
						for i = n5, n6 do
							local v3 = tbl11.Entries[i]
							local v4 = tbl11.Cards[i]
							if not v4 then
								v4 = table.remove(tbl11.Free) or fn9()
								tbl11.Cards[i] = v4
								v4.Bind(v3)
							end
							local v5, v6 = tbl11.PositionOf(i)
							v4.Frame.Instance.Position = udim22(v5, v6)
							v4.Frame.Instance.Size = udim22(tbl11.CellWidth, tbl11.CellHeight)
							v4.Icon.Instance.Position = udim22(math.floor((tbl11.CellWidth - n7) / 2), 8)
							v4.Icon.Instance.Size = udim22(n7, n7)
						end
						local selected = tbl11.Selected and table.find(tbl11.Entries, tbl11.Selected)
						tbl11.Selector.Instance.Visible = selected ~= nil
						if selected then
							local v3, v4 = tbl11.PositionOf(selected)
							tbl11.Selector:Apply(
								{ Position = udim22(v3, v4), Size = udim22(tbl11.CellWidth, tbl11.CellHeight) },
								arg5 or not tbl11.SelectorShown
							)
						end
						tbl11.SelectorShown = selected ~= nil
					end
					tbl11.SetEntries = function(entries, selected, arg5)
						tbl11.Entries = entries
						tbl11.Selected = selected
						tbl11.Hint.Instance.Visible = #entries == 0 and tbl11.Hint.Instance.Text ~= ""
						if arg5 then
							tbl11.Scroll.Instance.CanvasPosition = Vector2.zero
							tbl11.SelectorShown = false
						end
						tbl11.Measure()
						tbl11.Render(arg5)
						for k, v3 in tbl11.Cards do
							v3.Update()
						end
					end
					tbl11.Scroll:OnPropertyChange("CanvasPosition", function()
						tbl11.Render(true)
					end)
					tbl11.Scroll:OnPropertyChange("AbsoluteSize", function()
						tbl11.Measure()
						tbl11.Render(true)
					end)
					return tbl11
				end
				items.WeaponGrid = fn8(items.Weapons, "No weapons")
				items.CosmeticGrid = fn8(items.CosmeticArea, "Select a weapon")
				items.Holder:OnPropertyChange("AbsoluteSize", function()
					local absoluteSize = items.Holder.Instance.AbsoluteSize
					items.Changer.Instance.Size = udim22(absoluteSize.X, absoluteSize.Y)
					if tbl10.Open and not tbl10.Swiping then
						items.Clip.Instance.Size = udim2(1, 40, 1, 40)
					end
				end)
				local fn9 = function(arg3)
					return type(arg3) == "table" and arg3 or { Name = tostring(arg3) }
				end
				local fn10 = function(arg3, arg4)
					return arg3.Cosmetics[arg4] or tbl10.Cosmetics[arg4] or {}
				end
				tbl10.GetCosmetics = function(arg3, arg4)
					arg3.Entries = arg3.Entries or {}
					if not arg3.Entries[arg4] then
						local tbl11 = { { Name = "Default", Icon = arg3.Icon } }
						for k, v3 in fn10(arg3, arg4) do
							tbl11[#tbl11 + 1] = fn9(v3)
						end
						arg3.Entries[arg4] = tbl11
					end
					return arg3.Entries[arg4]
				end
				tbl10.FindCosmetic = function(arg3, arg4, arg5)
					if arg5 == "Default" then
						return { Name = "Default", Icon = arg3.Icon }
					end
					if arg5 == nil then
						return nil
					end
					local v3 = fn10(arg3, arg4)
					local tbl11 = tbl10.Names[v3]
					if not tbl11 then
						tbl11 = {}
						for k, v4 in v3 do
							local v5 = fn9(v4)
							tbl11[v5.Name] = tbl11[v5.Name] or v5
						end
						tbl10.Names[v3] = tbl11
					end
					return tbl11[arg5]
				end
				tbl10.UpdateIndicator = function(arg3)
					local v3 = tbl10.Tabs[tbl10.Category]
					if not v3 then
						return
					end
					local instance2 = v3.Button.Instance
					items.TabIndicator:Apply({
						Position = udim22(instance2.AbsolutePosition.X - items.TabButtons.Instance.AbsolutePosition.X, 0),
						Size = udim2(0, instance2.AbsoluteSize.X, 1, 0),
					}, arg3 or items.TabIndicator.Instance.AbsoluteSize.X == 0)
				end
				items.TabLayout:OnPropertyChange("AbsoluteContentSize", function()
					tbl10.UpdateIndicator(true)
				end)
				tbl10.UpdateVisuals = function(arg3)
					for k, v3 in tbl10.Tabs do
						v3.Title:Apply({ TextColor3 = k == tbl10.Category and preset.TextColor or preset.Unselected }, arg3)
					end
					if not tbl10.Open then
						return
					end
					tbl10.UpdateIndicator(arg3)
					local weapon = tbl10.Weapon
					local flag = tbl10.ShownWeapon ~= weapon or tbl10.ShownCategory ~= tbl10.Category
					local tbl11, tbl12, v3 = {}, {}, nil
					for k, v4 in tbl10.Weapons do
						if tbl10.WeaponQuery == "" or string.find(string.lower(v4.Name), tbl10.WeaponQuery, 1, true) then
							tbl11[#tbl11 + 1] = v4
						end
					end
					if weapon then
						for k, v4 in tbl10.GetCosmetics(weapon, tbl10.Category) do
							if tbl10.CosmeticQuery == "" or string.find(string.lower(v4.Name), tbl10.CosmeticQuery, 1, true) then
								tbl12[#tbl12 + 1] = v4
								if v4.Name == weapon.Selected[tbl10.Category] then
									v3 = v4
								end
							end
						end
					end
					tbl10.ShownWeapon = weapon
					tbl10.ShownCategory = tbl10.Category
					items.WeaponGrid.SetEntries(tbl11, weapon, false)
					items.CosmeticGrid.SetEntries(tbl12, v3, flag)
				end
				tbl10.Sync = function(arg3)
					local tbl11 = { Weapon = tbl10.Weapon and tbl10.Weapon.Name, Weapons = {} }
					for k, v3 in tbl10.Weapons do
						tbl11.Weapons[v3.Name] = { Selected = table.clone(v3.Selected) }
					end
					tbl10.UpdateVisuals(arg3)
					Flags[tbl10.Flag]:Set(tbl11)
					for k, v3 in tbl10.Listeners do
						v3()
					end
				end
				tbl10.QueueSync = function()
					if tbl10.SyncQueued then
						return
					end
					tbl10.SyncQueued = true
					task.defer(function()
						tbl10.SyncQueued = false
						tbl10.Sync(true)
					end)
				end
				tbl10.Bind = function(arg3)
					table.insert(tbl10.Listeners, arg3)
					arg3()
				end
				tbl10.SetWeapon = function(arg3)
					local v3 = tbl10.Lookup[arg3]
					if not v3 or v3 == tbl10.Weapon then
						return
					end
					tbl10.Weapon = v3
					tbl10.Sync()
				end
				tbl10.SetCategory = function(category)
					if tbl10.Category == category then
						return
					end
					tbl10.Category = category
					items.CosmeticInput.Instance.PlaceholderText = "Search " .. string.lower(category) .. "s..."
					tbl10.UpdateVisuals()
				end
				tbl10.SetCosmetic = function(arg3, arg4, arg5)
					local weapon = arg5 and tbl10.Lookup[arg5] or tbl10.Weapon
					if not weapon or weapon.Selected[arg3] == arg4 or not tbl10.FindCosmetic(weapon, arg3, arg4) then
						return
					end
					weapon.Selected[arg3] = arg4
					fn5(tbl10.Callback, weapon.Name, weapon.Selected)
					tbl10.Sync()
				end
				tbl10.Randomize = function(arg3, arg4)
					local weapon = arg4 and tbl10.Lookup[arg4] or tbl10.Weapon
					if not weapon then
						return
					end
					local v3 = fn10(weapon, arg3)
					local n4 = #v3 + 1
					local n5 = math.random(n4)
					local name = n5 == 1 and "Default" or fn9(v3[n5 - 1]).Name
					if (n4 > 1) and name == weapon.Selected[arg3] then
						n5 = n5 % n4 + 1
						name = n5 == 1 and "Default" or fn9(v3[n5 - 1]).Name
					end
					tbl10.SetCosmetic(arg3, name, weapon.Name)
				end
				tbl10.ApplyToAll = function()
					local weapon = tbl10.Weapon
					if not weapon then
						return
					end
					for k, v3 in tbl10.Weapons do
						if v3 == weapon then
							continue
						end
						for k2, v4 in tbl10.Categories do
							if tbl10.FindCosmetic(v3, v4, weapon.Selected[v4]) then
								v3.Selected[v4] = weapon.Selected[v4]
							end
						end
						fn5(tbl10.Callback, v3.Name, v3.Selected)
					end
					tbl10.Sync()
				end
				tbl10.RandomizeAll = function()
					for k, v3 in tbl10.Weapons do
						for k2, v4 in tbl10.Categories do
							tbl10.Randomize(v4, v3.Name)
						end
					end
				end
				tbl10.Set = function(arg3)
					if type(arg3) ~= "table" then
						return
					end
					local weapons = type(arg3.Weapons) == "table" and arg3.Weapons or {}
					for k, v3 in tbl10.Weapons do
						local tbl11 = type(weapons[v3.Name]) == "table" and weapons[v3.Name] or {}
						local selected = type(tbl11.Selected) == "table" and tbl11.Selected or {}
						local flag = false
						for k2, v4 in tbl10.Categories do
							local str = tbl10.FindCosmetic(v3, v4, selected[v4]) and selected[v4] or "Default"
							flag = flag or v3.Selected[v4] ~= str
							v3.Selected[v4] = str
						end
						if flag then
							fn5(tbl10.Callback, v3.Name, v3.Selected)
						end
					end
					tbl10.Sync(index.LoadingConfig)
				end
				tbl10.SetVisible = function(open)
					open = open == true
					if tbl10.Open == open then
						return
					end
					tbl10.Open = open
					tbl10.Swiping = true
					if open then
						items.Holder.Instance.Visible = true
						items.Clip.Instance.Size = udim2(1, 40, 0, 0)
						task.spawn(function()
							Services.RunService.RenderStepped:Wait()
							if tbl10.Open then
								tbl10.UpdateVisuals(true)
							end
						end)
					end
					items.Clip:Tween({ Size = udim2(1, 40, open and 1 or 0, open and 40 or 0) }).Completed:Connect(function()
						if tbl10.Open == open then
							tbl10.Swiping = false
						end
						if not tbl10.Open then
							items.Holder.Instance.Visible = false
						end
					end)
				end
				tbl10.Close = function()
					if tbl10.Toggle then
						tbl10.Toggle.Set(false)
					else
						tbl10.SetVisible(false)
					end
				end
				items.WeaponGrid.OnClick = function(arg3)
					tbl10.SetWeapon(arg3.Name)
				end
				items.CosmeticGrid.OnClick = function(arg3)
					tbl10.SetCosmetic(tbl10.Category, arg3.Name)
				end
				local obj2 = setmetatable({ Items = { Elements = items.Buttons } }, index)
				local v3 = obj2:AddButton({ Text = "Apply To All", Callback = tbl10.ApplyToAll })
				v3:AddButton({ Text = "Randomize All", Callback = tbl10.RandomizeAll }):AddButton({
					Text = "Reset Defaults",
					Confirmation = true,
					Callback = function()
						tbl10.Set({ Weapon = tbl10.Weapon and tbl10.Weapon.Name })
					end,
				})
				v3.Items.Object.Instance.Size = udim2(1, 0, 1, 0)
				items.Randomize:OnClick(function()
					local fill = index:GetFill()
					local instance2 = items.Randomize.Instance
					fill.Title.Instance.Text = "Randomize"
					fill.Title.Instance.Size = udim22(instance2.AbsoluteSize.X, instance2.AbsoluteSize.Y)
					fill.Frame.Instance.Size = udim2(1, 0, 1, 0)
					fill.Frame.Instance.Parent = instance2
					fill.Frame
						:Tween(
							{ Size = udim2(0, 0, 1, 0) },
							TweenInfo.new(index.TweeningSpeed * 1.25, index.EasingStyle, Enum.EasingDirection.InOut)
						).Completed
						:Connect(function()
							fill.Frame.Instance.Parent = index.Other.Instance
							table.insert(index.FillPool, fill)
						end)
					tbl10.Randomize(tbl10.Category)
				end)
				items.Close:OnHover(function()
					items.CloseIcon:Apply({
						ImageColor3 = preset.TextColor,
					})
				end, function()
					items.CloseIcon:Apply({ ImageColor3 = preset.Unselected })
				end)
				items.Close:OnClick(function()
					tbl10.Close()
				end)
				index:RegisterThemeRefresh(function()
					for k, v4 in tbl10.Tabs do
						v4.Title.Instance.TextColor3 = k == tbl10.Category and preset.TextColor or preset.Unselected
					end
					for k, v4 in { items.WeaponGrid, items.CosmeticGrid } do
						for k2, v5 in v4.Cards do
							v5.Update(true)
						end
					end
				end)
				configFlags[tbl10.Flag] = tbl10.Set
				for k, v4 in arg2.Weapons or {} do
					obj:AddWeapon(v4)
				end
				tbl10.Sync(true)
				return obj
			end
			index.AddWeapon = function(arg, arg2)
				arg2 = arg2 or {}
				local tbl10 = {
					Name = arg2.Name or arg2.Text or "Weapon",
					Icon = arg2.Icon,
					Cosmetics = arg2.Cosmetics or {},
					Selected = {},
				}
				for k, v3 in arg.Categories do
					tbl10.Selected[v3] = "Default"
				end
				table.insert(arg.Weapons, tbl10)
				arg.Lookup[tbl10.Name] = tbl10
				arg.QueueSync()
				return tbl10
			end
			index.AddCosmeticToggle = function(arg, arg2)
				local changer = arg2.Changer or arg2.CosmeticChanger
				changer.Toggle = arg:AddToggle({
					Text = arg2.Text or arg2.Title or changer.Text,
					Description = arg2.Description,
					Flag = arg2.Flag or changer.Flag .. " Open_ignore",
					Default = arg2.Default,
					Callback = function(arg3)
						changer.SetVisible(arg3)
					end,
				})
				return changer.Toggle
			end
			index.AddServerBrowser = function(arg, arg2)
				arg2 = arg2 or {}
				local v3 = arg
				local link = arg2.Link or "kitty.com"
				local tbl10 = {
					PlaceId = arg2.PlaceId or game.PlaceId,
					Premium = arg2.Premium ~= false,
					Region = arg2.Region,
					Callback = arg2.Callback or function() end,
					Sort = "Players",
					Query = "",
					Servers = {},
					Rows = {},
					FetchId = 0,
					Items = {},
				}
				local obj = setmetatable(tbl10, index)
				local instance = v3.Items.Page.Instance
				for k, v4 in v3.Items.Columns do
					v4.Instance.Visible = false
				end
				instance.AutomaticCanvasSize = Enum.AutomaticSize.None
				instance.CanvasSize = udim2(0, 0, 0, 0)
				instance.ScrollingEnabled = false
				local items = tbl10.Items
				do
					items.Holder = index:Create(
						"Frame",
						{ Parent = instance, LayoutOrder = 10, BackgroundTransparency = 1, Size = udim2(0, 0, 1, 0) }
					)
					index:Create("UIListLayout", {
						Parent = items.Holder.Instance,
						ItemLineAlignment = Enum.ItemLineAlignment.Stretch,
						Padding = UDim.new(0, 10),
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					local fn8 = function(arg3, arg4)
						local SectionBackground = index
							:Create("Frame", {
								Parent = items.Holder.Instance,
								LayoutOrder = arg4,
								BackgroundColor3 = preset.SectionBackground,
								Size = udim2(1, 0, 0, 0),
							})
							:Themify("SectionBackground", "BackgroundColor3")
						index:Create("UICorner", { Parent = SectionBackground.Instance, CornerRadius = UDim.new(0, 4) })
						index:Create(
							"UIPadding",
							{ Parent = SectionBackground.Instance, PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }
						)
						index:Create(
							"UIListLayout",
							{ Parent = SectionBackground.Instance, SortOrder = Enum.SortOrder.LayoutOrder }
						)
						index:Create(
							"UIShadow",
							{ Parent = SectionBackground.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
						)
						index:Create("UIFlexItem", { Parent = SectionBackground.Instance, FlexMode = Enum.UIFlexMode.Fill })
						local tween = index:Create(
							"Frame",
							{
								Parent = SectionBackground.Instance,
								LayoutOrder = 1,
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 0, 28),
							}
						)
						index:Create("UIListLayout", {
							Parent = tween.Instance,
							Padding = UDim.new(0, 8),
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
						index:Create(
							"UIPadding",
							{ Parent = tween.Instance, PaddingBottom = UDim.new(0, 6), PaddingTop = UDim.new(0, 7) }
						)
						SectionBackground.Title = index:Create("TextLabel", {
							Parent = tween.Instance,
							LayoutOrder = 1,
							Text = "",
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							Size = udim2(0, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						index:Create("UIFlexItem", { Parent = SectionBackground.Title.Instance, FlexMode = Enum.UIFlexMode.Fill })
						index:SetRich(SectionBackground.Title, arg3)
						index
							:Create(
								"Frame",
								{
									Parent = SectionBackground.Instance,
									LayoutOrder = 2,
									BackgroundColor3 = preset.Outline,
									Size = udim2(1, 0, 0, 1),
								}
							)
							:Themify("Outline", "BackgroundColor3")
						SectionBackground.Elements = index:Create(
							"Frame",
							{
								Parent = SectionBackground.Instance,
								LayoutOrder = 3,
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 0, 0),
							}
						)
						index:Create(
							"UIFlexItem",
							{ Parent = SectionBackground.Elements.Instance, FlexMode = Enum.UIFlexMode.Fill }
						)
						index:Create(
							"UIPadding",
							{
								Parent = SectionBackground.Elements.Instance,
								PaddingBottom = UDim.new(0, 8),
								PaddingTop = UDim.new(0, 9),
							}
						)
						return SectionBackground
					end
					if not tbl10.Premium then
						local v4 = fn8("Servers <accent>(Premium)</accent>", 1)
						index:Create("UIListLayout", {
							Parent = v4.Elements.Instance,
							HorizontalAlignment = Enum.HorizontalAlignment.Center,
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
						index:Create("UIPadding", {
							Parent = index:Create("TextLabel", {
								Parent = v4.Elements.Instance,
								LayoutOrder = 1,
								Text = arg2.PremiumTitle or "Server browser is a Premium feature.",
								BackgroundTransparency = 1,
								AutomaticSize = Enum.AutomaticSize.XY,
							}).Instance,
							PaddingBottom = UDim.new(0, 5),
						})
						local Unselected = index
							:Create("TextLabel", {
								Parent = v4.Elements.Instance,
								LayoutOrder = 2,
								Text = "",
								TextSize = 13,
								TextColor3 = preset.Unselected,
								BackgroundTransparency = 1,
								AutomaticSize = Enum.AutomaticSize.XY,
							})
							:Themify("Unselected", "TextColor3")
						index:Create(
							"UIPadding",
							{ Parent = Unselected.Instance, PaddingBottom = UDim.new(0, 2), PaddingTop = UDim.new(0, 4) }
						)
						index:SetRich(Unselected, arg2.PremiumDescription or ("Buy Premium at <accent>" .. link .. "</accent>"))
						index:Create(
							"Frame",
							{ Parent = v4.Elements.Instance, LayoutOrder = 3, BackgroundTransparency = 1, Size = udim22(1, 16) }
						)
						items.Unlock = index
							:Create(
								"TextButton",
								{
									Parent = v4.Elements.Instance,
									LayoutOrder = 4,
									BackgroundColor3 = preset.Accent,
									Size = udim22(180, 34),
								}
							)
							:Themify("Accent", "BackgroundColor3")
						index:Create("UICorner", { Parent = items.Unlock.Instance, CornerRadius = UDim.new(0, 4) })
						index:Create("UIPadding", {
							Parent = index:Create("TextLabel", {
								Parent = items.Unlock.Instance,
								Text = arg2.UnlockText or "Unlock Premium",
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 1, 0),
							}).Instance,
							PaddingBottom = UDim.new(0, 2),
						})
						index:Create(
							"UIShadow",
							{ Parent = items.Unlock.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
						)
						index:Create("UIGradient", { Parent = items.Unlock.Instance, Rotation = 90, Color = tbl6.Fill })
						index
							:Create(
								"UIShadow",
								{
									Parent = items.Unlock.Instance,
									BlurRadius = UDim.new(0, 10),
									Color = preset.Accent,
									Transparency = 0.85,
								}
							)
							:Themify("Accent", "Color")
						items.Unlock:OnClick(function()
							if arg2.Unlock then
								arg2.Unlock()
								return
							end
							setclipboard("https://" .. link)
							index:Notify({
								Title = "Link Copied",
								Description = "Copied <accent>" .. link .. "</accent> to your clipboard",
								Duration = 3,
							})
						end)
						return obj
					end
					items.Filters = index:Create(
						"Frame",
						{ Parent = items.Holder.Instance, LayoutOrder = 1, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 34) }
					)
					index:Create("UIListLayout", {
						Parent = items.Filters.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.Filters:SearchBox({
						LayoutOrder = 1,
						Fill = true,
						Size = udim2(0, 0, 1, 0),
						Background = "SectionBackground",
						Placeholder = "Search by job id...",
						Callback = function(arg3)
							tbl10.Query = string.lower(arg3)
							tbl10.Render()
						end,
					})
					items.Outline = index
						:Create("TextButton", {
							Parent = items.Filters.Instance,
							LayoutOrder = 2,
							BackgroundColor3 = preset.OtherBackgrounds,
							Size = udim2(0, 150, 1, 0),
						})
						:Themify("OtherBackgrounds", "BackgroundColor3")
					index:Create("UIListLayout", {
						Parent = items.Outline.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					index:Create(
						"UIPadding",
						{ Parent = items.Outline.Instance, PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 10) }
					)
					items.Outline:Box()
					items.SortValue = index:Create("TextLabel", {
						Parent = items.Outline.Instance,
						LayoutOrder = 1,
						Text = "",
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						Size = udim2(0, 0, 1, 0),
					})
					index:Create("UIFlexItem", { Parent = items.SortValue.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create(
						"UIPadding",
						{ Parent = items.SortValue.Instance, PaddingBottom = UDim.new(0, 2), PaddingLeft = UDim.new(0, -1) }
					)
					items.SortArrowHolder = index:Create(
						"Frame",
						{ Parent = items.Outline.Instance, LayoutOrder = 2, BackgroundTransparency = 1, Size = udim2(0, 7, 1, 0) }
					)
					items.SortArrow = index
						:Create("ImageLabel", {
							Parent = items.SortArrowHolder.Instance,
							Image = tbl5.Arrow,
							ImageColor3 = preset.Unselected,
							AnchorPoint = vector2(0.5, 0.5),
							BackgroundTransparency = 1,
							Position = udim2(0.5, 0, 0.5, 0),
							Size = udim22(7, 13),
						})
						:Themify("Unselected", "ImageColor3")
						:Themify("Accent", "ImageColor3")
					index:Create(
						"UIShadow",
						{ Parent = items.SortArrow.Instance, BlurRadius = UDim.new(0, 5), Transparency = 0.86 }
					)
					items.Refresh = index
						:Create("TextButton", {
							Parent = items.Filters.Instance,
							LayoutOrder = 3,
							BackgroundColor3 = preset.OtherBackgrounds,
							Size = udim2(0, 90, 1, 0),
						})
						:Themify("OtherBackgrounds", "BackgroundColor3")
					items.Refresh:Box()
					index:Create("UIPadding", {
						Parent = index:Create(
							"TextLabel",
							{
								Parent = items.Refresh.Instance,
								Text = "Refresh",
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 1, 0),
							}
						).Instance,
						PaddingBottom = UDim.new(0, 2),
					})
					items.Section = fn8("Servers <dim>(0)</dim>", 2)
					index:Create(
						"UIListLayout",
						{
							Parent = items.Section.Elements.Instance,
							Padding = UDim.new(0, 4),
							SortOrder = Enum.SortOrder.LayoutOrder,
						}
					)
					items.Header = index:Create(
						"Frame",
						{
							Parent = items.Section.Elements.Instance,
							LayoutOrder = 1,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 18),
						}
					)
					index:Create("UIListLayout", {
						Parent = items.Header.Instance,
						Padding = UDim.new(0, 10),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					index:Create(
						"UIPadding",
						{ Parent = items.Header.Instance, PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 4) }
					)
					for k, v4 in { { "Server", 0 }, { "Players", 120 }, { "Ping", 60 }, { "", 70 } } do
						local Unselected = index
							:Create("TextLabel", {
								Parent = items.Header.Instance,
								LayoutOrder = k,
								Text = v4[1],
								TextSize = 13,
								TextColor3 = preset.Unselected,
								TextXAlignment = Enum.TextXAlignment.Left,
								BackgroundTransparency = 1,
								Size = udim2(0, v4[2], 1, 0),
							})
							:Themify("Unselected", "TextColor3")
						index:Create("UIPadding", { Parent = Unselected.Instance, PaddingBottom = UDim.new(0, 2) })
						if v4[2] == 0 then
							index:Create("UIFlexItem", { Parent = Unselected.Instance, FlexMode = Enum.UIFlexMode.Fill })
						end
					end
					items.Rows = index:Create("ScrollingFrame", {
						Parent = items.Section.Elements.Instance,
						LayoutOrder = 2,
						Active = true,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						CanvasSize = udim2(0, 0, 0, 0),
						ScrollBarThickness = 0,
						ScrollingDirection = Enum.ScrollingDirection.Y,
						ElasticBehavior = Enum.ElasticBehavior.Never,
					})
					index:Create("UIFlexItem", { Parent = items.Rows.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create(
						"UIListLayout",
						{ Parent = items.Rows.Instance, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }
					)
				end
				local fn8 = function(arg3)
					local tbl11 = {}
					tbl11.Frame = index
						:Create("Frame", {
							Parent = items.Rows.Instance,
							LayoutOrder = arg3,
							BackgroundColor3 = preset.OtherBackgrounds,
							ClipsDescendants = true,
							Size = udim2(1, 0, 0, 34),
						})
						:Themify("OtherBackgrounds", "BackgroundColor3")
					index:Create("UICorner", { Parent = tbl11.Frame.Instance, CornerRadius = UDim.new(0, 4) })
					index:Create("UIGradient", { Parent = tbl11.Frame.Instance, Rotation = 90, Color = tbl6.Element })
					index:Create("UIShadow", { Parent = tbl11.Frame.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
					tbl11.Accent = index
						:Create("Frame", {
							Parent = tbl11.Frame.Instance,
							Visible = false,
							BackgroundColor3 = preset.Accent,
							Position = udim22(-3, 10),
							Size = udim22(6, 15),
							ZIndex = 2,
						})
						:Themify("Accent", "BackgroundColor3")
					index:Create("UICorner", { Parent = tbl11.Accent.Instance, CornerRadius = UDim.new(0, 2) })
					index
						:Create(
							"UIShadow",
							{
								Parent = tbl11.Accent.Instance,
								BlurRadius = UDim.new(0, 5),
								Color = preset.Accent,
								Transparency = 0.84,
							}
						)
						:Themify("Accent", "Color")
					index:Create("UIGradient", { Parent = tbl11.Accent.Instance, Rotation = 90, Color = tbl6.Bar })
					tbl11.Content = index:Create(
						"Frame",
						{ Parent = tbl11.Frame.Instance, BackgroundTransparency = 1, Size = udim2(1, 0, 1, 0) }
					)
					index:Create("UIListLayout", {
						Parent = tbl11.Content.Instance,
						Padding = UDim.new(0, 10),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					tbl11.Padding = index:Create(
						"UIPadding",
						{ Parent = tbl11.Content.Instance, PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 4) }
					)
					tbl11.Server = index:Create("TextLabel", {
						Parent = tbl11.Content.Instance,
						LayoutOrder = 1,
						Text = "",
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						BackgroundTransparency = 1,
						Size = udim2(0, 0, 1, 0),
					})
					index:Create("UIPadding", { Parent = tbl11.Server.Instance, PaddingBottom = UDim.new(0, 2) })
					index:Create("UIFlexItem", { Parent = tbl11.Server.Instance, FlexMode = Enum.UIFlexMode.Fill })
					tbl11.Players = index:Create(
						"Frame",
						{ Parent = tbl11.Content.Instance, LayoutOrder = 2, BackgroundTransparency = 1, Size = udim2(0, 120, 1, 0) }
					)
					index:Create("UIListLayout", {
						Parent = tbl11.Players.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					tbl11.Count = index:Create("TextLabel", {
						Parent = tbl11.Players.Instance,
						LayoutOrder = 1,
						Text = "",
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						Size = udim2(0, 42, 1, 0),
					})
					index:Create("UIPadding", { Parent = tbl11.Count.Instance, PaddingBottom = UDim.new(0, 2) })
					tbl11.Bar = index
						:Create(
							"Frame",
							{
								Parent = tbl11.Players.Instance,
								LayoutOrder = 2,
								BackgroundColor3 = preset.Background,
								Size = udim2(0, 0, 0, 4),
							}
						)
						:Themify("Background", "BackgroundColor3")
					index:Create("UIFlexItem", { Parent = tbl11.Bar.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create("UICorner", { Parent = tbl11.Bar.Instance, CornerRadius = UDim.new(1, 0) })
					tbl11.Fill = index
						:Create(
							"Frame",
							{ Parent = tbl11.Bar.Instance, BackgroundColor3 = preset.Accent, Size = udim2(0, 0, 1, 0) }
						)
						:Themify("Accent", "BackgroundColor3")
					index:Create("UICorner", { Parent = tbl11.Fill.Instance, CornerRadius = UDim.new(1, 0) })
					index:Create("UIGradient", { Parent = tbl11.Fill.Instance, Color = tbl6.Fill })
					tbl11.Ping = index:Create("TextLabel", {
						Parent = tbl11.Content.Instance,
						LayoutOrder = 3,
						Text = "",
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						Size = udim2(0, 60, 1, 0),
					})
					index:Create("UIPadding", { Parent = tbl11.Ping.Instance, PaddingBottom = UDim.new(0, 2) })
					tbl11.Join = index
						:Create(
							"TextButton",
							{
								Parent = tbl11.Content.Instance,
								LayoutOrder = 4,
								BackgroundColor3 = preset.Accent,
								Size = udim2(0, 70, 0, 26),
							}
						)
						:Themify("Accent", "BackgroundColor3")
						:Themify("Background", "BackgroundColor3")
						:Themify("OtherBackgrounds", "BackgroundColor3")
					index:Create("UICorner", { Parent = tbl11.Join.Instance, CornerRadius = UDim.new(0, 4) })
					tbl11.JoinTitle = index
						:Create(
							"TextLabel",
							{ Parent = tbl11.Join.Instance, Text = "Join", BackgroundTransparency = 1, Size = udim2(1, 0, 1, 0) }
						)
						:Themify("Unselected", "TextColor3")
					index:Create("UIPadding", { Parent = tbl11.JoinTitle.Instance, PaddingBottom = UDim.new(0, 2) })
					tbl11.JoinGradient =
						index:Create("UIGradient", { Parent = tbl11.Join.Instance, Rotation = 90, Color = tbl6.Fill })
					tbl11.JoinShadow = index:Create(
						"UIShadow",
						{ Parent = tbl11.Join.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					tbl11.JoinGlow = index
						:Create(
							"UIShadow",
							{ Parent = tbl11.Join.Instance, BlurRadius = UDim.new(0, 10), Color = preset.Accent, Transparency = 0.85 }
						)
						:Themify("Accent", "Color")
					tbl11.JoinStroke = index
						:Create("UIStroke", {
							Parent = tbl11.Join.Instance,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							BorderOffset = UDim.new(0, -1),
							Color = preset.Outline,
							Transparency = 0.5,
						})
						:Themify("Outline", "Color")
					tbl11.JoinInline = index
						:Create("UIStroke", {
							Parent = tbl11.Join.Instance,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							BorderOffset = UDim.new(0, -2),
							Color = preset.Outline,
							Transparency = 0.88,
						})
						:Themify("Outline", "Color")
					tbl11.Join:OnClick(function()
						if tbl11.Data then
							tbl10.Join(tbl11.Data)
						end
					end)
					return tbl11
				end
				tbl10.Join = function(arg3)
					if arg3.Id == game.JobId then
						index:Notify({ Title = "Server Browser", Description = "You are already in this server", Duration = 2 })
						return
					end
					if arg3.Playing >= arg3.MaxPlayers then
						index:Notify({ Title = "Server Browser", Description = "This server is full", Duration = 2 })
						return
					end
					fn5(tbl10.Callback, arg3)
					index:Notify({
						Title = "Joining Server",
						Description = "Teleporting to <accent>#" .. string.sub(arg3.Id, 1, 6) .. "</accent>",
						Duration = 3,
					})
					Services.TeleportService:TeleportToPlaceInstance(tbl10.PlaceId, arg3.Id, localPlayer)
				end
				tbl10.Render = function()
					local tbl11 = {}
					for k, v4 in tbl10.Servers do
						local v5 = string.lower((tbl10.Region and tbl10.Region(v4) .. " " or "") .. v4.Id)
						if tbl10.Query == "" or string.find(v5, tbl10.Query, 1, true) then
							tbl11[#tbl11 + 1] = v4
						end
					end
					table.sort(tbl11, function(arg3, arg4)
						if (arg3.Id == game.JobId) ~= (arg4.Id == game.JobId) then
							return arg3.Id == game.JobId
						end
						if tbl10.Sort == "Ping" then
							return arg3.Ping < arg4.Ping
						end
						return arg3.Playing > arg4.Playing
					end)
					for k, v4 in tbl11 do
						local v5 = tbl10.Rows[k] or fn8(k)
						local visible = v4.Id == game.JobId
						local flag = not visible and v4.Playing >= v4.MaxPlayers
						tbl10.Rows[k] = v5
						v5.Data = v4
						v5.Frame.Instance.Visible = true
						v5.Accent.Instance.Visible = visible
						v5.Padding.Instance.PaddingLeft = UDim.new(0, visible and 11 or 10)
						index:SetRich(v5.Server, tbl10.Region and (tbl10.Region(v4) .. "  <dim>" .. v4.Id .. "</dim>") or v4.Id)
						index:SetRich(v5.Count, v4.Playing .. "<dim>/" .. v4.MaxPlayers .. "</dim>")
						index:SetRich(v5.Ping, v4.Ping .. " <dim>ms</dim>")
						v5.Fill.Instance.Size = udim2(v4.MaxPlayers > 0 and v4.Playing / v4.MaxPlayers or 0, 0, 1, 0)
						v5.Join.Instance.BackgroundColor3 = visible and preset.OtherBackgrounds
							or (flag and preset.Background or preset.Accent)
						v5.Join.Instance.BackgroundTransparency = visible and 1 or 0
						v5.JoinTitle.Instance.Text = visible and "Current" or (flag and "Full" or "Join")
						v5.JoinTitle.Instance.TextColor3 = (visible or flag) and preset.Unselected or preset.TextColor
						v5.JoinGradient.Instance.Color = (visible or flag) and tbl6.Element or tbl6.Fill
						v5.JoinShadow.Instance.Enabled = not visible
						v5.JoinGlow.Instance.Enabled = not (visible or flag)
						v5.JoinStroke.Instance.Enabled = visible or flag
						v5.JoinInline.Instance.Enabled = visible or flag
					end
					for i = #tbl11 + 1, #tbl10.Rows do
						tbl10.Rows[i].Frame.Instance.Visible = false
						tbl10.Rows[i].Data = nil
					end
					index:SetRich(items.Section.Title, "Servers <dim>(" .. (tbl10.Status or #tbl11) .. ")</dim>")
				end
				tbl10.Fetch = function()
					tbl10.FetchId += 1
					tbl10.Status = "Loading"
					tbl10.Render()
					local fetchId = tbl10.FetchId
					task.spawn(function()
						local v4 = offlineRequest({
							Url = string.format(
								[[https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&excludeFullGames=false&limit=100]],
								tbl10.PlaceId
							),
							Method = "GET",
						})
						if fetchId ~= tbl10.FetchId then
							return
						end
						if not v4 or v4.StatusCode ~= 200 then
							tbl10.Status = "Failed"
							tbl10.Render()
							return
						end
						local data = Services.HttpService:JSONDecode(v4.Body)
						local servers = {}
						for k, v5 in data.data or {} do
							servers[#servers + 1] = {
								Id = v5.id,
								Playing = v5.playing or 0,
								MaxPlayers = v5.maxPlayers or 0,
								Ping = v5.ping or 0,
								Fps = math.round(v5.fps or 0),
							}
						end
						tbl10.Servers = servers
						tbl10.Status = nil
						tbl10.Render()
					end)
				end
				tbl10.SortDropdown = {
					Options = { "Players", "Ping" },
					MaxOptions = 2,
					ScrollBarThickness = 0,
					Items = { Outline = items.Outline },
					IsSelected = function(arg3)
						return tbl10.Sort == arg3
					end,
					Select = function(sort)
						tbl10.Sort = sort
						index:SetRich(items.SortValue, "Sort: <dim>" .. sort .. "</dim>")
						tbl10.Render()
						index:GetDropdownPopup().Close()
					end,
					OnClose = function()
						items.SortArrow:Apply({ Rotation = 0, ImageColor3 = preset.Unselected })
					end,
				}
				items.Outline:OnClick(function()
					local dropdownPopup = index:GetDropdownPopup()
					if dropdownPopup.Open and dropdownPopup.Owner == tbl10.SortDropdown then
						dropdownPopup.Close()
						return
					end
					dropdownPopup.Show(tbl10.SortDropdown)
					items.SortArrow:Apply({ Rotation = 90, ImageColor3 = preset.Accent })
				end)
				items.Refresh:OnClick(function()
					local fill = index:GetFill()
					local instance2 = items.Refresh.Instance
					fill.Title.Instance.Text = "Refresh"
					fill.Title.Instance.Size = udim22(instance2.AbsoluteSize.X, instance2.AbsoluteSize.Y)
					fill.Frame.Instance.Size = udim2(1, 0, 1, 0)
					fill.Frame.Instance.Parent = instance2
					fill.Frame
						:Tween(
							{ Size = udim2(0, 0, 1, 0) },
							TweenInfo.new(index.TweeningSpeed * 1.25, index.EasingStyle, Enum.EasingDirection.InOut)
						).Completed
						:Connect(function()
							fill.Frame.Instance.Parent = index.Other.Instance
							table.insert(index.FillPool, fill)
						end)
					tbl10.Fetch()
				end)
				index:SetRich(items.SortValue, "Sort: <dim>Players</dim>")
				tbl10.Fetch()
				return obj
			end
			index.AddCloudConfigs = function(arg, arg2)
				arg2 = arg2 or {}
				local v3 = arg
				local link = arg2.Link or "kitty.com"
				local sort = arg2.Sort or "Updated"
				local descending = arg2.Descending
				if descending == nil then
					descending = sort == "Updated"
				end
				local tbl10 = {
					Premium = arg2.Premium == true,
					PremiumName = arg2.PremiumName or "Premium",
					CanSell = arg2.CanSell == true,
					Callbacks = {
						Load = arg2.Load,
						Download = arg2.Download,
						Like = arg2.Like,
						Create = arg2.Create,
						Update = arg2.Update,
						Edit = arg2.Edit,
						Purchase = arg2.Purchase,
						Showcase = arg2.Showcase,
					},
					Configs = {},
					Shown = {},
					Dismissed = {},
					Query = "",
					Filter = "All Configs",
					Sort = sort,
					Descending = descending,
					Current = 1,
					PageCount = 1,
					PageSize = 8,
					OrderCount = 0,
					Rows = {},
					Columns = {},
					PageButtons = {},
					Ellipses = {},
					Chips = {},
					Items = {},
				}
				local obj = setmetatable(tbl10, index)
				local instance = v3.Items.Page.Instance
				for k, v4 in v3.Items.Columns do
					v4.Instance.Visible = false
				end
				instance.AutomaticCanvasSize = Enum.AutomaticSize.None
				instance.CanvasSize = udim2(0, 0, 0, 0)
				instance.ScrollingEnabled = false
				local fn8 = function(arg3)
					local v4 = string.reverse((string.gsub(string.reverse(tostring(math.floor(arg3))), "(%d%d%d)", "%1,")))
					return (string.gsub(v4, "^,", ""))
				end
				local fn9 = function(arg3)
					if type(arg3) == "number" then
						return arg3
					end
					local v4, v5, num = string.match(tostring(arg3), "(%d+)/(%d+)/(%d+)")
					if not v4 then
						return 0
					end
					num = tonumber(num)
					return os.time({ year = num < 100 and num + 2000 or num, month = tonumber(v4), day = tonumber(v5), hour = 12 })
				end
				local fn10 = function(arg3)
					return type(arg3) == "number" and os.date("%m/%d/%y", arg3) or tostring(arg3)
				end
				local fn11 = function(arg3, arg4)
					return string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=%d&h=%d", arg3, arg4, arg4)
				end
				local tbl11 = {}
				local fn12 = function(arg3)
					if type(arg3) ~= "string" or arg3 == "" then
						return nil
					end
					if string.match(arg3, "^rbx") then
						return arg3
					end
					if tbl11[arg3] then
						return tbl11[arg3]
					end
					if
						not string.match(arg3, "^https?://")
						or type(offlineRequest) ~= "function"
						or type(getcustomasset) ~= "function"
						or type(writefile) ~= "function"
					then
						return nil
					end
					local ok, result = pcall(function()
						local v4 = offlineRequest({ Url = arg3, Method = "GET" })
						if not v4 or v4.StatusCode ~= 200 or type(v4.Body) ~= "string" or (#v4.Body < 32) then
							return nil
						end
						local str = (index.Directory or "kitty")
							.. "/CloudAvatar_"
							.. tostring(string.len(arg3))
							.. "_"
							.. string.gsub(string.sub(arg3, -24), "[^%w]", "")
							.. ".png"
						writefile(str, v4.Body)
						return getcustomasset(str)
					end)
					if ok == true and type(result) == "string" and result ~= "" then
						tbl11[arg3] = result
						return result
					end
					return nil
				end
				local fn13 = function(arg3, arg4)
					local picture = arg3 and (arg3.Picture or arg3.AvatarUrl)
					if type(picture) == "string" and picture ~= "" then
						local v4 = fn12(picture)
						if v4 then
							return v4
						end
					end
					return fn11(tonumber(arg3 and arg3.UserId) or 1, arg4 or 48)
				end
				local fn14 = function(arg3)
					tbl10.OrderCount += 1
					arg3.Name = tostring(arg3.Name or arg3.Title or "Config")
					arg3.Creator = tostring(arg3.Creator or arg3.Author or "Unknown Kitty User")
					if arg3.Creator == "" or arg3.Creator == "You" or arg3.Creator == "Kitty creator" then
						arg3.Creator = "Unknown Kitty User"
					end
					arg3.UserId = tonumber(arg3.UserId) or 1
					if type(arg3.Picture) == "string" and arg3.Picture == "" then
						arg3.Picture = nil
					end
					arg3.Description = tostring(arg3.Description or "")
					arg3.Tags = arg3.Tags or {}
					arg3.Likes = tonumber(arg3.Likes) or 0
					arg3.Downloads = tonumber(arg3.Downloads) or 0
					arg3.Updated = arg3.Updated or os.time()
					arg3.Order = arg3.Order or tbl10.OrderCount
					arg3.PriceUnits = tonumber(arg3.PriceUnits) or 0
					arg3.Paid = arg3.Paid == true or arg3.PriceUnits > 0
					arg3.Purchases = tonumber(arg3.Purchases or arg3.Downloads) or 0
					arg3.Own = arg3.Own == true
					arg3.Owned = arg3.Owned == true or arg3.Own
					arg3.Shop = arg3.Shop == true
					arg3.Images = arg3.Images or {}
					arg3.Showcase = tostring(arg3.Showcase or "")
					return arg3
				end
				local items = tbl10.Items
				do
					items.Holder = index:Create(
						"Frame",
						{ Parent = instance, LayoutOrder = 10, BackgroundTransparency = 1, Size = udim2(0, 0, 1, 0) }
					)
					index:Create("UIListLayout", {
						Parent = items.Holder.Instance,
						Padding = UDim.new(0, 10),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					local fn15 = function(arg3)
						local SectionBackground = index
							:Create("Frame", {
								Parent = items.Holder.Instance,
								LayoutOrder = arg3,
								BackgroundColor3 = preset.SectionBackground,
								Size = udim2(0, 0, 1, 0),
							})
							:Themify("SectionBackground", "BackgroundColor3")
						index:Create("UICorner", { Parent = SectionBackground.Instance, CornerRadius = UDim.new(0, 4) })
						index:Create(
							"UIPadding",
							{ Parent = SectionBackground.Instance, PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }
						)
						index:Create(
							"UIListLayout",
							{ Parent = SectionBackground.Instance, SortOrder = Enum.SortOrder.LayoutOrder }
						)
						index:Create(
							"UIShadow",
							{ Parent = SectionBackground.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
						)
						return SectionBackground
					end
					local fn16 = function(arg3, arg4)
						return index
							:Create(
								"Frame",
								{
									Parent = arg3.Instance,
									LayoutOrder = arg4,
									BackgroundColor3 = preset.Outline,
									Size = udim2(1, 0, 0, 1),
								}
							)
							:Themify("Outline", "BackgroundColor3")
					end
					local fn17 = function(arg3, arg4, arg5, arg6)
						local tween = index:Create(
							"Frame",
							{
								Parent = arg3.Instance,
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 0, 0),
								AutomaticSize = Enum.AutomaticSize.Y,
							}
						)
						index:Create(
							"UIListLayout",
							{ Parent = tween.Instance, Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder }
						)
						local tween2 = index:Create(
							"Frame",
							{
								Parent = tween.Instance,
								LayoutOrder = 1,
								BackgroundTransparency = 1,
								AutomaticSize = Enum.AutomaticSize.XY,
							}
						)
						index:Create("UIListLayout", {
							Parent = tween2.Instance,
							Padding = UDim.new(0, 7),
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
						local tween3 = index:Create(
							"Frame",
							{ Parent = tween2.Instance, LayoutOrder = 1, BackgroundTransparency = 1, Size = udim22(14, 16 + arg6) }
						)
						index
							:Create("ImageLabel", {
								Parent = tween3.Instance,
								Image = arg4,
								ImageColor3 = preset.Unselected,
								BackgroundTransparency = 1,
								Position = udim22(0, 1 + arg6),
								Size = udim22(14, 14),
							})
							:Themify("Unselected", "ImageColor3")
						index:Create("UIPadding", {
							Parent = index:Create("TextLabel", {
								Parent = tween2.Instance,
								LayoutOrder = 2,
								Text = arg5,
								TextSize = 16,
								TextXAlignment = Enum.TextXAlignment.Left,
								BackgroundTransparency = 1,
								AutomaticSize = Enum.AutomaticSize.XY,
							}).Instance,
							PaddingBottom = UDim.new(0, arg6),
						})
						return tween
					end
					items.Browser = fn15(1)
					items.Details = fn15(2)
					items.Topbar = index:Create("Frame", {
						Parent = items.Browser.Instance,
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIPadding", {
						Parent = items.Topbar.Instance,
						PaddingTop = UDim.new(0, 8),
						PaddingBottom = UDim.new(0, 8),
						PaddingLeft = UDim.new(0, 2),
						PaddingRight = UDim.new(0, 2),
					})
					index:Create(
						"UIListLayout",
						{ Parent = items.Topbar.Instance, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.TitleRow = index:Create(
						"Frame",
						{ Parent = items.Topbar.Instance, LayoutOrder = 1, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 28) }
					)
					index:Create("UIListLayout", {
						Parent = items.TitleRow.Instance,
						Padding = UDim.new(0, 10),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.Title = index:Create("TextLabel", {
						Parent = items.TitleRow.Instance,
						LayoutOrder = 1,
						Text = arg2.Title or (mobile and "Cloud Configs" or "Cloud Configurations"),
						TextSize = 16,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						BackgroundTransparency = 1,
						Size = udim2(0, 0, 1, 0),
					})
					index:Create("UIFlexItem", { Parent = items.Title.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create("UIPadding", { Parent = items.Title.Instance, PaddingBottom = UDim.new(0, 1) })
					items.Create = index
						:Create("TextButton", {
							Parent = items.TitleRow.Instance,
							LayoutOrder = 2,
							BackgroundColor3 = preset.Accent,
							AutomaticSize = Enum.AutomaticSize.X,
							Size = udim2(0, 0, 0, 28),
						})
						:Themify("Accent", "BackgroundColor3")
						:AccentBox()
					index:Create(
						"UIPadding",
						{ Parent = items.Create.Instance, PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }
					)
					index:Create("UIListLayout", {
						Parent = items.Create.Instance,
						Padding = UDim.new(0, 6),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.CreateLock = index:Create("ImageLabel", {
						Parent = items.Create.Instance,
						LayoutOrder = 1,
						Visible = not tbl10.Premium,
						Image = tbl5.LockSmall,
						BackgroundTransparency = 1,
						Size = udim22(12, 12),
					})
					index:Create("UIPadding", {
						Parent = index:Create("TextLabel", {
							Parent = items.Create.Instance,
							LayoutOrder = 2,
							Text = mobile and "Create" or "Create Config",
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.X,
							Size = udim2(0, 0, 1, 0),
						}).Instance,
						PaddingBottom = UDim.new(0, 2),
					})
					local subtitle = arg2.Subtitle
					if subtitle == nil then
						subtitle = "Load and share configs"
					end
					items.Subtitle = index
						:Create("TextLabel", {
							Parent = items.Topbar.Instance,
							LayoutOrder = 2,
							Visible = not mobile and tostring(subtitle) ~= "",
							Text = tostring(subtitle),
							FontFace = tbl4.Medium,
							TextColor3 = preset.Unselected,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextWrapped = true,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						:Themify("Unselected", "TextColor3")
					index:Create("UIPadding", {
						Parent = items.Subtitle.Instance,
						PaddingBottom = UDim.new(0, 1),
						PaddingLeft = UDim.new(0, 1),
						PaddingRight = UDim.new(0, 1),
					})
					fn16(items.Browser, 2)
					items.Elements = index:Create(
						"Frame",
						{ Parent = items.Browser.Instance, LayoutOrder = 3, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 0) }
					)
					index:Create("UIFlexItem", { Parent = items.Elements.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create(
						"UIPadding",
						{ Parent = items.Elements.Instance, PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }
					)
					index:Create(
						"UIListLayout",
						{ Parent = items.Elements.Instance, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.Filters = index:Create(
						"Frame",
						{ Parent = items.Elements.Instance, LayoutOrder = 1, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 34) }
					)
					index:Create("UIListLayout", {
						Parent = items.Filters.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.Filters:SearchBox({
						LayoutOrder = 1,
						Fill = true,
						Size = udim2(0, 0, 1, 0),
						Background = "Background",
						Placeholder = arg2.Placeholder or "Search configs...",
						Callback = function(arg3)
							tbl10.Query = string.lower(string.match(arg3, "^%s*(.-)%s*$") or "")
							tbl10.Current = 1
							tbl10.Rebuild()
						end,
					})
					items.Filter = index
						:Create(
							"TextButton",
							{
								Parent = items.Filters.Instance,
								LayoutOrder = 2,
								BackgroundColor3 = preset.OtherBackgrounds,
								Size = udim22(34, 34),
							}
						)
						:Themify("OtherBackgrounds", "BackgroundColor3")
					items.Filter:Box()
					items.FilterIcon = index
						:Create("ImageLabel", {
							Parent = items.Filter.Instance,
							Image = tbl5.Filter,
							ImageColor3 = preset.Unselected,
							AnchorPoint = vector2(0.5, 0.5),
							BackgroundTransparency = 1,
							Position = udim2(0.5, 0, 0.5, 0),
							Size = udim22(16, 16),
						})
						:Themify("Unselected", "ImageColor3")
						:Themify("Accent", "ImageColor3")
					items.Header = index:Create("Frame", {
						Parent = items.Elements.Instance,
						LayoutOrder = 2,
						Visible = not mobile,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 18),
					})
					index:Create("UIListLayout", {
						Parent = items.Header.Instance,
						Padding = UDim.new(0, 10),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					index:Create(
						"UIPadding",
						{ Parent = items.Header.Instance, PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 10) }
					)
					for k, v4 in { { "Creator", 76 }, { "Config Name", 0 }, { "Updated", 62 } } do
						local tbl12 = { Name = v4[1] }
						tbl12.Button = index:Create(
							"TextButton",
							{
								Parent = items.Header.Instance,
								LayoutOrder = k,
								BackgroundTransparency = 1,
								Size = udim2(0, v4[2], 1, 0),
							}
						)
						index:Create("UIListLayout", {
							Parent = tbl12.Button.Instance,
							Padding = UDim.new(0, 5),
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
						if v4[2] == 0 then
							index:Create("UIFlexItem", { Parent = tbl12.Button.Instance, FlexMode = Enum.UIFlexMode.Fill })
						end
						tbl12.Title = index
							:Create("TextLabel", {
								Parent = tbl12.Button.Instance,
								LayoutOrder = 1,
								Text = v4[1],
								FontFace = tbl4.Medium,
								TextColor3 = preset.Unselected,
								TextXAlignment = Enum.TextXAlignment.Left,
								BackgroundTransparency = 1,
								AutomaticSize = Enum.AutomaticSize.X,
								Size = udim2(0, 0, 1, 0),
								RichText = false,
							})
							:Themify("Unselected", "TextColor3")
							:Themify("TextColor", "TextColor3")
						index:Create("UIPadding", { Parent = tbl12.Title.Instance, PaddingBottom = UDim.new(0, 2) })
						tbl12.ArrowHolder = index:Create(
							"Frame",
							{ Parent = tbl12.Button.Instance, LayoutOrder = 2, BackgroundTransparency = 1, Size = udim22(7, 10) }
						)
						tbl12.Arrow = index
							:Create("ImageLabel", {
								Parent = tbl12.ArrowHolder.Instance,
								Image = tbl5.SortBoth,
								ImageColor3 = preset.Unselected,
								BackgroundTransparency = 1,
								Size = udim22(7, 10),
							})
							:Themify("Unselected", "ImageColor3")
							:Themify("Accent", "ImageColor3")
						tbl12.Button:OnClick(function()
							if tbl10.Sort == tbl12.Name then
								tbl10.Descending = not tbl10.Descending
							else
								tbl10.Sort = tbl12.Name
								tbl10.Descending = tbl12.Name == "Updated"
							end
							tbl10.UpdateHeader()
							tbl10.Rebuild()
						end)
						tbl10.Columns[k] = tbl12
					end
					index:Create(
						"Frame",
						{ Parent = items.Header.Instance, LayoutOrder = 4, BackgroundTransparency = 1, Size = udim2(0, 14, 1, 0) }
					)
					items.ListArea = index:Create("Frame", {
						Parent = items.Elements.Instance,
						LayoutOrder = 3,
						BackgroundTransparency = 1,
						ClipsDescendants = true,
						Size = udim2(1, 0, 0, 0),
					})
					index:Create("UIFlexItem", { Parent = items.ListArea.Instance, FlexMode = Enum.UIFlexMode.Fill })
					items.List = index:Create(
						"Frame",
						{ Parent = items.ListArea.Instance, BackgroundTransparency = 1, Size = udim2(1, 0, 1, 0) }
					)
					items.Selector = index:Create(
						"Frame",
						{
							Parent = items.ListArea.Instance,
							Visible = false,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 34),
							ZIndex = 2,
						}
					)
					index:Create("UICorner", { Parent = items.Selector.Instance, CornerRadius = UDim.new(0, 4) })
					items.SelectorStroke = index
						:Create("UIStroke", {
							Parent = items.Selector.Instance,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							BorderOffset = UDim.new(0, -1),
							Color = preset.Accent,
							Transparency = 1,
						})
						:Themify("Accent", "Color")
					index:Create(
						"UIListLayout",
						{ Parent = items.List.Instance, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.Empty = index
						:Create("TextLabel", {
							Parent = items.List.Instance,
							Visible = false,
							Text = "No configs found",
							TextColor3 = preset.Unselected,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 1, 0),
							RichText = false,
						})
						:Themify("Unselected", "TextColor3")
					index:Create("UIPadding", { Parent = items.Empty.Instance, PaddingBottom = UDim.new(0, 2) })
					items.Footer = index:Create(
						"Frame",
						{ Parent = items.Elements.Instance, LayoutOrder = 4, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 24) }
					)
					index:Create("UIListLayout", {
						Parent = items.Footer.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.Count = index
						:Create("TextLabel", {
							Parent = items.Footer.Instance,
							LayoutOrder = 1,
							Text = "",
							TextColor3 = preset.Unselected,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextTruncate = Enum.TextTruncate.AtEnd,
							BackgroundTransparency = 1,
							Size = udim2(0, 0, 1, 0),
							RichText = false,
						})
						:Themify("Unselected", "TextColor3")
					index:Create("UIFlexItem", { Parent = items.Count.Instance, FlexMode = Enum.UIFlexMode.Fill })
					items.Pages = index:Create("Frame", {
						Parent = items.Footer.Instance,
						LayoutOrder = 2,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.X,
						Size = udim2(0, 0, 1, 0),
					})
					index:Create("UIListLayout", {
						Parent = items.Pages.Instance,
						Padding = UDim.new(0, 4),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					local fn18 = function(arg3, arg4, arg5)
						local OtherBackgrounds = index
							:Create("TextButton", {
								Parent = items.Pages.Instance,
								LayoutOrder = arg4,
								BackgroundColor3 = preset.OtherBackgrounds,
								Size = udim22(24, 24),
							})
							:Themify("OtherBackgrounds", "BackgroundColor3")
						OtherBackgrounds:Box()
						OtherBackgrounds.Icon = index
							:Create("ImageLabel", {
								Parent = OtherBackgrounds.Instance,
								Image = arg3,
								ImageColor3 = preset.Unselected,
								AnchorPoint = vector2(0.5, 0.5),
								BackgroundTransparency = 1,
								Position = udim2(0.5, 0, 0.5, 0),
								Size = udim22(12, 12),
							})
							:Themify("Unselected", "ImageColor3")
							:Themify("TextColor", "ImageColor3")
						OtherBackgrounds:OnHover(function()
							OtherBackgrounds.Icon:Apply({ ImageColor3 = preset.TextColor })
						end, function()
							OtherBackgrounds.Icon:Apply({ ImageColor3 = preset.Unselected })
						end)
						OtherBackgrounds:OnClick(function()
							tbl10.SetPage(tbl10.Current + arg5)
						end)
						return OtherBackgrounds
					end
					items.Previous = fn18(tbl5.Left, 0, -1)
					items.Next = fn18(tbl5.Right, 100, 1)
					for i = 1, 5 do
						local tbl12 = { Number = i, Selected = false, Hovered = false }
						tbl12.Frame = index
							:Create(
								"TextButton",
								{
									Parent = items.Pages.Instance,
									LayoutOrder = i,
									BackgroundColor3 = preset.OtherBackgrounds,
									Size = udim22(24, 24),
								}
							)
							:Themify("OtherBackgrounds", "BackgroundColor3")
							:Themify("Accent", "BackgroundColor3")
						tbl12.Box = tbl12.Frame:Box()
						tbl12.Glow = index
							:Create(
								"UIShadow",
								{ Parent = tbl12.Frame.Instance, BlurRadius = UDim.new(0, 10), Color = preset.Accent, Transparency = 1 }
							)
							:Themify("Accent", "Color")
						tbl12.Title = index
							:Create("TextLabel", {
								Parent = tbl12.Frame.Instance,
								Text = tostring(i),
								TextColor3 = preset.Unselected,
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 1, 0),
								RichText = false,
							})
							:Themify("Unselected", "TextColor3")
							:Themify("TextColor", "TextColor3")
						index:Create("UIPadding", { Parent = tbl12.Title.Instance, PaddingBottom = UDim.new(0, 1) })
						tbl12.Update = function(arg3)
							tbl12.Box.UIGradient.Instance.Color = tbl12.Selected and tbl6.Fill or tbl6.Element
							tbl12.Box.Stroke.Instance.Enabled = not tbl12.Selected
							tbl12.Box.Inline.Instance.Enabled = not tbl12.Selected
							tbl12.Frame:Apply(
								{ BackgroundColor3 = tbl12.Selected and preset.Accent or preset.OtherBackgrounds },
								arg3
							)
							tbl12.Glow:Apply({ Transparency = tbl12.Selected and 0.85 or 1 }, arg3)
							tbl12.Title:Apply(
								{ TextColor3 = (tbl12.Selected or tbl12.Hovered) and preset.TextColor or preset.Unselected },
								arg3
							)
						end
						tbl12.Frame:OnHover(function()
							tbl12.Hovered = true
							tbl12.Update()
						end, function()
							tbl12.Hovered = false
							tbl12.Update()
						end)
						tbl12.Frame:OnClick(function()
							tbl10.SetPage(tbl12.Number)
						end)
						index:RegisterThemeRefresh(function()
							tbl12.Update(true)
						end)
						tbl12.Update(true)
						tbl10.PageButtons[i] = tbl12
					end
					for i = 1, 2 do
						tbl10.Ellipses[i] = index
							:Create("TextLabel", {
								Parent = items.Pages.Instance,
								Visible = false,
								Text = "...",
								TextSize = 13,
								TextColor3 = preset.Unselected,
								BackgroundTransparency = 1,
								Size = udim22(14, 24),
								RichText = false,
							})
							:Themify("Unselected", "TextColor3")
						index:Create("UIPadding", { Parent = tbl10.Ellipses[i].Instance, PaddingBottom = UDim.new(0, 3) })
					end
					items.DetailsTop = index:Create("Frame", {
						Parent = items.Details.Instance,
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIPadding", {
						Parent = items.DetailsTop.Instance,
						PaddingTop = UDim.new(0, 10),
						PaddingBottom = UDim.new(0, 10),
						PaddingLeft = UDim.new(0, 2),
					})
					index:Create("UIListLayout", {
						Parent = items.DetailsTop.Instance,
						Padding = UDim.new(0, 10),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.Avatar = index
						:Create("ImageLabel", {
							Parent = items.DetailsTop.Instance,
							LayoutOrder = 1,
							Image = "",
							BackgroundColor3 = preset.LowContrast,
							Size = udim22(40, 40),
						})
						:Themify("LowContrast", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.Avatar.Instance, CornerRadius = UDim.new(1, 0) })
					index
						:Create("UIStroke", { Parent = items.Avatar.Instance, Color = preset.Outline, Transparency = 0.5 })
						:Themify("Outline", "Color")
					index:Create(
						"UIShadow",
						{ Parent = items.Avatar.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					items.DetailsInfo = index:Create("Frame", {
						Parent = items.DetailsTop.Instance,
						LayoutOrder = 2,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIFlexItem", { Parent = items.DetailsInfo.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create(
						"UIListLayout",
						{ Parent = items.DetailsInfo.Instance, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					index:Create("UIPadding", { Parent = items.DetailsInfo.Instance, PaddingBottom = UDim.new(0, 1) })
					items.Name = index:Create("TextLabel", {
						Parent = items.DetailsInfo.Instance,
						LayoutOrder = 1,
						Text = "",
						TextSize = 16,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						RichText = false,
					})
					index:Create("UIPadding", { Parent = items.Name.Instance, PaddingBottom = UDim.new(0, 1) })
					items.Creator = index
						:Create("TextLabel", {
							Parent = items.DetailsInfo.Instance,
							LayoutOrder = 2,
							Text = "",
							FontFace = tbl4.Medium,
							TextColor3 = preset.Unselected,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextTruncate = Enum.TextTruncate.AtEnd,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						:Themify("Unselected", "TextColor3")
					index:Create("UIPadding", { Parent = items.Creator.Instance, PaddingBottom = UDim.new(0, 1) })
					items.Badge = index
						:Create("Frame", {
							Parent = items.DetailsTop.Instance,
							LayoutOrder = 3,
							Visible = false,
							BackgroundColor3 = preset.OtherBackgrounds,
							AutomaticSize = Enum.AutomaticSize.XY,
						})
						:Themify("OtherBackgrounds", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.Badge.Instance, CornerRadius = UDim.new(0, 3) })
					index
						:Create("UIStroke", { Parent = items.Badge.Instance, Color = preset.Accent, Transparency = 0.6 })
						:Themify("Accent", "Color")
					items.BadgePadding = index:Create("UIPadding", {
						Parent = items.Badge.Instance,
						PaddingTop = UDim.new(0, 4),
						PaddingBottom = UDim.new(0, 4),
						PaddingLeft = UDim.new(0, 8),
						PaddingRight = UDim.new(0, 8),
					})
					index:Create("UIListLayout", {
						Parent = items.Badge.Instance,
						Padding = UDim.new(0, 5),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.BadgeIcon = index
						:Create("ImageLabel", {
							Parent = items.Badge.Instance,
							LayoutOrder = 1,
							Image = tbl5.CrownSmall,
							ImageColor3 = preset.Accent,
							BackgroundTransparency = 1,
							Size = udim22(12, 12),
						})
						:Themify("Accent", "ImageColor3")
					items.BadgeTitle = index
						:Create("TextLabel", {
							Parent = items.Badge.Instance,
							LayoutOrder = 2,
							Text = "Paid",
							FontFace = tbl4.Medium,
							TextColor3 = preset.Accent,
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
							RichText = false,
						})
						:Themify("Accent", "TextColor3")
					index:Create("UIPadding", { Parent = items.BadgeTitle.Instance, PaddingBottom = UDim.new(0, 1) })
					index:Create("UIGradient", { Parent = items.Badge.Instance, Rotation = 90, Color = tbl6.Element })
					index:Create("UIShadow", { Parent = items.Badge.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
					fn16(items.Details, 2)
					items.Body = index:Create(
						"Frame",
						{ Parent = items.Details.Instance, LayoutOrder = 3, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 0) }
					)
					index:Create("UIFlexItem", { Parent = items.Body.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create(
						"UIPadding",
						{ Parent = items.Body.Instance, PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 8) }
					)
					index:Create(
						"UIListLayout",
						{ Parent = items.Body.Instance, Padding = UDim.new(0, 14), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.Scroll = index:Create("ScrollingFrame", {
						Parent = items.Body.Instance,
						LayoutOrder = 1,
						Active = true,
						BackgroundTransparency = 1,
						ClipsDescendants = false,
						Size = udim2(1, 0, 0, 0),
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						CanvasSize = udim2(0, 0, 0, 0),
						ScrollBarThickness = 0,
						ScrollingDirection = Enum.ScrollingDirection.Y,
						ElasticBehavior = Enum.ElasticBehavior.Never,
						TopImage = tbl5.Scroll,
						MidImage = tbl5.Scroll,
						BottomImage = tbl5.Scroll,
					})
					index:Create("UIFlexItem", { Parent = items.Scroll.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create(
						"UIListLayout",
						{ Parent = items.Scroll.Instance, Padding = UDim.new(0, 14), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.ScrollPadding = index:Create("UIPadding", { Parent = items.Scroll.Instance })
					items.Stats = index:Create("Frame", {
						Parent = items.Scroll.Instance,
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIListLayout", {
						Parent = items.Stats.Instance,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					for k, v4 in
						{
							{ "Updated", tbl5.Calendar, 85, 0 },
							{ "Likes", tbl5.Like, 84, 9 },
							{ "Downloads", tbl5.Download, 85, 9 },
						}
					do
						if k > 1 then
							index
								:Create(
									"Frame",
									{
										Parent = items.Stats.Instance,
										LayoutOrder = k * 2 - 1,
										BackgroundColor3 = preset.Outline,
										Size = udim22(1, 30),
									}
								)
								:Themify("Outline", "BackgroundColor3")
						end
						local tween = index:Create("Frame", {
							Parent = items.Stats.Instance,
							LayoutOrder = k * 2,
							BackgroundTransparency = 1,
							Size = udim2(0, v4[3], 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						index:Create(
							"UIListLayout",
							{ Parent = tween.Instance, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }
						)
						index:Create("UIPadding", { Parent = tween.Instance, PaddingLeft = UDim.new(0, v4[4]) })
						index:Create("UIPadding", {
							Parent = index
								:Create("TextLabel", {
									Parent = tween.Instance,
									LayoutOrder = 1,
									Text = v4[1],
									FontFace = tbl4.Medium,
									TextColor3 = preset.Unselected,
									TextXAlignment = Enum.TextXAlignment.Left,
									BackgroundTransparency = 1,
									AutomaticSize = Enum.AutomaticSize.XY,
									RichText = false,
								})
								:Themify("Unselected", "TextColor3").Instance,
							PaddingBottom = UDim.new(0, 1),
						})
						local tween2 = index:Create(
							"Frame",
							{
								Parent = tween.Instance,
								LayoutOrder = 2,
								BackgroundTransparency = 1,
								AutomaticSize = Enum.AutomaticSize.XY,
							}
						)
						index:Create("UIListLayout", {
							Parent = tween2.Instance,
							Padding = UDim.new(0, 6),
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
						index:Create("UIPadding", { Parent = tween2.Instance, PaddingBottom = UDim.new(0, 1) })
						index
							:Create("ImageLabel", {
								Parent = tween2.Instance,
								LayoutOrder = 1,
								Image = v4[2],
								ImageColor3 = preset.Unselected,
								BackgroundTransparency = 1,
								Size = udim22(14, 14),
							})
							:Themify("Unselected", "ImageColor3")
						items[v4[1] .. "Value"] = index:Create("TextLabel", {
							Parent = tween2.Instance,
							LayoutOrder = 2,
							Text = "-",
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
							RichText = false,
						})
						index:Create("UIPadding", { Parent = items[v4[1] .. "Value"].Instance, PaddingBottom = UDim.new(0, 1) })
					end
					items.About = fn17(items.Scroll, tbl5.File, "Description", 0)
					items.About.Instance.LayoutOrder = 2
					items.Description = index
						:Create("TextLabel", {
							Parent = items.About.Instance,
							LayoutOrder = 2,
							Text = "",
							FontFace = tbl4.Medium,
							TextColor3 = preset.Unselected,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextWrapped = true,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							RichText = false,
						})
						:Themify("Unselected", "TextColor3")
					index:Create(
						"UIPadding",
						{ Parent = items.Description.Instance, PaddingBottom = UDim.new(0, 1), PaddingLeft = UDim.new(0, 1) }
					)
					items.TagSection = fn17(items.Scroll, tbl5.Tag, "Tags", 1)
					items.TagSection.Instance.LayoutOrder = 3
					items.TagList = index:Create("Frame", {
						Parent = items.TagSection.Instance,
						LayoutOrder = 2,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIListLayout", {
						Parent = items.TagList.Instance,
						Padding = UDim.new(0, 6),
						Wraps = true,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					items.Card = index
						:Create("Frame", {
							Parent = items.Body.Instance,
							LayoutOrder = 2,
							BackgroundColor3 = preset.Background,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						:Themify("Background", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.Card.Instance, CornerRadius = UDim.new(0, 4) })
					index:Create("UIGradient", { Parent = items.Card.Instance, Rotation = 90, Color = tbl6.Button })
					index:Create("UIShadow", { Parent = items.Card.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
					index
						:Create("UIStroke", {
							Parent = items.Card.Instance,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							BorderOffset = UDim.new(0, -1),
							Color = preset.Outline,
							Transparency = 0.5,
						})
						:Themify("Outline", "Color")
					index:Create("UIPadding", {
						Parent = items.Card.Instance,
						PaddingTop = UDim.new(0, 10),
						PaddingBottom = UDim.new(0, 10),
						PaddingLeft = UDim.new(0, 10),
						PaddingRight = UDim.new(0, 10),
					})
					index:Create(
						"UIListLayout",
						{ Parent = items.Card.Instance, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.CardTop = index:Create("Frame", {
						Parent = items.Card.Instance,
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIListLayout", {
						Parent = items.CardTop.Instance,
						Padding = UDim.new(0, 10),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					items.Crown = index
						:Create("ImageLabel", {
							Parent = items.CardTop.Instance,
							LayoutOrder = 1,
							Image = tbl5.Crown,
							ImageColor3 = preset.Accent,
							BackgroundTransparency = 1,
							Size = udim22(26, 26),
						})
						:Themify("Accent", "ImageColor3")
					index
						:Create(
							"UIShadow",
							{
								Parent = items.Crown.Instance,
								BlurRadius = UDim.new(0, 10),
								Color = preset.Accent,
								Transparency = 0.85,
							}
						)
						:Themify("Accent", "Color")
					items.CardInfo = index:Create(
						"Frame",
						{
							Parent = items.CardTop.Instance,
							LayoutOrder = 2,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.Y,
						}
					)
					index:Create("UIFlexItem", { Parent = items.CardInfo.Instance, FlexMode = Enum.UIFlexMode.Fill })
					index:Create(
						"UIListLayout",
						{ Parent = items.CardInfo.Instance, Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.CardTitle = index:Create("TextLabel", {
						Parent = items.CardInfo.Instance,
						LayoutOrder = 1,
						Text = "Premium Configuration",
						TextSize = 16,
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.XY,
						RichText = false,
					})
					index:Create("UIPadding", { Parent = items.CardTitle.Instance, PaddingBottom = UDim.new(0, 2) })
					items.CardDescription = index
						:Create("TextLabel", {
							Parent = items.CardInfo.Instance,
							LayoutOrder = 2,
							Text = [[This configuration is premium and requires a purchase to use.]],
							FontFace = tbl4.Medium,
							TextColor3 = preset.Unselected,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextWrapped = true,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							RichText = false,
						})
						:Themify("Unselected", "TextColor3")
					index:Create("UIPadding", { Parent = items.CardDescription.Instance, PaddingBottom = UDim.new(0, 1) })
					items.CardClose = index
						:Create("ImageButton", {
							Parent = items.CardTop.Instance,
							LayoutOrder = 3,
							Image = tbl5.X,
							ImageColor3 = preset.Unselected,
							BackgroundTransparency = 1,
							Size = udim22(10, 10),
						})
						:Themify("Unselected", "ImageColor3")
						:Themify("TextColor", "ImageColor3")
					items.CardButtons = index
						:Create(
							"Frame",
							{ Parent = items.Card.Instance, LayoutOrder = 2, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 28) }
						)
						:Spread(8)
					index:Create("UIListLayout", {
						Parent = items.CardButtons.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items.Tertiary = items.CardButtons:CreateActionButton({ LayoutOrder = 1 })
					items.Secondary = items.CardButtons:CreateActionButton({ LayoutOrder = 2 })
					items.Primary = items.CardButtons:CreateActionButton({ LayoutOrder = 3, Accent = true })
				end
				local fn15 = function()
					local n3 = math.floor(items.Holder.Instance.AbsoluteSize.X) - 10
					local n4 = math.floor(n3 * 315 / 587 + 0.5)
					items.Browser.Instance.Size = udim2(0, n4, 1, 0)
					items.Details.Instance.Size = udim2(0, n3 - n4, 1, 0)
				end
				items.Holder:OnPropertyChange("AbsoluteSize", fn15)
				fn15()
				local fn16 = function(arg3)
					local tbl12 = { Hovered = false }
					tbl12.Frame = index
						:Create("TextButton", {
							Parent = items.List.Instance,
							LayoutOrder = arg3,
							Visible = false,
							BackgroundColor3 = preset.OtherBackgrounds,
							Size = udim2(1, 0, 0, 34),
						})
						:Themify("OtherBackgrounds", "BackgroundColor3")
					index:Create("UICorner", { Parent = tbl12.Frame.Instance, CornerRadius = UDim.new(0, 4) })
					index:Create("UIGradient", { Parent = tbl12.Frame.Instance, Rotation = 90, Color = tbl6.Element })
					index:Create("UIShadow", { Parent = tbl12.Frame.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 })
					tbl12.Stroke = index
						:Create("UIStroke", {
							Parent = tbl12.Frame.Instance,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							BorderOffset = UDim.new(0, -1),
							Color = preset.Accent,
							Transparency = 1,
						})
						:Themify("Accent", "Color")
					tbl12.Content = index:Create(
						"Frame",
						{ Parent = tbl12.Frame.Instance, BackgroundTransparency = 1, Size = udim2(1, 0, 1, 0) }
					)
					index:Create("UIListLayout", {
						Parent = tbl12.Content.Instance,
						Padding = UDim.new(0, 10),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					index:Create(
						"UIPadding",
						{ Parent = tbl12.Content.Instance, PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 10) }
					)
					tbl12.User = index:Create(
						"Frame",
						{ Parent = tbl12.Content.Instance, LayoutOrder = 1, BackgroundTransparency = 1, Size = udim2(0, 76, 1, 0) }
					)
					index:Create("UIListLayout", {
						Parent = tbl12.User.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					tbl12.Avatar = index
						:Create("ImageLabel", {
							Parent = tbl12.User.Instance,
							LayoutOrder = 1,
							Image = "",
							BackgroundColor3 = preset.LowContrast,
							Size = udim22(22, 22),
						})
						:Themify("LowContrast", "BackgroundColor3")
					index:Create("UICorner", { Parent = tbl12.Avatar.Instance, CornerRadius = UDim.new(1, 0) })
					index
						:Create("UIStroke", { Parent = tbl12.Avatar.Instance, Color = preset.Outline, Transparency = 0.5 })
						:Themify("Outline", "Color")
					for k, v4 in
						{ { "Creator", tbl12.User, 2, 0 }, { "Title", tbl12.Content, 2, 0 }, { "Date", tbl12.Content, 3, 62 } }
					do
						local v5 = index
							:Create("TextLabel", {
								Parent = v4[2].Instance,
								LayoutOrder = v4[3],
								Text = "",
								TextColor3 = v4[1] == "Date" and preset.Unselected or preset.TextColor,
								TextXAlignment = Enum.TextXAlignment.Left,
								TextTruncate = Enum.TextTruncate.AtEnd,
								BackgroundTransparency = 1,
								Size = udim2(0, v4[4], 1, 0),
								RichText = false,
							})
							:Themify(v4[1] == "Date" and "Unselected" or "TextColor", "TextColor3")
						index:Create("UIPadding", { Parent = v5.Instance, PaddingBottom = UDim.new(0, 2) })
						if v4[4] == 0 then
							index:Create("UIFlexItem", { Parent = v5.Instance, FlexMode = Enum.UIFlexMode.Fill })
						end
						tbl12[v4[1]] = v5
					end
					tbl12.Status = index
						:Create("ImageButton", {
							Parent = tbl12.Content.Instance,
							LayoutOrder = 4,
							Image = tbl5.Lock,
							ImageColor3 = preset.Accent,
							BackgroundTransparency = 1,
							Size = udim22(14, 14),
						})
						:Themify("Accent", "ImageColor3")
						:Themify("Unselected", "ImageColor3")
						:Themify("TextColor", "ImageColor3")
					tbl12.Glow = index
						:Create(
							"UIShadow",
							{
								Parent = tbl12.Status.Instance,
								BlurRadius = UDim.new(0, 10),
								Color = preset.Accent,
								Transparency = 0.85,
							}
						)
						:Themify("Accent", "Color")
					tbl12.Update = function(arg4)
						local flag = tbl12.Data ~= nil and tbl12.Data == tbl10.Selected
						tbl12.Status.Instance.Image = tbl10.Premium and tbl5.Download or tbl5.Lock
						tbl12.Glow.Instance.Enabled = not tbl10.Premium
						tbl12.Stroke:Apply({ Transparency = (not flag and tbl12.Hovered) and 0.7 or 1 }, arg4)
						tbl12.Status:Apply({
							ImageColor3 = not tbl10.Premium and preset.Accent
								or ((flag or tbl12.StatusHovered) and preset.TextColor or preset.Unselected),
						}, arg4)
					end
					tbl12.Set = function(data)
						tbl12.Data = data
						tbl12.Frame.Instance.Visible = data ~= nil
						if not data then
							return
						end
						tbl12.Avatar.Instance.Image = fn13(data, 48)
						tbl12.Creator.Instance.Text = data.Creator
						tbl12.Title.Instance.Text = data.Name
						tbl12.Date.Instance.Text = fn10(data.Updated)
						tbl12.Update(true)
					end
					tbl12.Frame:OnHover(function()
						tbl12.Hovered = true
						tbl12.Update()
					end, function()
						tbl12.Hovered = false
						tbl12.Update()
					end)
					tbl12.Status:OnHover(function()
						tbl12.StatusHovered = true
						tbl12.Update()
					end, function()
						tbl12.StatusHovered = false
						tbl12.Update()
					end)
					tbl12.Frame:OnClick(function()
						if not tbl12.Data then
							return
						end
						local flag = tbl12.LastData == tbl12.Data and tick() - (tbl12.LastClick or 0) < 0.35
						tbl12.LastData = tbl12.Data
						tbl12.LastClick = flag and 0 or tick()
						tbl10.Select(tbl12.Data)
						if flag and tbl10.Premium then
							tbl10.ConfirmLoad(tbl12.Data)
						end
					end)
					tbl12.Status:OnClick(function()
						if not tbl12.Data then
							return
						end
						tbl10.Select(tbl12.Data)
						tbl10.Download(tbl12.Data)
					end)
					index:RegisterThemeRefresh(function()
						tbl12.Update(true)
					end)
					tbl10.Rows[arg3] = tbl12
					return tbl12
				end
				local fn17 = function(arg3, arg4, arg5)
					local OtherBackgrounds = index
						:Create(
							"Frame",
							{
								Parent = arg3.Instance,
								BackgroundColor3 = preset.OtherBackgrounds,
								AutomaticSize = Enum.AutomaticSize.XY,
							}
						)
						:Themify("OtherBackgrounds", "BackgroundColor3")
					index:Create("UICorner", { Parent = OtherBackgrounds.Instance, CornerRadius = UDim.new(0, 3) })
					index
						:Create("UIStroke", {
							Parent = OtherBackgrounds.Instance,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							BorderOffset = UDim.new(0, -1),
							Color = preset.Outline,
						})
						:Themify("Outline", "Color")
					index:Create("UIPadding", {
						Parent = OtherBackgrounds.Instance,
						PaddingTop = UDim.new(0, arg5 and 4 or 5),
						PaddingBottom = UDim.new(0, arg5 and 5 or 4),
						PaddingLeft = UDim.new(0, 7),
						PaddingRight = UDim.new(0, arg5 and 6 or 8),
					})
					index:Create("UIListLayout", {
						Parent = OtherBackgrounds.Instance,
						Padding = UDim.new(0, 5),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					OtherBackgrounds.Title = index:Create("TextLabel", {
						Parent = OtherBackgrounds.Instance,
						LayoutOrder = 2,
						Text = arg4,
						FontFace = tbl4.Medium,
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.XY,
						RichText = false,
					})
					index:Create(
						"UIPadding",
						{ Parent = OtherBackgrounds.Title.Instance, PaddingBottom = UDim.new(0, arg5 and 0 or 1) }
					)
					index:Create("UIGradient", { Parent = OtherBackgrounds.Instance, Rotation = 90, Color = tbl6.Element })
					index:Create(
						"UIShadow",
						{ Parent = OtherBackgrounds.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
					)
					if arg5 then
						local tween = index:Create(
							"Frame",
							{ Parent = OtherBackgrounds.Instance, LayoutOrder = 3, BackgroundTransparency = 1, Size = udim22(10, 15) }
						)
						OtherBackgrounds.Remove = index
							:Create("ImageButton", {
								Parent = tween.Instance,
								Image = tbl5.X,
								ImageColor3 = preset.Unselected,
								BackgroundTransparency = 1,
								Position = udim22(0, 3),
								Size = udim22(10, 10),
							})
							:Themify("Unselected", "ImageColor3")
							:Themify("TextColor", "ImageColor3")
						OtherBackgrounds.Remove:OnHover(function()
							OtherBackgrounds.Remove:Apply({ ImageColor3 = preset.TextColor })
						end, function()
							OtherBackgrounds.Remove:Apply({ ImageColor3 = preset.Unselected })
						end)
					end
					return OtherBackgrounds
				end
				local fn18 = function(arg3, arg4)
					local v4, v5
					if tbl10.Sort == "Creator" then
						v4, v5 = string.lower(arg3.Creator), string.lower(arg4.Creator)
					elseif tbl10.Sort == "Config Name" then
						v4, v5 = string.lower(arg3.Name), string.lower(arg4.Name)
					else
						v4, v5 = fn9(arg3.Updated), fn9(arg4.Updated)
					end
					if v4 ~= v5 then
						if tbl10.Descending then
							return v4 > v5
						end
						return v4 < v5
					end
					local v6, v7 = fn9(arg3.Updated), fn9(arg4.Updated)
					if v6 ~= v7 then
						return v6 > v7
					end
					return arg3.Order < arg4.Order
				end
				local fn19 = function(arg3)
					if
						tbl10.Filter == "My Configs"
						and arg3.Own ~= true
						and arg3.UserId ~= localPlayer.UserId
						and arg3.Creator ~= localPlayer.Name
					then
						return false
					end
					if tbl10.Filter == "Liked" and not arg3.Liked then
						return false
					end
					local query = tbl10.Query
					if
						query == ""
						or string.find(string.lower(arg3.Name), query, 1, true)
						or string.find(string.lower(arg3.Creator), query, 1, true)
					then
						return true
					end
					for k, v4 in arg3.Tags do
						if string.find(string.lower(tostring(v4)), query, 1, true) then
							return true
						end
					end
					return false
				end
				tbl10.UpdateHeader = function(arg3)
					for k, v4 in tbl10.Columns do
						local flag = tbl10.Sort == v4.Name
						v4.Arrow.Instance.Image = flag and tbl5.SortUp or tbl5.SortBoth
						v4.Arrow.Instance.Size = flag and udim22(7, 4) or udim22(7, 10)
						v4.Arrow.Instance.Position = flag and udim22(0, 3) or udim22(0, 0)
						v4.Arrow.Instance.Rotation = flag and tbl10.Descending and 180 or 0
						v4.Arrow:Apply({ ImageColor3 = flag and preset.Accent or preset.Unselected }, arg3)
						v4.Title:Apply({ TextColor3 = flag and preset.TextColor or preset.Unselected }, arg3)
					end
				end
				tbl10.RenderPages = function()
					local pageCount, current = tbl10.PageCount, tbl10.Current
					local tbl12
					if pageCount <= 5 then
						tbl12 = {}
						for i = 1, pageCount do
							tbl12[i] = i
						end
					elseif current <= 3 then
						tbl12 = { 1, 2, 3, false, pageCount }
					elseif current >= pageCount - 2 then
						tbl12 = { 1, false, pageCount - 2, pageCount - 1, pageCount }
					else
						tbl12 = { 1, false, current, false, pageCount }
					end
					local n3, n4 = 0, 0
					for k, v4 in tbl12 do
						if v4 then
							n3 += 1
							local v5 = tbl10.PageButtons[n3]
							local selected = v4 == current
							v5.Number = v4
							v5.Frame.Instance.Visible = true
							v5.Frame.Instance.LayoutOrder = k
							v5.Title.Instance.Text = tostring(v4)
							if v5.Selected ~= selected then
								v5.Selected = selected
								v5.Update()
							end
						else
							n4 += 1
							tbl10.Ellipses[n4].Instance.Visible = true
							tbl10.Ellipses[n4].Instance.LayoutOrder = k
						end
					end
					for i = n3 + 1, #tbl10.PageButtons do
						tbl10.PageButtons[i].Frame.Instance.Visible = false
					end
					for i = n4 + 1, #tbl10.Ellipses do
						tbl10.Ellipses[i].Instance.Visible = false
					end
				end
				tbl10.Render = function()
					local n3 = (tbl10.Current - 1) * tbl10.PageSize
					local n4 = #tbl10.Shown
					for i = 1, math.max(tbl10.PageSize, #tbl10.Rows) do
						local flag = tbl10.Rows[i] or (i <= tbl10.PageSize and fn16(i))
						if flag then
							flag.Set(i <= tbl10.PageSize and tbl10.Shown[n3 + i] or nil)
						end
					end
					items.Count.Instance.Text = n4 == 0 and "0 configs"
						or string.format(
							"%d-%d of %d %s",
							n3 + 1,
							math.min(n3 + tbl10.PageSize, n4),
							n4,
							n4 == 1 and "config" or "configs"
						)
					items.Empty.Instance.Visible = n4 == 0
					tbl10.UpdateSelector(true)
					tbl10.RenderPages()
				end
				tbl10.UpdateSelector = function(arg3)
					local v4
					for k, v5 in tbl10.Rows do
						if v5.Data ~= nil and v5.Data == tbl10.Selected and v5.Frame.Instance.Visible then
							v4 = k
						end
					end
					local selectorShown = v4 ~= nil
					local v5 = udim22(0, ((v4 or 1) - 1) * 38)
					if selectorShown and not tbl10.SelectorShown then
						items.Selector.Instance.Position = v5
					end
					tbl10.SelectorShown = selectorShown
					items.Selector.Instance.Visible = true
					if selectorShown then
						items.Selector:Apply({ Position = v5 }, arg3)
					end
					items.SelectorStroke:Apply({ Transparency = selectorShown and 0 or 1 }, arg3)
				end
				tbl10.Rebuild = function()
					local shown = {}
					for k, v4 in tbl10.Configs do
						if fn19(v4) then
							shown[#shown + 1] = v4
						end
					end
					table.sort(shown, fn18)
					tbl10.Shown = shown
					tbl10.PageCount = math.max(1, math.ceil(#shown / tbl10.PageSize))
					tbl10.Current = math.clamp(tbl10.Current, 1, tbl10.PageCount)
					tbl10.Render()
				end
				tbl10.SetPage = function(current)
					current = math.clamp(current, 1, tbl10.PageCount)
					if current == tbl10.Current then
						return
					end
					tbl10.Current = current
					tbl10.Render()
				end
				tbl10.RenderChips = function(arg3)
					local tags = arg3 and arg3.Tags or {}
					for k, v4 in tags do
						local v5 = tbl10.Chips[k]
						if not v5 then
							v5 = fn17(items.TagList, "")
							v5.Instance.LayoutOrder = k
							tbl10.Chips[k] = v5
						end
						v5.Instance.Visible = true
						v5.Title.Instance.Text = tostring(v4)
					end
					for i = #tags + 1, #tbl10.Chips do
						tbl10.Chips[i].Instance.Visible = false
					end
					items.TagSection.Instance.Visible = #tags > 0
				end
				tbl10.RenderCard = function()
					local selected = tbl10.Selected
					local premium = tbl10.Premium
					local flag = selected and selected.Own == true
					local flag2 = selected and selected.Shop == true and not flag
					local flag3 = selected and selected.Paid == true
					local flag4 = selected and (selected.Owned == true or selected.CanLoad == true or (flag2 and not flag3))
					items.Card.Instance.Visible = not premium and selected ~= nil and not tbl10.Dismissed[selected]
					items.CardButtons.Instance.Parent = premium and items.Body.Instance or items.Card.Instance
					items.CardButtons.Instance.Visible = selected ~= nil
					items.Tertiary.Instance.Visible = flag == true
					items.Tertiary.Title.Instance.Text = "Edit"
					if flag then
						items.Secondary.Title.Instance.Text = mobile and "Update" or "Update Config"
						items.Secondary.Title:Apply({ TextColor3 = preset.TextColor }, true)
						items.Primary.Title.Instance.Text = mobile and "Load" or "Load Config"
					elseif flag2 then
						items.Secondary.Title.Instance.Text = "Showcase"
						items.Secondary.Title:Apply({ TextColor3 = preset.TextColor }, true)
						if flag3 then
							items.Primary.Title.Instance.Text = "Purchase"
						else
							items.Primary.Title.Instance.Text = mobile and "Get" or "Get Config"
						end
					else
						items.Secondary.Title.Instance.Text = premium and (selected and selected.Liked and "Liked" or "Like")
							or "Showcase"
						items.Secondary.Title:Apply(
							{ TextColor3 = premium and selected and selected.Liked and preset.Accent or preset.TextColor },
							true
						)
						if flag4 or premium then
							items.Primary.Title.Instance.Text = premium and (mobile and "Load" or "Load Config")
								or (mobile and "Get" or "Get Config")
						else
							items.Primary.Title.Instance.Text = "Purchase"
						end
					end
				end
				tbl10.RenderDetails = function(arg3)
					local selected = tbl10.Selected
					items.Avatar.Instance.Image = selected and fn13(selected, 150) or ""
					items.Name.Instance.Text = selected and selected.Name or "No Config Selected"
					index:SetRich(
						items.Creator,
						selected and ("by <text>" .. selected.Creator .. "</text>") or "Pick a config from the list"
					)
					items.Badge.Instance.Visible = selected ~= nil and selected.Paid == true and not mobile
					items.BadgeIcon.Instance.Image = tbl5.CrownSmall
					items.BadgeTitle.Instance.Text = "Paid"
					items.BadgePadding.Instance.PaddingLeft = UDim.new(0, 8)
					items.UpdatedValue.Instance.Text = selected and fn10(selected.Updated) or "-"
					items.LikesValue.Instance.Text = selected and fn8(selected.Likes) or "-"
					items.DownloadsValue.Instance.Text = selected and fn8(selected.Downloads) or "-"
					items.About.Instance.Visible = selected ~= nil
					items.Description.Instance.Text = selected
							and (selected.Description ~= "" and selected.Description or "No description.")
						or ""
					tbl10.RenderChips(selected)
					tbl10.RenderCard()
				end
				tbl10.Select = function(selected, arg3)
					local flag = tbl10.Selected ~= selected
					tbl10.Selected = selected
					for k, v4 in tbl10.Rows do
						v4.Update(arg3)
					end
					tbl10.UpdateSelector(arg3)
					if flag then
						items.Scroll.Instance.CanvasPosition = Vector2.zero
					end
					tbl10.RenderDetails(arg3)
				end
				tbl10.SetConfigs = function(arg3)
					tbl10.Configs = {}
					for k, v4 in arg3 or {} do
						table.insert(tbl10.Configs, fn14(v4))
					end
					tbl10.Rebuild()
					if not (tbl10.Selected and table.find(tbl10.Configs, tbl10.Selected)) then
						tbl10.Select(tbl10.Shown[1], true)
					end
				end
				tbl10.AddConfig = function(arg3)
					table.insert(tbl10.Configs, fn14(arg3))
					tbl10.Rebuild()
					return arg3
				end
				tbl10.RemoveConfig = function(arg3)
					local v4 = table.find(tbl10.Configs, arg3)
					if not v4 then
						return
					end
					table.remove(tbl10.Configs, v4)
					tbl10.Rebuild()
					if tbl10.Selected == arg3 then
						tbl10.Select(tbl10.Shown[1])
					end
				end
				tbl10.Reveal = function(arg3)
					local v4 = table.find(tbl10.Shown, arg3)
					if v4 then
						tbl10.SetPage(math.ceil(v4 / tbl10.PageSize))
					end
					tbl10.Select(arg3)
				end
				tbl10.SetPremium = function(arg3)
					tbl10.Premium = arg3 == true
					items.CreateLock.Instance.Visible = not tbl10.Premium
					for k, v4 in tbl10.Rows do
						v4.Update(true)
					end
					tbl10.RenderDetails(true)
				end
				tbl10.SetCanSell = function(arg3)
					tbl10.CanSell = arg3 == true
					if tbl10.CreatePopup and tbl10.CreatePopup.SyncSeller then
						tbl10.CreatePopup.SyncSeller()
					end
				end
				tbl10.Alert = function(arg3, arg4)
					index:Notify({ Title = arg3, Description = arg4, Duration = 3 })
				end
				tbl10.Locked = function(arg3)
					if tick() - (tbl10.LockedTick or 0) < 2 then
						return
					end
					tbl10.LockedTick = tick()
					tbl10.Alert(
						arg3.Name .. " is a Premium config",
						"Buy " .. tbl10.PremiumName .. " at <accent>" .. link .. "</accent> to load it"
					)
				end
				tbl10.Download = function(arg3)
					if not arg3 then
						return
					end
					if not tbl10.Premium then
						tbl10.Locked(arg3)
						return
					end
					local data = arg3.Data
					if tbl10.Callbacks.Download then
						local v4 = tbl10.Callbacks.Download(arg3)
						if v4 == false then
							return
						end
						if v4 ~= nil then
							data = v4
						end
					end
					if type(data) ~= "table" and type(data) ~= "string" then
						return
					end
					local data2 = type(data) == "table" and table.clone(data) or Services.HttpService:JSONDecode(data)
					local v4 = index:DoPathParts(arg3.Name)
					data2._author = arg3.Creator
					data2._date = os.date("%d/%m/%Y %H:%M")
					writefile(index:GetConfigPath(v4), Services.HttpService:JSONEncode(data2))
					arg3.Downloads += 1
					if tbl10.Selected == arg3 then
						items.DownloadsValue.Instance.Text = fn8(arg3.Downloads)
					end
					if index.ConfigList then
						index.ConfigList:UpdateConfigList()
						index.ConfigList.Set(v4)
					end
					tbl10.Alert("Config Downloaded", "Saved <accent>" .. arg3.Name .. "</accent> to your configs")
				end
				tbl10.LoadCloud = function(arg3)
					if not arg3 then
						return
					end
					if not tbl10.Premium then
						tbl10.Locked(arg3)
						return
					end
					if tbl10.Callbacks.Load then
						if tbl10.Callbacks.Load(arg3) == false then
							return
						end
					elseif arg3.Data then
						index:LoadConfig(type(arg3.Data) == "table" and Services.HttpService:JSONEncode(arg3.Data) or arg3.Data)
					end
					tbl10.Alert("Config Loaded", "Loaded <accent>" .. arg3.Name .. "</accent> by " .. arg3.Creator)
				end
				tbl10.ConfirmLoad = function(arg3)
					local v4 = index:AddPopUp({
						Title = "Load " .. arg3.Name .. "?",
						Description = "This replaces your current settings with the config by " .. arg3.Creator .. ".",
					})
					v4:AddButton({
						Text = "Load",
						Callback = function()
							v4.Close()
							tbl10.LoadCloud(arg3)
						end,
					}):AddButton({
						Text = "Cancel",
						Callback = function()
							v4.Close()
						end,
					})
				end
				tbl10.Like = function(arg3)
					arg3.Liked = not arg3.Liked
					arg3.Likes = math.max(0, arg3.Likes + (arg3.Liked and 1 or -1))
					if tbl10.Selected == arg3 then
						items.LikesValue.Instance.Text = fn8(arg3.Likes)
						tbl10.RenderCard()
					end
					if tbl10.Callbacks.Like then
						tbl10.Callbacks.Like(arg3, arg3.Liked)
					end
					if tbl10.Filter == "Liked" then
						tbl10.Rebuild()
					end
				end
				tbl10.Purchase = function(arg3)
					if tbl10.Callbacks.Purchase then
						tbl10.Callbacks.Purchase(arg3)
						return
					end
					setclipboard("https://" .. link)
					tbl10.Alert("Link Copied", "Copied <accent>" .. link .. "</accent> to your clipboard")
				end
				tbl10.Showcase = function(arg3)
					if tbl10.Callbacks.Showcase then
						tbl10.Callbacks.Showcase(arg3)
						return
					end
					if arg3.Showcase then
						setclipboard(arg3.Showcase)
						tbl10.Alert("Showcase Copied", "Copied the <accent>" .. arg3.Name .. "</accent> showcase link")
						return
					end
					tbl10.Alert(
						arg3.Name .. " Showcase",
						arg3.Description ~= "" and arg3.Description or "This config has no showcase yet"
					)
				end
				tbl10.UpdateCloud = function(arg3)
					if not arg3 or arg3.Own ~= true then
						return
					end
					if tbl10.Callbacks.Update and tbl10.Callbacks.Update(arg3) == false then
						return
					end
				end
				tbl10.EditCloud = function(arg3)
					if not arg3 or arg3.Own ~= true then
						return
					end
					if tbl10.CreatePopup and tbl10.CreatePopup.Show then
						tbl10.CreatePopup.Show(arg3)
					end
				end
				items.Tertiary:OnClick(function()
					local selected = tbl10.Selected
					if not selected or selected.Own ~= true then
						return
					end
					items.Tertiary.Press()
					tbl10.EditCloud(selected)
				end)
				items.Secondary:OnClick(function()
					local selected = tbl10.Selected
					if not selected then
						return
					end
					items.Secondary.Press()
					if selected.Own == true then
						tbl10.UpdateCloud(selected)
					elseif selected.Shop == true then
						tbl10.Showcase(selected)
					elseif tbl10.Premium then
						tbl10.Like(selected)
					else
						tbl10.Showcase(selected)
					end
				end)
				items.Primary:OnClick(function()
					local selected = tbl10.Selected
					if not selected then
						return
					end
					items.Primary.Press()
					local flag = selected.Shop == true and selected.Own ~= true
					local flag2 = selected.Paid == true
					if flag and flag2 then
						tbl10.Purchase(selected)
					elseif
						selected.Own == true
						or selected.Owned == true
						or selected.CanLoad == true
						or (flag and not flag2)
						or tbl10.Premium
					then
						tbl10.LoadCloud(selected)
					else
						tbl10.Purchase(selected)
					end
				end)
				items.CardClose:OnHover(function()
					items.CardClose:Apply({ ImageColor3 = preset.TextColor })
				end, function()
					items.CardClose:Apply({ ImageColor3 = preset.Unselected })
				end)
				items.CardClose:OnClick(function()
					if tbl10.Selected then
						tbl10.Dismissed[tbl10.Selected] = true
						tbl10.RenderCard()
					end
				end)
				items.Scroll:OnPropertyChange("AbsoluteCanvasSize", function()
					local instance2 = items.Scroll.Instance
					local clipsDescendants = instance2.AbsoluteCanvasSize.Y > instance2.AbsoluteWindowSize.Y + 1
					instance2.ClipsDescendants = clipsDescendants
					instance2.ScrollBarThickness = clipsDescendants and 3 or 0
					items.ScrollPadding.Instance.PaddingRight = UDim.new(0, clipsDescendants and 9 or 0)
				end)
				items.List:OnPropertyChange("AbsoluteSize", function()
					local pageSize = math.max(1, math.floor((items.List.Instance.AbsoluteSize.Y + 4) / 38))
					if pageSize ~= tbl10.PageSize then
						local n3 = (tbl10.Current - 1) * tbl10.PageSize + 1
						tbl10.PageSize = pageSize
						tbl10.Current = math.ceil(n3 / pageSize)
						tbl10.Rebuild()
					end
				end)
				tbl10.FilterDropdown = {
					Options = { "All Configs", "My Configs", "Liked" },
					MaxOptions = 3,
					MinWidth = 150,
					ScrollBarThickness = 0,
					Items = { Outline = items.Filter },
					IsSelected = function(arg3)
						return tbl10.Filter == arg3
					end,
					Select = function(filter)
						tbl10.Filter = filter
						tbl10.Current = 1
						tbl10.Rebuild()
						index:GetDropdownPopup().Close()
					end,
					OnClose = function()
						items.FilterIcon:Apply({
							ImageColor3 = tbl10.Filter ~= "All Configs" and preset.Accent or preset.Unselected,
						})
					end,
				}
				items.Filter:OnClick(function()
					local dropdownPopup = index:GetDropdownPopup()
					if dropdownPopup.Open and dropdownPopup.Owner == tbl10.FilterDropdown then
						dropdownPopup.Close()
						return
					end
					dropdownPopup.Show(tbl10.FilterDropdown)
					dropdownPopup.Place = function()
						local instance2 = items.Filter.Instance
						local absoluteSize = dropdownPopup.Popup.Instance.AbsoluteSize
						local viewportSize = currentCamera.ViewportSize
						local n3 = math.clamp(
							instance2.AbsolutePosition.X + instance2.AbsoluteSize.X - absoluteSize.X,
							4,
							math.max(4, viewportSize.X - absoluteSize.X - 4)
						)
						local n4 = instance2.AbsolutePosition.Y + instance2.AbsoluteSize.Y + y + 6
						dropdownPopup.Holder.Instance.Position = udim22(n3 - dropdownPopup.Pad, n4 - dropdownPopup.Pad)
					end
					items.FilterIcon:Apply({ ImageColor3 = preset.Accent })
				end)
				index:RegisterThemeRefresh(function()
					tbl10.UpdateHeader(true)
					tbl10.RenderCard()
					items.FilterIcon.Instance.ImageColor3 = tbl10.Filter ~= "All Configs" and preset.Accent or preset.Unselected
				end)
				do
					local currentWindow = index.CurrentWindow
					local dark = currentWindow.Items.Dark
					local n3 = 5
					local n4 = 4
					local createPopup =
						{ Open = false, Paid = false, Tags = {}, Images = {}, TagChips = {}, ImageChips = {}, Items = {} }
					local items2 = createPopup.Items
					items2.Holder = index:Create(
						"Frame",
						{
							Parent = dark.Instance,
							Visible = false,
							BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.XY,
							ZIndex = 60,
						}
					)
					index:Create("UIPadding", {
						Parent = items2.Holder.Instance,
						PaddingTop = UDim.new(0, 20),
						PaddingBottom = UDim.new(0, 20),
						PaddingRight = UDim.new(0, 20),
						PaddingLeft = UDim.new(0, 20),
					})
					items2.Popup = index
						:Create("Frame", {
							Parent = items2.Holder.Instance,
							Active = true,
							BackgroundColor3 = preset.SectionBackground,
							Size = udim2(0, 340, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						:Themify("SectionBackground", "BackgroundColor3")
					items2.Popup:Panel()
					index:Create("UIPadding", {
						Parent = items2.Popup.Instance,
						PaddingTop = UDim.new(0, 10),
						PaddingBottom = UDim.new(0, 11),
						PaddingRight = UDim.new(0, 10),
						PaddingLeft = UDim.new(0, 10),
					})
					index:Create(
						"UIListLayout",
						{ Parent = items2.Popup.Instance, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items2.Slide = index:Create("NumberValue", { Parent = items2.Holder.Instance, Value = -12 })
					items2.Header = index:Create(
						"Frame",
						{ Parent = items2.Popup.Instance, LayoutOrder = 1, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 16) }
					)
					index:Create("UIListLayout", {
						Parent = items2.Header.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items2.Title = index:Create("TextLabel", {
						Parent = items2.Header.Instance,
						LayoutOrder = 1,
						Text = "Create Config",
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						Size = udim2(0, 0, 1, 0),
						RichText = false,
					})
					index:Create("UIPadding", { Parent = items2.Title.Instance, PaddingBottom = UDim.new(0, 1) })
					index:Create("UIFlexItem", { Parent = items2.Title.Instance, FlexMode = Enum.UIFlexMode.Fill })
					items2.Close = index
						:Create("ImageButton", {
							Parent = items2.Header.Instance,
							LayoutOrder = 2,
							Image = tbl5.X,
							ImageColor3 = preset.Unselected,
							BackgroundTransparency = 1,
							Size = udim22(10, 10),
						})
						:Themify("Unselected", "ImageColor3")
						:Themify("TextColor", "ImageColor3")
					items2.Line = index
						:Create(
							"Frame",
							{
								Parent = items2.Popup.Instance,
								LayoutOrder = 2,
								BackgroundColor3 = preset.Accent,
								Size = udim2(1, 0, 0, 1),
							}
						)
						:Themify("Accent", "BackgroundColor3")
					index:Create("UIGradient", { Parent = items2.Line.Instance, Transparency = tbl6.LineCenter })
					index
						:Create(
							"UIShadow",
							{
								Parent = items2.Line.Instance,
								BlurRadius = UDim.new(0, 10),
								Color = preset.Accent,
								Transparency = 0.85,
							}
						)
						:Themify("Accent", "Color")
					local fn20 = function(arg3, arg4, arg5)
						local tbl12 = { Max = arg4 }
						tbl12.Frame = index:Create("Frame", {
							Parent = items2.Popup.Instance,
							LayoutOrder = arg5,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						index:Create(
							"UIListLayout",
							{ Parent = tbl12.Frame.Instance, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }
						)
						tbl12.Label = index:Create(
							"Frame",
							{ Parent = tbl12.Frame.Instance, LayoutOrder = 1, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 16) }
						)
						index:Create("UIListLayout", {
							Parent = tbl12.Label.Instance,
							Padding = UDim.new(0, 8),
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
						tbl12.Title = index:Create("TextLabel", {
							Parent = tbl12.Label.Instance,
							LayoutOrder = 1,
							Text = arg3,
							TextXAlignment = Enum.TextXAlignment.Left,
							BackgroundTransparency = 1,
							Size = udim2(0, 0, 1, 0),
							RichText = false,
						})
						index:Create("UIPadding", { Parent = tbl12.Title.Instance, PaddingBottom = UDim.new(0, 2) })
						index:Create("UIFlexItem", { Parent = tbl12.Title.Instance, FlexMode = Enum.UIFlexMode.Fill })
						if arg4 then
							tbl12.Counter = index
								:Create("TextLabel", {
									Parent = tbl12.Label.Instance,
									LayoutOrder = 2,
									Text = "0/" .. arg4,
									TextColor3 = preset.Unselected,
									TextXAlignment = Enum.TextXAlignment.Left,
									BackgroundTransparency = 1,
									AutomaticSize = Enum.AutomaticSize.X,
									Size = udim2(0, 0, 1, 0),
									RichText = false,
								})
								:Themify("Unselected", "TextColor3")
							index:Create(
								"UIPadding",
								{ Parent = tbl12.Counter.Instance, PaddingTop = UDim.new(0, 1), PaddingBottom = UDim.new(0, 2) }
							)
						end
						return tbl12
					end
					local fn21 = function(arg3, arg4)
						local tbl12 = {}
						tbl12.Outline = index
							:Create("Frame", {
								Parent = arg3.Instance,
								LayoutOrder = arg4.LayoutOrder or 2,
								Active = true,
								BackgroundColor3 = preset.OtherBackgrounds,
								Size = arg4.Size,
							})
							:Themify("OtherBackgrounds", "BackgroundColor3")
						tbl12.Box = tbl12.Outline:Box()
						tbl12.Box.Stroke:Themify("Accent", "Color"):Themify("Danger", "Color")
						tbl12.Input = index
							:Create("TextBox", {
								Parent = tbl12.Outline.Instance,
								ClearTextOnFocus = false,
								PlaceholderText = arg4.Placeholder,
								PlaceholderColor3 = preset.Placeholder,
								Text = "",
								TextXAlignment = Enum.TextXAlignment.Left,
								TextYAlignment = arg4.MultiLine and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center,
								TextWrapped = arg4.MultiLine == true,
								MultiLine = arg4.MultiLine == true,
								BackgroundTransparency = 1,
								ClipsDescendants = true,
								Size = udim2(1, 0, 1, 0),
								RichText = false,
							})
							:Themify("Placeholder", "PlaceholderColor3")
						index:Create("UIPadding", {
							Parent = tbl12.Input.Instance,
							PaddingTop = UDim.new(0, arg4.MultiLine and 6 or 0),
							PaddingBottom = UDim.new(0, 2),
							PaddingLeft = UDim.new(0, 8),
							PaddingRight = UDim.new(0, 8),
						})
						if arg4.Fill then
							index:Create("UIFlexItem", { Parent = tbl12.Outline.Instance, FlexMode = Enum.UIFlexMode.Fill })
						end
						tbl12.Focused = false
						tbl12.Update = function(arg5)
							tbl12.Box.Stroke:Apply({
								Color = tbl12.Error and preset.Danger or (tbl12.Focused and preset.Accent or preset.Outline),
								Transparency = (tbl12.Error or tbl12.Focused) and 0.3 or 0.5,
							}, arg5)
						end
						tbl12.Flash = function()
							tbl12.Error = true
							tbl12.Update()
							task.delay(1, function()
								tbl12.Error = false
								tbl12.Update()
							end)
						end
						tbl12.Outline:OnClick(function()
							tbl12.Input.Instance:CaptureFocus()
						end)
						index:Connect(tbl12.Input.Instance.Focused, function()
							tbl12.Focused = true
							tbl12.Update()
						end)
						index:Connect(tbl12.Input.Instance.FocusLost, function(arg5)
							tbl12.Focused = false
							tbl12.Update()
							if arg5 and arg4.Enter then
								arg4.Enter()
							end
						end)
						tbl12.Input:OnPropertyChange("Text", function()
							local text = tbl12.Input.Instance.Text
							if arg4.Max and utf8.len(text) and (utf8.len(text) > arg4.Max) then
								tbl12.Input.Instance.Text = string.sub(text, 1, utf8.offset(text, arg4.Max + 1) - 1)
								return
							end
							if arg4.Changed then
								arg4.Changed(text)
							end
						end)
						index:RegisterThemeRefresh(function()
							tbl12.Update(true)
						end)
						return tbl12
					end
					local fn22 = function(arg3, arg4, arg5)
						local Accent = index
							:Create(
								"TextButton",
								{
									Parent = arg3.Instance,
									LayoutOrder = arg4,
									BackgroundColor3 = preset.OtherBackgrounds,
									Size = udim2(0, 0, 1, 0),
								}
							)
							:Themify("OtherBackgrounds", "BackgroundColor3")
							:Themify("Accent", "BackgroundColor3")
						Accent:Box()
						index:Create("UIFlexItem", { Parent = Accent.Instance, FlexMode = Enum.UIFlexMode.Fill })
						index:Create("UIPadding", {
							Parent = index:Create("TextLabel", {
								Parent = Accent.Instance,
								Text = arg5,
								TextXAlignment = Enum.TextXAlignment.Center,
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 1, 0),
							}).Instance,
							PaddingBottom = UDim.new(0, 2),
						})
						return Accent
					end
					items2.NameField = fn20("Name", 80, 4)
					items2.Name = fn21(items2.NameField.Frame, {
						Size = udim2(1, 0, 0, 28),
						Placeholder = "My config...",
						Max = 80,
						Changed = function(arg3)
							items2.NameField.Counter.Instance.Text = (utf8.len(arg3) or 0) .. "/80"
						end,
					})
					items2.DescriptionField = fn20("Description", 280, 5)
					items2.Description = fn21(items2.DescriptionField.Frame, {
						Size = udim2(1, 0, 0, 56),
						Placeholder = "One short line buyers will see",
						Max = 280,
						MultiLine = true,
						Changed = function(arg3)
							items2.DescriptionField.Counter.Instance.Text = (utf8.len(arg3) or 0) .. "/280"
						end,
					})
					items2.KindField = fn20("Listing", nil, 6)
					items2.KindField.Frame.Instance.Visible = false
					items2.KindRow = index:Create(
						"Frame",
						{
							Parent = items2.KindField.Frame.Instance,
							LayoutOrder = 2,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 28),
						}
					)
					index:Create("UIListLayout", {
						Parent = items2.KindRow.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items2.Free = fn22(items2.KindRow, 1, "Free")
					items2.Paid = fn22(items2.KindRow, 2, "Paid")
					items2.PriceField = fn20("Price (tokens)", nil, 7)
					items2.PriceField.Frame.Instance.Visible = false
					items2.Price = fn21(items2.PriceField.Frame, { Size = udim2(1, 0, 0, 28), Placeholder = "2", Max = 8 })
					items2.TagField = fn20("Tags", n3, 8)
					items2.Add = index:Create(
						"Frame",
						{
							Parent = items2.TagField.Frame.Instance,
							LayoutOrder = 2,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 28),
						}
					)
					index:Create("UIListLayout", {
						Parent = items2.Add.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items2.Tag = fn21(items2.Add, {
						LayoutOrder = 1,
						Size = udim2(0, 0, 1, 0),
						Fill = true,
						Placeholder = "Type a tag, press Enter",
						Max = 24,
						Enter = function()
							createPopup.AddTag()
						end,
					})
					items2.AddTag = index
						:Create(
							"TextButton",
							{ Parent = items2.Add.Instance, LayoutOrder = 2, BackgroundColor3 = preset.Accent, Size = udim22(28, 28) }
						)
						:Themify("Accent", "BackgroundColor3")
						:AccentBox()
					index:Create("ImageLabel", {
						Parent = items2.AddTag.Instance,
						Image = tbl5.Plus,
						AnchorPoint = vector2(0.5, 0.5),
						BackgroundTransparency = 1,
						Position = udim2(0.5, 0, 0.5, 0),
						Size = udim22(12, 12),
					})
					items2.TagList = index:Create("Frame", {
						Parent = items2.TagField.Frame.Instance,
						LayoutOrder = 3,
						Visible = false,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIListLayout", {
						Parent = items2.TagList.Instance,
						Padding = UDim.new(0, 6),
						Wraps = true,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					items2.ShowcaseField = fn20("YouTube", 300, 9)
					items2.Showcase = fn21(items2.ShowcaseField.Frame, {
						Size = udim2(1, 0, 0, 28),
						Placeholder = "https://youtu.be/\u{2026}",
						Max = 300,
						Changed = function(arg3)
							items2.ShowcaseField.Counter.Instance.Text = (utf8.len(arg3) or 0) .. "/300"
						end,
					})
					items2.ImageField = fn20("Images", n4, 10)
					items2.ImageAdd = index:Create(
						"Frame",
						{
							Parent = items2.ImageField.Frame.Instance,
							LayoutOrder = 2,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 28),
						}
					)
					index:Create("UIListLayout", {
						Parent = items2.ImageAdd.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					items2.Image = fn21(items2.ImageAdd, {
						LayoutOrder = 1,
						Size = udim2(0, 0, 1, 0),
						Fill = true,
						Placeholder = "https://\u{2026} image link, press Enter",
						Max = 500,
						Enter = function()
							createPopup.AddImage()
						end,
					})
					items2.AddImage = index
						:Create(
							"TextButton",
							{
								Parent = items2.ImageAdd.Instance,
								LayoutOrder = 2,
								BackgroundColor3 = preset.Accent,
								Size = udim22(28, 28),
							}
						)
						:Themify("Accent", "BackgroundColor3")
						:AccentBox()
					index:Create("ImageLabel", {
						Parent = items2.AddImage.Instance,
						Image = tbl5.Plus,
						AnchorPoint = vector2(0.5, 0.5),
						BackgroundTransparency = 1,
						Position = udim2(0.5, 0, 0.5, 0),
						Size = udim22(12, 12),
					})
					items2.ImageList = index:Create("Frame", {
						Parent = items2.ImageField.Frame.Instance,
						LayoutOrder = 3,
						Visible = false,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create("UIListLayout", {
						Parent = items2.ImageList.Instance,
						Padding = UDim.new(0, 6),
						Wraps = true,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					items2.Buttons = index
						:Create(
							"Frame",
							{
								Parent = items2.Popup.Instance,
								LayoutOrder = 11,
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 0, 28),
							}
						)
						:Spread(8)
					index:Create("UIListLayout", {
						Parent = items2.Buttons.Instance,
						Padding = UDim.new(0, 8),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					})
					local fn23 = function()
						local absoluteSize = dark.Instance.AbsoluteSize
						local absoluteSize2 = items2.Holder.Instance.AbsoluteSize
						items2.Holder.Instance.Position = udim22(
							math.floor((absoluteSize.X - absoluteSize2.X) / 2),
							math.floor((absoluteSize.Y - absoluteSize2.Y) / 2) + math.round(items2.Slide.Instance.Value)
						)
					end
					items2.Slide:OnPropertyChange("Value", fn23)
					items2.Holder:OnPropertyChange("AbsoluteSize", fn23)
					dark:OnPropertyChange("AbsoluteSize", fn23)
					local fn24 = function(arg3)
						if utf8.len(arg3) and (utf8.len(arg3) > 28) then
							return string.sub(arg3, 1, 25) .. "\u{2026}"
						end
						return arg3
					end
					local fn25 = function(arg3)
						return string.match(arg3, "^https://[%w%p]+") ~= nil
					end
					local fn26 = function(arg3)
						local v4 = string.match(string.lower(arg3), "^https?://([^/]+)")
						if not v4 then
							return false
						end
						v4 = string.gsub(v4, "^www%.", "")
						return v4 == "youtube.com" or v4 == "m.youtube.com" or v4 == "youtu.be" or v4 == "youtube-nocookie.com"
					end
					createPopup.SyncKind = function()
						local visible = tbl10.CanSell == true
						items2.KindField.Frame.Instance.Visible = visible
						items2.PriceField.Frame.Instance.Visible = visible and createPopup.Paid
						if not visible then
							createPopup.Paid = false
						end
						items2.Free:Apply({ BackgroundColor3 = createPopup.Paid and preset.OtherBackgrounds or preset.Accent })
						items2.Paid:Apply({ BackgroundColor3 = createPopup.Paid and preset.Accent or preset.OtherBackgrounds })
					end
					createPopup.SyncSeller = createPopup.SyncKind
					createPopup.RenderTags = function()
						for i = 1, #createPopup.Tags do
							local v4 = createPopup.Tags[i]
							local v5 = createPopup.TagChips[i]
							if not v5 then
								v5 = fn17(items2.TagList, "", true)
								v5.Instance.LayoutOrder = i
								v5.Remove:OnClick(function()
									local v6 = table.find(createPopup.Tags, v5.Value)
									if v6 then
										table.remove(createPopup.Tags, v6)
										createPopup.RenderTags()
									end
								end)
								createPopup.TagChips[i] = v5
							end
							v5.Value = v4
							v5.Instance.Visible = true
							v5.Title.Instance.Text = v4
						end
						for i = #createPopup.Tags + 1, #createPopup.TagChips do
							createPopup.TagChips[i].Instance.Visible = false
						end
						items2.TagList.Instance.Visible = #createPopup.Tags > 0
						items2.TagField.Counter.Instance.Text = #createPopup.Tags .. "/" .. n3
					end
					createPopup.RenderImages = function()
						for i = 1, #createPopup.Images do
							local v4 = createPopup.Images[i]
							local v5 = createPopup.ImageChips[i]
							if not v5 then
								v5 = fn17(items2.ImageList, "", true)
								v5.Instance.LayoutOrder = i
								v5.Remove:OnClick(function()
									local v6 = table.find(createPopup.Images, v5.Value)
									if v6 then
										table.remove(createPopup.Images, v6)
										createPopup.RenderImages()
									end
								end)
								createPopup.ImageChips[i] = v5
							end
							v5.Value = v4
							v5.Instance.Visible = true
							v5.Title.Instance.Text = fn24(v4)
						end
						for i = #createPopup.Images + 1, #createPopup.ImageChips do
							createPopup.ImageChips[i].Instance.Visible = false
						end
						items2.ImageList.Instance.Visible = #createPopup.Images > 0
						items2.ImageField.Counter.Instance.Text = #createPopup.Images .. "/" .. n4
					end
					createPopup.AddTag = function()
						local v4 = string.lower(string.match(items2.Tag.Input.Instance.Text, "^%s*(.-)%s*$") or "")
						if v4 == "" then
							return
						end
						if #createPopup.Tags >= n3 then
							items2.Tag.Flash()
							tbl10.Alert("Tags", "A config can have up to " .. n3 .. " tags")
							return
						end
						if not table.find(createPopup.Tags, v4) then
							table.insert(createPopup.Tags, v4)
						end
						items2.Tag.Input.Instance.Text = ""
						createPopup.RenderTags()
					end
					createPopup.AddImage = function()
						local str = string.match(items2.Image.Input.Instance.Text, "^%s*(.-)%s*$") or ""
						if str == "" then
							return
						end
						if not fn25(str) then
							items2.Image.Flash()
							tbl10.Alert("Images", "Use an https:// image link")
							return
						end
						if #createPopup.Images >= n4 then
							items2.Image.Flash()
							tbl10.Alert("Images", "A config can have up to " .. n4 .. " images")
							return
						end
						if not table.find(createPopup.Images, str) then
							table.insert(createPopup.Images, str)
						end
						items2.Image.Input.Instance.Text = ""
						createPopup.RenderImages()
					end
					createPopup.Show = function(arg3)
						if createPopup.Open then
							return
						end
						createPopup.Open = true
						createPopup.Editing = type(arg3) == "table" and arg3.Own == true and arg3 or nil
						createPopup.Paid = false
						createPopup.Tags = {}
						createPopup.Images = {}
						if createPopup.Editing then
							local editing = createPopup.Editing
							local n5 = math.max(1, math.floor((tonumber(editing.PriceUnits) or 0) / 1000 + 1e-9))
							createPopup.Paid = editing.Paid == true and tbl10.CanSell == true
							createPopup.Tags = table.clone(editing.Tags or {})
							createPopup.Images = table.clone(editing.Images or {})
							items2.Title.Instance.Text = "Edit Config"
							items2.SubmitBtn.Title.Instance.Text = "Save"
							items2.Name.Input.Instance.Text = tostring(editing.Name or "")
							items2.Description.Input.Instance.Text = tostring(editing.Description or "")
							items2.Showcase.Input.Instance.Text = tostring(editing.Showcase or "")
							items2.Price.Input.Instance.Text = tostring(n5)
							items2.Name.Input.Instance.TextEditable = not (
								(tonumber(editing.Purchases) or 0) > 0 and editing.Paid == true
							)
						else
							items2.Title.Instance.Text = "Create Config"
							items2.SubmitBtn.Title.Instance.Text = "Create"
							items2.Name.Input.Instance.Text = ""
							items2.Description.Input.Instance.Text = ""
							items2.Showcase.Input.Instance.Text = ""
							items2.Price.Input.Instance.Text = "2"
							items2.Name.Input.Instance.TextEditable = true
						end
						items2.Tag.Input.Instance.Text = ""
						items2.Image.Input.Instance.Text = ""
						items2.NameField.Counter.Instance.Text = (utf8.len(items2.Name.Input.Instance.Text) or 0) .. "/80"
						items2.DescriptionField.Counter.Instance.Text = (utf8.len(items2.Description.Input.Instance.Text) or 0)
							.. "/280"
						items2.ShowcaseField.Counter.Instance.Text = (utf8.len(items2.Showcase.Input.Instance.Text) or 0) .. "/300"
						createPopup.RenderTags()
						createPopup.RenderImages()
						createPopup.SyncKind()
						currentWindow.Popups += 1
						index:ClosePopups()
						dark.Instance.Visible = true
						dark:Apply({ BackgroundTransparency = 0.45 })
						items2.Holder:FadeFrame(true)
						items2.Slide:Apply({ Value = 0 })
					end
					createPopup.Close = function()
						if not createPopup.Open then
							return
						end
						createPopup.Open = false
						createPopup.Editing = nil
						currentWindow.Popups -= 1
						for k, v4 in { items2.Name, items2.Description, items2.Tag, items2.Showcase, items2.Image, items2.Price } do
							v4.Input.Instance:ReleaseFocus()
						end
						if currentWindow.Popups == 0 and not currentWindow.SearchOpen then
							dark:Apply({ BackgroundTransparency = 1 })
						end
						items2.Holder:FadeFrame(false)
						items2.Slide:Apply({ Value = -12 })
						task.delay(index.TweeningSpeed, function()
							if createPopup.Open then
								return
							end
							if currentWindow.Popups == 0 and not currentWindow.SearchOpen then
								dark.Instance.Visible = false
							end
						end)
					end
					createPopup.Submit = function()
						local editing = createPopup.Editing
						local name = string.match(items2.Name.Input.Instance.Text, "^%s*(.-)%s*$") or ""
						if name == "" or (utf8.len(name) < 3) then
							items2.Name.Flash()
							tbl10.Alert(editing and "Edit Config" or "Create Config", "Name must be at least 3 characters")
							return
						end
						local showcase = string.match(items2.Showcase.Input.Instance.Text, "^%s*(.-)%s*$") or ""
						if showcase ~= "" and not fn26(showcase) then
							items2.Showcase.Flash()
							tbl10.Alert("YouTube", "Use a youtube.com or youtu.be link")
							return
						end
						local paid = tbl10.CanSell == true and createPopup.Paid == true
						local n5 = 0
						if paid then
							n5 = math.floor(tonumber(items2.Price.Input.Instance.Text) or 0)
							if n5 < 1 then
								items2.Price.Flash()
								tbl10.Alert("Price", "Paid configs need at least 1 token")
								return
							end
						end
						if editing then
							editing.Name = name
							editing.Description = string.match(items2.Description.Input.Instance.Text, "^%s*(.-)%s*$") or ""
							editing.Tags = table.clone(createPopup.Tags)
							editing.Images = table.clone(createPopup.Images)
							editing.Showcase = showcase
							editing.PriceUnits = n5 * 1000
							editing.Paid = paid
							if tbl10.Callbacks.Edit and tbl10.Callbacks.Edit(editing) == false then
								return
							end
							createPopup.Close()
							tbl10.RenderDetails(true)
							tbl10.Alert("Config Saved", "Updated <accent>" .. editing.Name .. "</accent>")
							return
						end
						local tbl12 = {
							Name = name,
							Description = string.match(items2.Description.Input.Instance.Text, "^%s*(.-)%s*$") or "",
							Tags = table.clone(createPopup.Tags),
							Images = table.clone(createPopup.Images),
							Showcase = showcase,
							PriceUnits = n5 * 1000,
							Paid = paid,
							Creator = localPlayer.Name,
							UserId = localPlayer.UserId,
							Updated = os.time(),
							Likes = 0,
							Downloads = 0,
							Own = true,
							Owned = true,
							Data = Services.HttpService:JSONEncode(index:GetConfigTable()),
						}
						if tbl10.Callbacks.Create and tbl10.Callbacks.Create(tbl12) == false then
							return
						end
						createPopup.Close()
						tbl10.AddConfig(tbl12)
						tbl10.Reveal(tbl12)
						tbl10.Alert("Config Created", "Shared <accent>" .. tbl12.Name .. "</accent> to the cloud")
					end
					items2.Buttons:CreateActionButton({ LayoutOrder = 1, Text = "Cancel", Callback = createPopup.Close })
					items2.SubmitBtn = items2.Buttons:CreateActionButton({
						LayoutOrder = 2,
						Text = "Create",
						Accent = true,
						Callback = createPopup.Submit,
					})
					items2.Free:OnClick(function()
						createPopup.Paid = false
						createPopup.SyncKind()
					end)
					items2.Paid:OnClick(function()
						if tbl10.CanSell ~= true then
							tbl10.Alert("Seller Required", "Paid listings need seller approval on kittyhub.com")
							return
						end
						createPopup.Paid = true
						if items2.Price.Input.Instance.Text == "" or items2.Price.Input.Instance.Text == "0" then
							items2.Price.Input.Instance.Text = "2"
						end
						createPopup.SyncKind()
					end)
					items2.AddTag:OnClick(function()
						createPopup.AddTag()
					end)
					items2.AddImage:OnClick(function()
						createPopup.AddImage()
					end)
					items2.Close:OnHover(function()
						items2.Close:Apply({ ImageColor3 = preset.TextColor })
					end, function()
						items2.Close:Apply({ ImageColor3 = preset.Unselected })
					end)
					items2.Close:OnClick(createPopup.Close)
					tbl10.CanSell = arg2.CanSell == true
					tbl10.CreatePopup = createPopup
					createPopup.SyncKind()
				end
				items.Create:OnClick(function()
					if not tbl10.Premium then
						if tick() - (tbl10.LockedTick or 0) < 2 then
							return
						end
						tbl10.LockedTick = tick()
						tbl10.Alert(
							"Premium Required",
							"Buy " .. tbl10.PremiumName .. " at <accent>" .. link .. "</accent> to create configs"
						)
						return
					end
					tbl10.CreatePopup.Show()
				end)
				tbl10.UpdateHeader(true)
				tbl10.SetConfigs(arg2.Configs)
				return obj
			end
			index.AddPreview = function(arg, arg2)
				arg2 = arg2 or {}
				local tab = arg.Tab
				local parentTab = tab and tab.ParentTab
				local color2 = Color3.fromRGB(0, 0, 0)
				local tbl10 = {
					Height = arg2.Height or 300,
					Fill = arg2.Fill == true,
					UserId = arg2.UserId or localPlayer.UserId,
					Zoom = arg2.Zoom or 10,
					MinZoom = arg2.MinZoom or 4,
					PlayerName = arg2.Name or localPlayer.Name,
					DisplayName = arg2.DisplayName or arg2.Name or localPlayer.DisplayName,
					Holding = arg2.Weapon or "Assault Rifle",
					WeaponImage = arg2.WeaponIcon,
					FlagList = arg2.Flags or { "Visible" },
					Health = 100,
					MaxHealth = 100,
					BarValues = arg2.BarValues or {},
					RotationSpeed = arg2.RotationSpeed or 0.6,
					AutoRotate = arg2.AutoRotate ~= false,
					EspEnabled = arg2.Esp ~= false,
					ZoomMultiplier = 2,
					LoadId = 0,
					Settings = arg2.Settings or {
						Enabled = true,
						Font = arg2.Font or "Tahoma",
						FontSize = arg2.FontSize or 12,
						FontType = "none",
						BoundingBox = {
							Enabled = true,
							DynamicBox = false,
							IncludeAccessories = false,
							Type = "2D",
							Rotation = 90,
							Animation = false,
							AnimationSpeed = 1,
							Color = { color, color },
							Transparency = { 0, 0 },
							Glow = { Enabled = true, Rotation = 90, Color = { color, color }, Transparency = { 0.35, 0.5 } },
							Fill = {
								Enabled = true,
								Image = false,
								Rotation = 90,
								Color = { color, color },
								Transparency = { 0.85, 0.9 },
								Asset = "",
								ImageTransparency = 0,
								ImageRotation = 0,
								ScaleType = "Stretch",
							},
						},
						Bars = {
							HealthBar = {
								Enabled = true,
								Position = "Left",
								Color = { Color3.fromRGB(255, 0, 0), Color3.fromRGB(250, 225, 0), Color3.fromRGB(20, 255, 0) },
								Animation = false,
								Text = {
									Enabled = false,
									FollowBar = false,
									Ending = "",
									Position = "Left",
									Color = color,
									Transparency = 0,
								},
							},
						},
						Name = { Enabled = true, UseDisplay = false, Position = "Top", Color = color, Transparency = 0 },
						Distance = { Enabled = true, Ending = "m", Position = "Bottom", Color = color, Transparency = 0 },
						Weapon = {
							Enabled = false,
							Position = "Bottom",
							Color = color,
							Transparency = 0,
							Icon = { Enabled = false, Side = "right", Size = 14, Transparency = 0 },
						},
						Flags = {
							Enabled = false,
							Position = "Right",
							Color = color,
							Transparency = 0,
							DeadColor = color,
							FriendColor = color,
							Selected = {},
						},
						Tracers = {
							Enabled = false,
							Origin = "Bottom",
							Color = color,
							Thickness = 1,
							Transparency = 0,
							Outline = { Enabled = true, Color = color2, Thickness = 1 },
						},
						Skeleton = {
							Enabled = false,
							Color = color,
							Thickness = 1,
							Transparency = 0,
							Outline = { Enabled = true, Color = color2, Thickness = 1 },
						},
						VisibilityCheck = { Enabled = false, VisibleColor = color, OccludedColor = color },
					},
					Items = {},
					Objects = {},
					Parts = {},
					PartsByName = {},
					SkeletonLines = {},
					TextLayout = {},
					BarParents = {},
					AnimatedBars = {},
					BarGradientTime = {},
					BoxGradientTime = 0,
				}
				local obj = setmetatable(tbl10, index)
				local items, objects = tbl10.Items, tbl10.Objects
				local tbl11 = {}
				local v3, humanoidRootPart
				local tbl12 = {
					{ udim2(0, -1, 0, -1), udim2(0.3, 0, 0, 1), vector2(0, 0), 0 },
					{ udim2(0, -1, 0, -1), udim2(0, 1, 0.3, 0), vector2(0, 0), 180 },
					{ udim2(1, 1, 0, -1), udim2(0.3, 0, 0, 1), vector2(1, 0), 0 },
					{ udim2(1, 1, 0, -1), udim2(0, 1, 0.3, 0), vector2(1, 0), 180 },
					{ udim2(0, -1, 1, 1), udim2(0.3, 0, 0, 1), vector2(0, 1), 0 },
					{ udim2(0, -1, 1, 1), udim2(0, 1, 0.3, 0), vector2(0, 1), -180 },
					{ udim2(1, 1, 1, 1), udim2(0.3, 0, 0, 1), vector2(1, 1), 0 },
					{ udim2(1, 1, 1, 1), udim2(0, 1, 0.3, 0), vector2(1, 1), -180 },
				}
				local tbl13 = {
					Left = Enum.TextXAlignment.Right,
					Right = Enum.TextXAlignment.Left,
					Top = Enum.TextXAlignment.Center,
					Bottom = Enum.TextXAlignment.Center,
				}
				local tbl14 = {
					Stretch = Enum.ScaleType.Stretch,
					Fit = Enum.ScaleType.Fit,
					Tile = Enum.ScaleType.Tile,
					Crop = Enum.ScaleType.Crop,
				}
				local tbl15 = {
					{ "Head", "UpperTorso" },
					{ "UpperTorso", "LowerTorso" },
					{ "UpperTorso", "LeftUpperArm" },
					{ "LeftUpperArm", "LeftLowerArm" },
					{ "LeftLowerArm", "LeftHand" },
					{ "UpperTorso", "RightUpperArm" },
					{ "RightUpperArm", "RightLowerArm" },
					{ "RightLowerArm", "RightHand" },
					{ "LowerTorso", "LeftUpperLeg" },
					{ "LeftUpperLeg", "LeftLowerLeg" },
					{ "LeftLowerLeg", "LeftFoot" },
					{ "LowerTorso", "RightUpperLeg" },
					{ "RightUpperLeg", "RightLowerLeg" },
					{ "RightLowerLeg", "RightFoot" },
				}
				local tbl16 = {
					{ "Head", "Torso" },
					{ "Torso", "Left Arm" },
					{ "Torso", "Right Arm" },
					{ "Torso", "Left Leg" },
					{ "Torso", "Right Leg" },
					{ "Head", "Left Arm" },
					{ "Head", "Right Arm" },
					{ "Left Arm", "Right Arm" },
					{ "Left Leg", "Right Leg" },
				}
				do
					local font = index:GetFont(tbl10.Settings.Font)
					local fontSize = tbl10.Settings.FontSize
					tbl10.FontName, tbl10.FontSize, tbl10.FlagsSize =
						tbl10.Settings.Font, fontSize, tbl10.Settings.Flags.FontSize or fontSize
					items.Object = index
						:Create("TextButton", {
							Parent = arg.Items.Elements.Instance,
							BackgroundColor3 = preset.Background,
							ClipsDescendants = true,
							Size = udim2(1, 0, 0, tbl10.Fill and 0 or tbl10.Height),
						})
						:Themify("Background", "BackgroundColor3")
					index:Create("UICorner", { Parent = items.Object.Instance, CornerRadius = UDim.new(0, 4) })
					index
						:Create("UIStroke", {
							Parent = items.Object.Instance,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							BorderOffset = UDim.new(0, -1),
							Color = preset.Outline,
							Transparency = 0.75,
						})
						:Themify("Outline", "Color")
					index:Create(
						"UIShadow",
						{ Parent = items.Object.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.82 }
					)
					index:Create("UIGradient", { Parent = items.Object.Instance, Rotation = 90, Color = tbl6.Button })
					if tbl10.Fill then
						index:Create("UIFlexItem", { Parent = items.Object.Instance, FlexMode = Enum.UIFlexMode.Fill })
					end
					items.Viewport = index:Create(
						"ViewportFrame",
						{ Parent = items.Object.Instance, BackgroundTransparency = 1, Size = udim2(1, 0, 1, 0) }
					)
					items.WorldModel = index:Create("WorldModel", { Parent = items.Viewport.Instance })
					items.Camera = index:Create("Camera", { Parent = items.Viewport.Instance, FieldOfView = 60 })
					items.Viewport.Instance.CurrentCamera = items.Camera.Instance
					objects.FillLayer = index:Create(
						"Frame",
						{ Parent = items.Viewport.Instance, Visible = false, BackgroundTransparency = 1, ZIndex = 1 }
					).Instance
					objects.RenderFrame = index:Create(
						"Frame",
						{ Parent = items.Viewport.Instance, Visible = false, BackgroundTransparency = 1, ZIndex = 2 }
					).Instance
					objects.Tracers = index:Create(
						"Frame",
						{
							Parent = items.Viewport.Instance,
							Visible = false,
							AnchorPoint = vector2(0.5, 0.5),
							Size = udim22(1, 1),
							ZIndex = 3,
						}
					).Instance
					objects.TracerStroke = index:Create(
						"UIStroke",
						{ Parent = objects.Tracers, Color = color2, Thickness = 1, LineJoinMode = Enum.LineJoinMode.Miter }
					).Instance
					objects.SkeletonLayer = index:Create(
						"Frame",
						{ Parent = items.Viewport.Instance, BackgroundTransparency = 1, Size = udim2(1, 0, 1, 0), ZIndex = 4 }
					).Instance
					objects.CornerLayer = index:Create(
						"Frame",
						{ Parent = items.Viewport.Instance, Visible = false, BackgroundTransparency = 1, ZIndex = 5 }
					).Instance
					objects.HolderLayer = index:Create(
						"Frame",
						{ Parent = items.Viewport.Instance, Visible = false, BackgroundTransparency = 1, ZIndex = 6 }
					).Instance
					objects.CornerFillLayer = index:Create(
						"Frame",
						{ Parent = items.Viewport.Instance, Visible = false, BackgroundTransparency = 1, ZIndex = 7 }
					).Instance
					objects.TopHolder = index:Create("Frame", {
						Parent = objects.HolderLayer,
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						AnchorPoint = vector2(0, 1),
						Position = udim2(0, -2, 0, -5),
						Size = udim2(1, 4, 0, 0),
					}).Instance
					objects.BottomHolder = index:Create("Frame", {
						Parent = objects.HolderLayer,
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Position = udim2(0, -2, 1, 3),
						Size = udim2(1, 4, 0, 0),
					}).Instance
					objects.LeftHolder = index:Create("Frame", {
						Parent = objects.HolderLayer,
						AutomaticSize = Enum.AutomaticSize.X,
						BackgroundTransparency = 1,
						AnchorPoint = vector2(1, 0),
						Position = udim2(0, -4, 0, -2),
						Size = udim2(0, 0, 1, 4),
					}).Instance
					objects.RightHolder = index:Create("Frame", {
						Parent = objects.HolderLayer,
						AutomaticSize = Enum.AutomaticSize.X,
						BackgroundTransparency = 1,
						Position = udim2(1, 8, 0, -2),
						Size = udim2(0, 0, 1, 4),
					}).Instance
					objects.TopTextHolder = index:Create(
						"Frame",
						{
							Parent = objects.TopHolder,
							AutomaticSize = Enum.AutomaticSize.Y,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
						}
					).Instance
					index:Create("UIListLayout", {
						Parent = objects.TopTextHolder,
						VerticalAlignment = Enum.VerticalAlignment.Bottom,
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						Padding = UDim.new(0, 0),
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					index:Create("UIPadding", { Parent = objects.TopTextHolder, PaddingBottom = UDim.new(0, 2) })
					objects.BottomTextHolder = index:Create("Frame", {
						Parent = objects.BottomHolder,
						LayoutOrder = 2,
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
					}).Instance
					index:Create("UIListLayout", {
						Parent = objects.BottomTextHolder,
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						Padding = UDim.new(0, 0),
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					index:Create("UIPadding", { Parent = objects.BottomTextHolder, PaddingTop = UDim.new(0, 2) })
					objects.LeftTextHolder = index:Create("Frame", {
						Parent = objects.LeftHolder,
						AutomaticSize = Enum.AutomaticSize.XY,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
					}).Instance
					index:Create("UIListLayout", {
						Parent = objects.LeftTextHolder,
						HorizontalAlignment = Enum.HorizontalAlignment.Right,
						Padding = UDim.new(0, 0),
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					index:Create("UIPadding", { Parent = objects.LeftTextHolder, PaddingTop = UDim.new(0, -3) })
					objects.RightTextHolder = index:Create(
						"Frame",
						{
							Parent = objects.RightHolder,
							LayoutOrder = 2,
							AutomaticSize = Enum.AutomaticSize.XY,
							BackgroundTransparency = 1,
						}
					).Instance
					index:Create("UIListLayout", {
						Parent = objects.RightTextHolder,
						HorizontalAlignment = Enum.HorizontalAlignment.Left,
						Padding = UDim.new(0, 0),
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					index:Create("UIPadding", { Parent = objects.RightTextHolder, PaddingTop = UDim.new(0, -3) })
					objects.TopBarHolder = index:Create("Frame", {
						Parent = objects.TopHolder,
						Visible = false,
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
					}).Instance
					index:Create("UIListLayout", {
						Parent = objects.TopBarHolder,
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						Padding = UDim.new(0, 1),
						VerticalAlignment = Enum.VerticalAlignment.Bottom,
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					objects.BottomBarHolder = index:Create("Frame", {
						Parent = objects.BottomHolder,
						Visible = false,
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
					}).Instance
					index:Create("UIListLayout", {
						Parent = objects.BottomBarHolder,
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						Padding = UDim.new(0, 1),
						VerticalAlignment = Enum.VerticalAlignment.Bottom,
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					index:Create("UIPadding", { Parent = objects.BottomBarHolder, PaddingTop = UDim.new(0, 2) })
					objects.LeftBarHolder = index:Create("Frame", {
						Parent = objects.LeftHolder,
						Visible = false,
						AutomaticSize = Enum.AutomaticSize.X,
						BackgroundTransparency = 1,
						Size = udim2(0, 0, 1, 0),
					}).Instance
					index:Create("UIListLayout", {
						Parent = objects.LeftBarHolder,
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Right,
						Padding = UDim.new(0, 1),
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					index:Create("UIPadding", { Parent = objects.LeftBarHolder, PaddingRight = UDim.new(0, 1) })
					objects.RightBarHolder = index:Create("Frame", {
						Parent = objects.RightHolder,
						Visible = false,
						AutomaticSize = Enum.AutomaticSize.X,
						BackgroundTransparency = 1,
						Size = udim2(0, 0, 1, 0),
					}).Instance
					index:Create("UIPadding", { Parent = objects.RightBarHolder, PaddingLeft = UDim.new(0, -3) })
					index:Create("UIListLayout", {
						Parent = objects.TopHolder,
						VerticalAlignment = Enum.VerticalAlignment.Bottom,
						Padding = UDim.new(0, 3),
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					index:Create(
						"UIListLayout",
						{ Parent = objects.BottomHolder, Padding = UDim.new(0, 1), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					index:Create("UIPadding", { Parent = objects.LeftHolder, PaddingRight = UDim.new(0, 1) })
					index:Create("UIListLayout", {
						Parent = objects.LeftHolder,
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Left,
						Padding = UDim.new(0, 5),
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					index:Create("UIListLayout", {
						Parent = objects.RightHolder,
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Left,
						Padding = UDim.new(0, 2),
						SortOrder = Enum.SortOrder.LayoutOrder,
					})
					objects.BoxGlow = index:Create("ImageLabel", {
						Parent = objects.RenderFrame,
						Image = tbl5.Glow,
						ScaleType = Enum.ScaleType.Slice,
						SliceCenter = Rect.new(vector2(21, 21), vector2(79, 79)),
						AutomaticSize = Enum.AutomaticSize.XY,
						ImageTransparency = 0.65,
						ResampleMode = Enum.ResamplerMode.Pixelated,
						BackgroundTransparency = 1,
						Position = udim2(0, -21, 0, -21),
					}).Instance
					objects.BoxGlowGradient = index:Create(
						"UIGradient",
						{ Parent = objects.BoxGlow, Rotation = 90, Color = colorSequence(color2) }
					).Instance
					index:Create("UIPadding", {
						Parent = objects.BoxGlow,
						PaddingTop = UDim.new(0, 21),
						PaddingBottom = UDim.new(0, 19),
						PaddingLeft = UDim.new(0, 21),
						PaddingRight = UDim.new(0, 19),
					})
					objects.BoxOutlineHolder =
						index:Create("Frame", { Parent = objects.BoxGlow, Visible = false, BackgroundTransparency = 1 }).Instance
					objects.BoxOutline = index:Create(
						"UIStroke",
						{ Parent = objects.BoxOutlineHolder, Color = color, Thickness = 3, LineJoinMode = Enum.LineJoinMode.Miter }
					).Instance
					objects.BoxInlineHolder = index:Create(
						"Frame",
						{ Parent = objects.BoxGlow, Visible = false, BackgroundTransparency = 1, Position = udim22(-1, -1) }
					).Instance
					objects.BoxInline = index:Create(
						"UIStroke",
						{ Parent = objects.BoxInlineHolder, Color = color, LineJoinMode = Enum.LineJoinMode.Miter }
					).Instance
					objects.CornerHolder = index:Create(
						"Frame",
						{ Parent = objects.BoxGlow, Visible = false, BackgroundTransparency = 1, Position = udim22(-1, -1) }
					).Instance
					objects.BoxFill = index:Create("Frame", { Parent = objects.FillLayer, Visible = false }).Instance
					objects.BoxFillGradient = index:Create(
						"UIGradient",
						{
							Parent = objects.BoxFill,
							Rotation = 90,
							Color = colorSequence(color2, color),
							Transparency = numberSequence(1),
						}
					).Instance
					objects.BoxFillImage = index:Create("ImageLabel", {
						Parent = objects.FillLayer,
						Visible = false,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 1, 0),
						Image = "rbxassetid://0",
						ScaleType = Enum.ScaleType.Stretch,
					}).Instance
					for k, v4 in tbl12 do
						local instance = index:Create("Frame", {
							Parent = objects.CornerLayer,
							ZIndex = 1 + k,
							Visible = false,
							Position = v4[1],
							Size = v4[2],
							AnchorPoint = v4[3],
							Rotation = v4[4],
						}).Instance
						objects["Line_" .. k .. "_stroke"] = index:Create(
							"UIStroke",
							{ Parent = instance, Color = color2, Thickness = 1, LineJoinMode = Enum.LineJoinMode.Miter }
						).Instance
						objects["Line_" .. k] = instance
					end
					for k, v4 in tbl12 do
						objects["Line_" .. k .. "_fill"] = index:Create("Frame", {
							Parent = objects.CornerFillLayer,
							ZIndex = 9 + k,
							Visible = false,
							Position = v4[1],
							Size = v4[2],
							AnchorPoint = v4[3],
							Rotation = v4[4],
						}).Instance
					end
					for k, v4 in tbl10.Settings.Bars do
						local instance = index:Create(
							"Frame",
							{
								Parent = objects[v4.Position .. "BarHolder"],
								ZIndex = 5,
								BackgroundColor3 = color2,
								Size = udim2(1, 0, 0, 1),
							}
						).Instance
						local instance2 =
							index:Create("Frame", { Parent = instance, ZIndex = 6, Size = udim2(1, 0, 0, 1) }).Instance
						local instance3 = index:Create("TextLabel", {
							Parent = objects[v4.Position .. "TextHolder"],
							FontFace = font,
							TextSize = fontSize,
							LayoutOrder = 2,
							TextColor3 = color,
							Text = "",
							AnchorPoint = vector2(0, 1),
							Visible = false,
							BackgroundTransparency = 1,
							ZIndex = 5,
							AutomaticSize = Enum.AutomaticSize.Y,
							Size = udim2(1, 0, 0, 0),
							RichText = false,
						}).Instance
						index:Create(
							"UIStroke",
							{ Parent = instance, Color = color2, Thickness = 1, LineJoinMode = Enum.LineJoinMode.Miter }
						)
						index.FontExempt[instance3] = true
						objects[k .. "Outline"] = instance
						objects[k] = instance2
						objects[k .. "Gradient"] = index:Create("UIGradient", { Parent = instance2, Rotation = 90 }).Instance
						objects[k .. "Text"] = instance3
						objects[k .. "TextStroke"] = index:Create(
							"UIStroke",
							{ Parent = instance3, Color = color2, LineJoinMode = Enum.LineJoinMode.Miter }
						).Instance
						objects[k .. "TextPadding"] = index:Create("UIPadding", { Parent = instance3 }).Instance
					end
					for k, v4 in
						{
							{ "Name", "TopTextHolder" },
							{ "Distance", "BottomTextHolder" },
							{ "Flags", "RightTextHolder" },
							{ "Weapon", "BottomTextHolder" },
						}
					do
						local instance = index:Create("TextLabel", {
							Parent = objects[v4[2]],
							FontFace = font,
							TextSize = v4[1] == "Flags" and tbl10.FlagsSize or fontSize,
							LayoutOrder = 2,
							TextColor3 = color,
							Text = v4[1] == "Weapon" and "none" or "",
							AnchorPoint = vector2(0, 1),
							Visible = false,
							BackgroundTransparency = 1,
							ZIndex = 5,
							AutomaticSize = Enum.AutomaticSize.Y,
							Size = udim2(1, 0, 0, 0),
							RichText = false,
						}).Instance
						index.FontExempt[instance] = true
						objects[v4[1]] = instance
						objects[v4[1] .. "Stroke"] = index:Create(
							"UIStroke",
							{ Parent = instance, Color = color2, LineJoinMode = Enum.LineJoinMode.Miter }
						).Instance
					end
					objects.WeaponIcon = index:Create("ImageLabel", {
						Parent = objects.Weapon,
						Visible = false,
						BackgroundTransparency = 1,
						AnchorPoint = vector2(1, 0.5),
						Position = udim2(1, 2, 0.5, 0),
						ScaleType = Enum.ScaleType.Fit,
						Size = udim22(22, 22),
						ZIndex = 6,
					}).Instance
					for i = 1, 15 do
						local instance = index:Create(
							"Frame",
							{ Parent = objects.SkeletonLayer, Visible = false, AnchorPoint = vector2(0.5, 0.5), Size = udim22(1, 1) }
						).Instance
						tbl10.SkeletonLines[i] = {
							Line = instance,
							Stroke = index:Create(
								"UIStroke",
								{ Parent = instance, Color = color, Thickness = 1, LineJoinMode = Enum.LineJoinMode.Miter }
							).Instance,
						}
					end
					for k, v4 in { "Name", "Distance", "Weapon", "Flags" } do
						if not tbl10.Settings[v4].Enabled then
							objects[v4].Parent = nil
						end
					end
				end
				local fn8 = function(arg3, arg4, arg5)
					if arg3[arg4] ~= arg5 then
						arg3[arg4] = arg5
					end
				end
				local fn9 = function(arg3, arg4)
					local str = tostring(arg3) .. "|" .. tostring(arg4)
					if not tbl11[str] then
						tbl11[str] = colorSequence({ new2(0, arg3), new2(1, arg4) })
					end
					return tbl11[str]
				end
				local fn10 = function(arg3, arg4, arg5)
					local str = tostring(arg3) .. "|" .. tostring(arg4) .. "|" .. tostring(arg5)
					if not tbl11[str] then
						tbl11[str] = colorSequence({ new2(0, arg3), new2(0.5, arg4), new2(1, arg5) })
					end
					return tbl11[str]
				end
				local fn11 = function(arg3, arg4)
					local str = "n|" .. arg3 .. "|" .. arg4
					if not tbl11[str] then
						tbl11[str] = numberSequence({ new(0, arg3), new(1, arg4) })
					end
					return tbl11[str]
				end
				local fn12 = function(arg3, arg4, arg5, arg6)
					if arg5 == 0 or (arg6 <= 0) then
						return arg4
					end
					local n3 = 1 - math.exp(-arg5 * math.min(arg6, 0.05))
					return arg3 + (arg4 - arg3) * math.clamp(n3 * n3, 0, 1)
				end
				local fn13 = function(arg3, arg4, arg5, arg6)
					if not arg4 then
						return fn10(arg3[1], arg3[2], arg3[3])
					end
					local n3 = (arg5 * (arg6 or 1.2) * 0.4) % 1
					local tbl17 = {}
					for i = 0, 6 do
						local n4 = i / 6
						local n5 = (n4 + n3) % 1
						local flag = n5 < 1 / 3 and arg3[1]:Lerp(arg3[2], n5 * 3)
							or (n5 < 2 / 3 and arg3[2]:Lerp(arg3[3], (n5 - 1 / 3) * 3) or arg3[3]:Lerp(arg3[1], (n5 - 2 / 3) * 3))
						table.insert(tbl17, new2(n4, flag))
					end
					return colorSequence(tbl17)
				end
				local fn14 = function(arg3, arg4, arg5, arg6)
					if not arg4 or arg4 == "Vortex" or (#arg3 < 2) then
						return fn9(arg3[1], arg3[2])
					end
					local n3 = (arg5 * (arg6 or 1.2) * 0.4) % 1
					local tbl17 = {}
					for i = 0, 5 do
						local n4 = i / 5
						local n5 = (n4 + n3) % 1
						local flag = n5 < 0.5 and arg3[1]:Lerp(arg3[2], n5 * 2) or arg3[2]:Lerp(arg3[1], (n5 - 0.5) * 2)
						table.insert(tbl17, new2(n4, flag))
					end
					return colorSequence(tbl17)
				end
				local fn15 = function(arg3)
					local v4 = string.lower(tostring(tbl10.Settings.FontType or ""))
					if v4 == "uppercase" then
						return string.upper(arg3)
					elseif v4 == "lowercase" then
						return string.lower(arg3)
					end
					return arg3
				end
				local fn16 = function(arg3, arg4)
					local instance = items.Camera.Instance
					local absoluteSize = items.Viewport.Instance.AbsoluteSize
					local n3, n4 = absoluteSize.X * 0.5, absoluteSize.Y * 0.5
					local v4 = instance.CFrame:PointToObjectSpace(arg3)
					local n5 = -v4.Z
					if n5 <= 1e-4 then
						return n3, n4, n5, false
					end
					local v5 = math.tan(math.rad(instance.FieldOfView) * 0.5)
					local n6 = absoluteSize.Y ~= 0 and absoluteSize.X / absoluteSize.Y * v5 or v5
					local n7 = n3 + v4.X / n5 * (absoluteSize.X / (n6 * 2))
					local n8 = n4 - v4.Y / n5 * (absoluteSize.Y / (v5 * 2))
					return n7, n8, n5, arg4 == true and n7 >= 0 and n7 <= absoluteSize.X and n8 >= 0 and n8 <= absoluteSize.Y
				end
				local tbl17 = {
					Vector3.new(1, 1, 1),
					Vector3.new(-1, 1, 1),
					Vector3.new(1, -1, 1),
					Vector3.new(-1, -1, 1),
					Vector3.new(1, 1, -1),
					Vector3.new(-1, 1, -1),
					Vector3.new(1, -1, -1),
					Vector3.new(-1, -1, -1),
				}
				tbl10.CalculateBox = function()
					local huge, huge2, n3, n4 = math.huge, math.huge, -math.huge, -math.huge
					for k, v4 in tbl10.Parts do
						local n5 = v4.Size / 2
						local cFrame = v4.CFrame
						for k2, v5 in tbl17 do
							local v6, v7, v8 = fn16(cFrame * (n5 * v5))
							if v8 > 0.05 then
								huge, huge2 = math.min(huge, v6), math.min(huge2, v7)
								n3, n4 = math.max(n3, v6), math.max(n4, v7)
							end
						end
					end
					if huge == math.huge then
						return 0, 0, 0, 0, false
					end
					return math.floor(n3 - huge), math.floor(n4 - huge2), math.floor(huge), math.floor(huge2), true
				end
				tbl10.ApplyFont = function(fontFace, textSize, arg3)
					for k, v4 in { "Name", "Distance", "Flags", "Weapon" } do
						objects[v4].FontFace = fontFace
						objects[v4].TextSize = v4 == "Flags" and arg3 or textSize
					end
					for k in tbl10.Settings.Bars do
						local v4 = objects[k .. "Text"]
						if v4 then
							v4.FontFace = fontFace
							v4.TextSize = textSize
						end
					end
				end
				tbl10.EnsureTextParent = function(arg3, arg4)
					if tbl10.TextLayout[arg3] == arg4 then
						return
					end
					local v4 = objects[arg4 .. "TextHolder"]
					if v4 then
						objects[arg3].Parent = v4
						tbl10.TextLayout[arg3] = arg4
					end
				end
				tbl10.HideText = function(arg3)
					fn8(objects[arg3], "Visible", false)
					objects[arg3].Parent = nil
					tbl10.TextLayout[arg3] = nil
				end
				tbl10.QuickHide = function()
					for k, v4 in { "FillLayer", "RenderFrame", "CornerLayer", "HolderLayer", "CornerFillLayer", "Tracers" } do
						fn8(objects[v4], "Visible", false)
					end
					for k, v4 in tbl10.SkeletonLines do
						fn8(v4.Line, "Visible", false)
					end
				end
				tbl10.BarValue = function(arg3)
					if arg3 == "HealthBar" then
						return tbl10.Health / tbl10.MaxHealth, tbl10.Health, tbl10.Health ~= tbl10.MaxHealth
					end
					local n3 = tbl10.BarValues[arg3] or 1
					return n3, n3 * 100, n3 ~= 1
				end
				tbl10.Render = function(arg3)
					local settings = tbl10.Settings
					local boundingBox = settings.BoundingBox
					if not (tbl10.EspEnabled and settings.Enabled and v3 and humanoidRootPart and humanoidRootPart.Parent) then
						tbl10.QuickHide()
						return
					end
					local fontSize = settings.FontSize
					local fontSize2 = settings.Flags.FontSize or fontSize
					if tbl10.FontName ~= settings.Font or tbl10.FontSize ~= fontSize or tbl10.FlagsSize ~= fontSize2 then
						tbl10.FontName, tbl10.FontSize, tbl10.FlagsSize = settings.Font, fontSize, fontSize2
						tbl10.ApplyFont(index:GetFont(settings.Font), fontSize, fontSize2)
					end
					local v4, v5, v6, v7 = fn16(humanoidRootPart.Position, true)
					if not v7 then
						tbl10.QuickHide()
						return
					end
					local v8, v9, v10, v11, v12 = tbl10.CalculateBox()
					if not v12 then
						tbl10.QuickHide()
						return
					end
					local n3, n4, n5, n6 = math.floor(v8), math.floor(v9), math.floor(v10), math.floor(v11)
					local magnitude = (items.Camera.Instance.CFrame.Position - humanoidRootPart.Position).Magnitude
					local visibilityCheck = settings.VisibilityCheck
					local visibleColor = (visibilityCheck and visibilityCheck.Enabled) and visibilityCheck.VisibleColor or nil
					for k, _ in { "FillLayer", "RenderFrame", "HolderLayer" } do
						fn8(objects[_], "Position", udim22(n5, n6))
						fn8(objects[_], "Size", udim22(n3, n4))
						fn8(objects[_], "Visible", true)
					end
					for k, _ in { "CornerLayer", "CornerFillLayer" } do
						fn8(objects[_], "Position", udim22(n5 - 1, n6 - 1))
						fn8(objects[_], "Size", udim22(n3 + 2, n4 + 2))
					end
					do
						local tracers = settings.Tracers
						local _ = objects.Tracers
						if tracers and tracers.Enabled and tracers.Thickness > 0 then
							local absoluteSize = items.Viewport.Instance.AbsoluteSize
							local n7, y2 = absoluteSize.X * 0.5, absoluteSize.Y
							if tracers.Origin == "Top" then
								y2 = 0
							elseif tracers.Origin == "Center" then
								y2 = absoluteSize.Y * 0.5
							end
							local n8, n9 = v4 - n7, v5 - y2
							local n10 = math.floor(math.sqrt(n8 * n8 + n9 * n9))
							if n10 > 1 then
								local outline = tracers.Outline
								fn8(_, "Position", udim22(math.floor((n7 + v4) * 0.5), math.floor((y2 + v5) * 0.5)))
								fn8(_, "Size", udim22(n10, math.max(1, math.floor(tracers.Thickness))))
								fn8(_, "Rotation", math.deg(math.atan2(n9, n8)))
								fn8(_, "Visible", true)
								fn8(_, "BackgroundColor3", visibleColor or tracers.Color)
								fn8(_, "BackgroundTransparency", tracers.Transparency)
								fn8(objects.TracerStroke, "Enabled", outline ~= nil and outline.Enabled == true)
								if outline and outline.Enabled then
									fn8(objects.TracerStroke, "Color", visibleColor or outline.Color)
									fn8(objects.TracerStroke, "Thickness", outline.Thickness)
								end
							else
								fn8(_, "Visible", false)
							end
						else
							fn8(_, "Visible", false)
						end
					end
					do
						local skeleton = settings.Skeleton
						local upperTorso = tbl10.PartsByName.UpperTorso and tbl15 or tbl16
						local n7 = 0
						if skeleton and skeleton.Enabled then
							local enabled = skeleton.Outline and skeleton.Outline.Enabled
							local n8 = math.max(1, math.floor(skeleton.Thickness or 1))
							local n9 = enabled and math.max(1, math.floor(skeleton.Outline.Thickness or 1)) or 0
							local color3 = skeleton.Color or color
							local color4 = enabled and (skeleton.Outline.Color or color2) or color3
							local _ = (visibilityCheck and visibilityCheck.Enabled) and (visibleColor or color3) or color3
							local transparency = skeleton.Transparency or 0
							n7 = #upperTorso
							for k, v13 in upperTorso do
								local v14 = tbl10.SkeletonLines[k]
								local v15, v16 = tbl10.PartsByName[v13[1]], tbl10.PartsByName[v13[2]]
								local flag = false
								if v14 and v15 and v16 then
									local v17, v18, v19, v20 = fn16(v15.Position, true)
									local v21, v22, v23, v24 = fn16(v16.Position, true)
									local n10, n11 = v21 - v17, v22 - v18
									local n12 = math.floor(math.sqrt(n10 * n10 + n11 * n11))
									if v20 and v24 and (n12 >= 1) then
										flag = true
										fn8(v14.Line, "Position", udim22(math.floor((v17 + v21) * 0.5), math.floor((v18 + v22) * 0.5)))
										fn8(v14.Line, "Size", udim22(n12, n8))
										fn8(v14.Line, "Rotation", math.deg(math.atan2(n11, n10)))
										fn8(v14.Line, "BackgroundColor3", _)
										fn8(v14.Line, "BackgroundTransparency", transparency)
										fn8(v14.Stroke, "Color", color4)
										fn8(v14.Stroke, "Thickness", n9)
										fn8(v14.Stroke, "Transparency", transparency)
									end
								end
								if v14 then
									fn8(v14.Line, "Visible", flag)
								end
							end
						end
						for i = n7 + 1, #tbl10.SkeletonLines do
							fn8(tbl10.SkeletonLines[i].Line, "Visible", false)
						end
					end
					do
						local animation = boundingBox.Animation ~= "" and boundingBox.Animation or false
						local animationSpeed = (type(animation) == "table" and animation.AnimationSpeed)
							or boundingBox.AnimationSpeed
							or 1.2
						if boundingBox.Enabled and animation then
							tbl10.BoxGradientTime += arg3 * animationSpeed
						end
						local flag = animation == "Vortex"
						local n7 = flag and (tbl10.BoxGradientTime * animationSpeed * 120) % 360 or 0
						local fn17 = function(arg4, arg5)
							fn8(
								arg4,
								"Color",
								visibleColor and fn9(visibleColor, visibleColor)
									or fn14(arg5, animation, tbl10.BoxGradientTime, animationSpeed)
							)
						end
						if boundingBox.Enabled then
							local glow = boundingBox.Glow
							local fill = boundingBox.Fill
							local flag2 = type(fill.Image) == "table"
								or fill.Image == true
								or (type(fill.Image) ~= "boolean" and fill.Mode == "Image")
							if glow.Enabled then
								fn8(objects.BoxGlow, "ImageTransparency", 0)
								fn8(objects.BoxGlowGradient, "Rotation", glow.Rotation + n7)
								fn8(objects.BoxGlowGradient, "Transparency", fn11(glow.Transparency[1], glow.Transparency[2]))
								fn17(objects.BoxGlowGradient, glow.Color)
							else
								fn8(objects.BoxGlow, "ImageTransparency", 1)
							end
							if boundingBox.Type == "2D" then
								fn8(objects.CornerHolder, "Visible", false)
								fn8(objects.CornerLayer, "Visible", false)
								fn8(objects.CornerFillLayer, "Visible", false)
								fn8(objects.BoxOutlineHolder, "Visible", true)
								fn8(objects.BoxOutlineHolder, "Size", udim22(n3, n4))
								fn8(objects.BoxInlineHolder, "Visible", true)
								fn8(objects.BoxInlineHolder, "Size", udim22(n3 + 2, n4 + 2))
								fn8(objects.BoxOutline, "Thickness", 3)
								fn8(objects.BoxOutline, "Color", color2)
								fn8(objects.BoxOutline, "Transparency", math.clamp(0.25 + boundingBox.Transparency[1] * 0.5, 0, 1))
								fn8(objects.BoxInline, "Thickness", 1)
								fn8(objects.BoxInline, "Color", visibleColor or boundingBox.Color[1])
								fn8(objects.BoxInline, "Transparency", boundingBox.Transparency[2] or boundingBox.Transparency[1])
							else
								local v13 = visibleColor or boundingBox.Color[1]
								local v14 = boundingBox.Transparency[1]
								local flag3 = not (fill.Enabled and flag2)
								fn8(objects.BoxOutlineHolder, "Visible", false)
								fn8(objects.BoxInlineHolder, "Visible", false)
								fn8(objects.CornerHolder, "Visible", true)
								fn8(objects.CornerHolder, "Size", udim22(n3 + 2, n4 + 2))
								fn8(objects.CornerLayer, "Visible", true)
								fn8(objects.CornerFillLayer, "Visible", true)
								for i = 1, 8 do
									local v15, v16 = objects["Line_" .. i], objects["Line_" .. i .. "_fill"]
									fn8(objects["Line_" .. i .. "_stroke"], "Transparency", v14)
									fn8(v15, "BackgroundColor3", v13)
									fn8(v15, "BackgroundTransparency", v14)
									fn8(v15, "Visible", true)
									fn8(v16, "BackgroundColor3", v13)
									fn8(v16, "BackgroundTransparency", v14)
									fn8(v16, "Visible", flag3)
								end
							end
							if fill.Enabled and flag2 then
								local image = type(fill.Image) == "table" and fill.Image or {}
								local asset = image.Asset or fill.Asset
								local rotation = image.Rotation or fill.ImageRotation or 0
								local flag3 = rotation ~= 0
								fn8(objects.BoxFill, "Visible", false)
								fn8(objects.BoxFillImage, "Visible", true)
								fn8(
									objects.BoxFillImage,
									"Image",
									(type(asset) ~= "string" or asset == "") and "rbxassetid://0"
										or (string.find(asset, "rbxasset") and asset or "rbxassetid://" .. asset)
								)
								fn8(objects.BoxFillImage, "ImageTransparency", image.Transparency or fill.ImageTransparency or 0)
								fn8(objects.BoxFillImage, "AnchorPoint", flag3 and vector2(0.5, 0.5) or vector2(0, 0))
								fn8(objects.BoxFillImage, "Position", flag3 and udim2(0.5, 0, 0.5, 0) or udim2(0, 0, 0, 0))
								fn8(objects.BoxFillImage, "Rotation", rotation)
								fn8(
									objects.BoxFillImage,
									"ScaleType",
									tbl14[image.ScaleType or fill.ScaleType or "Stretch"] or Enum.ScaleType.Stretch
								)
							elseif fill.Enabled then
								fn8(objects.BoxFillImage, "Visible", false)
								fn8(objects.BoxFill, "Visible", true)
								if boundingBox.Type == "2D" then
									fn8(objects.BoxFill, "Position", udim22(0, 0))
									fn8(objects.BoxFill, "Size", udim22(n3 + 1, n4 + 1))
									fn8(objects.BoxFill, "BackgroundColor3", visibleColor or fill.Color[1])
									fn8(objects.BoxFill, "BackgroundTransparency", fill.Transparency[1])
									fn8(objects.BoxFillGradient, "Enabled", false)
								else
									fn8(objects.BoxFill, "Position", udim22(0, 0))
									fn8(objects.BoxFill, "Size", udim22(n3, n4))
									fn8(objects.BoxFill, "BackgroundColor3", color)
									fn8(objects.BoxFill, "BackgroundTransparency", 0)
									fn8(objects.BoxFillGradient, "Enabled", true)
									fn8(objects.BoxFillGradient, "Rotation", fill.Rotation + n7)
									fn8(objects.BoxFillGradient, "Transparency", fn11(fill.Transparency[1], fill.Transparency[2]))
									fn17(objects.BoxFillGradient, fill.Color)
								end
							else
								fn8(objects.BoxFill, "Visible", false)
								fn8(objects.BoxFillImage, "Visible", false)
							end
						else
							fn8(objects.BoxGlow, "ImageTransparency", 1)
							fn8(objects.BoxOutlineHolder, "Visible", false)
							fn8(objects.BoxInlineHolder, "Visible", false)
							fn8(objects.BoxFill, "Visible", false)
							fn8(objects.BoxFillImage, "Visible", false)
							fn8(objects.CornerHolder, "Visible", false)
							fn8(objects.CornerLayer, "Visible", false)
							fn8(objects.CornerFillLayer, "Visible", false)
						end
					end
					do
						local tbl18 = {}
						for k, v13 in settings.Bars do
							local v14, v15, v16, v17 =
								objects[k], objects[k .. "Outline"], objects[k .. "Gradient"], objects[k .. "Text"]
							local v18 = objects[(v13.Position or "Left") .. "BarHolder"]
							if not (v14 and v18) then
								continue
							end
							local v19, v20, v21 = tbl10.BarValue(k)
							if v13.Enabled then
								local animation = v13.Animation ~= "" and v13.Animation or false
								local animation2 = type(v13.Animation) == "table" and v13.Animation or {}
								local gradientSpeed = animation2.GradientSpeed or 1.2
								local flag = v13.Position == "Left" or v13.Position == "Right"
								tbl10.AnimatedBars[k] =
									fn12(tbl10.AnimatedBars[k] or v19, v19, animation and (animation2.BarFillSpeed or 18) or 0, arg3)
								tbl10.BarGradientTime[k] = (tbl10.BarGradientTime[k] or 0) + arg3 * gradientSpeed
								local v22 = tbl10.AnimatedBars[k]
								tbl18[v18] = true
								if tbl10.BarParents[k] ~= v18 then
									v15.Parent = v18
									tbl10.BarParents[k] = v18
								end
								fn8(v14, "AnchorPoint", flag and vector2(0, 1) or vector2(0, 0))
								fn8(v14, "Position", flag and udim2(0, 0, 1, 0) or udim2(0, 0, 0, 0))
								fn8(v14, "Size", flag and udim2(0, 1, v22, 0) or udim2(v22, 0, 0, 1))
								fn8(v15, "Size", flag and udim2(0, 1, 1, 0) or udim2(1, 0, 0, 1))
								fn8(v16, "Rotation", flag and 90 or -180)
								fn8(v16, "Offset", flag and vector2(0, v22 - 1) or vector2(1 - v22, 0))
								fn8(
									v16,
									"Color",
									visibleColor and fn9(visibleColor, visibleColor)
										or fn13(v13.Color, animation, tbl10.BarGradientTime[k], gradientSpeed)
								)
							end
							local text = v13.Text
							if text and text.Enabled then
								local v22 = objects[k .. "TextStroke"]
								local v23 = objects[k .. "TextPadding"]
								fn8(v17, "Text", tostring(math.floor(v20)) .. (text.Ending or ""))
								fn8(v17, "TextColor3", visibleColor or text.Color)
								fn8(v17, "TextTransparency", text.Transparency)
								fn8(v22, "Transparency", text.Transparency)
								if text.FollowBar then
									local flag = v13.Position == "Left" or v13.Position == "Right"
									fn8(v17, "Visible", v21)
									if v17.Parent ~= v14 then
										v17.Parent = v14
									end
									fn8(v17, "ZIndex", 10)
									fn8(v17, "TextXAlignment", flag and Enum.TextXAlignment.Center or Enum.TextXAlignment.Right)
									fn8(v17, "AnchorPoint", flag and vector2(0.5, 0) or vector2(0, 0.5))
									fn8(v17, "Position", udim2(0, 0, 0, -2))
									fn8(v23, "PaddingTop", UDim.new(0, 0))
									fn8(v23, "PaddingBottom", UDim.new(0, 0))
								else
									local v24 = objects[(text.Position or "Left") .. "TextHolder"]
									fn8(v17, "Visible", true)
									if v17.Parent ~= v24 then
										v17.Parent = v24
									end
									fn8(v17, "ZIndex", 5)
									fn8(v17, "TextXAlignment", tbl13[text.Position or "Left"])
									fn8(v17, "AnchorPoint", vector2(0, 0))
									fn8(v23, "PaddingTop", UDim.new(0, 1))
									fn8(v23, "PaddingBottom", UDim.new(0, -1))
								end
							else
								fn8(v17, "Visible", false)
							end
						end
						for k, v13 in { "Top", "Bottom", "Left", "Right" } do
							fn8(objects[v13 .. "BarHolder"], "Visible", tbl18[objects[v13 .. "BarHolder"]] == true)
						end
					end
					do
						local name = settings.Name
						if name.Enabled then
							fn8(objects.Name, "Visible", true)
							tbl10.EnsureTextParent("Name", name.Position or "Top")
							fn8(objects.Name, "Text", fn15(name.UseDisplay and tbl10.DisplayName or tbl10.PlayerName))
							fn8(objects.Name, "TextXAlignment", tbl13[name.Position or "Top"])
							fn8(objects.Name, "TextColor3", name.Color)
							fn8(objects.Name, "TextTransparency", name.Transparency)
							fn8(objects.NameStroke, "Transparency", name.Transparency)
						elseif objects.Name.Parent then
							tbl10.HideText("Name")
						end
					end
					do
						local distance = settings.Distance
						if distance.Enabled then
							fn8(objects.Distance, "Visible", true)
							tbl10.EnsureTextParent("Distance", distance.Position or "Bottom")
							fn8(objects.Distance, "TextXAlignment", tbl13[distance.Position or "Bottom"])
							fn8(objects.Distance, "TextColor3", distance.Color)
							fn8(objects.Distance, "TextTransparency", distance.Transparency)
							fn8(objects.DistanceStroke, "Transparency", distance.Transparency)
							fn8(objects.Distance, "Text", fn15(tostring(math.floor(magnitude)) .. (distance.Ending or "")))
						elseif objects.Distance.Parent then
							tbl10.HideText("Distance")
						end
					end
					do
						local weapon = settings.Weapon
						local icon = weapon.Icon or {}
						local weaponImage = icon.Enabled == true and tbl10.WeaponImage or nil
						if weapon.Enabled then
							fn8(objects.Weapon, "Visible", true)
							tbl10.EnsureTextParent("Weapon", weapon.Position or "Bottom")
							fn8(objects.Weapon, "TextXAlignment", tbl13[weapon.Position or "Bottom"])
							fn8(objects.Weapon, "TextColor3", visibleColor or weapon.Color)
							fn8(objects.Weapon, "TextTransparency", weapon.Transparency)
							fn8(objects.WeaponStroke, "Transparency", weapon.Transparency)
							fn8(objects.Weapon, "Text", fn15(tbl10.Holding))
							if weaponImage then
								local n7 = tonumber(icon.Size) or 14
								local flag = icon.Side == "left"
								fn8(objects.WeaponIcon, "Visible", true)
								fn8(objects.WeaponIcon, "Size", udim22(n7, n7))
								fn8(objects.WeaponIcon, "ImageTransparency", tonumber(icon.Transparency) or weapon.Transparency or 0)
								fn8(objects.WeaponIcon, "AnchorPoint", flag and vector2(0, 0.5) or vector2(1, 0.5))
								fn8(objects.WeaponIcon, "Position", flag and udim2(0, -2, 0.5, 0) or udim2(1, 2, 0.5, 0))
								fn8(objects.WeaponIcon, "Image", weaponImage)
							else
								fn8(objects.WeaponIcon, "Visible", false)
							end
						elseif objects.Weapon.Parent then
							tbl10.HideText("Weapon")
							fn8(objects.WeaponIcon, "Visible", false)
						end
					end
					do
						local flags = settings.Flags
						if flags.Enabled then
							local flag = table.find(tbl10.FlagList, "Dead") ~= nil
							local flag2 = table.find(tbl10.FlagList, "Friend") ~= nil
							local targetColor = flags.TargetColor and table.find(tbl10.FlagList, "Target")
							fn8(objects.Flags, "Visible", true)
							tbl10.EnsureTextParent("Flags", flags.Position or "Right")
							fn8(objects.Flags, "TextXAlignment", tbl13[flags.Position or "Right"])
							fn8(
								objects.Flags,
								"TextColor3",
								flag and (flags.DeadColor or Color3.fromRGB(255, 60, 60))
									or (targetColor and flags.TargetColor)
									or (flag2 and (flags.FriendColor or Color3.fromRGB(80, 255, 80)) or flags.Color)
							)
							fn8(objects.Flags, "TextTransparency", flags.Transparency)
							fn8(objects.FlagsStroke, "Transparency", flags.Transparency)
							fn8(objects.Flags, "Text", table.concat(tbl10.FlagList, "\n"))
						elseif objects.Flags.Parent then
							tbl10.HideText("Flags")
						end
					end
				end
				tbl10.Update = function()
					tbl10.FontName = nil
				end
				tbl10.IsActive = function()
					local currentWindow = index.CurrentWindow
					if not (currentWindow and currentWindow.Open) then
						return false
					end
					if parentTab and (currentWindow.TabInfo ~= parentTab or parentTab.PageInfo ~= tab) then
						return false
					end
					local instance = items.Object.Instance
					if instance.AbsoluteSize.Y <= 0 then
						return false
					end
					while instance and instance:IsA("GuiObject") do
						if not instance.Visible then
							return false
						end
						instance = instance.Parent
					end
					return true
				end
				tbl10.Prepare = function(arg3)
					local humanoid = arg3:FindFirstChildOfClass("Humanoid")
					if humanoid then
						humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
						humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
					end
					tbl10.Parts, tbl10.PartsByName = {}, {}
					for k, v4 in arg3:GetDescendants() do
						if v4:IsA("BasePart") then
							v4.Anchored = true
							v4.CanCollide = false
							if v4.Name ~= "HumanoidRootPart" and (v4.Transparency < 1) then
								table.insert(tbl10.Parts, v4)
							end
						elseif v4:IsA("Script") or v4:IsA("LocalScript") then
							v4:Destroy()
						end
					end
					for k, v4 in arg3:GetChildren() do
						if v4:IsA("BasePart") then
							tbl10.PartsByName[v4.Name] = v4
						end
					end
					humanoidRootPart = arg3:FindFirstChild("HumanoidRootPart")
						or arg3.PrimaryPart
						or arg3:FindFirstChildWhichIsA("BasePart", true)
					if humanoidRootPart then
						local tbl18, tbl19, flag = {}, { [humanoidRootPart] = true }, true
						local tbl20, tbl21 = {}, {}
						for k, v4 in arg3:GetDescendants() do
							if v4:IsA("JointInstance") and v4.Part0 and v4.Part1 then
								table.insert(tbl18, v4)
							elseif v4:IsA("WeldConstraint") and v4.Part0 and v4.Part1 then
								tbl20[#tbl20 + 1] =
									{ Part0 = v4.Part0, Part1 = v4.Part1, Rel = v4.Part0.CFrame:Inverse() * v4.Part1.CFrame }
							elseif
								(v4:IsA("RigidConstraint") or v4:IsA("AnimationConstraint"))
								and v4.Attachment0
								and v4.Attachment1
							then
								tbl21[#tbl21 + 1] = v4
							end
						end
						arg3.PrimaryPart = humanoidRootPart
						humanoidRootPart.CFrame = CFrame.new()
						while flag do
							flag = false
							for k, v4 in tbl18 do
								local part0, part1 = v4.Part0, v4.Part1
								if tbl19[part0] and not tbl19[part1] then
									part1.CFrame = part0.CFrame * v4.C0 * v4.C1:Inverse()
									tbl19[part1], flag = true, true
								elseif tbl19[part1] and not tbl19[part0] then
									part0.CFrame = part1.CFrame * v4.C1 * v4.C0:Inverse()
									tbl19[part0], flag = true, true
								end
							end
							for i = 1, #tbl20 do
								local v4 = tbl20[i]
								local part0, part1 = v4.Part0, v4.Part1
								if tbl19[part0] and not tbl19[part1] then
									part1.CFrame = part0.CFrame * v4.Rel
									tbl19[part1], flag = true, true
								elseif tbl19[part1] and not tbl19[part0] then
									part0.CFrame = part1.CFrame * v4.Rel:Inverse()
									tbl19[part0], flag = true, true
								end
							end
							for i = 1, #tbl21 do
								local v4 = tbl21[i]
								local attachment0, attachment1 = v4.Attachment0, v4.Attachment1
								local parent = attachment0 and attachment0.Parent
								local parent2 = attachment1 and attachment1.Parent
								if not (parent and parent2 and parent:IsA("BasePart") and parent2:IsA("BasePart")) then
									continue
								end
								if tbl19[parent] and not tbl19[parent2] then
									parent2.CFrame = parent.CFrame * attachment0.CFrame * attachment1.CFrame:Inverse()
									tbl19[parent2], flag = true, true
								elseif tbl19[parent2] and not tbl19[parent] then
									parent.CFrame = parent2.CFrame * attachment1.CFrame * attachment0.CFrame:Inverse()
									tbl19[parent], flag = true, true
								end
							end
						end
						for k, v4 in arg3:GetChildren() do
							if not v4:IsA("Accoutrement") then
								continue
							end
							local handle = v4:FindFirstChild("Handle")
							if not (handle and handle:IsA("BasePart") and not tbl19[handle]) then
								continue
							end
							for k2, v5 in handle:GetChildren() do
								if not v5:IsA("Attachment") then
									continue
								end
								local flag2 = false
								for k3, v6 in arg3:GetDescendants() do
									if
										v6:IsA("Attachment")
										and v6.Name == v5.Name
										and v6.Parent
										and v6.Parent:IsA("BasePart")
										and not v6:IsDescendantOf(v4)
									then
										handle.CFrame = v6.Parent.CFrame * v6.CFrame * v5.CFrame:Inverse()
										tbl19[handle] = true
										flag2 = true
										break
									end
								end
								if flag2 then
									break
								end
							end
						end
					end
					arg3.Parent = items.WorldModel.Instance
					v3 = arg3
				end
				tbl10.Clear = function()
					tbl10.LoadId += 1
					tbl10.ClearAnimation()
					if v3 then
						v3:Destroy()
					end
					v3, humanoidRootPart = nil, nil
					tbl10.Parts, tbl10.PartsByName = {}, {}
				end
				tbl10.LoadAvatar = function(userId)
					tbl10.Clear()
					tbl10.UserId = userId or tbl10.UserId
					local loadId = tbl10.LoadId
					task.spawn(function()
						local ok, result = pcall(function()
							return Services.Players:CreateHumanoidModelFromDescription(
								Services.Players:GetHumanoidDescriptionFromUserId(tbl10.UserId),
								Enum.HumanoidRigType.R15
							)
						end)
						result = ok and result or nil
						if not result and localPlayer.Character then
							local character = localPlayer.Character
							local archivable = character.Archivable
							character.Archivable = true
							result = character:Clone()
							character.Archivable = archivable
						end
						if loadId ~= tbl10.LoadId then
							if result then
								result:Destroy()
							end
							return
						end
						if result then
							tbl10.Prepare(result)
						end
					end)
				end
				tbl10.LoadModel = function(arg3)
					if typeof(arg3) ~= "Instance" then
						return
					end
					tbl10.Clear()
					local archivable = arg3.Archivable
					arg3.Archivable = true
					local clone = arg3:Clone()
					arg3.Archivable = archivable
					if not clone:IsA("Model") then
						local model = Instance.new("Model")
						clone.Parent = model
						clone = model
					end
					tbl10.Prepare(clone)
				end
				tbl10.ClearAnimation = function()
					if tbl10.Track then
						tbl10.Track:Stop(0)
						tbl10.Track:Destroy()
						tbl10.Track = nil
					end
				end
				tbl10.PlayAnimation = function(arg3)
					local humanoid = v3 and v3:FindFirstChildOfClass("Humanoid")
					local v4 = string.match(tostring(arg3 or ""), "(%d+)")
					if not (humanoid and v4) then
						return
					end
					tbl10.ClearAnimation()
					local animation = Instance.new("Animation")
					animation.AnimationId = "rbxassetid://" .. v4
					local animator = humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator", humanoid)
					local v5 = animator:LoadAnimation(animation)
					for k, v6 in v3:GetDescendants() do
						if v6:IsA("BasePart") and v6 ~= humanoidRootPart then
							v6.Anchored = false
						end
					end
					tbl10.Track = v5
					tbl10.AutoRotate = false
					v5:Play()
				end
				tbl10.StopAnimation = function()
					tbl10.AutoRotate = true
					tbl10.LoadAvatar()
				end
				do
					local n3, n4 = 0, 0
					local n5, n6 = 0, 0
					local zoom, zoom2 = tbl10.Zoom, tbl10.Zoom
					local flag, vector = false, Vector3.zero
					local n7 = 0
					local tbl18 = {}
					local fn17 = function(arg3)
						for k, v4 in tbl18 do
							v4.ScrollingEnabled = true
						end
						table.clear(tbl18)
						if not arg3 then
							return
						end
						local parent = items.Object.Instance.Parent
						while parent do
							if parent:IsA("ScrollingFrame") and parent.ScrollingEnabled then
								parent.ScrollingEnabled = false
								table.insert(tbl18, parent)
							end
							parent = parent.Parent
						end
					end
					items.Object:OnDrag(function(arg3)
						local n8 = arg3.Position - vector
						vector = arg3.Position
						n4 -= n8.X * 0.01
						n3 = math.clamp(n3 - n8.Y * 0.01, -math.pi / 2 + 0.1, math.pi / 2 - 0.1)
					end, function(arg3, arg4)
						flag = arg3
						fn17(arg3)
						if arg3 then
							vector = arg4.Position
						else
							n3, n4, zoom = 0, 0, tbl10.Zoom
						end
					end)
					index:Connect(Services.UserInputService.InputChanged, function(arg3)
						if flag and arg3.UserInputType == Enum.UserInputType.MouseWheel then
							zoom = math.max(zoom - arg3.Position.Z * tbl10.ZoomMultiplier, tbl10.MinZoom)
						end
					end)
					index:Connect(Services.UserInputService.InputBegan, function(arg3)
						if arg3.KeyCode == Enum.KeyCode.LeftShift then
							tbl10.ZoomMultiplier = 10
						end
					end)
					index:Connect(Services.UserInputService.InputEnded, function(arg3)
						if arg3.KeyCode == Enum.KeyCode.LeftShift then
							tbl10.ZoomMultiplier = 2
						end
					end)
					tbl10.Step = function(arg3)
						local v4 = tbl10.IsActive()
						items.Viewport.Instance.Visible = v4
						if not (v4 and v3 and humanoidRootPart and humanoidRootPart.Parent) then
							return
						end
						n7 += arg3
						if not flag and tbl10.AutoRotate then
							n4 += tbl10.RotationSpeed * arg3
						end
						local n8 = 1 - 0.82 ^ (arg3 * 60)
						n5 = index:Lerp(n5, n3, n8)
						n6 = index:Lerp(n6, n4, n8)
						zoom2 = index:Lerp(zoom2, zoom, n8)
						local position = humanoidRootPart.Position
						local n9 = CFrame.new(position)
							* CFrame.Angles(0, n6 + math.pi, 0)
							* CFrame.Angles(n5, 0, 0)
							* CFrame.new(0, 0, zoom2)
						items.Camera.Instance.CFrame = CFrame.lookAt(n9.Position, position - Vector3.new(0, 0.5, 0))
						if tbl10.SimulateHealth ~= false then
							tbl10.Health = 55 + 45 * math.cos(n7 * 0.8)
						end
						tbl10.Render(arg3)
					end
				end
				items.Object:OnRightClick(function()
					local v4 = index:AddPopUp({
						Title = "Preview Animation",
						Description = "Play an animation on the preview character by its id.",
						Width = 280,
					})
					local v5 = v4:AddInput({
						Text = "Animation Id",
						Flag = "Preview Animation_ignore",
						Placeholder = "rbxassetid://...",
						FocusLost = true,
					})
					v4:AddButton({
						Text = "Play",
						Callback = function()
							tbl10.PlayAnimation(v5.Items.Input.Instance.Text)
							v4.Close()
						end,
					}):AddButton({
						Text = "Stop",
						Callback = function()
							tbl10.StopAnimation()
							v4.Close()
						end,
					})
				end)
				tbl10.SetVisible = function(arg3)
					items.Object.Instance.Visible = arg3 ~= false
				end
				table.insert(index.Previews, tbl10)
				if arg2.Avatar ~= false then
					tbl10.LoadAvatar()
				end
				return obj
			end
		end
		do
			index.SetCustomBackground = function(arg, arg2, arg3)
				index.CustomBackground = arg2 == true
				if index.CustomBackground and arg3 and index.BackgroundLink == nil then
					index:SetBackgroundImage(arg3)
				end
				index:UpdateBackground()
			end
			index.SetBackgroundColor = function(arg, backgroundColor, backgroundTransparency)
				index.BackgroundColor = backgroundColor
				index.BackgroundTransparency = backgroundTransparency
				index:UpdateBackground()
			end
			index.UpdateBackground = function(arg)
				local currentWindow = index.CurrentWindow
				if not currentWindow then
					return
				end
				local instance = currentWindow.Items.BackgroundImage.Instance
				instance.ImageColor3 = index.BackgroundColor or Color3.fromRGB(255, 255, 255)
				instance.ImageTransparency = index.BackgroundTransparency or 0.5
				instance.Visible = index.CustomBackground == true and index.BackgroundAsset ~= nil
				instance.Image = index.BackgroundAsset or ""
			end
			index.SetBackgroundImage = function(arg, backgroundLink)
				backgroundLink = string.match(tostring(backgroundLink or ""), "^%s*(.-)%s*$")
				index.BackgroundLink = backgroundLink
				if backgroundLink == "" then
					index.BackgroundAsset = nil
					index:UpdateBackground()
					return
				end
				local str = string.match(string.lower(string.match(backgroundLink, "^[^%?#]+") or backgroundLink), "%.(%a+)$")
				if str ~= "png" and str ~= "jpg" and str ~= "jpeg" then
					str = "png"
				end
				local str2 = index.Directory .. "/Background." .. str
				task.spawn(function()
					local ok, result = pcall(offlineRequest, { Url = backgroundLink, Method = "GET" })
					if index.BackgroundLink ~= backgroundLink then
						return
					end
					if not (ok and result and result.StatusCode == 200 and result.Body and (#result.Body > 0)) then
						index:Notify({ Title = "Background", Description = "Couldn't download that image", Duration = 3 })
						return
					end
					writefile(str2, result.Body)
					if not isfile(str2) or #readfile(str2) == 0 then
						index:Notify({ Title = "Background", Description = "Couldn't save that image", Duration = 3 })
						return
					end
					index.BackgroundAsset = getcustomasset(str2)
					index:UpdateBackground()
				end)
			end
			index.InitPanels = function(arg)
				local v3, v4 =
					arg:AddTab({ Title = "Lua", Pages = { { Text = "Executor", Columns = 1 }, { Text = "Settings" } } })
				local v5
				local v6
				local v7
				local tbl10
				local flag = false
				local flag2 = false
				arg.LuaTab = v3.ParentTab
				local v8 = v3:AddSection({ Title = "Executor", Side = 1, Fill = 1 })
				local v9 = v8:AddCodeEditor({})
				arg.LuaEditor = v9
				index.LuaElements = v4:AddSection({ Title = "Elements", Side = 1, Fill = 1, Scrolling = true })
				local v10 = v4:AddSection({ Title = "Luas", Side = 2, Fill = 1 })
				local fn6 = function()
					local v11 = string.match(tbl7.Text(v5), "^%s*(.-)%s*$")
					return v11 ~= "" and v11 or nil
				end
				local fn7 = function()
					local v11 = fn6()
					flag = true
					v6.Set(v11 ~= nil and index:GetLuaAutoloads()[index:DoPathParts(v11)] == true)
					flag = false
				end
				local v11 = v10:AddList({
					Text = "Luas",
					Flag = "LuaList_ignore",
					Fill = true,
					Deselect = true,
					Status = function(arg2)
						return index:ListStatus(index.LoadedLuas[arg2], index:GetLuaAutoloads()[arg2])
					end,
					Callback = function(arg2)
						if arg2 == v7 or not v5 then
							return
						end
						flag2 = false
						if arg2 and not v7 then
							tbl10 = { Code = v9.Get(), Name = tbl7.Text(v5) }
						end
						v7 = arg2
						if arg2 then
							local luaPath = index:GetLuaPath(arg2)
							v5.Set(arg2)
							if isfile(luaPath) then
								v9.Set(readfile(luaPath))
							end
						else
							v5.Set(tbl10 and tbl10.Name or "")
							if tbl10 then
								v9.Set(tbl10.Code)
							end
							tbl10 = nil
						end
					end,
				})
				index.LuaList = v11
				v5 = v10:AddInput({
					Text = "Lua Name",
					Flag = "LuaName_ignore",
					Placeholder = "Name...",
					FocusLost = true,
					Callback = function()
						if v6 then
							fn7()
						end
					end,
				})
				local fn8 = function(arg2)
					flag2 = false
					local v12 = index:SaveLua(arg2, v9.Get())
					v11:UpdateLuaList()
					v7 = v12
					v11.Set(v12)
					v5.Set(v12)
				end
				tbl7.OnBuilt(v5, function()
					index:Connect(v5.Items.Input.Instance.FocusLost, function(arg2)
						if not flag2 then
							return
						end
						local v12 = fn6()
						if arg2 and v12 then
							fn8(v12)
							v3:OpenPage()
						end
					end)
				end)
				v10
					:AddButton({
						Text = "Save",
						Confirmation = true,
						Callback = function()
							local v12 = fn6()
							if not v12 then
								index:Notify({ Title = "Luas", Description = "Lua name cannot be empty", Duration = 2 })
								return
							end
							fn8(v12)
						end,
					})
					:AddButton({
						Text = "Execute",
						Callback = function()
							index:ExecuteLua(v9.Get(), fn6())
						end,
					})
				v3:AddPageButton({
					Text = "Save",
					Callback = function()
						if v7 then
							fn8(v7)
							return
						end
						flag2 = true
						v4:OpenPage()
						index:Notify({ Title = "Luas", Description = "Type a lua name and press Enter to save", Duration = 3 })
						task.defer(function()
							v5.Items.Input.Instance:CaptureFocus()
						end)
					end,
				})
				v3:AddPageButton({
					Text = "Execute",
					Callback = function()
						index:ExecuteLua(v9.Get(), fn6())
					end,
				})
				v10
					:AddButton({
						Text = "Delete",
						Confirmation = true,
						Callback = function()
							local v12 = fn6()
							if not v12 then
								index:Notify({ Title = "Luas", Description = "Select or type a lua to delete", Duration = 2 })
								return
							end
							if index:DeleteLua(v12) then
								if index:DoPathParts(v12) == v7 then
									v7 = nil
									tbl10 = nil
								end
								v5.Set(v7 or "")
							end
							v11:UpdateLuaList()
						end,
					})
					:AddButton({
						Text = "Refresh",
						Callback = function()
							v11:UpdateLuaList()
						end,
					})
				v6 = v10:AddToggle({
					Text = "Auto Load",
					Flag = "LuaAutoLoad_ignore",
					Callback = function(arg2)
						if flag or index.LoadingConfig then
							return
						end
						local v12 = fn6()
						if not (v12 and isfile(index:GetLuaPath(v12))) then
							if arg2 then
								index:Notify({ Title = "Luas", Description = "Select or save a lua to auto load", Duration = 2 })
								task.defer(fn7)
							end
							return
						end
						index:SetLuaAutoload(v12, arg2)
					end,
				})
				if not isfile(index.Directory .. "/Luas/.example") then
					if not isfile(index.Directory .. "/Luas/Example.lua") then
						writefile(index.Directory .. "/Luas/Example.lua", index.ExampleLua)
					end
					writefile(index.Directory .. "/Luas/.example", "")
				end
				v11:UpdateLuaList()
				local v12, v13, v14 = arg:AddTab({
					Title = "Settings",
					Pages = { { Text = "Configs", Columns = 1 }, { Text = "Themes" }, { Text = "Menu" } },
				})
				arg.SettingsTab = v12.ParentTab
				if arg.LuaTab and arg.LuaTab.Items and arg.LuaTab.Items.Button then
					arg.LuaTab.Items.Button.Instance.Visible = false
					if arg.TabInfo == arg.LuaTab then
						arg.SettingsTab:OpenTab()
					end
				end
				local v15
				local v16
				local v17 = v12:AddSection({ Title = "Configs", Side = 1, Fill = not mobile and 1 or nil })
				local fn9 = function(arg2)
					if arg2 and v15 then
						v15.Set(arg2)
					end
				end
				local v18
				if mobile then
					v18 = v17:AddDropdown({ Text = "Configs", Flag = "ConfigList_ignore", Options = {}, Callback = fn9 })
					v18.RefreshStatus = function() end
				else
					v18 = v17:AddList({
						Text = "Configs",
						Flag = "ConfigList_ignore",
						Fill = true,
						Status = function(arg2)
							return index:ListStatus(index.LoadedConfig == arg2, index:GetAutoloadName() == arg2)
						end,
						Callback = fn9,
					})
				end
				index.ConfigList = v18
				v15 =
					v17:AddInput({ Text = "Config Name", Flag = "ConfigName_ignore", Placeholder = "Name...", FocusLost = true })
				local fn10 = function()
					local v19 = string.match(tbl7.Text(v15), "^%s*(.-)%s*$")
					return v19 ~= "" and v19 or nil
				end
				v17
					:AddButton({
						Text = "Save",
						Confirmation = true,
						Callback = function()
							local v19 = fn10()
							if not v19 then
								index:Notify({ Title = "Configs", Description = "Config name cannot be empty", Duration = 2 })
								return
							end
							v15.Set(index:SaveConfig(v19))
							v18:UpdateConfigList()
						end,
					})
					:AddButton({
						Text = "Load",
						Confirmation = true,
						Callback = function()
							local v19 = fn10()
							if not (v19 and isfile(index:GetConfigPath(v19))) then
								index:Notify({ Title = "Configs", Description = "Select or type a config to load", Duration = 2 })
								return
							end
							index:LoadConfig(readfile(index:GetConfigPath(v19)))
							index:SetLoaded("Config", v19)
							index:Notify({
								Title = "Config Loaded",
								Description = "Loaded config '" .. index:DoPathParts(v19) .. "'",
								Duration = 2,
							})
							if tbl8["Auto Load Config"] then
								index:SetAutoloadName(v19)
							end
						end,
					})
				v17
					:AddButton({
						Text = "Delete",
						Confirmation = true,
						Callback = function()
							local v19 = fn10()
							if not v19 then
								index:Notify({ Title = "Configs", Description = "Select or type a config to delete", Duration = 2 })
								return
							end
							if index:DeleteConfig(v19) then
								if index.LoadedConfig == index:DoPathParts(v19) then
									index:SetLoaded("Config", nil)
								end
								v15.Set("")
								if index:GetAutoloadName() == index:DoPathParts(v19) then
									v16.Set(false)
								end
							end
							v18:UpdateConfigList()
						end,
					})
					:AddButton({
						Text = "Refresh",
						Callback = function()
							v18:UpdateConfigList()
						end,
					})
				local fn11 = function(arg2)
					local ok, result = pcall(Services.HttpService.JSONDecode, Services.HttpService, arg2)
					if not ok or type(result) ~= "table" then
						index:Notify({ Title = "Configs", Description = "That isn't a valid config", Duration = 2 })
						return false
					end
					index:LoadConfig(result)
					index:Notify({ Title = "Config Loaded", Description = "Loaded the pasted config", Duration = 2 })
					return true
				end
				v17
					:AddButton({
						Text = "Copy Config",
						Callback = function()
							setclipboard(index:GetConfig())
							index:Notify({
								Title = "Configs",
								Description = "Copied the current config to your clipboard",
								Duration = 2,
							})
						end,
					})
					:AddButton({
						Text = "Paste Config",
						Callback = function()
							local clipboard = index:GetClipboard()
							if clipboard then
								fn11(clipboard)
								return
							end
							local v19 = index:AddPopUp({
								Title = "Paste Config",
								Description = "Paste a copied config to load it.",
								Width = 280,
							})
							local v20 = v19:AddInput({
								Text = "Config",
								Flag = "Paste Config_ignore",
								Placeholder = "Paste config here...",
								FocusLost = true,
							})
							v19
								:AddButton({
									Text = "Load",
									Callback = function()
										if fn11(v20.Items.Input.Instance.Text) then
											v19.Close()
										end
									end,
								})
								:AddButton({
									Text = "Cancel",
									Callback = function()
										v19.Close()
									end,
								})
						end,
					})
				v16 = v17:AddToggle({
					Text = "Auto Load Config",
					Flag = "Auto Load Config",
					Default = index:GetAutoloadName() ~= "",
					Callback = function(arg2)
						if index.LoadingConfig then
							return
						end
						local autoloadName = arg2 and (fn10() or index:GetAutoloadName()) or ""
						if arg2 and autoloadName == "" then
							index:Notify({ Title = "Configs", Description = "Select or type a config to auto load", Duration = 2 })
							task.defer(v16.Set, false)
							return
						end
						index:SetAutoloadName(autoloadName)
					end,
				})
				v18:UpdateConfigList()
				local v19
				local v20
				local v21 = v13:AddSection({ Title = "Themes", Side = 1, Fill = not mobile and 1 or nil })
				local fn12 = function(arg2)
					if arg2 and v19 then
						v19.Set(arg2)
					end
				end
				local v22
				if mobile then
					v22 = v21:AddDropdown({ Text = "Themes", Flag = "ThemeList_ignore", Options = {}, Callback = fn12 })
					v22.RefreshStatus = function() end
				else
					v22 = v21:AddList({
						Text = "Themes",
						Flag = "ThemeList_ignore",
						Fill = true,
						Status = function(arg2)
							return index:ListStatus(index.LoadedTheme == arg2, index:GetThemeAutoloadName() == arg2)
						end,
						Callback = fn12,
					})
				end
				index.ThemeList = v22
				v19 =
					v21:AddInput({ Text = "Theme Name", Flag = "ThemeName_ignore", Placeholder = "Name...", FocusLost = true })
				local fn13 = function()
					local v23 = string.match(tbl7.Text(v19), "^%s*(.-)%s*$")
					return v23 ~= "" and v23 or nil
				end
				v21
					:AddButton({
						Text = "Save",
						Confirmation = true,
						Callback = function()
							local v23 = fn13()
							if not v23 then
								index:Notify({ Title = "Themes", Description = "Theme name cannot be empty", Duration = 2 })
								return
							end
							index:SaveTheme(v23)
							v22:UpdateThemingList()
						end,
					})
					:AddButton({
						Text = "Load",
						Confirmation = true,
						Callback = function()
							local v23 = fn13()
							if not (v23 and isfile(index:GetThemePath(v23))) then
								index:Notify({ Title = "Themes", Description = "Select or type a theme to load", Duration = 2 })
								return
							end
							index:LoadConfig(readfile(index:GetThemePath(v23)))
							index:Refresh()
							index:SetLoaded("Theme", v23)
							if tbl8["ThemeAutoLoad_ignore"] then
								index:SetThemeAutoloadName(v23)
							end
						end,
					})
				v21
					:AddButton({
						Text = "Delete",
						Confirmation = true,
						Callback = function()
							local v23 = fn13()
							if not v23 then
								index:Notify({ Title = "Themes", Description = "Select or type a theme to delete", Duration = 2 })
								return
							end
							index:DeleteTheme(v23)
							if index.LoadedTheme == index:DoPathParts(v23) then
								index:SetLoaded("Theme", nil)
							end
							v19.Set("")
							if index:GetThemeAutoloadName() == index:DoPathParts(v23) then
								v20.Set(false)
							end
							v22:UpdateThemingList()
						end,
					})
					:AddButton({
						Text = "Refresh",
						Callback = function()
							v22:UpdateThemingList()
						end,
					})
				v20 = v21:AddToggle({
					Text = "Auto Load Theme",
					Flag = "ThemeAutoLoad_ignore",
					Default = index:GetThemeAutoloadName() ~= "" and isfile(index:GetThemePath(index:GetThemeAutoloadName())),
					Callback = function(arg2)
						if index.LoadingConfig then
							return
						end
						local themeAutoloadName = arg2 and (fn13() or index:GetThemeAutoloadName()) or ""
						if arg2 and not isfile(index:GetThemePath(themeAutoloadName)) then
							index:Notify({ Title = "Themes", Description = "Select or save a theme to auto load", Duration = 2 })
							task.defer(v20.Set, false)
							return
						end
						index:SetThemeAutoloadName(themeAutoloadName)
					end,
				})
				v22:UpdateThemingList()
				local v23 = v13:AddSection({ Title = "Colors", Side = 2, Fill = 1, Scrolling = true })
				for k, v24 in tbl9.Order do
					local v25
					v25 = v23:AddColorPicker({
						Text = string.gsub(v24, "(%l)(%u)", "%1 %2"),
						Default = preset[v24],
						Flag = v24,
						Alpha = false,
						Animations = v24 == "Accent",
						AnimationOptions = { "None", "Rainbow" },
						Callback = function(arg2)
							index:Refresh(v24, arg2, v25 ~= nil and v25.Animation ~= "None")
						end,
					})
				end
				local v24 = v14:AddSection({ Title = "HUD", Side = 1 })
				v24:AddToggle({
					Text = "Watermark",
					Flag = "Watermark Visible",
					Default = arg.WatermarkVisible,
					Callback = function(arg2)
						arg:SetWatermarkVisibility(arg2)
					end,
				})
				v24:AddToggle({
					Text = "Keybind List",
					Flag = "Keybind List Visible",
					Default = arg.KeybindListVisible,
					Callback = function(arg2)
						arg:SetKeybindListVisibility(arg2)
					end,
				})
				v24:AddToggle({
					Text = "Spectator List",
					Flag = "Spectator List Visible",
					Default = arg.SpectatorListVisible,
					Callback = function(arg2)
						arg:SetSpectatorListVisibility(arg2)
					end,
				})
				v24:AddToggle({
					Text = "Mobile Toggle",
					Flag = "Mobile Toggle Visible",
					Default = arg.MobileButtonVisible,
					Callback = function(arg2)
						arg:SetMobileButtonVisibility(arg2)
					end,
				})
				v24:AddToggle({
					Text = "Snowfall",
					Flag = "Snowfall",
					Default = index.Snow.Enabled,
					Callback = function(arg2)
						index:SetSnow({ Enabled = arg2 })
					end,
				})
				do
					local snow = index.Snow
					local v25 = v24:AddGroupBox({ Flag = "Snowfall", Value = true })
					v25:AddSlider({
						Text = "Amount",
						Flag = "Snowfall Amount",
						Min = 10,
						Max = 400,
						Default = snow.Amount,
						Callback = function(arg2)
							index:SetSnow({ Amount = arg2 })
						end,
					})
					v25:AddSlider({
						Text = "Speed",
						Flag = "Snowfall Speed",
						Min = 0.1,
						Max = 3,
						Default = snow.Speed,
						Decimal = 0.1,
						Suffix = "x",
						Callback = function(arg2)
							index:SetSnow({ Speed = arg2 })
						end,
					})
					v25:AddSlider({
						Text = "Size",
						Flag = "Snowfall Size",
						Min = 1,
						Max = 12,
						Default = snow.Size,
						Suffix = "px",
						Callback = function(arg2)
							index:SetSnow({ Size = arg2 })
						end,
					})
					v25:AddSlider({
						Text = "Sway",
						Flag = "Snowfall Sway",
						Min = 0,
						Max = 100,
						Default = snow.Sway,
						Suffix = "px",
						Callback = function(arg2)
							index:SetSnow({ Sway = arg2 })
						end,
					})
					v25:AddSlider({
						Text = "Opacity",
						Flag = "Snowfall Opacity",
						Min = 0,
						Max = 100,
						Default = snow.Opacity,
						Suffix = "%",
						Callback = function(arg2)
							index:SetSnow({ Opacity = arg2 })
						end,
					})
				end
				v24:AddDropdown({
					Text = "Notification Origin",
					Flag = "Notification Origin",
					Options = index.NotificationOrigins,
					Default = index.NotificationOrigin,
					Callback = function(notificationOrigin)
						index.NotificationOrigin = notificationOrigin or index.NotificationOrigin
					end,
				})
				v24
					:AddButton({
						Text = "Reset Positions",
						Callback = function()
							index:ResetMenuPositions()
						end,
					})
					:AddButton({
						Text = "Test Notification",
						Callback = function()
							index:Notify({
								Title = "Notification",
								Description = "This is what notifications look like",
								Duration = 4,
							})
						end,
					})
				local v25 = v14:AddSection({ Title = "Menu", Side = 2, Fill = 1, Scrolling = true })
				arg.MenuBindKeypicker = v25:AddKeyPicker({
					Text = "Menu Bind",
					Flag = "Menu Bind",
					Default = arg.MenuBind,
					Active = true,
					Callback = function(arg2)
						arg:SetMenuVisible(arg2)
					end,
				})
				if not mobile then
					v25:AddLabel({ Text = "Toggle Binds", Description = "Right-click any toggle to put a key on it" })
				end
				index.SavedMenuBind = index:GetSavedMenuBind()
				Flags["Menu Bind"]:OnChanged(function(arg2)
					if type(arg2) == "table" then
						index:SaveMenuBind(arg2.Key)
					end
				end)
				v25:AddDropdown({
					Text = "Easing Style",
					Flag = "Easing Style",
					Options = index.EasingStyleNames,
					Default = index.EasingStyle.Name,
					Callback = function(arg2)
						index.EasingStyle = Enum.EasingStyle[arg2 or "Exponential"]
					end,
				})
				v25:AddSlider({
					Text = "Tweening Speed",
					Flag = "Tweening Speed",
					Min = 0,
					Max = 2,
					Default = index.TweeningSpeed,
					Suffix = "s",
					Decimal = 0.01,
					Callback = function(tweeningSpeed)
						index.TweeningSpeed = tweeningSpeed
					end,
				})
				v25:AddDropdown({
					Text = "Menu Font",
					Flag = "Menu Font",
					Options = index.FontNames,
					Default = index.MenuFont or "Inter",
					Callback = function(arg2)
						index:SetMenuFont(arg2 or "Inter")
					end,
				})
				v25:AddSlider({
					Text = "Font Size",
					Flag = "Menu Font Size",
					Min = 8,
					Max = 18,
					Default = 15 + index.FontSizeOffset,
					Callback = function(arg2)
						index:SetFontSize(arg2)
					end,
				})
				v25:AddDropdown({
					Text = "Language",
					Flag = "Language_ignore",
					Options = index.LanguageNames,
					Default = index.LanguagePreset,
					Callback = function(arg2)
						index:ApplyLanguagePreset(arg2 or "Auto")
					end,
				})
				v25:AddToggle({
					Text = "Custom Cursor",
					Flag = "Custom Cursor",
					Default = index.CustomCursor,
					Callback = function(customCursor)
						index.CustomCursor = customCursor
						index:UpdateCursor()
					end,
				})
				v25:AddToggle({
					Text = "Optimised Dragging",
					Flag = "Optimised Dragging",
					Default = index.OptimisedDragging,
					Callback = function(optimisedDragging)
						index.OptimisedDragging = optimisedDragging
					end,
				})
				v25:AddToggle({
					Text = "Optimised Resizing",
					Flag = "Optimised Resizing",
					Default = index.OptimisedResizing,
					Callback = function(optimisedResizing)
						index.OptimisedResizing = optimisedResizing
					end,
				})
				local v26
				v25
					:AddToggle({
						Text = "Custom Background",
						Flag = "Custom Background",
						Default = false,
						Callback = function(arg2)
							index:SetCustomBackground(arg2, v26 and tbl7.Text(v26))
						end,
					})
					:AddColorPicker({
						Text = "Background Color",
						Flag = "Custom Background Color",
						Default = Color3.fromRGB(255, 255, 255),
						Transparency = 0.5,
						Animations = false,
						Callback = function(arg2, arg3)
							index:SetBackgroundColor(arg2, arg3)
						end,
					})
				do
					local v27 = v25:AddGroupBox({ Flag = "Custom Background", Value = true })
					v26 = v27:AddInput({
						Text = "Image Link",
						Flag = "Custom Background Link",
						Placeholder = "https://...",
						Default = [[https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/afd9b266-7be7-49fb-a3f9-b2b040ea5aef/dctepii-ed96a7ff-ae3b-40f3-9d56-3e4ed2c1f9ea.png?token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ1cm46YXBwOjdlMGQxODg5ODIyNjQzNzNhNWYwZDQxNWVhMGQyNmUwIiwiaXNzIjoidXJuOmFwcDo3ZTBkMTg4OTgyMjY0MzczYTVmMGQ0MTVlYTBkMjZlMCIsIm9iaiI6W1t7InBhdGgiOiIvZi9hZmQ5YjI2Ni03YmU3LTQ5ZmItYTNmOS1iMmIwNDBlYTVhZWYvZGN0ZXBpaS1lZDk2YTdmZi1hZTNiLTQwZjMtOWQ1Ni0zZTRlZDJjMWY5ZWEucG5nIn1dXSwiYXVkIjpbInVybjpzZXJ2aWNlOmZpbGUuZG93bmxvYWQiXX0.xT40dSGQGXZC425IiT3tZayxghg9WZnxJ6om6n1X9yY]],
						FocusLost = true,
						Callback = function(arg2)
							index:SetBackgroundImage(arg2)
						end,
					})
				end
				v25:AddButton({
					Text = "Unload",
					Danger = true,
					Callback = function()
						local v27 = index:AddPopUp({ Title = "Unload UI?" })
						v27:AddToggle({ Text = "Clear all data", Flag = "Clear Data_ignore", Default = false })
						v27
							:AddButton({
								Text = "Yes",
								Callback = function()
									v27.Close()
									if Flags["Clear Data_ignore"]:Get() then
										for k, v28 in index.Folders do
											for k2, v29 in listfiles(index.Directory .. v28) do
												delfile(v29)
											end
										end
										writefile(index.Directory .. "/Autoload.txt", "")
										writefile(index.Directory .. "/ThemeAutoload.txt", "")
										writefile(index.Directory .. "/LuaAutoload.txt", "")
										writefile(index.Directory .. "/Language.txt", "Auto")
									end
									task.delay(index.TweeningSpeed, function()
										index:Unload()
									end)
								end,
							})
							:AddButton({
								Text = "No",
								Callback = function()
									v27.Close()
								end,
							})
					end,
				})
				task.defer(function()
					if index:AutoLoad() then
						v15.Set(index:GetAutoloadName())
					end
					if index:AutoLoadTheme() then
						v19.Set(index:GetThemeAutoloadName())
					end
					index:AutoLoadLuas()
				end)
			end
		end
		do
			local tbl10 = {}
			local tbl11 = {}
			local tbl12 = {}
			local httpService = Services.HttpService
			local tbl13 = {
				MB1 = "MouseButton1",
				MB2 = "MouseButton2",
				MB3 = "MouseButton3",
				MouseButton1 = "MouseButton1",
				MouseButton2 = "MouseButton2",
				MouseButton3 = "MouseButton3",
			}
			local tbl14 = {
				Accent = "Accent",
				Text = "TextColor",
				TextColor = "TextColor",
				Background = "Background",
				Inline = "SectionBackground",
				Section = "SectionBackground",
				Element = "OtherBackgrounds",
				Border = "Outline",
				Outline = "Outline",
				["Dark Text"] = "Unselected",
				Placeholder = "Placeholder",
			}
			local fn6 = function(arg)
				if typeof(arg) == "EnumItem" then
					return arg
				end
				if type(arg) == "table" then
					arg = arg.Key
				end
				if type(arg) ~= "string" or arg == "" or arg == "None" then
					return nil
				end
				if tbl13[arg] then
					return Enum.UserInputType[tbl13[arg]]
				end
				for k, v3 in tbl2 do
					if v3 == arg and k.EnumType == Enum.KeyCode then
						return k
					end
				end
				local v3 = string.match(arg, "([%w_]+)$")
				for k, v4 in Enum.KeyCode:GetEnumItems() do
					if v4.Name == v3 then
						return v4
					end
				end
				return nil
			end
			local fn7 = function(arg)
				return typeof(arg) == "EnumItem" and (tbl2[arg] or arg.Name) or "None"
			end
			local fn8 = function(arg, arg2)
				return tostring(arg.Name or arg.name or arg.Title or arg.Text or arg2)
			end
			local fn9 = function(arg)
				return arg.Premium == true
					or arg.premium == true
					or (arg.Callback ~= nil and arg.Callback == index.PlaceholderElement)
			end
			local fn10 = function(arg)
				return arg.Paid == true or arg.paid == true
			end
			local fn11 = function(arg, arg2, arg3)
				local num = tonumber(arg.Increment or arg.increment or arg.Step or arg.Rounding or arg.Decimals or arg.decimals)
				if num == nil then
					local n3 = arg3 - arg2
					return n3 <= 1 and 0.01 or (n3 <= 10 and 0.1 or 1)
				end
				if num == 0 then
					return 1
				end
				return num < 0 and 10 ^ num or num
			end
			index.FlagValue = function(arg, arg2)
				local v3 = tbl8[arg2]
				if type(v3) == "table" then
					if typeof(v3.Color) == "Color3" then
						return {
							Color = v3.Color,
							Alpha = v3.Transparency or 0,
							HexValue = v3.Color:ToHex(),
							Transparency = 1 - (v3.Transparency or 0),
						}
					elseif v3.Mode ~= nil and v3.Key ~= nil then
						return { Key = fn7(v3.Key), Mode = v3.Mode, Toggled = v3.Active == true }
					end
				end
				return v3
			end
			index.Flags = setmetatable({}, {
				__index = function(arg, arg2)
					local v3 = tbl10[arg2]
					if v3 then
						return setmetatable({}, {
							__index = function(arg3, arg4)
								if v3[arg4] then
									return index:FlagValue(arg4)
								end
								return nil
							end,
						})
					end
					return index:FlagValue(arg2)
				end,
				__newindex = function(arg, arg2, arg3)
					local v3 = index.Elements[arg2]
					if v3 and v3.SetValue then
						v3:SetValue(arg3)
					else
						tbl8[arg2] = arg3
					end
				end,
			})
			index.ToElementValue = function(arg, arg2, arg3)
				local value = rawget(arg2, "Type")
				if value == "Colorpicker" then
					if type(arg3) == "table" and arg3.Color then
						return arg3.Color, arg3.Alpha or arg3.Transparency
					elseif type(arg3) == "string" then
						return Color3.fromHex(string.gsub(arg3, "^#", ""))
					end
				elseif value == "Keybind" then
					if type(arg3) == "table" then
						return {
							Key = fn6(arg3.Key) or "None",
							Mode = arg3.Mode == "Click" and "Toggle" or arg3.Mode or arg2.Mode,
							Active = arg3.Toggled,
							ShowInList = arg3.ShowInList,
						}
					elseif typeof(arg3) == "EnumItem" or type(arg3) == "string" then
						return { Key = fn6(arg3) or "None", Mode = arg2.Mode }
					end
				elseif value == "Dropdown" and type(arg3) == "table" and #arg3 == 0 then
					local tbl15 = {}
					for k, v3 in arg3 do
						if v3 == true then
							table.insert(tbl15, k)
						end
					end
					return tbl15
				end
				return arg3
			end
			local tbl15 = {
				__index = function(arg, arg2)
					if arg2 == "Value" then
						return arg:GetValue()
					end
					return index[arg2]
				end,
			}
			local fn12
			local fn13
			local fn14 = function(arg, arg2, arg3)
				arg3 = arg3 or {}
				local v3
				if arg2 == "Colorpicker" then
					v3 = arg:AddColorPicker({
						Text = arg3.Name or arg3.Title,
						Flag = arg3.Flag or arg3.flag,
						Default = arg3.Default or arg3.default or arg3.Color or Color3.new(1, 1, 1),
						Transparency = type(arg3.Alpha) == "number" and arg3.Alpha or arg3.Transparency,
						Callback = arg3.Callback or arg3.callback,
						Premium = fn9(arg3),
						Paid = fn10(arg3),
					})
				else
					local default = arg3.Default or arg3.default or arg3.Key
					v3 = arg:AddKeyPicker({
						Text = arg3.Name or arg3.name,
						Flag = arg3.Flag or arg3.flag,
						Default = fn6(default),
						Mode = (arg3.Mode == "Click" and "Toggle")
							or arg3.Mode
							or (type(default) == "table" and default.Mode)
							or "Toggle",
						ShowInList = arg3.ShowInList,
						Callback = arg3.Callback or arg3.callback,
						Premium = fn9(arg3),
						Paid = fn10(arg3),
					})
				end
				return fn12(v3, rawget(arg, "KittyCategory"))
			end
			fn12 = function(arg, kittyCategory)
				if type(arg) ~= "table" or rawget(arg, "KittyDecorated") then
					return arg
				end
				arg.KittyDecorated = true
				arg.KittyCategory = kittyCategory
				setmetatable(arg, tbl15)
				arg.SetValue = function(arg2, arg3, arg4)
					if not rawget(arg, "Set") then
						return
					end
					local callback = arg.Callback
					if arg4 == true then
						arg.Callback = function() end
					end
					arg.Set(index:ToElementValue(arg, arg3))
					arg.Callback = callback
				end
				arg.GetValue = function()
					local value = rawget(arg, "Flag")
					return value and index:FlagValue(value) or nil
				end
				arg.Get = arg.GetValue
				arg.SetColor = arg.SetValue
				if rawget(arg, "SetValues") then
					arg.Refresh = arg.SetValues
				elseif rawget(arg, "SetText") and not rawget(arg, "Set") then
					arg.Set = arg.SetText
				end
				for k, v3 in { "Set", "SetText", "SetDescription", "SetVisible", "SetValues", "Refresh", "Add", "Remove" } do
					local value = rawget(arg, v3)
					if type(value) ~= "function" then
						continue
					end
					arg[v3] = function(arg2, ...)
						if arg2 == arg then
							return value(...)
						end
						return value(arg2, ...)
					end
				end
				arg.SetVisibility = function(arg2, arg3)
					if arg.SetVisible then
						arg.SetVisible(arg3 ~= false)
					end
				end
				arg.Colorpicker = function(arg2, arg3)
					return fn14(arg, "Colorpicker", arg3)
				end
				arg.Keybind = function(arg2, arg3)
					return fn14(arg, "Keybind", arg3)
				end
				arg.Gear = function(arg2, arg3)
					return fn13(arg:AddGear(arg3 or {}), kittyCategory)
				end
				arg.CreateColorpicker = arg.Colorpicker
				arg.Hotkey = arg.Keybind
				arg.CreateHotkey = arg.Keybind
				arg.RegisterVisibleChildren = function(arg2, arg3)
					arg.VisibleChildren = type(arg3) == "table" and arg3 or {}
					local fn15 = function(arg4)
						for k, v3 in arg.VisibleChildren do
							if type(v3) == "table" and v3.SetVisible then
								v3.SetVisible(arg4 == true)
							end
						end
					end
					if not rawget(arg, "KittyChildrenHooked") and rawget(arg, "Flag") then
						arg.KittyChildrenHooked = true
						Flags[arg.Flag]:OnChanged(fn15)
					end
					fn15(tbl8[arg.Flag])
					return arg
				end
				local value = rawget(arg, "Flag")
				if kittyCategory and value then
					tbl10[kittyCategory] = tbl10[kittyCategory] or {}
					tbl10[kittyCategory][value] = true
				end
				return arg
			end
			fn13 = function(arg, kittyCategory)
				local fn15 = function(arg2, arg3)
					return fn12(arg2(arg3 or {}), kittyCategory)
				end
				arg.KittyCategory = kittyCategory
				arg.SetVisibility = function(arg2, arg3)
					local value = rawget(arg.Items, "Section")
					if value then
						value.Instance.Visible = arg3 ~= false
					end
				end
				arg.Toggle = function(arg2, arg3)
					arg3 = arg3 or {}
					return fn15(function()
						return arg:AddToggle({
							Text = fn8(arg3, "Toggle"),
							Flag = arg3.Flag or arg3.flag,
							Default = arg3.Default or arg3.default or arg3.Value or false,
							Description = arg3.Description,
							Warning = arg3.Warning,
							Danger = arg3.Danger,
							Callback = arg3.Callback or arg3.callback,
							Premium = fn9(arg3),
							Paid = fn10(arg3),
						})
					end)
				end
				arg.Checkbox = arg.Toggle
				arg.Slider = function(arg2, arg3)
					arg3 = arg3 or {}
					local min, max = arg3.Min or arg3.min or 0, arg3.Max or arg3.max or 100
					return fn15(function()
						return arg:AddSlider({
							Text = fn8(arg3, "Slider"),
							Flag = arg3.Flag or arg3.flag,
							Min = min,
							Max = max,
							Default = arg3.Default or arg3.default or arg3.Value or min,
							Decimal = fn11(arg3, min, max),
							Suffix = arg3.Suffix or arg3.suffix or "",
							Description = arg3.Description,
							Warning = arg3.Warning,
							Danger = arg3.Danger,
							Callback = arg3.Callback or arg3.callback,
							Premium = fn9(arg3),
							Paid = fn10(arg3),
						})
					end)
				end
				arg.Dropdown = function(arg2, arg3)
					arg3 = arg3 or {}
					local tbl16 = {}
					for k, v3 in arg3.Items or arg3.items or arg3.Options or arg3.Values or {} do
						table.insert(
							tbl16,
							type(v3) == "table" and tostring(v3.Name or v3.name or v3.Value or v3[1]) or tostring(v3)
						)
					end
					local default = arg3.Default or arg3.default or arg3.Value
					if arg3.Multi and type(default) ~= "table" and default ~= nil then
						default = { default }
					end
					return fn15(function()
						return arg:AddDropdown({
							Text = fn8(arg3, "Dropdown"),
							Flag = arg3.Flag or arg3.flag,
							Options = tbl16,
							Default = default,
							Multi = arg3.Multi == true or arg3.multi == true,
							Search = arg3.Search or arg3.Searchable or #tbl16 > 8,
							MaxOptions = arg3.MaxOptions,
							Description = arg3.Description,
							Warning = arg3.Warning,
							Danger = arg3.Danger,
							Callback = arg3.Callback or arg3.callback,
							Premium = fn9(arg3),
							Paid = fn10(arg3),
						})
					end)
				end
				arg.Label = function(arg2, arg3, arg4)
					local tbl16 = type(arg3) == "table" and arg3 or { Title = arg3, Description = arg4 }
					return fn15(function()
						return arg:AddLabel({
							Text = fn8(tbl16, "Label"),
							Description = tbl16.Description or tbl16.description,
							Warning = tbl16.Warning,
							Danger = tbl16.Danger,
						})
					end)
				end
				arg.Textbox = function(arg2, arg3)
					arg3 = arg3 or {}
					return fn15(function()
						return arg:AddInput({
							Text = fn8(arg3, "Textbox"),
							Flag = arg3.Flag or arg3.flag,
							Placeholder = arg3.Placeholder or arg3.placeholder or "",
							Default = tostring(arg3.Default or arg3.default or arg3.Value or ""),
							FocusLost = arg3.Finished == true or arg3.finished == true,
							Description = arg3.Description,
							Warning = arg3.Warning,
							Danger = arg3.Danger,
							Callback = arg3.Callback or arg3.callback,
							Premium = fn9(arg3),
							Paid = fn10(arg3),
						})
					end)
				end
				arg.ImageTextbox = function(arg2, arg3)
					arg3 = arg3 or {}
					local callback = arg3.Callback or arg3.callback or function() end
					local tbl16
					local image
					local fn16 = function(arg4)
						arg4 = string.match(tostring(arg4 or ""), "^%s*(.-)%s*$")
						if string.match(arg4, "^%d+$") then
							return "rbxassetid://" .. arg4
						elseif
							string.match(arg4, "^rbxassetid://%d+$")
							or string.match(arg4, "^rbxthumb://")
							or string.match(arg4, "^rbxasset://")
						then
							return arg4
						elseif string.match(arg4, "^https?://") and offlineRequest and getcustomasset then
							local v3 = offlineRequest({ Url = arg4, Method = "GET" })
							if v3 and v3.StatusCode == 200 and (#v3.Body > 0) then
								local str = index.Directory
									.. "/Image_"
									.. tostring(#arg4)
									.. "_"
									.. string.gsub(string.sub(arg4, -12), "[^%w]", "")
									.. ".png"
								writefile(str, v3.Body)
								return getcustomasset(str)
							end
						end
						return nil
					end
					local v3 = arg:AddInput({
						Text = fn8(arg3, "Image"),
						Flag = arg3.Flag or arg3.flag,
						Placeholder = arg3.Placeholder or "rbxassetid://",
						Default = tostring(arg3.Default or ""),
						FocusLost = arg3.Finished ~= false,
						Callback = function(arg4)
							local v3 = fn16(arg4)
							image = v3 or ""
							if tbl16 and tbl16.Image then
								tbl16.Image.Instance.Image = image
							end
							callback(arg4, v3 ~= nil)
						end,
					})
					if arg3.Preview ~= false then
						local v4 = fn16(arg3.Default)
						tbl7.OnBuilt(v3, function()
							tbl16 = {}
							tbl16.Frame = index
								:Create("Frame", {
									Parent = v3.Items.Object.Instance,
									LayoutOrder = 3,
									BackgroundColor3 = preset.Background,
									Size = udim2(1, 0, 0, arg3.PreviewHeight or 100),
								})
								:Themify("Background", "BackgroundColor3")
							index:Create("UICorner", { Parent = tbl16.Frame.Instance, CornerRadius = UDim.new(0, 4) })
							index
								:Create("UIStroke", {
									Parent = tbl16.Frame.Instance,
									ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
									BorderOffset = UDim.new(0, -1),
									Color = preset.Outline,
									Transparency = 0.75,
								})
								:Themify("Outline", "Color")
							index:Create(
								"UIShadow",
								{ Parent = tbl16.Frame.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.82 }
							)
							index:Create("UIPadding", {
								Parent = tbl16.Frame.Instance,
								PaddingTop = UDim.new(0, 6),
								PaddingBottom = UDim.new(0, 6),
								PaddingLeft = UDim.new(0, 6),
								PaddingRight = UDim.new(0, 6),
							})
							tbl16.Image = index:Create("ImageLabel", {
								Parent = tbl16.Frame.Instance,
								Image = image or v4 or "",
								ScaleType = Enum.ScaleType.Fit,
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 1, 0),
							})
						end)
					end
					local v4 = fn12(v3, kittyCategory)
					v4.IsValid = function(arg4, arg5)
						return fn16(arg5 or v4:GetValue()) ~= nil
					end
					return v4
				end
				arg.SubSlider = function(arg2, arg3)
					arg3 = arg3 or {}
					local tbl16 = { Entries = {}, Order = {} }
					local callback = arg3.Callback or arg3.callback or function() end
					if arg3.Title or arg3.Name then
						arg:AddLabel({ Text = fn8(arg3, "Sub Slider") })
					end
					tbl16.GetValue = function()
						local tbl17 = {}
						for k, v3 in tbl16.Order do
							tbl17[v3.Name] = { Speed = v3.Speed, Start = v3.Start, ["End"] = v3["End"] }
						end
						return tbl17
					end
					tbl16.Get = tbl16.GetValue
					tbl16.Add = function(arg4, arg5)
						arg5 = arg5 or {}
						local tbl17 =
							{ Name = arg5.Name or ("Entry " .. (#tbl16.Order + 1)), Callback = arg5.Callback or function() end }
						local str = arg5.Flag or (arg3.Flag and (arg3.Flag .. "_" .. tbl17.Name))
						local speedMin = arg5.SpeedMin or arg5.Min or 0
						local speedMax = arg5.SpeedMax or arg5.Max or 100
						local n3 = arg5.SpeedDecimals ~= nil and (10 ^ -arg5.SpeedDecimals) or fn11(arg5, speedMin, speedMax)
						local n4 = arg5.RangeDecimals ~= nil and (10 ^ -arg5.RangeDecimals) or 1
						local fn16 = function()
							if arg5.HideRange then
								tbl17.Callback(tbl17.Speed)
							else
								tbl17.Callback(tbl17.Speed, tbl17.Start, tbl17["End"])
							end
							callback(tbl16.GetValue())
						end
						tbl17.Speed = arg5.SpeedDefault or arg5.Default or speedMin
						tbl17.Slider = arg:AddSlider({
							Text = arg5.HideRange and tbl17.Name or (tbl17.Name .. " Speed"),
							Flag = str,
							Min = speedMin,
							Max = speedMax,
							Default = tbl17.Speed,
							Decimal = n3,
							Suffix = arg5.Suffix or arg5.SpeedSuffix or "",
							Callback = function(speed)
								tbl17.Speed = speed
								fn16()
							end,
						})
						if not arg5.HideRange then
							local v3 = arg:AddHorizontalGroup()
							tbl17.Start = arg5.StartDefault or arg5.StartMin or 0
							tbl17["End"] = arg5.EndDefault or arg5.EndMax or 100
							v3:AddSlider({
								Text = "Start",
								Flag = str and (str .. " Start"),
								Min = arg5.StartMin or 0,
								Max = arg5.StartMax or 100,
								Default = tbl17.Start,
								Decimal = n4,
								Callback = function(start)
									tbl17.Start = start
									fn16()
								end,
							})
							v3:AddSlider({
								Text = "End",
								Flag = str and (str .. " End"),
								Min = arg5.EndMin or 0,
								Max = arg5.EndMax or 100,
								Default = tbl17["End"],
								Decimal = n4,
								Callback = function(arg6)
									tbl17["End"] = arg6
									fn16()
								end,
							})
						end
						tbl17.Set = function(arg6, arg7, arg8)
							local speed = type(arg7) == "table" and arg7.Speed or arg7
							if type(speed) == "number" then
								fn12(tbl17.Slider, kittyCategory):SetValue(speed, arg8)
							end
						end
						tbl17.Get = function()
							return tbl17.Speed, tbl17.Start, tbl17["End"]
						end
						tbl17.GetValue = function()
							return { Speed = tbl17.Speed, Start = tbl17.Start, ["End"] = tbl17["End"] }
						end
						tbl17.SetValue = tbl17.Set
						table.insert(tbl16.Order, tbl17)
						tbl16.Entries[tbl17.Name] = tbl17
						if kittyCategory and str then
							tbl10[kittyCategory] = tbl10[kittyCategory] or {}
							tbl10[kittyCategory][str] = true
						end
						return tbl17
					end
					return tbl16
				end
				arg.Button = function(arg2, arg3)
					arg3 = arg3 or {}
					local tbl16 = { Buttons = {} }
					tbl16.Add = function(arg4, arg5, arg6)
						local flag = #tbl16.Buttons == 0
						local tbl17 = {
							Text = tostring(arg5 or "Button"),
							Callback = arg6 or function() end,
							Premium = flag and fn9(arg3),
							Paid = flag and fn10(arg3),
							Confirmation = flag and arg3.Confirmation,
							Warning = flag and arg3.Warning,
							Danger = flag and arg3.Danger,
							Disabled = flag and arg3.Disabled,
						}
						local last = tbl16.Last and tbl16.Last:AddButton(tbl17) or arg:AddButton(tbl17)
						tbl16.Last = last
						table.insert(tbl16.Buttons, last)
						return tbl16
					end
					tbl16.SetVisible = function(arg4, arg5)
						if tbl16.Last and not tbl7.SetVisible(tbl16.Last, arg5) then
							tbl16.Last.Items.Object.Instance.Visible = arg5 ~= false
						end
					end
					tbl16.SetVisibility = tbl16.SetVisible
					local name = arg3.Name or arg3.name or arg3.Title
					if name ~= nil and name ~= "" then
						tbl16:Add(name, arg3.Callback or arg3.callback)
					end
					return tbl16
				end
				arg.CreateToggle = arg.Toggle
				arg.CreateCheckbox = arg.Toggle
				arg.CreateSlider = arg.Slider
				arg.CreateDropdown = arg.Dropdown
				arg.CreateLabel = arg.Label
				arg.CreateTextbox = arg.Textbox
				arg.CreateImageTextbox = arg.ImageTextbox
				arg.CreateSubSlider = arg.SubSlider
				arg.CreateButton = arg.Button
				local value = rawget(arg, "SetCollapsed")
				if value then
					arg.SetCollapsed = function(arg2, ...)
						if arg2 == arg then
							return value(...)
						end
						return value(arg2, ...)
					end
				end
				return arg
			end
			local fn15
			local fn16 = function(arg, arg2, arg3)
				arg2 = arg2 or {}
				local v3 = arg:AddSection({
					Title = fn8(arg2, arg3 == "Model" and "Model" or "Image"),
					Side = math.clamp((tonumber(arg2.Side) or 1) == 0 and 1 or (tonumber(arg2.Side) or 1), 1, arg.Columns),
					Collapsible = false,
				})
				if arg3 == "Model" then
					local v4 = v3:AddPreview({
						Height = arg2.Height or 220,
						Esp = false,
						Avatar = false,
						Zoom = arg2.Zoom,
						MinZoom = arg2.MinZoom,
						RotationSpeed = arg2.RotationSpeed,
						AutoRotate = arg2.AutoRotate,
					})
					v3.Preview = v4
					v3.ViewModel = function(arg4, arg5)
						v4.LoadModel(arg5)
					end
					v3.StopViewModel = function()
						v4.Clear()
					end
					v3.SetAutoRotate = function(arg4, arg5)
						v4.AutoRotate = arg5 == true
					end
					v3.SetHeight = function(arg4, arg5)
						v4.Items.Object.Instance.Size = udim2(1, 0, 0, arg5)
					end
				else
					local Background = index
						:Create("Frame", {
							Parent = v3.Items.Elements.Instance,
							BackgroundColor3 = preset.Background,
							Size = udim2(1, 0, 0, arg2.Height or 220),
						})
						:Themify("Background", "BackgroundColor3")
					index:Create("UICorner", { Parent = Background.Instance, CornerRadius = UDim.new(0, 4) })
					index
						:Create("UIStroke", {
							Parent = Background.Instance,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							BorderOffset = UDim.new(0, -1),
							Color = preset.Outline,
							Transparency = 0.75,
						})
						:Themify("Outline", "Color")
					index:Create("UIShadow", { Parent = Background.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.82 })
					index:Create("UIPadding", {
						Parent = Background.Instance,
						PaddingTop = UDim.new(0, 6),
						PaddingBottom = UDim.new(0, 6),
						PaddingLeft = UDim.new(0, 6),
						PaddingRight = UDim.new(0, 6),
					})
					local tween = index:Create("ImageLabel", {
						Parent = Background.Instance,
						Image = arg2.Image or "",
						ScaleType = arg2.ScaleType or Enum.ScaleType.Fit,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 1, 0),
					})
					v3.SetImage = function(arg4, arg5)
						arg5 = tostring(arg5 or "")
						tween.Instance.Image = string.match(arg5, "^%d+$") and ("rbxassetid://" .. arg5) or arg5
					end
					v3.ViewImage = v3.SetImage
					v3.ClearImage = function()
						tween.Instance.Image = ""
					end
					v3.StopViewImage = v3.ClearImage
					v3.SetHeight = function(arg4, arg5)
						Background.Instance.Size = udim2(1, 0, 0, arg5)
					end
					v3.SetScaleType = function(arg4, scaleType)
						tween.Instance.ScaleType = scaleType
					end
				end
				v3.SetPreviewTitle = function(arg4, arg5)
					v3.Items.Title.Instance.Text = tostring(arg5)
				end
				return fn13(v3)
			end
			fn15 = function(arg)
				arg.Section = function(arg2, arg3)
					arg3 = arg3 or {}
					local n3 = tonumber(arg3.Side or arg3.side) or 1
					local v3 = arg:AddSection({
						Title = fn8(arg3, "Section"),
						Side = math.clamp(n3 == 0 and 1 or n3, 1, arg.Columns),
						Collapsed = arg3.Collapsed ~= false,
						Fill = arg3.Fill,
						Scrolling = arg3.Scrolling,
						Padding = arg3.Padding,
					})
					return fn13(v3, arg3.Category)
				end
				arg.SubPage = function(arg2, arg3)
					arg3 = arg3 or {}
					local parentTab = arg.ParentTab
					local tab = fn8(arg3, "Tab")
					local v3
					if not parentTab.KittySubPages and arg.Implicit and arg.Sections == 0 then
						v3 = arg
						v3.Text = tab
						v3.Items.Title.Instance.Text = tab
					else
						v3 = fn15(parentTab.CreatePage({ Text = tab }))
					end
					v3.Implicit = false
					parentTab.KittySubPages = true
					parentTab.Items.PageButtonHolder.Instance.Visible = true
					return v3
				end
				arg.ModelViewerSection = function(arg2, arg3)
					return fn16(arg, arg3, "Model")
				end
				arg.ImageViewerSection = function(arg2, arg3)
					return fn16(arg, arg3, "Image")
				end
				arg.CreateSection = arg.Section
				arg.CreateSubPage = arg.SubPage
				arg.ImagePreviewSection = arg.ImageViewerSection
				arg.Open = function()
					arg.ParentTab:OpenTab()
					arg:OpenPage()
				end
				return arg
			end
			index.PlaceholderElement = function() end
			do
				local tbl16 = {
					["7b7c5f40255d98f1"] = {
						Product = "Rivals Premium",
						Shop = "kittysploit.com",
						KeyFile = "kittyhub/premium/license.key.json",
					},
					["38c18cedb5717030"] = {
						Product = "RoWorld Premium",
						Shop = "kittysploit.com",
						KeyFile = "kittyhub/premium/license.key.json",
					},
					["f5530e3ff8e276aa"] = { Product = "Fallen Premium", Shop = "kittysploit.com" },
				}
				local tbl17 = {
					key_expired = "This key has expired.",
					key_incorrect = "That key isn't right. Check it and try again.",
					key_invalid = "That doesn't look like a key.",
					invalid_key = "That key isn't right. Check it and try again.",
					key_banned = "This key is disabled. Join our Discord for help.",
					key_blacklisted = "This key is disabled. Join our Discord for help.",
					key_disabled = "This key is disabled. Join our Discord for help.",
					hwid_mismatch = [[This key is linked to another device. Reset it on the website first.]],
					key_hwid_locked = [[This key is linked to another device. Reset it on the website first.]],
					invalid_fingerprint = [[This key is linked to another device. Reset it on the website first.]],
					invalid_executor = "Your executor isn't supported.",
					rate_limited = "Too many tries. Wait a minute and try again.",
					time_error = "Your device clock is wrong. Fix it and try again.",
				}
				local fn17 = function(arg)
					return type(arg) == "string" and string.match(arg, "^%s*(.-)%s*$") or ""
				end
				local fn18 = function(arg)
					arg = string.lower(fn17(arg))
					return arg ~= "" and arg ~= "trail" and arg ~= "trial"
				end
				local fn19 = function(arg)
					arg = string.lower(fn17(arg))
					for k, v3 in { "kitty-free", "kitty-ads", "free-ads", "keysystem" } do
						if string.find(arg, v3, 1, true) then
							return false
						end
					end
					return true
				end
				index.GetAccess = function(arg, arg2)
					return { Plus = true, HasKey = false, Key = "", Standalone = true, Product = "Kitty Premium", Restart = false }
				end
				index.SetPlan = function(arg, arg2)
					index.Premium = arg2 == true
					index.Paid = arg2 == true
					index:RefreshLocks()
				end
				index.CheckKey = function(arg, arg2)
					return false
				end
				index.SaveKey = function(arg, arg2, arg3)
					return false
				end
				index.RemoveKey = function(arg)
					return false
				end
				index.RestartHub = function(arg)
					return false
				end
				index.RedeemKey = function(arg, arg2)
					return false
				end
			end
			do
				local fn17 = function(arg)
					arg = math.max(math.floor(arg), 0)
					local n3, n4, n5 = arg // 86400, arg // 3600 % 24, arg // 60 % 60
					if n3 > 0 then
						return n3 .. "d " .. n4 .. "h"
					elseif n4 > 0 then
						return n4 .. "h " .. n5 .. "m"
					elseif n5 > 0 then
						return n5 .. "m " .. arg % 60 .. "s"
					end
					return arg .. "s"
				end
				local fn18 = function(arg)
					local n3 = (os.time() - (tonumber(arg) or 0) / 1000) // 86400
					if n3 <= 0 then
						return "Today"
					elseif n3 == 1 then
						return "Yesterday"
					elseif n3 < 14 then
						return n3 .. " days ago"
					elseif n3 < 60 then
						return n3 // 7 .. " weeks ago"
					end
					return n3 // 30 .. " months ago"
				end
				local fn19 = function(arg)
					return (string.gsub(tostring(arg or ""), "<[^>]+>", ""))
				end
				local fn20 = function()
					local ok, result, result2 = pcall(function()
						return (identifyexecutor or getexecutorname)()
					end)
					if not ok or type(result) ~= "string" or result == "" then
						return "Unknown"
					end
					result2 = type(result2) == "string" and string.match(result2, "^v?(%d+%.?%d*%.?%d*)") or nil
					return result2 and not string.find(result, result2, 1, true) and result .. " " .. result2 or result
				end
				local fn21 = function(arg)
					local ok, result = pcall(function()
						return httpService:JSONDecode(error("no request in this build", 0))
					end)
					return ok and type(result) == "table" and type(result.updates) == "table" and result.updates or nil,
						ok and type(result) == "table" and result.gameId or nil
				end
				local fn22 = function(arg, arg2, arg3)
					local Accent = index
						:Create(
							"Frame",
							{ Parent = arg.Instance, BackgroundColor3 = preset.Accent, Size = udim2(1, 0, 1, 0), ZIndex = 0 }
						)
						:Themify("Accent", "BackgroundColor3")
					index:Create("UICorner", { Parent = Accent.Instance, CornerRadius = UDim.new(0, arg3 or 4) })
					index:Create(
						"UIGradient",
						{
							Parent = Accent.Instance,
							Rotation = 90,
							Transparency = numberSequence({ new(0, 1 - arg2), new(1, 1 - arg2 / 5) }),
						}
					)
					Accent.Stroke = index
						:Create("UIStroke", {
							Parent = Accent.Instance,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							BorderOffset = UDim.new(0, -1),
							Color = preset.Accent,
							Transparency = 0.55,
						})
						:Themify("Accent", "Color")
					return Accent
				end
				local fn23 = function(arg, arg2, arg3)
					arg2.Parent = arg.Instance
					arg2.Image = arg2.Image or index.Icons.check
					arg2.ImageColor3 = preset[arg3 or "Accent"]
					arg2.BackgroundTransparency = 1
					return index:Create("ImageLabel", arg2):Themify(arg3 or "Accent", "ImageColor3")
				end
				local fn24 = function(arg, arg2, arg3)
					arg2.Parent = arg.Instance
					arg2.BackgroundTransparency = 1
					arg2.TextXAlignment = arg2.TextXAlignment or Enum.TextXAlignment.Left
					arg2.TextColor3 = preset[arg3 or "TextColor"]
					return index:Create("TextLabel", arg2):Themify(arg3 or "TextColor", "TextColor3")
				end
				index.GetFeatureName = function(arg, arg2)
					local v3 = fn19(arg2.Text)
					local v4 = string.lower(v3)
					if (v4 == "enabled" or v4 == "enable") and arg2.Section and arg2.Section.Text then
						v3 = fn19(arg2.Section.Text)
					end
					return (string.gsub(v3, "^%l", string.upper))
				end
				index.GetPlusFeatures = function(arg, arg2)
					local currentWindow = index.CurrentWindow
					local searchElements = currentWindow and currentWindow.SearchElements or {}
					local tbl16, tbl17 = { [fn19(arg2)] = true }, {}
					for k, v3 in searchElements do
						if not (v3.Premium or v3.Paid) then
							tbl16[index:GetFeatureName(v3)] = true
						end
					end
					for k, v3 in searchElements do
						local featureName = index:GetFeatureName(v3)
						if (v3.Premium or v3.Paid) and featureName ~= "" and not tbl16[featureName] then
							tbl16[featureName] = true
							tbl17[#tbl17 + 1] = v3
						end
					end
					return tbl17
				end
				index.GetPlusGroups = function(arg, arg2)
					local plusFeatures = index:GetPlusFeatures()
					local tbl16, tbl17 = {}, {}
					for k, v3 in plusFeatures do
						local section = v3.Section
						local owner = section and section.IsGear and section.Owner
						local parentTab = v3.Tab and v3.Tab.ParentTab
						local v4 = fn19(owner and owner.Section and owner.Section.Text or section and section.Text)
						if v4 == "" then
							v4 = fn19(parentTab and parentTab.Text or "Other")
						end
						v4 = string.gsub(v4, "^%l", string.upper)
						local tbl18 = tbl16[v4]
						if not tbl18 then
							tbl18 = {
								Name = v4,
								Element = v3,
								Count = 0,
								Names = {},
								Tab = parentTab and fn19(parentTab.Text) or "",
								Order = #tbl17 + 1,
							}
							tbl16[v4] = tbl18
							tbl17[#tbl17 + 1] = tbl18
						end
						local featureName = index:GetFeatureName(v3)
						tbl18.Count += 1
						if featureName ~= v4 then
							tbl18.Names[#tbl18.Names + 1] = index:TranslateText(featureName)
						end
					end
					local n3 = 0
					if #tbl17 > arg2 then
						table.sort(tbl17, function(arg3, arg4)
							return arg3.Count > arg4.Count or arg3.Count == arg4.Count and arg3.Order < arg4.Order
						end)
						for i = arg2 + 1, #tbl17 do
							n3 += tbl17[i].Count
							tbl17[i] = nil
						end
						table.sort(tbl17, function(arg3, arg4)
							return arg3.Order < arg4.Order
						end)
					end
					return tbl17, #plusFeatures, n3
				end
				index.GetPlusLabel = function(arg)
					local access = index.Access
					return access and true and "Get " .. access.Product or "Get Kitty Premium from $1.99"
				end
				index.NotifyStatus = function(arg, arg2, arg3)
					if index.StatusNotification then
						index.StatusNotification.Status = false
					end
					index.StatusNotification = index:Notify({ Title = arg2, Description = arg3, Duration = 4 })
				end
				index.CopyShopLink = function(arg)
					local shop = index.Access and index.Access.Shop or index.ShopUrl
					if setclipboard and pcall(setclipboard, shop) then
						index:NotifyStatus("Link copied", "Paste it in your browser.")
						return
					end
					index:NotifyStatus(
						"Get " .. index.PlusName,
						"Open " .. string.gsub(shop, "^https?://", "") .. " in your browser."
					)
				end
				index.ShowPlusOffer = function(arg, arg2)
					if index.PlusOffer and index.PlusOffer.Open then
						return index.PlusOffer
					end
					local access = index.Access or index:GetAccess()
					local currentWindow = index.CurrentWindow
					local featureName = arg2 and index:GetFeatureName(arg2) or ""
					local v3 = index:AddPopUp({ Title = "", Width = fn(290, 300) })
					local items = v3.Items
					index.PlusOffer = v3
					items.Title.Instance.Visible = false
					items.Popup.Instance.ClipsDescendants = false
					items.Elements.Instance.Visible = false
					items.Header = index:Create(
						"Frame",
						{ Parent = items.Popup.Instance, LayoutOrder = -1, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 40) }
					)
					items.CrownBox = index
						:Create(
							"Frame",
							{ Parent = items.Header.Instance, BackgroundColor3 = preset.Accent, Size = udim22(40, 40) }
						)
						:Themify("Accent", "BackgroundColor3")
					items.CrownBox:AccentBox()
					index
						:Create("ImageLabel", {
							Parent = items.CrownBox.Instance,
							Image = index.Icons.crown,
							ImageColor3 = preset.TextColor,
							AnchorPoint = vector2(0.5, 0.5),
							BackgroundTransparency = 1,
							Position = udim2(0.5, 0, 0.5, 0),
							Size = udim22(24, 24),
						})
						:Themify("TextColor", "ImageColor3")
					fn24(items.Header, {
						Text = featureName ~= "" and featureName or access.Product,
						TextSize = 17,
						Position = udim22(50, 2),
						Size = udim2(1, -72, 0, 18),
						TextTruncate = Enum.TextTruncate.AtEnd,
					})
					fn24(items.Header, {
						Text = featureName ~= "" and "Included with " .. access.Product or "All the advanced features",
						TextSize = 13,
						Position = udim22(50, 22),
						Size = udim2(1, -50, 0, 14),
						TextTruncate = Enum.TextTruncate.AtEnd,
					}, "Accent")
					items.Close = index:Create("TextButton", {
						Parent = items.Header.Instance,
						AnchorPoint = vector2(1, 0),
						BackgroundTransparency = 1,
						Position = udim2(1, 10, 0, -10),
						Size = udim22(30, 30),
					})
					items.CloseIcon = index
						:Create("ImageLabel", {
							Parent = items.Close.Instance,
							Image = tbl5.X,
							ImageColor3 = preset.Unselected,
							AnchorPoint = vector2(0.5, 0.5),
							BackgroundTransparency = 1,
							Position = udim2(0.5, 0, 0.5, 0),
							Size = udim22(10, 10),
						})
						:Themify("Unselected", "ImageColor3")
					items.Close:OnClick(v3.Close)
					local plusFeatures = index:GetPlusFeatures(featureName)
					local n3 = math.min(#plusFeatures, 4)
					if #plusFeatures == 5 and not mobile then
						n3 = 5
					end
					if n3 > 0 then
						local n4 = mobile and 2 or 1
						local v4 = fn(21, 20)
						local v5 = math.ceil(n3 / n4)
						local n5 = #plusFeatures - n3
						fn24(
							items.Popup,
							{
								LayoutOrder = 3,
								Text = featureName ~= "" and "You also unlock" or "You unlock",
								TextSize = 13,
								Size = udim2(1, 0, 0, 14),
							},
							"Unselected"
						)
						items.List = index:Create("Frame", {
							Parent = items.Popup.Instance,
							LayoutOrder = 4,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, (v5 + (n5 > 0 and 1 or 0)) * v4 - 4),
						})
						for i = 1, n3 do
							local n6, n7 = (i - 1) % n4, (i - 1) // n4
							local tween = index:Create("Frame", {
								Parent = items.List.Instance,
								BackgroundTransparency = 1,
								Position = udim2(n6 / n4, 0, 0, n7 * v4 - 2),
								Size = udim2(1 / n4, -4, 0, v4),
							})
							fn23(tween, { AnchorPoint = vector2(0, 0.5), Position = udim2(0, 0, 0.5, 1), Size = udim22(14, 14) })
							fn24(tween, {
								Text = index:GetFeatureName(plusFeatures[i]),
								TextSize = 14,
								Position = udim22(20, 0),
								Size = udim2(1, -20, 1, 0),
								TextTruncate = Enum.TextTruncate.AtEnd,
							})
						end
						if n5 > 0 then
							fn24(
								items.List,
								{
									Text = "+" .. n5 .. " more",
									TextSize = 13,
									Position = udim22(20, v5 * v4 - 2),
									Size = udim2(1, -20, 0, v4),
								},
								"Unselected"
							)
						end
					end
					items.Buttons = index:Create("Frame", {
						Parent = items.Popup.Instance,
						LayoutOrder = 5,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
					})
					index:Create(
						"UIListLayout",
						{ Parent = items.Buttons.Instance, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }
					)
					items.Get = items.Buttons:CreateActionButton({
						LayoutOrder = 1,
						Accent = true,
						Icon = "crown",
						Size = udim2(1, 0, 0, 36),
						Text = index:GetPlusLabel(),
						Callback = function()
							index:CopyShopLink()
						end,
					})
					if currentWindow.HomePage and currentWindow.HomePage.FocusKey then
						items.HaveKey = items.Buttons:CreateActionButton({
							LayoutOrder = 3,
							Size = udim2(1, 0, 0, fn(30, 34)),
							Icon = "key",
							Text = "I have a key",
							Callback = function()
								v3.Close()
								currentWindow.HomePage.FocusKey()
							end,
						})
					end
					return v3
				end
				index.CreatePlusBanner = function(arg, arg2)
					local access = index.Access
					if arg2.PlusBanner or true or true then
						return
					end
					local tween = index:Create("Frame", {
						Parent = arg2.Items.Sidebar.Instance,
						LayoutOrder = 4,
						Visible = false,
						BackgroundTransparency = 1,
						Size = udim2(1, 0, 0, fn(65, 49)),
					})
					local SectionBackground = index
						:Create("TextButton", {
							Parent = tween.Instance,
							BackgroundColor3 = preset.SectionBackground,
							Position = udim22(10, 5),
							Size = udim2(1, -20, 1, -15),
						})
						:Themify("SectionBackground", "BackgroundColor3")
					index:Create("UICorner", { Parent = SectionBackground.Instance, CornerRadius = UDim.new(0, 4) })
					index
						:Create(
							"UIShadow",
							{
								Parent = SectionBackground.Instance,
								BlurRadius = UDim.new(0, 14),
								Color = preset.Accent,
								Transparency = 0.8,
							}
						)
						:Themify("Accent", "Color")
					local v3 = fn22(SectionBackground, 0.45)
					fn23(SectionBackground, {
						Image = index.Icons.crown,
						AnchorPoint = vector2(0, 0.5),
						Position = udim2(0, 9, 0.5, 0),
						Size = fn(udim22(22, 22), udim22(18, 18)),
					}, "TextColor")
					fn24(SectionBackground, {
						Text = access.Product,
						TextSize = 14,
						Position = fn(udim22(40, 9), udim22(34, 3)),
						Size = udim2(1, -42, 0, 15),
						TextTruncate = Enum.TextTruncate.AtEnd,
						Localize = false,
					})
					fn24(SectionBackground, {
						Text = "from $1.99",
						TextSize = 12,
						Position = fn(udim22(40, 25), udim22(34, 17)),
						Size = udim2(1, -42, 0, 13),
						TextTruncate = Enum.TextTruncate.AtEnd,
					}, "Unselected")
					SectionBackground:OnHover(function()
						v3.Stroke:Apply({ Transparency = 0 })
					end, function()
						v3.Stroke:Apply({ Transparency = 0.55 })
					end)
					SectionBackground:OnClick(function()
						index:ShowPlusOffer()
					end)
					arg2.PlusBanner = tween
					arg2.PlusBannerState = { Premium = false }
					index.LockIcons[tween.Instance] = arg2.PlusBannerState
					arg2.Items.Dark:OnClick(function()
						if index.PlusOffer and index.PlusOffer.Open then
							index.PlusOffer.Close()
						end
					end)
				end
				index.CreateHomePage = function(arg, arg2, arg3)
					arg2 = arg2 or index.CurrentWindow
					arg3 = type(arg3) == "table" and arg3 or {}
					if arg2.HomePage then
						return arg2.HomePage
					end
					index.Access = index.Access or index:GetAccess(arg3)
					local access = index.Access
					local v3 = arg2:AddTab({ Title = "Home", Columns = 1 })
					local instance = v3.Items.Page.Instance
					local v4 = fn(10, 8)
					local tbl16 = {
						Game = arg3.Game or arg2.Subtitle,
						MaxUpdates = arg3.MaxUpdates or fn(8, 4),
						MaxLines = fn(4, 3),
						MaxGroups = fn(5, 4 or 3),
						HiddenFeatures = 0,
						FeaturesOpen = false,
						Tiles = {},
						Features = {},
						Updates = {},
						Known = -1,
						Items = {},
					}
					local homePage = setmetatable(tbl16, index)
					arg2.HomePage = homePage
					homePage.Page = v3
					v3.Items.Columns[1].Instance.Visible = false
					local fn25 = function(arg4, arg5, arg6)
						arg5.Parent = arg4.Instance
						arg5.BackgroundTransparency = 1
						arg5.TextXAlignment = arg5.TextXAlignment or Enum.TextXAlignment.Left
						arg5.TextColor3 = preset[arg6 or "TextColor"]
						return index:Create("TextLabel", arg5):Themify(arg6 or "TextColor", "TextColor3")
					end
					local fn26 = function(arg4, arg5)
						local SectionBackground = index
							:Create("Frame", {
								Parent = arg4.Instance,
								LayoutOrder = arg5 or 0,
								BackgroundColor3 = preset.SectionBackground,
								Size = udim2(1, 0, 0, 0),
							})
							:Themify("SectionBackground", "BackgroundColor3")
						index:Create("UICorner", { Parent = SectionBackground.Instance, CornerRadius = UDim.new(0, 4) })
						index:Create(
							"UIShadow",
							{ Parent = SectionBackground.Instance, BlurRadius = UDim.new(0, 20), Transparency = 0.86 }
						)
						return SectionBackground
					end
					local fn27 = function(arg4, arg5, arg6, arg7)
						local v5 = fn26(arg4, arg5)
						local v6 = fn(28, 34)
						v5.Title = fn25(
							v5,
							{
								Text = arg6,
								Position = udim22(8, 0),
								Size = udim2(1, -16, 0, v6 - 1),
								TextTruncate = Enum.TextTruncate.AtEnd,
							}
						)
						index
							:Create(
								"Frame",
								{
									Parent = v5.Instance,
									BackgroundColor3 = preset.Outline,
									Position = udim22(8, v6),
									Size = udim2(1, -16, 0, 1),
								}
							)
							:Themify("Outline", "BackgroundColor3")
						v5.Top = v6 + 1
						if arg7 then
							index
								:Create("ImageLabel", {
									Parent = v5.Instance,
									Image = index.Icons[arg7],
									ImageColor3 = preset.Unselected,
									BackgroundTransparency = 1,
									Position = udim22(8, (v6 - 15) // 2 + 1),
									Size = udim22(15, 15),
								})
								:Themify("Unselected", "ImageColor3")
							v5.Title.Instance.Position = udim22(30, 0)
							v5.Title.Instance.Size = udim2(1, -38, 0, v6 - 1)
						end
						return v5
					end
					local items = tbl16.Items
					do
						items.Holder = index:Create(
							"Frame",
							{ Parent = instance, LayoutOrder = 10, BackgroundTransparency = 1, Size = udim2(0, 0, 0, 0) }
						)
						items.Profile = fn26(items.Holder)
						local v5 = fn(40, 34)
						items.Avatar = index
							:Create("ImageLabel", {
								Parent = items.Profile.Instance,
								Image = "rbxthumb://type=AvatarHeadShot&id=" .. localPlayer.UserId .. "&w=150&h=150",
								BackgroundColor3 = preset.OtherBackgrounds,
								AnchorPoint = vector2(0, 0.5),
								Position = udim2(0, 10, 0.5, 0),
								Size = udim22(v5, v5),
							})
							:Themify("OtherBackgrounds", "BackgroundColor3")
						index:Create("UICorner", { Parent = items.Avatar.Instance, CornerRadius = UDim.new(1, 0) })
						index
							:Create("UIStroke", { Parent = items.Avatar.Instance, Color = preset.Outline })
							:Themify("Outline", "Color")
						items.Pill = index
							:Create("Frame", {
								Parent = items.Profile.Instance,
								BackgroundColor3 = preset.Accent or preset.OtherBackgrounds,
								AnchorPoint = vector2(1, 0.5),
								Position = udim2(1, -10, 0.5, 0),
								Size = udim2(0, 0, 0, fn(28, 26)),
								AutomaticSize = Enum.AutomaticSize.X,
							})
							:Themify("Accent", "BackgroundColor3")
						do
							items.Pill:AccentBox()
						end
						index:Create(
							"UIPadding",
							{ Parent = items.Pill.Instance, PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }
						)
						index:Create("UIListLayout", {
							Parent = items.Pill.Instance,
							Padding = UDim.new(0, 7),
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
						do
							index
								:Create("ImageLabel", {
									Parent = items.Pill.Instance,
									LayoutOrder = 1,
									Image = index.Icons.crown,
									ImageColor3 = preset.TextColor,
									BackgroundTransparency = 1,
									Size = udim22(15, 15),
								})
								:Themify("TextColor", "ImageColor3")
						end
						items.PillText = fn25(
							items.Pill,
							{
								LayoutOrder = 2,
								Text = access.Product or "Free plan",
								Size = udim2(0, 0, 1, 0),
								AutomaticSize = Enum.AutomaticSize.X,
							},
							"TextColor"
						)
						index:Create("UIPadding", { Parent = items.PillText.Instance, PaddingBottom = UDim.new(0, 2) })
						items.Names = index:Create(
							"Frame",
							{
								Parent = items.Profile.Instance,
								BackgroundTransparency = 1,
								Position = udim22(20 + v5, 0),
								Size = udim2(1, 0, 1, 0),
							}
						)
						index:Create("UIListLayout", {
							Parent = items.Names.Instance,
							Padding = UDim.new(0, 3),
							SortOrder = Enum.SortOrder.LayoutOrder,
							VerticalAlignment = Enum.VerticalAlignment.Center,
						})
						fn25(items.Names, {
							LayoutOrder = 1,
							Text = localPlayer.DisplayName,
							TextSize = 16,
							Size = udim2(1, 0, 0, 16),
							TextTruncate = Enum.TextTruncate.AtEnd,
							RichText = false,
							Localize = false,
						})
						fn25(items.Names, {
							LayoutOrder = 2,
							Text = "@" .. localPlayer.Name,
							TextSize = 13,
							Size = udim2(1, 0, 0, 13),
							TextTruncate = Enum.TextTruncate.AtEnd,
							RichText = false,
							Localize = false,
						}, "Unselected")
						items.Pill:OnPropertyChange("AbsoluteSize", function()
							items.Names.Instance.Size = udim2(1, -(40 + v5 + items.Pill.Instance.AbsoluteSize.X), 1, 0)
						end)
						for k, v6 in { "Executor", "Time left", "This session", "Total time" } do
							local v7 = fn26(items.Holder)
							index:Create(
								"UIPadding",
								{ Parent = v7.Instance, PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 8) }
							)
							index:Create("UIListLayout", {
								Parent = v7.Instance,
								Padding = UDim.new(0, 4),
								SortOrder = Enum.SortOrder.LayoutOrder,
								VerticalAlignment = Enum.VerticalAlignment.Center,
							})
							fn25(
								v7,
								{
									LayoutOrder = 1,
									Text = v6,
									TextSize = 13,
									Size = udim2(1, 0, 0, 13),
									TextTruncate = Enum.TextTruncate.AtEnd,
								},
								"Unselected"
							)
							v7.Icon = index
								:Create("ImageLabel", {
									Parent = items.Holder.Instance,
									Visible = false,
									Image = index.Icons[({ "terminal", "hourglass", "activity", "history" })[k]],
									ImageColor3 = preset.Accent,
									AnchorPoint = vector2(1, 0.5),
									BackgroundTransparency = 1,
									Size = udim22(18, 18),
									ZIndex = 2,
								})
								:Themify("Accent", "ImageColor3")
							v7.Value = fn25(
								v7,
								{
									LayoutOrder = 2,
									Text = "",
									Size = udim2(1, 0, 0, 15),
									TextTruncate = Enum.TextTruncate.AtEnd,
									RichText = false,
								}
							)
							tbl16.Tiles[k] = v7
						end
						items.Plan = fn27(items.Holder, 0, "Your plan", "key")
						items.PlanBody = index:Create("Frame", {
							Parent = items.Plan.Instance,
							BackgroundTransparency = 1,
							Position = udim22(8, items.Plan.Top + 9),
							Size = udim2(1, -16, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						index:Create(
							"UIListLayout",
							{ Parent = items.PlanBody.Instance, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }
						)
						local str, str2
						do
							str = access.Product .. " is active"
							str2 = [[Everything in this script is unlocked. Thanks for supporting Kitty!]]
						end
						items.PlanInfo = index:Create("Frame", {
							Parent = items.PlanBody.Instance,
							LayoutOrder = 1,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						index:Create(
							"UIListLayout",
							{ Parent = items.PlanInfo.Instance, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }
						)
						fn25(
							items.PlanInfo,
							{ LayoutOrder = 1, Text = str, Size = udim2(1, 0, 0, 15), TextTruncate = Enum.TextTruncate.AtEnd }
						)
						fn25(items.PlanInfo, {
							LayoutOrder = 2,
							Text = str2,
							TextSize = 13,
							TextWrapped = true,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						}, "Unselected")
						items.Included = fn27(items.Holder, 0, "")
						items.Included.Instance.Visible = false
						items.Included.Instance.ClipsDescendants = true
						items.Updates = fn27(items.Holder, 0, "Latest updates", "megaphone")
						items.UpdateScroll = index:Create("ScrollingFrame", {
							Parent = items.Updates.Instance,
							Active = true,
							BackgroundTransparency = 1,
							Position = udim22(8, items.Updates.Top),
							Size = udim2(1, -10, 1, -items.Updates.Top),
							CanvasSize = udim2(0, 0, 0, 0),
							AutomaticCanvasSize = Enum.AutomaticSize.Y,
							ScrollBarThickness = 0,
							ScrollingDirection = Enum.ScrollingDirection.Y,
							ScrollingEnabled = not mobile,
						})
						items.UpdateList = index:Create("Frame", {
							Parent = items.UpdateScroll.Instance,
							BackgroundTransparency = 1,
							Size = udim2(1, -6, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						index:Create(
							"UIPadding",
							{ Parent = items.UpdateList.Instance, PaddingTop = UDim.new(0, 9), PaddingBottom = UDim.new(0, 9) }
						)
						index:Create("UIListLayout", { Parent = items.UpdateList.Instance, SortOrder = Enum.SortOrder.LayoutOrder })
						items.UpdateState = fn25(items.UpdateList, {
							LayoutOrder = 1,
							Text = "Loading updates...",
							TextSize = 13,
							TextWrapped = true,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						}, "Unselected")
						items.Retry = index:Create("Frame", {
							Parent = items.UpdateList.Instance,
							LayoutOrder = 2,
							Visible = false,
							BackgroundTransparency = 1,
							Size = udim22(100, fn(28, 34)),
						})
						items.Retry:CreateActionButton({
							Size = udim2(1, 0, 1, 0),
							Text = "Try again",
							Callback = function()
								tbl16.LoadUpdates()
							end,
						})
					end
					tbl16.Layout = function()
						local n3 = math.floor(items.Holder.Instance.AbsoluteSize.X)
						if n3 <= 0 then
							return
						end
						local flag = n3 < 420
						local n4 = math.floor(instance.AbsoluteSize.Y) - 10
						local v5, v6 = fn(60, 52), fn(54, 48)
						items.Profile.Instance.Size = udim22(n3, v5)
						local n5 = flag and 2 or 4
						local n6 = (n3 - v4 * (n5 - 1)) // n5
						local n7 = n3 - v4 * (n5 - 1) - n6 * n5
						local n8, n9 = 0, v5 + v4
						for k, v7 in tbl16.Tiles do
							local n10 = (k - 1) % n5 + 1
							if n10 == 1 and (k > 1) then
								n8 = 0
								n9 += v6 + v4
							end
							local n11 = n6 + (n10 <= n7 and 1 or 0)
							v7.Instance.Position = udim22(n8, n9)
							v7.Instance.Size = udim22(n11, v6)
							v7.Icon.Instance.Position = udim22(n8 + n11 - 12, n9 + v6 // 2)
							v7.Icon.Instance.Visible = n11 >= 140
							n8 += n11 + v4
						end
						n9 += v6 + v4
						local v7 = flag and n3 or math.ceil((n3 - v4) / 2)
						local n10 = flag and n3 or n3 - v4 - v7
						local n11 = items.Plan.Top + 9 + math.ceil(items.PlanBody.Instance.AbsoluteSize.Y) + 9
						local visible = items.Included.Instance.Visible
						local n12 = n11 + (visible and v4 + tbl16.IncludedHeight or 0)
						local n13 = items.Updates.Top + math.ceil(items.UpdateList.Instance.AbsoluteSize.Y)
						local n14 = math.max(n4 - n9, n12, mobile and n13 or 0)
						if flag then
							n14 = n12
						end
						if visible and items.GetPlus then
							items.Included.Instance.Position = udim22(0, n9)
							items.Included.Instance.Size = udim22(v7, tbl16.IncludedHeight)
							items.Plan.Instance.Position = udim22(0, n9 + tbl16.IncludedHeight + v4)
							items.Plan.Instance.Size = udim22(v7, n14 - tbl16.IncludedHeight - v4)
						else
							items.Plan.Instance.Position = udim22(0, n9)
							items.Plan.Instance.Size = udim22(v7, visible and n11 or n14)
							items.Included.Instance.Position = udim22(0, n9 + n11 + v4)
							items.Included.Instance.Size = udim22(v7, n14 - n11 - v4)
						end
						if flag then
							n9 += n14 + v4
							n14 = mobile and n13 or 260
						end
						items.Updates.Instance.Position = udim22(flag and 0 or v7 + v4, n9)
						items.Updates.Instance.Size = udim22(n10, n14)
						items.UpdateScroll.Instance.ScrollBarThickness = not mobile and n13 > n14 and 3 or 0
						items.Holder.Instance.Size = udim2(0, items.Holder.Instance.Size.X.Offset, 0, n9 + n14)
					end
					local fn28 = function(arg4, arg5)
						local tween = index:Create("TextButton", {
							Parent = arg4.Instance,
							Visible = false,
							BackgroundTransparency = 1,
							Size = udim2(0, 0, 0, fn(14, 22)),
							AutomaticSize = Enum.AutomaticSize.X,
						})
						tween.Text = fn25(
							tween,
							{
								Text = "",
								TextSize = 13,
								Size = udim2(0, 0, 1, 0),
								AutomaticSize = Enum.AutomaticSize.X,
								RichText = false,
							},
							"Unselected"
						)
						tween:OnHover(function()
							tween.Text:Apply({ TextColor3 = preset.TextColor })
						end, function()
							tween.Text:Apply({ TextColor3 = preset.Unselected })
						end)
						tween:OnClick(arg5)
						return tween
					end
					tbl16.PlaceFeatures = function()
						local v5 = fn(42, 44)
						local top = items.Included.Top
						local flag = tbl16.HiddenFeatures > 0
						for k, v6 in tbl16.Features do
							if v6.Instance.Visible then
								local n3 = tbl16.FeaturesOpen and math.max(v5 + math.ceil(v6.About.Instance.AbsoluteSize.Y) - 15, v5)
									or v5
								v6.Instance.Position = udim22(8, top)
								v6.Instance.Size = udim2(1, -16, 0, n3)
								top += n3
								flag = flag or not v6.About.Instance.TextFits
							end
						end
						items.MoreFeatures.Instance.Visible = tbl16.FeaturesOpen or flag
						if items.MoreFeatures.Instance.Visible then
							items.MoreFeatures.Instance.Position = udim22(8, top + 2)
							top += fn(21, 28)
						end
						tbl16.IncludedHeight = top + 6 + (items.GetPlus and fn(32, 38) + 8 or 0)
						tbl16.Layout()
					end
					tbl16.QueueFeatures = function()
						if tbl16.FeaturesQueued then
							return
						end
						tbl16.FeaturesQueued = true
						task.defer(function()
							tbl16.FeaturesQueued = false
							if not tbl7.Dead then
								fn4(tbl16.PlaceFeatures)
							end
						end)
					end
					tbl16.RefreshFeatures = function()
						local plusGroups, v5, v6 = index:GetPlusGroups(tbl16.FeaturesOpen and math.huge or tbl16.MaxGroups)
						local v7 = fn(42, 44)
						local top = items.Included.Top
						local str = v5 == 1 and "feature" or "features"
						items.Included.Title.Instance.Text = v5 .. " " .. str .. " unlocked for you"
							or "Unlock " .. v5 .. " more " .. str
						for k, v8 in plusGroups do
							local tween = tbl16.Features[k]
							if not tween then
								local v9 = fn(6, 7)
								tween = index:Create("TextButton", {
									Parent = items.Included.Instance,
									BackgroundTransparency = 1,
									Position = udim22(8, top + (k - 1) * v7),
									Size = udim2(1, -16, 0, v7),
								})
								tween.Name = fn25(tween, {
									Text = "",
									TextTransparency = 1,
									Position = udim22(0, v9),
									Size = udim2(1, -34, 0, 15),
									TextTruncate = Enum.TextTruncate.AtEnd,
									RichText = false,
								})
								tween.Count = fn25(tween, {
									Text = "",
									TextTransparency = 1,
									AnchorPoint = vector2(1, 0),
									Position = udim2(1, 0, 0, v9),
									Size = udim22(30, 15),
									TextXAlignment = Enum.TextXAlignment.Right,
									RichText = false,
								}, items.GetPlus and "TextColor" or "Accent")
								tween.About = fn25(tween, {
									Text = "",
									TextSize = 13,
									TextTransparency = 1,
									Position = udim22(0, v9 + 16),
									Size = udim2(1, 0, 0, 15),
									TextTruncate = Enum.TextTruncate.AtEnd,
									RichText = false,
									Localize = false,
								}, "Unselected")
								if k > 1 then
									index
										:Create("Frame", {
											Parent = tween.Instance,
											BackgroundColor3 = preset[items.GetPlus and "TextColor" or "Outline"],
											BackgroundTransparency = items.GetPlus and 0.88 or 0,
											Size = udim2(1, 0, 0, 1),
										})
										:Themify(items.GetPlus and "TextColor" or "Outline", "BackgroundColor3")
								end
								for k2, v10 in { tween.Name, tween.Count, tween.About } do
									v10:Tween(
										{ TextTransparency = 0 },
										TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, k * 0.07)
									)
								end
								tween.About:OnPropertyChange("AbsoluteSize", tbl16.QueueFeatures)
								tween.About:OnPropertyChange("TextFits", tbl16.QueueFeatures)
								tween:OnHover(function()
									tween.About:Apply({ TextColor3 = preset.TextColor })
								end, function()
									tween.About:Apply({ TextColor3 = preset.Unselected })
								end)
								tween:OnClick(function()
									if tween.Element then
										index:OpenElement(tween.Element)
									end
								end)
								tbl16.Features[k] = tween
							end
							tween.Element = v8.Element
							tween.Name.Instance.Text = v8.Name
							tween.Count.Instance.Text = tostring(v8.Count)
							tween.About.Instance.Text = #v8.Names > 0 and table.concat(v8.Names, ", ") or index:TranslateText(v8.Tab)
							tween.About.Instance.TextTruncate = tbl16.FeaturesOpen and Enum.TextTruncate.None
								or Enum.TextTruncate.AtEnd
							tween.About.Instance.TextWrapped = tbl16.FeaturesOpen
							tween.About.Instance.AutomaticSize = tbl16.FeaturesOpen and Enum.AutomaticSize.Y
								or Enum.AutomaticSize.None
							tween.Instance.AutomaticSize = tween.About.Instance.AutomaticSize
							tween.Instance.Visible = true
						end
						for i = #plusGroups + 1, #tbl16.Features do
							tbl16.Features[i].Instance.Visible = false
						end
						if not items.MoreFeatures then
							items.MoreFeatures = fn28(items.Included, function()
								tbl16.FeaturesOpen = not tbl16.FeaturesOpen
								tbl16.RefreshFeatures()
							end)
						end
						tbl16.HiddenFeatures = v6
						items.MoreFeatures.Text.Instance.Text = tbl16.FeaturesOpen and "Show less" or "Show all " .. v5
						items.Included.Instance.Visible = v5 > 0 and false
						if items.GetPlus and items.Shop then
							items.Shop.Instance.Visible = v5 == 0
							tbl16.FitButtons()
						end
						if arg2.PlusBannerState then
							arg2.PlusBannerState.Premium = v5 > 0
							index:RefreshLocks()
						end
						tbl16.PlaceFeatures()
					end
					local fn29 = function(arg4, arg5, arg6, arg7, arg8, arg9)
						local tween = index:Create("Frame", {
							Parent = arg4.Instance,
							LayoutOrder = arg5,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						index:Create(
							"UIListLayout",
							{ Parent = tween.Instance, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }
						)
						local tween2 = index:Create(
							"Frame",
							{ Parent = tween.Instance, LayoutOrder = 1, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 13) }
						)
						index:Create("UIListLayout", {
							Parent = tween2.Instance,
							Padding = UDim.new(0, 5),
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
						})
						fn25(tween2, {
							LayoutOrder = 1,
							Text = arg6,
							TextSize = 13,
							Size = udim2(0, 0, 0, 13),
							AutomaticSize = Enum.AutomaticSize.X,
							RichText = false,
						}, arg8 and "Accent" or "TextColor")
						fn25(tween2, {
							LayoutOrder = 2,
							Text = tostring(#arg7),
							TextSize = 13,
							Size = udim2(0, 0, 0, 13),
							AutomaticSize = Enum.AutomaticSize.X,
							RichText = false,
						}, "Inactive")
						local tween3 = index:Create(
							"Frame",
							{
								Parent = tween.Instance,
								LayoutOrder = 2,
								BackgroundTransparency = 1,
								ClipsDescendants = true,
								Size = udim2(1, 0, 0, 0),
							}
						)
						local tween4 = index:Create(
							"Frame",
							{
								Parent = tween3.Instance,
								BackgroundTransparency = 1,
								Size = udim2(1, 0, 0, 0),
								AutomaticSize = Enum.AutomaticSize.Y,
							}
						)
						index:Create(
							"UIListLayout",
							{ Parent = tween4.Instance, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }
						)
						local tbl17 = {}
						local flag = false
						local v5
						local fn30 = function(arg10)
							local n3 = #tbl17
							for i = #tbl17 + 1, math.min(arg10, #arg7) do
								local tween5 = index:Create("Frame", {
									Parent = tween4.Instance,
									LayoutOrder = i,
									BackgroundTransparency = 1,
									Size = udim2(1, 0, 0, 0),
									AutomaticSize = Enum.AutomaticSize.Y,
								})
								local v6 = index
									:Create("Frame", {
										Parent = tween5.Instance,
										BackgroundColor3 = preset[arg8 and "Accent" or "Inactive"],
										Position = udim22(1, 5),
										Size = udim22(4, 4),
									})
									:Themify(arg8 and "Accent" or "Inactive", "BackgroundColor3")
								index:Create("UICorner", { Parent = v6.Instance, CornerRadius = UDim.new(1, 0) })
								tween5.Text = fn25(tween5, {
									Text = tostring(arg7[i]),
									TextSize = 13,
									TextTransparency = 1,
									TextWrapped = true,
									Position = udim22(12, 0),
									Size = udim2(1, -12, 0, 0),
									AutomaticSize = Enum.AutomaticSize.Y,
									RichText = false,
									Localize = false,
								}, "Unselected")
								tween5.Text:Tween(
									{ TextTransparency = 0 },
									TweenInfo.new(
										0.3,
										Enum.EasingStyle.Quint,
										Enum.EasingDirection.Out,
										0,
										false,
										math.min((i - n3) * 0.02, 0.5)
									)
								)
								tbl17[i] = tween5
							end
						end
						local fn31 = function(arg10)
							local v6 = math.ceil(tween4.Instance.AbsoluteSize.Y)
							local instance2 = tbl17[math.min(arg9, #tbl17)].Instance
							local v7 =
								math.ceil(instance2.AbsolutePosition.Y + instance2.AbsoluteSize.Y - tween4.Instance.AbsolutePosition.Y)
							v5.Instance.Visible = #tbl17 < #arg7 or v6 > v7
							tween3:Apply({ Size = udim2(1, 0, 0, (flag and v6 or v7) + 3) }, arg10)
						end
						fn30(arg9)
						if #arg7 <= arg9 then
							tween3.Instance.ClipsDescendants = false
							tween3.Instance.AutomaticSize = Enum.AutomaticSize.Y
							return
						end
						v5 = fn28(tween, function()
							flag = not flag
							fn30(#arg7)
							v5.Text.Instance.Text = flag and "Show less" or "Show all " .. #arg7
							task.defer(fn4, fn31)
						end)
						v5.Instance.LayoutOrder = 3
						v5.Text.Instance.Text = "Show all " .. #arg7
						tween4:OnPropertyChange("AbsoluteSize", function()
							fn31(not flag)
						end)
						fn31(true)
					end
					tbl16.AddUpdate = function(arg4, arg5, arg6, arg7)
						local flag = arg5 == 1
						local tween = index:Create("Frame", {
							Parent = items.UpdateList.Instance,
							LayoutOrder = arg5 + 10,
							BackgroundTransparency = 1,
							Size = udim2(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						table.insert(tbl16.Updates, tween)
						local v5 = udim2(0, 1, 1, arg7 and -17 or -19)
						local Outline = index
							:Create(
								"Frame",
								{ Parent = tween.Instance, BackgroundColor3 = preset.Outline, Position = udim22(6, 17), Size = v5 }
							)
							:Themify("Outline", "BackgroundColor3")
						if arg7 then
							index:Create("UIGradient", {
								Parent = Outline.Instance,
								Rotation = 90,
								Transparency = NumberSequence.new({
									NumberSequenceKeypoint.new(0, 0),
									NumberSequenceKeypoint.new(0.6, 0),
									NumberSequenceKeypoint.new(1, 1),
								}),
							})
						end
						if flag then
							local Accent = index
								:Create(
									"Frame",
									{
										Parent = tween.Instance,
										BackgroundColor3 = preset.Accent,
										Position = udim22(6, 17),
										Size = udim22(1, 0),
									}
								)
								:Themify("Accent", "BackgroundColor3")
							index:Create(
								"UIGradient",
								{ Parent = Accent.Instance, Rotation = 90, Transparency = NumberSequence.new(0, 1) }
							)
							Accent:Tween(
								{ Size = v5 },
								TweenInfo.new(0.9, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0.1)
							)
						end
						local v6 = index
							:Create("Frame", {
								Parent = tween.Instance,
								BackgroundColor3 = preset[flag and "Accent" or "Inactive"],
								Position = udim22(flag and 3 or 4, flag and 4 or 5),
								Size = flag and udim22(7, 7) or udim22(5, 5),
							})
							:Themify(flag and "Accent" or "Inactive", "BackgroundColor3")
						index:Create("UICorner", { Parent = v6.Instance, CornerRadius = UDim.new(1, 0) })
						if flag then
							index
								:Create(
									"UIShadow",
									{ Parent = v6.Instance, BlurRadius = UDim.new(0, 8), Color = preset.Accent, Transparency = 0.35 }
								)
								:Themify("Accent", "Color")
						end
						local tween2 = index:Create("Frame", {
							Parent = tween.Instance,
							BackgroundTransparency = 1,
							Position = udim22(20, 0),
							Size = udim2(1, -20, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
						})
						index:Create(
							"UIListLayout",
							{ Parent = tween2.Instance, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }
						)
						index:Create("UIPadding", { Parent = tween2.Instance, PaddingBottom = UDim.new(0, arg7 and 0 or 18) })
						local tween3 = index:Create(
							"Frame",
							{ Parent = tween2.Instance, LayoutOrder = 1, BackgroundTransparency = 1, Size = udim2(1, 0, 0, 15) }
						)
						local str = arg4.toVersion and "Version " .. string.gsub(tostring(arg4.toVersion), "^[vV]", "")
						fn25(tween3, {
							Text = str or tostring(arg4.scriptName or "Kitty"),
							Size = udim2(1, -80, 1, 0),
							TextTruncate = Enum.TextTruncate.AtEnd,
							RichText = false,
							Localize = false,
						})
						fn25(tween3, {
							Text = arg4.First and "First release" or fn18(arg4.createdAt),
							TextSize = 13,
							AnchorPoint = vector2(1, 0),
							Position = udim2(1, 0, 0, 1),
							Size = udim2(0, 80, 1, -1),
							TextXAlignment = Enum.TextXAlignment.Right,
							RichText = false,
						}, "Inactive")
						for k, v7 in { { "New", arg4.features, true }, { "Fixed", arg4.fixes }, { "Also changed", arg4.extra } } do
							if type(v7[2]) == "table" and (#v7[2] > 0) then
								fn29(tween2, k + 1, v7[1], v7[2], v7[3], v7[3] and arg6 or math.max(2, arg6 // 2))
							end
						end
					end
					tbl16.ShowUpdates = function(arg4)
						for k, v5 in tbl16.Updates do
							v5.Instance:Destroy()
						end
						table.clear(tbl16.Updates)
						items.UpdateState.Instance.Text = arg4 == nil and "Couldn't load the updates." or "No updates yet."
						items.UpdateState.Instance.Visible = arg4 == nil or #arg4 == 0
						items.Retry.Instance.Visible = arg4 == nil
						local n3 = arg4 and #arg4 or 0
						local v5 = arg4 and arg4[n3]
						local tbl17 = v5
							and n3 < tbl16.MaxUpdates
							and string.match(tostring(v5.fromVersion), "^[vV]?1[%.0]*$")
							and { toVersion = v5.fromVersion, First = true }
						for k, v6 in arg4 or {} do
							tbl16.AddUpdate(v6, k, n3 == 1 and tbl16.MaxLines + 2 or tbl16.MaxLines - 1, k == n3 and not tbl17)
						end
						if tbl17 then
							tbl16.AddUpdate(tbl17, n3 + 1, 1, true)
						end
					end
					tbl16.LoadUpdates = function()
						items.UpdateState.Instance.Text = "Loading updates..."
						items.UpdateState.Instance.Visible = true
						items.Retry.Instance.Visible = false
						task.spawn(function()
							local str = tostring(game.GameId)
							local tbl17, v5 = fn21("limit=" .. tbl16.MaxUpdates .. "&gameId=" .. str)
							if tbl17 and v5 ~= str then
								tbl17 = tbl16.Game
										and tbl16.Game ~= ""
										and fn21("limit=" .. tbl16.MaxUpdates .. "&game=" .. httpService:UrlEncode(tbl16.Game))
									or {}
							end
							if tbl7.Dead then
								return
							end
							fn4(tbl16.ShowUpdates, tbl17)
						end)
					end
					local str = index.Directory .. "/Stats.json"
					local genv = getgenv()
					local n3 = 0
					pcall(function()
						n3 = tonumber(httpService:JSONDecode(readfile(str)).Seconds) or 0
					end)
					genv.kitty_session_start = genv.kitty_session_start or os.time()
					local fn30 = function()
						pcall(writefile, str, httpService:JSONEncode({ Seconds = n3 }))
					end
					local fn31 = function()
						local text = "No limit"
						if access.Expires and (access.Expires > 0) then
							text = access.Expires > os.time() and fn17(access.Expires - os.time()) or "Expired"
						else
							text = "Lifetime"
						end
						tbl16.Tiles[2].Value.Instance.Text = text
						tbl16.Tiles[3].Value.Instance.Text = fn17(os.time() - genv.kitty_session_start)
						tbl16.Tiles[4].Value.Instance.Text = fn17(math.max(n3, os.time() - genv.kitty_session_start))
					end
					tbl16.Tiles[1].Value.Instance.Text = fn20()
					fn31()
					items.Holder:OnPropertyChange("AbsoluteSize", tbl16.Layout)
					items.PlanBody:OnPropertyChange("AbsoluteSize", tbl16.Layout)
					items.UpdateList:OnPropertyChange("AbsoluteSize", tbl16.Layout)
					v3.Items.Page:OnPropertyChange("AbsoluteSize", tbl16.Layout)
					tbl16.RefreshFeatures()
					tbl16.LoadUpdates()
					index:Thread(function()
						local now = os.time()
						while task.wait(1) do
							local now2 = os.time()
							n3 += math.clamp(now2 - now, 0, 5)
							now = now2
							if now2 % 20 == 0 then
								fn30()
							end
							if arg2.Open and tbl16.Known ~= #arg2.SearchElements then
								tbl16.Known = #arg2.SearchElements
								fn4(tbl16.RefreshFeatures)
								index:RefreshLocks()
							end
							if not arg2.Open or not instance.Visible or arg2.TabInfo ~= v3.ParentTab then
								continue
							end
							fn4(fn31)
						end
					end)
					return homePage
				end
			end
			index.Window = function(arg, arg2)
				arg2 = arg2 or {}
				local str = tostring(arg2.Name or arg2.name or arg2.Title or "Kitty")
				local v3, v4 = string.match(str, "^(.-)%s*|%s*(.+)$")
				local v5
				for match in string.gmatch(v4 or "", "[^|]+") do
					match = string.match(match, "^%s*(.-)%s*$")
					if
						match ~= ""
						and not string.find(match, "^#")
						and not string.find(string.lower(match), "discord", 1, true)
						and not string.find(string.lower(match), "%.com")
					then
						v5 = match
					end
				end
				index.Access = index:GetAccess(arg2.Access)
				index.PlusName = index.Access.Product
				index.Premium = true
				index.Paid = true
				local v6 = index:CreateWindow({
					Title = v3 or str,
					Subtitle = arg2.Game or arg2.game or v5 or "",
					AccentText = arg2.AccentText,
					Logo = arg2.Logo,
					Size = arg2.Size,
					MenuBind = arg2.MenuBind or arg2.MenuKey,
					Mobile = arg2.Mobile,
					MobileButton = arg2.MobileButton,
				})
				v6.Page = function(arg3, arg4)
					arg4 = arg4 or {}
					return fn15(v6:AddTab({ Title = fn8(arg4, "Page"), Columns = arg4.Columns }))
				end
				v6.SetOpen = function(arg3, arg4)
					arg4 = arg4 ~= false
					if v6.MenuBindKeypicker then
						v6.MenuBindKeypicker.Set(arg4)
					else
						v6:SetMenuVisible(arg4)
					end
				end
				v6.ChangeSize = function(arg3, arg4, arg5)
					v6.Items.Menu.Instance.Size = udim22(arg4, arg5)
				end
				v6.SetCenter = function()
					local viewportSize = currentCamera.ViewportSize
					local absoluteSize = v6.Items.Menu.Instance.AbsoluteSize
					v6.Items.Menu.Instance.Position =
						udim22(math.floor((viewportSize.X - absoluteSize.X) / 2), math.floor((viewportSize.Y - absoluteSize.Y) / 2))
				end
				v6.UpdateSearchResults = function(arg3, arg4)
					v6.SearchState.Show()
					v6.SearchState.Items.Input.Instance.Text = tostring(arg4 or "")
				end
				v6.CreatePage = v6.Page
				v6.SetVisible = v6.SetOpen
				v6.SetMainOpen = v6.SetOpen
				v6.SetEnabled = v6.SetOpen
				v6.SetTransparency = function() end
				v6.Refresh = function() end
				v6.Init = function() end
				v6.Destroy = function()
					index:Unload()
				end
				if arg2.Home ~= false then
					index:CreateHomePage(v6, arg2.Home)
				end
				index:CreatePlusBanner(v6)
				return v6
			end
			index.Notification = function(arg, arg2)
				arg2 = type(arg2) == "table" and arg2 or { Title = tostring(arg2) }
				return index:Notify({
					Title = arg2.Title or arg2.Name or arg2.Text or "Notification",
					Description = arg2.Description or arg2.Desc or arg2.Content,
					Duration = arg2.Duration or arg2.Time or arg2.Lifetime,
					Color = arg2.Color,
				})
			end
			index.ConfirmDialog = function(arg, arg2)
				arg2 = arg2 or {}
				local v3 =
					index:AddPopUp({ Title = arg2.Message or arg2.Title or "Are you sure?", Description = arg2.Description })
				v3:AddButton({
					Text = arg2.Yes or "Yes",
					Callback = function()
						v3.Close()
						if arg2.OnConfirm then
							arg2.OnConfirm()
						end
					end,
				}):AddButton({
					Text = arg2.No or "No",
					Callback = function()
						v3.Close()
						if arg2.OnCancel then
							arg2.OnCancel()
						end
					end,
				})
				return v3
			end
			index.Config = {
				Save = function(arg, arg2)
					return index:SaveConfig(arg2) ~= nil
				end,
				Load = function(arg, arg2)
					local configPath = index:GetConfigPath(arg2)
					if not isfile(configPath) then
						return false
					end
					index:LoadConfig(readfile(configPath))
					index:SetLoaded("Config", arg2)
					return true
				end,
			}
			index.GetConfig = function(arg)
				return httpService:JSONEncode(arg:GetConfigTable())
			end
			do
				local loadConfig = index.LoadConfig
				index.LoadConfig = function(arg, arg2)
					arg2 = type(arg2) == "table" and arg2 or httpService:JSONDecode(arg2)
					loadConfig(arg, arg2)
					fn4(function()
						for k, v3 in tbl11 do
							index:SafeCall(v3, true, {})
						end
						for k, v3 in tbl12 do
							if arg2[k] ~= nil then
								for k2, v4 in v3 do
									index:SafeCall(v4, index.Flags[k])
								end
							end
						end
					end)
					return true
				end
			end
			index.OnConfigLoaded = function(arg, arg2)
				table.insert(tbl11, arg2)
			end
			index.RegisterConfigPostLoadSync = function(arg, arg2)
				table.insert(tbl11, arg2 or arg)
			end
			index.CheckForAutoLoad = function() end
			index.RegisterConfigFlagCallback = function(arg, arg2, arg3)
				tbl12[arg2] = tbl12[arg2] or {}
				table.insert(tbl12[arg2], arg3)
			end
			index.InvokeElementCallback = function(arg, arg2)
				if not (type(arg2) == "table" and arg2.Callback and arg2.GetValue) then
					return
				end
				local value = arg2:GetValue()
				if type(value) == "table" and value.Color then
					index:SafeCall(arg2.Callback, value.Color, value.Alpha)
				elseif type(value) == "table" and value.Mode then
					index:SafeCall(arg2.Callback, value.Toggled)
				else
					index:SafeCall(arg2.Callback, value)
				end
			end
			index.SafeCall = function(arg, arg2, ...)
				if type(arg2) ~= "function" then
					return false
				end
				return fn4(arg2, ...)
			end
			index.ChangeTheme = function(arg, arg2, arg3)
				arg2 = preset[arg2] and arg2 or tbl14[arg2]
				if arg2 and typeof(arg3) == "Color3" then
					index:Refresh(arg2, arg3)
				end
			end
			index.GetTheme = function(arg)
				local tbl16 = {}
				for k, v3 in preset do
					tbl16[k] = v3:ToHex()
				end
				return httpService:JSONEncode(tbl16)
			end
			index.LoadTheme = function(arg, arg2)
				arg2 = type(arg2) == "table" and arg2 or httpService:JSONDecode(arg2)
				for k, v3 in arg2 do
					if type(v3) == "string" then
						v3 = Color3.fromHex(string.gsub(v3, "^#", ""))
					elseif type(v3) == "table" and v3.Color then
						v3 = type(v3.Color) == "string" and Color3.fromHex(v3.Color) or v3.Color
					end
					index:ChangeTheme(k, v3)
				end
			end
			index.Themes = { Kitty = table.clone(preset) }
			index.GetFontNames = function()
				return table.clone(index.FontNames)
			end
			index.EnsureFontRegistered = function(arg, arg2)
				return index:GetFont(arg2)
			end
			index.ApplyFont = function(arg, arg2)
				index:SetMenuFont(arg2)
			end
			index.SetTextSizes = function() end
			index.SetScaleNumeric = function() end
			index.SetScaleFromScreenPercent = function() end
			index.SetBackgroundEffect = function() end
			index.Hook = {
				Ids = {},
				Add = function(arg, arg2, arg3, arg4)
					local tbl16 = {
						InputBegan = Services.UserInputService.InputBegan,
						InputEnded = Services.UserInputService.InputEnded,
						InputChanged = Services.UserInputService.InputChanged,
						RenderStepped = Services.RunService.RenderStepped,
						Heartbeat = Services.RunService.Heartbeat,
					}
					local fn17 = arg4
					if arg2 == "Mouse.Move" then
						fn17 = function(arg5)
							if arg5.UserInputType == Enum.UserInputType.MouseMovement then
								arg4(arg5)
							end
						end
					end
					local inputChanged = tbl16[arg2] or (arg2 == "Mouse.Move" and Services.UserInputService.InputChanged)
					if not inputChanged then
						return
					end
					arg:Remove(nil, arg3)
					arg.Ids[arg3] = index:Connect(inputChanged, fn17)
				end,
				Remove = function(arg, arg2, arg3)
					local v3 = arg.Ids[arg3]
					if v3 and v3.Connection then
						v3.Connection:Disconnect()
					end
					arg.Ids[arg3] = nil
				end,
			}
			index.Watermark = function(arg, arg2)
				arg2 = type(arg2) == "table" and arg2 or { Name = arg2 }
				local tbl16 = {}
				local fn17 = function()
					return index.CurrentWindow
				end
				tbl16.SetText = function(arg3, arg4)
					local v3 = fn17()
					if not v3 then
						return
					end
					local accentText = v3.AccentText
					local str = tostring(arg4)
					local visible = accentText ~= nil and string.find(str, accentText, 1, true) ~= nil
					if visible then
						str = string.match(string.gsub(str, string.gsub(accentText, "%p", "%%%0"), ""), "^%s*(.-)%s*$")
					end
					index:SetBrand(v3.Items.WatermarkTitle, str, accentText, v3.IsWatermarkShown)
					v3.Items.WatermarkTitle.Instance.Visible = str ~= ""
					v3.Items.WatermarkAccent.Instance.Visible = visible
				end
				tbl16.SetVisibility = function(arg3, arg4)
					if fn17() then
						index:SetWatermarkVisibility(arg4 ~= false)
					end
				end
				tbl16.SetCenter = function()
					local v3 = fn17()
					if v3 then
						local instance = v3.Items.WatermarkHolder.Instance
						instance.Position = udim22(
							math.floor((currentCamera.ViewportSize.X - instance.AbsoluteSize.X) / 2),
							instance.Position.Y.Offset
						)
					end
				end
				tbl16.SetVisible = tbl16.SetVisibility
				tbl16.Center = tbl16.SetCenter
				tbl16.SetDynamic = function() end
				tbl16.SetTransparency = function() end
				if arg2.Name then
					tbl16:SetText(arg2.Name)
				end
				return tbl16
			end
			index.KeybindList = function(arg, arg2)
				local tbl16 = {}
				tbl16.SetVisibility = function(arg3, arg4)
					if index.CurrentWindow then
						index:SetKeybindListVisibility(arg4 ~= false)
					end
				end
				tbl16.SetText = function(arg3, arg4)
					if index.CurrentWindow then
						index.CurrentWindow.Items.KeybindTitle.Instance.Text = tostring(arg4)
					end
				end
				tbl16.SyncEntries = function()
					index:RefreshKeybindList()
				end
				tbl16.Add = function(arg3, arg4, arg5, arg6)
					local tbl17 = {
						Text = tostring(arg5 or "Keybind"),
						KeyName = fn7(fn6(arg4)),
						Mode = arg6 or "Toggle",
						Active = false,
						ShowInList = true,
					}
					local v3 = index:AddHotKey(tbl17)
					local tbl18 = {}
					tbl18.Set = function(arg7, arg8, text, mode)
						tbl17.KeyName = arg8 and fn7(fn6(arg8)) or tbl17.KeyName
						tbl17.Text = text or tbl17.Text
						tbl17.Mode = mode or tbl17.Mode
						v3.Update()
					end
					tbl18.SetStatus = function(arg7, arg8)
						tbl17.Active = arg8 == true
						v3.Update()
					end
					tbl18.SetVis = function(arg7, arg8)
						tbl17.ShowInList = arg8 ~= false
						v3.Update()
					end
					v3.Update()
					return tbl18
				end
				tbl16.SetVisible = tbl16.SetVisibility
				tbl16.Center = function() end
				tbl16.SetCenter = tbl16.Center
				tbl16.SetTransparency = function() end
				tbl16.Resize = function() end
				if arg2 then
					tbl16:SetText(arg2)
				end
				return tbl16
			end
			index.SpectatorList = function(arg, arg2)
				local tbl16 = { Entries = {} }
				tbl16.Add = function(arg3, arg4)
					arg4 = arg4 or {}
					local player = arg4.Player
					local tbl17 = {}
					for k, v3 in arg4.Data or {} do
						table.insert(tbl17, tostring(v3))
					end
					local v3 = index:AddSpectator({
						Name = arg4.Title or (player and player.DisplayName) or "Player",
						User = player and player.Name or arg4.Title or "player",
						UserId = player and player.UserId or arg4.UserId or 1,
						Chips = tbl17,
					})
					local tbl18 = { Spectator = v3, Player = player }
					tbl18.Destroy = function()
						v3.Remove()
						local v4 = table.find(tbl16.Entries, tbl18)
						if v4 then
							table.remove(tbl16.Entries, v4)
						end
					end
					tbl18.SetData = function(arg5, arg6, arg7)
						arg4.Data = arg4.Data or {}
						arg4.Data[arg6] = arg7
						local tbl19 = {}
						for k, v4 in arg4.Data do
							table.insert(tbl19, tostring(v4))
						end
						v3.SetChips(tbl19)
					end
					tbl18.RemoveData = function(arg5, arg6)
						tbl18:SetData(arg6, nil)
					end
					tbl18.Update = function(arg5, arg6)
						if type(arg6) == "table" and arg6.Title then
							v3.SetName(arg6.Title)
						end
					end
					tbl18.SetVisible = function() end
					table.insert(tbl16.Entries, tbl18)
					return tbl18
				end
				tbl16.Remove = function(arg3, arg4)
					for k, entry in table.clone(tbl16.Entries) do
						if entry == arg4 or entry.Player == arg4 then
							entry:Destroy()
						end
					end
				end
				tbl16.Clear = function()
					for k, entry in table.clone(tbl16.Entries) do
						entry:Destroy()
					end
				end
				tbl16.SetVisibility = function(arg3, arg4)
					if index.CurrentWindow then
						index:SetSpectatorListVisibility(arg4 ~= false)
					end
				end
				tbl16.SetText = function(arg3, arg4)
					if index.CurrentWindow then
						index.CurrentWindow.Items.SpectatorTitle.Instance.Text = tostring(arg4) .. " "
					end
				end
				tbl16.SetVisible = tbl16.SetVisibility
				tbl16.Center = function() end
				tbl16.SetCenter = tbl16.Center
				tbl16.SetTransparency = function() end
				if arg2 then
					tbl16:SetText(arg2)
				end
				return tbl16
			end
			index.TargetIndicator = function(arg, arg2)
				arg2 = arg2 or {}
				local v3 = index:AddTargetHud({ Name = arg2.Title or "Target", Visible = false })
				local tbl16, tbl17 = {}, {}
				local tbl18 = { Hud = v3 }
				local fn17 = function()
					local tbl19 = {}
					for k, v4 in tbl17 do
						table.insert(tbl19, v4 .. " <dim>" .. tostring(tbl16[v4]) .. "</dim>")
					end
					v3.SetTarget({ Chips = tbl19 })
				end
				tbl18.SetTitle = function(arg3, arg4)
					v3.SetTarget({ Name = arg4 })
				end
				tbl18.SetSubtitle = function(arg3, arg4)
					tbl18:SetLine("Subtitle", arg4)
				end
				tbl18.SetAvatar = function(arg3, arg4)
					v3.SetTarget({ Picture = arg4 })
				end
				tbl18.SetHealth = function(arg3, arg4, arg5)
					v3.ChangeHealth(arg4, arg5 or 100)
				end
				tbl18.SetLine = function(arg3, arg4, arg5)
					if tbl16[arg4] == nil then
						table.insert(tbl17, arg4)
					end
					tbl16[arg4] = arg5
					fn17()
				end
				tbl18.RemoveLine = function(arg3, arg4)
					tbl16[arg4] = nil
					local v4 = table.find(tbl17, arg4)
					if v4 then
						table.remove(tbl17, v4)
					end
					fn17()
				end
				tbl18.ClearInfo = function()
					tbl16, tbl17 = {}, {}
					fn17()
				end
				tbl18.SetTarget = function(arg3, arg4)
					if typeof(arg4) == "Instance" and arg4:IsA("Player") then
						v3.SetTarget({ Name = arg4.DisplayName, UserId = arg4.UserId })
					end
				end
				tbl18.Show = function()
					v3.SetVisible(true)
				end
				tbl18.Hide = function()
					v3.SetVisible(false)
				end
				tbl18.SetVisibility = function(arg3, arg4)
					v3.SetVisible(arg4 ~= false)
				end
				tbl18.ClearTarget = tbl18.Hide
				tbl18.Center = function() end
				tbl18.SetPosition = function() end
				return tbl18
			end
			index.CreateQuickConfigs = function()
				return {
					SetVisibility = function() end,
					SetVisible = function() end,
					SetTransparency = function() end,
					Refresh = function() end,
				}
			end
			index.ResetPositions = function(arg)
				index:ResetMenuPositions()
			end
			index.CreateSettingsPage = function(arg, arg2)
				arg2 = arg2 or index.CurrentWindow
				if arg2 and not arg2.SettingsTab then
					arg2:InitPanels()
				end
			end
			index.CreateServersPage = function(arg, arg2)
				arg2 = arg2 or index.CurrentWindow
				local v3 = arg2:AddTab({ Title = "Servers" })
				return v3:AddServerBrowser({ Premium = true })
			end
			index.FinalizeMenuSettings = function() end
		end
		index:Connect(Services.RunService.Heartbeat, function()
			index:LerpObjects()
		end)
		index:Connect(Services.RunService.RenderStepped, function(arg)
			index:UpdateMarquees(arg)
			index:UpdateSnow(arg)
			index:UpdateAnimatedColorpickers(arg)
			index:UpdateWatermark(arg)
			index:UpdateBrands(arg)
			index:UpdatePreviews(arg)
		end)
		for k, v3 in tbl4 do
			index:PreloadFont(v3)
		end
	end
end)

task.spawn(function()
	local tbl11, fn50
	local n80 = 616144087
	fn50 = function(arg2, arg3)
		local n81 = (arg2 - n80) % 35184372088832
		local n82 = (arg2 - n80) % 255 + 2
		local n83 = 1
		for i = 1, 41 do
			n83 = n83 * 3 % 257
		end
		local tbl12 = {}
		local tbl13 = {}
		local n84 = 135
		for i = 1, #arg3 do
			if #tbl12 == 0 then
				n81 = (n81 * 125 + 14907582716597) % 35184372088832
				repeat
					n82 = n82 * n83 % 257
				until n82 ~= 1
				local n85 = n82 % 32
				local n86 = math.floor(n81 / 2 ^ (13 - (n82 - n85) / 32)) % 4294967296 / 2 ^ n85
				local n87 = math.floor(n86 % 1 * 4294967296) + math.floor(n86)
				for i2 = 1, 4 do
					tbl12[i2] = n87 % 256
					n87 = math.floor(n87 / 256)
				end
			end
			n84 = (string.byte(arg3, i) + table.remove(tbl12) + n84) % 256
			tbl13[i] = string.char(n84)
		end
		return table.concat(tbl13)
	end
	local cancel = task.cancel
	local spawn = task.spawn
	local wait = task.wait
	repeat
		wait()
	until game:IsLoaded() and game:GetService("Players").LocalPlayer
	if getgenv().Unload then
		getgenv().Unload()
	end
	local service, service2, service3, service4, service5, localPlayer2
	local service6 = game:GetService("Players")
	service = game:GetService("ReplicatedStorage")
	service2 = game:GetService("HttpService")
	service3 = game:GetService("TweenService")
	service4 = game:GetService("UserInputService")
	game:GetService("GuiService")
	service5 = game:GetService("VirtualInputManager")
	localPlayer2 = service6.LocalPlayer
	local tbl12 = { Alive = true }
	local tbl13 = {}
	local tbl14 = {}
	local tbl15 = {}
	local tbl16 = {}
	local tbl17 = {}
	local new = Instance.new
	local flag2
	local touchEnabled = service4.TouchEnabled
	if touchEnabled then
		local keyboardEnabled = service4.KeyboardEnabled
		local flag3 = not keyboardEnabled
		if keyboardEnabled then
			flag2 = flag3
		else
			flag2 = not service4.MouseEnabled
		end
	else
		flag2 = touchEnabled
	end
	tbl13.BackpackService = service:WaitForChild("Services"):WaitForChild("BackpackService")
	tbl13.BackpackDefinitions = tbl13.BackpackService:WaitForChild("Definitions")
	tbl13.RemoteUtil = require(service.Modules.RemoteUtil)
	tbl13.Profile = require(service.Services.Profile)
	tbl13.BackpackServiceModule = require(tbl13.BackpackService)
	tbl13.BattlePass = require(service.Services.BattlePass)
	tbl13.BattlePassClaims = require(service.Modules.BattlePassClaims)
	tbl13.StoreConfig = require(service.Modules.StoreConfig)
	tbl13.Transactions = require(service.Services.Transactions)
	tbl13.Catalog = require(service.Services.Catalog)
	tbl13.TextLocalization = require(service.Modules.TextLocalization)
	tbl13.Locations = require(service.Services.Locations)
	tbl13.MatchQueueSetup = require(service.Services.MatchQueueSetup)
	tbl13.Augment = require(service.Services.Augment)
	tbl13.Island = require(service.Services.Island)
	tbl13.Trait = require(service.Services.Trait)
	tbl13.WorldGear = require(service.Services.WorldGear)
	tbl13.Design = require(service.Services.Design)
	tbl13.Loot = require(service.Services.Loot)
	tbl13.CollectionService = game:GetService("CollectionService")
	tbl13.WorldGearAim = tbl13.RemoteUtil.Event("WorldGear/UpdateAim")
	tbl13.UnitsManager = require(service.Services.UnitsManager)
	tbl13.BoardSimulationRuntime = require(service.Modules.BoardSimulationRuntime)
	tbl13.UnitShop = require(service.Services.UnitShop)
	tbl13.PurchaseTeamSize = tbl13.RemoteUtil.Event("UnitShop/PurchaseSpatula")
	tbl13.Teleport = require(service.Services.Teleport)
	tbl13.IslandPermissions = require(service.Services.IslandPermissions)
	tbl13.GameHandler = require(service.Services.GameHandler)
	tbl13.Carousel = require(service.Services.Carousel)
	do
		local v31 = getthreadidentity()
		setthreadidentity(2)

		tbl13.CarouselRing = require(service.Services.CarouselRing)
		tbl13.CarouselActivation = require(service.Services.CarouselActivation)
		setthreadidentity(v31)
		tbl13.Match = require(service.Services.Match)
		tbl13.AddUnitCost = require(service.Modules.AddUnitCost)
		tbl13.OwnedCopies = require(service.Modules.OwnedCopies)
		tbl13.CarriedUnits = require(service.Services.CarriedUnits)
		tbl13.CarouselLockUtil = require(service.Modules.CarouselLockUtil)
		tbl13.HexGridUtils = require(service.Modules.HexGridUtils)
		tbl13.MatchHistory = require(service.Services.MatchHistory)
		tbl13.PostMatchHighlights = require(service.Modules.PostMatchHighlights)
		tbl12.ResultStartedAt = os.time()
		tbl12.WebhookSent = {}

		tbl12.EconomyAugments = {
			Calculated_Loss = true,
			Diversified_Portfolio = true,
			Gold_Blessing = true,
			Hyper_Roll_I = true,
		}

		tbl12.UnitNames = {}
		tbl12.BuyUnitNames = {}
		tbl12.SellUnitNames = {}
		tbl12.UnitIds = {}
		tbl12.UnitSort = {}
		tbl12.TraitNames = {}

		for v36, v37 in tbl13.Catalog:Get("Unit") do
			if not (type(v37) == "table" and v37.DisplayName) then
				continue
			end
			local v39 = table.clone(v37.Traits or {})
			for _, v41 in v39 do
				if not table.find(tbl12.TraitNames, v41) then
					table.insert(tbl12.TraitNames, v41)
				end
			end
			table.sort(v39)
			local str3 = table.concat(v39, ", ")
			local unitCostById = tbl13.UnitShop:GetUnitCostById(v36)
			local str4 = v37.DisplayName .. " [" .. str3 .. "] [" .. tostring(unitCostById or 0) .. "]"
			tbl12.UnitIds[str4] = v36
			tbl12.UnitSort[str4] = { Trait = str3, Cost = unitCostById or 0, Name = v37.DisplayName }
			table.insert(tbl12.UnitNames, str4)
		end

		table.sort(tbl12.UnitNames, function(arg, arg2)
			local v35 = tbl12.UnitSort[arg]
			local v36 = tbl12.UnitSort[arg2]
			if v35.Trait ~= v36.Trait then
				return v35.Trait < v36.Trait
			end
			if v35.Cost ~= v36.Cost then
				return v35.Cost < v36.Cost
			end
			return v35.Name < v36.Name
		end)

		for _, v36 in tbl12.UnitNames do
			local v37 = tbl12.UnitIds[v36]
			if tbl13.Catalog:Get("Unit", v37).Shoppable == true then
				table.insert(tbl12.BuyUnitNames, v36)
			end
			if tbl13.UnitShop:GetUnitRefundAmount(v37, 1) ~= nil then
				table.insert(tbl12.SellUnitNames, v36)
			end
		end

		table.sort(tbl12.TraitNames)
		tbl12.AugmentNames = {}
		tbl12.AugmentIds = {}

		for k38, v39 in tbl13.Catalog:Get("Augment") do
			if k38 == "All" then
				continue
			end
			for v41, v42 in v39 do
				local str3 = v42.DisplayName .. " [" .. string.upper(v42.Tier) .. "]"
				if tbl12.AugmentIds[str3] then
					str3 = v42.DisplayName .. " (" .. v41 .. ") [" .. string.upper(v42.Tier) .. "]"
				end
				tbl12.AugmentIds[str3] = v41
				table.insert(tbl12.AugmentNames, str3)
			end
		end

		tbl13.Mapping = require(service.Constants.Mapping)

		tbl13.Openings = require(service.Services.Effects.Openings)
		tbl13.LootBoxes = require(service.Services.LootBoxes)
	end
	tbl13.UseItemsByLabel = {}
	tbl13.MissionGetMissions = tbl13.RemoteUtil.Function("Mission/GetMissions")
	tbl13.MissionClaimAll = tbl13.RemoteUtil.Function("Mission/ClaimAllMissions")
	tbl13.MissionStateChanged = tbl13.RemoteUtil.Event("Mission/MissionStateChanged")
	tbl13.BattlePassStateChanged = tbl13.RemoteUtil.Event("BattlePass/StateChanged")
	tbl12.Revision = 0
	tbl12.MergeItems = {}
	tbl12.MergeItemsByLabel = {}
	tbl12.DailyOffers = {}
	tbl12.DailyOffersByLabel = {}
	tbl12.NotificationKeys = {}
	local v31, n90, v32, flags, obj, index
	do
		tbl12.NotificationOrder = {}
		tbl12.MissionDirty = true
		tbl12.MissionRevision = 0
		tbl12.MissionState = nil
		tbl12.MissionPending = false
		tbl12.MissionPendingAt = nil
		tbl12.MissionClaimedRevision = -1
		tbl12.BattlePassDirty = true
		tbl12.BattlePassRevision = 0
		tbl12.BattlePassState = nil
		tbl12.BattlePassPending = nil
		tbl12.DailyDone = {}
		tbl12.DailyPending = nil
		tbl12.MergePending = nil
		tbl12.MergeNextAttempt = {}
		tbl12.MergeDirty = true
		tbl12.InventoryRevision = 0
		tbl12.CurrencyFolder = nil
		tbl13.BackpackDefinitionsData = {}
		tbl12.FeatureErrors = {}
		tbl12.DailyDirty = true
		tbl12.DailyRetryAt = 0
		tbl12.MergeRetryAt = 0
		v31 = nil

		for _, v36 in tbl13.BackpackDefinitions:GetChildren() do
			if v36:IsA("ModuleScript") then
				local ok, result = pcall(require, v36)
				if ok and result.Type and result.CatalogType then
					table.insert(tbl13.BackpackDefinitionsData, result)
				end
			end
		end

		local function fn51()
			local result = nil
			for i = 1, 6 do
				local function fn52()
					local httpGet = game.HttpGet
					local v36 = game

					local v37 = game
					local httpGet2 = game.HttpGet
					local v38 = offlineDownload("http://url_1/LibraryV2.luau")
					local chunk, v39 = offlineLoad(v38)
					assert(chunk, v39)
					local library = chunk() or getgenv().Library
					local assert_ = assert
					local flag3 = type(library) == "table"
					if flag3 then
						flag3 = type(library.FinalizeMenuSettings) == "function"
					end
					if flag3 then
						flag3 = type(library.Elements) == "table"
					end
					assert_(flag3, "LibraryV2 API unavailable")
					return library
				end
				local ok
				ok, result = pcall(fn52)
				if ok and result and type(result.Window) == "function" then
					return result
				end
				wait(0.3)
			end
			error("Library: " .. tostring(result))
		end

		v32 = fn51()
		flags = v32.Flags
		obj = setmetatable({}, { __mode = "k" })
		local index2 = {}
		index2.__index = index2

		local function create(arg, arg2, arg3, arg4, arg5)
			if not (arg5 and arg2) then
				arg2 = arg2.Instance
			end
			local v35 = obj[arg2]
			if v35 then
				v35:Destroy()
			end
			arg3 = arg3 or TweenInfo.new(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
			local obj2 =
				setmetatable({ Goal = arg4, Info = arg3, Item = arg2, Tween = service3:Create(arg2, arg3, arg4) }, index2)
			obj[arg2] = obj2
			obj2.Tween.Completed:Once(function()
				if obj[arg2] ~= obj2 then
					return
				end
				obj[arg2] = nil
			end)
			obj2.Tween:Play()
			return obj2
		end

		index2.Create = create

		index2.Wait = function(arg)
			arg.Tween.Completed:Wait()
			return arg
		end

		local function pause(arg)
			arg.Tween:Pause()
			return arg
		end

		index2.Pause = pause

		local function resume(arg)
			arg.Tween:Play()
			return arg
		end

		index2.Resume = resume

		index2.Cancel = function(arg)
			if not arg.Tween then
				return arg
			end
			arg.Tween:Cancel()
			if obj[arg.Item] ~= arg then
				return arg
			end
			obj[arg.Item] = nil
			return arg
		end

		local function destroy(arg)
			if arg.Tween then
				arg:Cancel()
				arg.Tween:Destroy()
				arg.Item = nil
				arg.Tween = nil
				return
			end
		end

		index2.Destroy = destroy
		index = {}
		index.__index = index

		index.Create = function(arg, arg2, arg3)
			local obj2 = setmetatable({ Instance = new(arg2) }, index)
			obj2.Instance.Name = "\0"
			table.insert(tbl17, obj2)
			for k, v35 in arg3 do
				if k ~= "Parent" then
					obj2.Instance[k] = v35
				end
			end
			obj2.Instance.Parent = arg3.Parent
			return obj2
		end

		index.Connect = function(arg, arg2, arg3)
			if flag2 and (arg2 == "MouseButton1Down" or arg2 == "MouseButton1Click") then
				arg2 = "TouchTap"
			end
			return arg.Instance[arg2]:Connect(arg3)
		end

		index.Tweens = function(arg, arg2, arg3)
			return index2:Create(arg, arg2, arg3)
		end
	end
	index.Clean = function(arg)
		if arg then
			if not arg.Instance then
				return
			end
			local v33 = obj[arg.Instance]
			if v33 then
				v33:Destroy()
			end
			arg.Instance:Destroy()
			arg.Instance = nil
			return
		end
	end
	tbl14.InsertConnections = function(arg)
		table.insert(tbl15, arg)
		return arg
	end
	tbl14.AntiAFK = function()
		if tbl12.Alive then
			local v33 = getthreadidentity()
			setthreadidentity(8)
			service5:SendMouseButtonEvent(0, 0, 0, true, game, 0)
			service5:SendMouseButtonEvent(0, 0, 0, false, game, 0)
			setthreadidentity(v33)
			return
		end
	end
	tbl14.InsertConnections(localPlayer2.Idled:Connect(tbl14.AntiAFK))
	tbl14.Notify = function(arg)
		return v32:Notify(arg)
	end
	tbl14.NotifyFeature = function(arg, arg2, arg3)
		if tbl12.Alive then
			local str3 = arg .. "\0" .. tostring(arg3)
			if tbl12.NotificationKeys[str3] then
				return
			end
			tbl12.NotificationKeys[str3] = true
			table.insert(tbl12.NotificationOrder, str3)
			if #tbl12.NotificationOrder > 200 then
				tbl12.NotificationKeys[table.remove(tbl12.NotificationOrder, 1)] = nil
			end
			local v33 = getthreadidentity()
			setthreadidentity(8)
			tbl14.Notify({ Title = arg, Description = arg2, Duration = 5 })
			setthreadidentity(v33)
			return
		end
	end
	tbl14.ResultNotifications = function(arg, arg2, arg3)
		tbl14.NotifyFeature(arg, arg2, "success:" .. tostring(arg3))
	end
	tbl14.FeatureError = function(arg, arg2, arg3)
		local str3 = tostring(arg2)
		if tbl12.FeatureErrors[arg] ~= str3 then
			tbl12.FeatureErrors[arg] = str3
			tbl14.NotifyFeature(arg, arg3, "error:" .. str3)
			return
		end
	end
	tbl14.EnsureCurrencyObserver = function()
		if tbl12.CurrencyFolder then
			return
		end
		local profile = tbl13.Profile:GetProfile(localPlayer2)
		local v33
		if profile then
			v33 = profile:FindFirstChild("Currency")
		else
			v33 = nil
		end
		if v33 then
			tbl12.CurrencyFolder = v33
			table.insert(
				tbl15,
				v33:GetAttributeChangedSignal("GoldenHexes"):Connect(function()
					if tbl12.Alive then
						tbl12.DailyDirty = true
						tbl12.MergeDirty = true
						return
					end
				end)
			)
			return
		end
	end
	local function getOfferItemLabels(arg)
		local tbl18 = {}
		local items = arg.Items or {}
		for _, v33 in items do
			local accountRewardDisplayInfo = tbl13.Transactions:GetAccountRewardDisplayInfo(tbl13.StoreConfig.ToReward(v33))
			if not (accountRewardDisplayInfo and accountRewardDisplayInfo.title) then
				continue
			end
			local rewardSubtitle = tbl13.Transactions:GetRewardSubtitle(nil, v33.Type)
			if rewardSubtitle == "REWARD" then
				rewardSubtitle = v33.Type
			end
			local insert = table.insert
			local v34 = tbl13.TextLocalization.Translate(accountRewardDisplayInfo.title)
			local upper = string.upper
			rewardSubtitle = rewardSubtitle or v33.Type or "ITEM"
			insert(tbl18, v34 .. " [" .. upper(rewardSubtitle) .. "]")
		end
		return tbl18
	end
	tbl14.GetOfferItemLabels = getOfferItemLabels
	tbl14.SortItemLabels = function(arg)
		table.sort(arg, function(arg2, arg3)
			local match = arg2:match("%[([^%]]+)%]$") or ""
			local match2 = arg3:match("%[([^%]]+)%]$") or ""
			if match ~= match2 then
				return match < match2
			end
			return arg2:lower() < arg3:lower()
		end)
	end
	local function refreshUseItems()
		local profile = tbl13.Profile:GetProfile(localPlayer2)
		profile = profile and profile:FindFirstChild("Inventory")
		profile = profile and profile:FindFirstChild("Usables")
		local tbl18 = {}
		local useItemsByLabel = {}
		local children
		if profile then
			children = profile:GetChildren()
		else
			children = nil
		end
		for _, v34 in children or {} do
			local v35 = tbl13.BackpackServiceModule:ReadItemToken(tbl13.Mapping.BackpackItemType.Usable, v34)
			if not (v35 and v35.usableType == tbl13.Mapping.UsableType.Pack) then
				continue
			end
			local count = v35.count
			if not (count and not (count <= 0) and not tbl13.Transactions:IsPackOff(v35.id)) then
				continue
			end
			local itemDisplay = tbl13.BackpackServiceModule:GetItemDisplay(tbl13.Mapping.BackpackItemType.Usable, v35.id)
			if not itemDisplay then
				continue
			end
			local v36 = tbl13.TextLocalization.Translate(itemDisplay.name)
			local str3 = v36 .. " [" .. string.upper(v35.usableType) .. "]"
			if not useItemsByLabel[str3] then
				useItemsByLabel[str3] = {}
				table.insert(tbl18, str3)
			end
			table.insert(useItemsByLabel[str3], v34)
		end
		tbl14.SortItemLabels(tbl18)
		tbl13.UseItemsByLabel = useItemsByLabel
		if tbl13.UseItemsDropdown then
			local tbl19 = {}
			for _, v34 in flags["Select Items for Use Items"] or {} do
				if useItemsByLabel[v34] then
					table.insert(tbl19, v34)
				end
			end
			local v33 = getthreadidentity()
			setthreadidentity(8)
			tbl13.UseItemsDropdown.SetValues(tbl18)
			tbl13.UseItemsDropdown:SetValue(tbl19, true)
			setthreadidentity(v33)
			return
		end
	end
	tbl14.RefreshUseItems = refreshUseItems
	tbl14.GetDailyShopItems = function()
		if tbl13.Locations:HasActiveMatch() then
			return {}, {}
		end
		local v33 = tbl13.StoreConfig.Get()
		if type(v33) ~= "table" then
			return {}, {}
		end
		local v35 = tbl13.StoreConfig.Now()
		local tbl18 = {}
		local tbl19 = {}
		local tbl20 = {}
		local tbl21 = {}
		for _, v40 in tbl13.StoreConfig.GetTabs(v33, v35) do
			if string.lower(v40.Id) ~= "shop" then
				continue
			end
			for _, v42 in tbl13.StoreConfig.GetTabListings(v33, v40.Id, v35) do
				if v42.Section.Id ~= "ShorksShop" then
					continue
				end
				local listings = v42.Listings or {}
				for _, v43 in listings do
					local offer = v43.Offer
					if not (offer and #offer.Items == 1 and offer.Prices and #offer.Prices ~= 0) then
						continue
					end
					local v44 = nil
					for k, v45 in offer.Prices do
						local flag3 = v45.Kind == "Free"
						if v45.Kind ~= "Currency" or not (#v45.Costs > 0) then
							if flag3 then
								v44 = k
								break
							end
							v44 = nil
						else
							local flag4 = true
							local exitTo = nil
							for _, v46 in v45.Costs do
								if
									(v46.Currency ~= "GoldenHexes" and v46.Currency ~= "HexiteCrystals")
									or type(v46.Amount) ~= "number"
									or (v46.Amount <= 0)
								then
									exitTo = 1
									break
								end
							end
							if exitTo ~= 1 and flag4 then
								v44 = k
								break
							end
							v44 = nil
						end
					end
					if not (v44 and not tbl13.Transactions:GetStoreOfferBlocker(localPlayer2, v43)) then
						continue
					end
					local storePurchaseCount = tbl13.Profile:GetStorePurchaseCount(localPlayer2, offer.PurchaseKey, v43.PeriodKey)
					if (offer.PurchaseLimit > 0) and (offer.PurchaseLimit <= storePurchaseCount) then
						continue
					end
					local v45 = tbl14.GetOfferItemLabels(offer)
					if #v45 ~= 1 then
						continue
					end
					local v46 = v45[1]
					local v47 = tbl13.StoreConfig.GetPriceSignature(offer.Prices[v44])
					local concat = table.concat
					local tbl22 = {}
					local tabId = v43.TabId
					local sectionId = v43.SectionId
					local id = offer.Id
					local str3 = tostring(v44)
					local v48 = table.pack(tostring(v43.PeriodKey))
					tbl22[1] = tabId
					tbl22[2] = sectionId
					tbl22[3] = id
					tbl22[4] = str3
					tbl22[5] = v47
					table.move(v48, 1, v48.n, 6, tbl22)
					local v49 = concat(tbl22, "|")
					if tbl20[v49] then
						continue
					end
					tbl20[v49] = true
					tbl21[v46] = (tbl21[v46] or 0) + 1
					tbl19[v46] = {
						Key = v49,
						TabId = v43.TabId,
						SectionId = v43.SectionId,
						OfferId = offer.Id,
						PriceIndex = v44,
						PeriodKey = v43.PeriodKey,
						PurchaseKey = offer.PurchaseKey,
						PurchaseLimit = offer.PurchaseLimit,
						Signature = v47,
						Items = v45,
						Reward = offer.Items[1],
					}
				end
			end
		end
		for v40, v41 in tbl19 do
			if tbl21[v40] ~= 1 then
				tbl19[v40] = nil
			else
				tbl19[v40] = v41
				table.insert(tbl18, v40)
			end
		end
		tbl14.SortItemLabels(tbl18)
		return tbl18, tbl19
	end
	tbl14.RefreshDailyShopItems = function()
		local v33, v34 = tbl14.GetDailyShopItems()
		local tbl18 = {}
		local tbl19 = flags["Select Items for Buy Daily Shop"] or {}
		for _, v35 in tbl19 do
			local v36 = tbl12.DailyOffersByLabel[v35]
			if v36 and v34[v35] and v34[v35].Key == v36.Key then
				table.insert(tbl18, v35)
			end
		end
		tbl12.DailyOffers = v33
		tbl12.DailyOffersByLabel = v34
		if v31 then
			local v36 = getthreadidentity()
			setthreadidentity(8)
			v31.SetValues(v33)
			v31:SetValue(tbl18, true)
			setthreadidentity(v36)
		end
		tbl12.DailyDirty = false
	end
	tbl14.AutoBuyDailyShop = function()
		if tbl12.Alive then
			if tbl12.DailyPending then
				return
			end
			local now = os.clock()
			local dailyRetryAt = tbl12.DailyRetryAt
			if dailyRetryAt then
				if now < dailyRetryAt then
					return
				end
			elseif now < 0 then
				return
			end
			local tbl18 = flags["Select Items for Buy Daily Shop"] or {}
			if #tbl18 == 0 then
				return
			end
			if tbl12.DailyDirty or (os.clock() - (tbl12.DailyRefreshAt or 0) >= 15) then
				tbl12.DailyRefreshAt = os.clock()
				tbl14.RefreshDailyShopItems()
				tbl18 = flags["Select Items for Buy Daily Shop"] or {}
			end
			local flag3, flag4
			for _, v33 in tbl18 do
				local v34 = tbl12.DailyOffersByLabel[v33]
				if not (v34 and not tbl12.DailyDone[v34.Key]) then
					continue
				end
				local now2 = tbl13.StoreConfig.Now
				local tabId = v34.TabId
				local sectionId = v34.SectionId
				local offerId = v34.OfferId
				local v35 = tbl13.StoreConfig.FindListing(tbl13.StoreConfig.Get(), tabId, sectionId, offerId, now2())
				if v35 and v35.Offer and v35.Offer.Prices then
					local v36 = v35.Offer.Prices[v34.PriceIndex]
					if v36 then
						local signature = v34.Signature
						if tbl13.StoreConfig.GetPriceSignature(v36) ~= signature then
							tbl14.RefreshDailyShopItems()
							continue
						end
						local flag5 = v36.Kind == "Free"
						if v36.Kind == "Currency" and (#v36.Costs > 0) then
							flag4 = true
							for _, v38 in v36.Costs do
								if
									(v38.Currency ~= "GoldenHexes" and v38.Currency ~= "HexiteCrystals")
									or type(v38.Amount) ~= "number"
									or (v38.Amount <= 0)
									or (tbl13.Profile:GetCurrencyAmount(localPlayer2, v38.Currency) < v38.Amount)
								then
									flag4 = false
									break
								end
							end
							if not flag4 then
								continue
							end
						elseif not flag5 then
							continue
						end
						local storePurchaseCount =
							tbl13.Profile:GetStorePurchaseCount(localPlayer2, v35.Offer.PurchaseKey, v35.PeriodKey)
						if tbl13.Transactions:GetStoreOfferBlocker(localPlayer2, v35) then
							tbl14.RefreshDailyShopItems()
							continue
						end
						if (v35.Offer.PurchaseLimit > 0) and (v35.Offer.PurchaseLimit <= storePurchaseCount) then
							tbl14.RefreshDailyShopItems()
							continue
						end
						if not tbl12.Alive then
							return
						end
						if not flags["Auto Buy Daily Shop"] then
							return
						end
						flag3 = false
						for _, v37 in flags["Select Items for Buy Daily Shop"] or {} do
							if v37 == v33 then
								flag3 = true
								break
							end
						end
						if not flag3 then
							return
						end
						tbl12.DailyPending = v34.Key
						local revision = tbl12.Revision
						local ok, result, result2, result3 = pcall(function()
							return tbl13.Transactions:RequestStorePurchase(
								v35.TabId,
								v35.SectionId,
								v35.Offer.Id,
								v34.PriceIndex,
								v34.Signature
							)
						end)
						if not tbl12.Alive then
							return
						end
						if revision ~= tbl12.Revision then
							return
						end
						tbl12.DailyPending = nil
						if not ok then
							tbl12.DailyRetryAt = os.clock() + 5
							tbl14.FeatureError("Auto Buy Daily Shop", v34.Key .. ":error", "Purchase request failed")
							return
						end
						if result == true and result2 ~= "prompted" and type(result3) == "table" and (#result3 > 0) then
							tbl12.DailyDone[v34.Key] = true
							tbl14.ResultNotifications("Auto Buy Daily Shop", v34.Items[1], v34.Key)
							tbl14.RefreshDailyShopItems()
							return
						end
						if result ~= false then
							tbl12.DailyRetryAt = os.clock() + 5
							return
						end
						tbl12.DailyRetryAt = os.clock() + 5
						if not result2 then
							return
						end
						if result2 == "price-changed" then
							return
						end
						if result2 == "offer-not-found" then
							return
						end
						if result2 ~= "sold-out" then
							tbl14.FeatureError("Auto Buy Daily Shop", v34.Key .. ":" .. tostring(result2), tostring(result2))
							return
						end
						return
					end
				end
				tbl14.RefreshDailyShopItems()
			end
			return
		end
	end
	local function getMissionClaimableCount(arg)
		if type(arg) ~= "table" then
			return 0
		end
		local tbl18 = {}
		local tbl19 = {}
		local daily = arg.Daily or {}
		local seasonal = arg.Seasonal or {}
		tbl19[1] = daily
		tbl19[2] = seasonal
		for _, v34 in tbl19 do
			for _, v35 in v34 do
				local target
				if v35.Task then
					target = v35.Task.Target
				else
					target = 1
				end
				target = target or 1
				if v35.Claimed == true then
					continue
				end
				local progress = v35.Progress
				if progress then
					if not (target <= progress) then
						continue
					end
				elseif not (target <= 0) then
					continue
				end
				table.insert(tbl18, v35)
			end
		end
		local n91 = tonumber(arg.MissionCompletions) or 0
		local missionProgressMilestones = arg.MissionProgressMilestones or {}
		local n92 = 0
		for _, v34 in missionProgressMilestones do
			n92 = math.max(n92, v34.Completions or 0)
		end
		local missionProgressMilestones2 = arg.MissionProgressMilestones or {}
		local n93 = 0
		for _, v35 in missionProgressMilestones2 do
			if not v35.Claimed and (v35.Completions <= math.min(n91 + #tbl18, n92)) then
				n93 += 1
			end
		end
		return #tbl18 + n93
	end
	tbl14.GetMissionClaimableCount = getMissionClaimableCount
	tbl14.AutoClaimDailyRewards = function()
		if tbl12.Alive then
			if os.clock() < (tbl12.MissionRetryAt or 0) then
				return
			end
			if tbl12.MissionPending then
				local missionPendingAt = tbl12.MissionPendingAt
				if os.clock() - missionPendingAt < 5 then
					return
				end
				tbl12.MissionPending = false
				tbl12.MissionPendingAt = nil
				tbl12.MissionDirty = true
				tbl12.MissionRetryAt = os.clock() + 2
				return
			end
			if tbl12.MissionDirty or tbl12.MissionState == nil then
				local ok, missionState = pcall(function()
					return tbl13.MissionGetMissions:InvokeServer()
				end)
				if not tbl12.Alive then
					return
				end
				local flag3
				if ok then
					flag3 = type(missionState) ~= "table"
				else
					flag3 = true
				end
				if flag3 then
					tbl12.MissionDirty = false
					tbl12.MissionRetryAt = os.clock() + 5
					if ok then
						return
					end
					tbl14.FeatureError("Auto Claim Daily Rewards", "state", "Mission state unavailable")
					return
				end
				tbl12.MissionState = missionState
				tbl12.MissionDirty = false
			end
			if not tbl12.Alive then
				return
			end
			if not flags["Auto Claim Daily Rewards"] then
				return
			end
			if tbl12.MissionClaimedRevision == tbl12.MissionRevision then
				return
			end
			if tbl14.GetMissionClaimableCount(tbl12.MissionState) <= 0 then
				return
			end
			local missionRevision = tbl12.MissionRevision
			local revision = tbl12.Revision
			tbl12.MissionPending = true
			local ok, result = pcall(function()
				return tbl13.MissionClaimAll:InvokeServer()
			end)
			if not tbl12.Alive then
				return
			end
			if revision ~= tbl12.Revision then
				return
			end
			tbl12.MissionPending = false
			if not ok then
				tbl12.MissionDirty = true
				tbl12.MissionPending = false
				tbl12.MissionPendingAt = nil
				tbl12.MissionRetryAt = os.clock() + 5
				tbl14.FeatureError("Auto Claim Daily Rewards", tostring(missionRevision) .. ":error", "Claim request failed")
				return
			end
			if type(result) ~= "number" or not (result > 0) then
				tbl12.MissionClaimedRevision = missionRevision
				tbl12.MissionDirty = tbl12.MissionRevision ~= missionRevision
				tbl12.MissionRetryAt = os.clock() + 3
				return
			end
			tbl14.ResultNotifications(
				"Auto Claim Daily Rewards",
				tostring(result) .. " mission rewards claimed",
				"mission:" .. tostring(missionRevision)
			)
			if tbl12.MissionRevision ~= missionRevision then
				tbl12.MissionDirty = true
				return
			end
			tbl12.MissionPending = true
			tbl12.MissionPendingAt = os.clock()
			tbl12.MissionDirty = false
			return
		end
	end
	tbl14.AutoClaimBattlepassRewards = function()
		if tbl12.Alive then
			local now = os.clock()
			local battlePassRetryAt = tbl12.BattlePassRetryAt
			if battlePassRetryAt then
				if now < battlePassRetryAt then
					return
				end
			elseif now < 0 then
				return
			end
			if tbl12.BattlePassPending then
				local at = tbl12.BattlePassPending.At
				if os.clock() - at < 4 then
					return
				end
				tbl12.BattlePassPending = nil
				tbl12.BattlePassDirty = true
				tbl12.BattlePassRetryAt = os.clock() + 3
				return
			end
			if not tbl12.BattlePassDirty and tbl12.BattlePassState == nil then
				tbl12.BattlePassDirty = true
			end
			local ok, battlePassState, fn51, v33, battlePassRevision, revision
			if tbl12.BattlePassDirty then
				local ok2, battlePassState2 = pcall(function()
					return tbl13.BattlePass:GetBattlePass(localPlayer2)
				end)
				if not tbl12.Alive then
					return
				end
				if ok2 and type(battlePassState2) == "table" then
					tbl12.BattlePassState = battlePassState2
					tbl12.BattlePassDirty = false
					if not tbl12.Alive then
						return
					end
					if not flags["Auto Claim Battlepass Rewards"] then
						return
					end
					battlePassState = tbl12.BattlePassState
					if tbl13.BattlePassClaims.countClaimable(battlePassState) <= 0 then
						return
					end
					v33 = tbl13.BattlePassClaims.countClaimable(battlePassState)
					battlePassRevision = tbl12.BattlePassRevision
					revision = tbl12.Revision
					tbl12.BattlePassPending = {
						Claimed = #(battlePassState.ClaimedLevels or {}),
						Claimable = v33,
						Revision = battlePassRevision,
						SeasonId = battlePassState.SeasonId,
						At = os.clock(),
					}
					fn51 = function()
						tbl13.BattlePass:RequestClaimAll()
					end
					ok = pcall(fn51)
					if not tbl12.Alive then
						return
					end
					if revision ~= tbl12.Revision then
						return
					end
					if ok then
						return
					end
					tbl12.BattlePassPending = nil
					tbl12.BattlePassRetryAt = os.clock() + 5
					tbl14.FeatureError("Auto Claim Battlepass Rewards", "request", "Claim request failed")
					return
				end
				tbl12.BattlePassDirty = false
				tbl12.BattlePassRetryAt = os.clock() + 5
				if ok2 then
					return
				end
				tbl14.FeatureError("Auto Claim Battlepass Rewards", "state", "Battlepass state unavailable")
				return
			end
			if not tbl12.Alive then
				return
			end
			if not flags["Auto Claim Battlepass Rewards"] then
				return
			end
			battlePassState = tbl12.BattlePassState
			if tbl13.BattlePassClaims.countClaimable(battlePassState) <= 0 then
				return
			end
			v33 = tbl13.BattlePassClaims.countClaimable(battlePassState)
			battlePassRevision = tbl12.BattlePassRevision
			revision = tbl12.Revision
			tbl12.BattlePassPending = {
				Claimed = #(battlePassState.ClaimedLevels or {}),
				Claimable = v33,
				Revision = battlePassRevision,
				SeasonId = battlePassState.SeasonId,
				At = os.clock(),
			}
			fn51 = function()
				tbl13.BattlePass:RequestClaimAll()
			end
			ok = pcall(fn51)
			if not tbl12.Alive then
				return
			end
			if revision ~= tbl12.Revision then
				return
			end
			if ok then
				return
			end
			tbl12.BattlePassPending = nil
			tbl12.BattlePassRetryAt = os.clock() + 5
			tbl14.FeatureError("Auto Claim Battlepass Rewards", "request", "Claim request failed")
			return
		end
	end
	tbl14.GetMergeCandidates = function()
		local tbl18 = {}
		local tbl19 = {}
		local tbl20 = {}
		for _, v34 in tbl13.BackpackDefinitionsData do
			for k, v35 in tbl13.BackpackServiceModule:GetItemsOfType(localPlayer2, v34.Type) do
				local mergeInfo = tbl13.BackpackServiceModule:GetMergeInfo(localPlayer2, v34.Type, k)
				if
					not (
						mergeInfo
						and tbl13.BackpackServiceModule:CanMerge(localPlayer2, v34.Type, k)
						and type(mergeInfo.cost) == "number"
						and not (mergeInfo.cost < 0)
					)
				then
					continue
				end
				local profile = tbl13.Profile
				local cost = mergeInfo.cost
				if profile:GetCurrencyAmount(localPlayer2, "GoldenHexes") < cost then
					continue
				end
				local itemDisplay = tbl13.BackpackServiceModule:GetItemDisplay(v34.Type, k, v35.tier)
				if not itemDisplay then
					continue
				end
				local str3 = itemDisplay.name .. " [" .. string.upper(v34.CatalogType) .. "]"
				local str4 = v34.Type .. "|" .. k
				if tbl20[str4] then
					continue
				end
				tbl20[str4] = true
				tbl19[str3] = tbl19[str3] or {}
				table.insert(tbl19[str3], {
					Type = v34.Type,
					Id = k,
					Key = str4,
					Name = itemDisplay.name,
					Count = v35.count,
					Tier = v35.tier,
				})
			end
		end
		for v34, v33 in tbl19 do
			if #v33 ~= 1 then
				tbl19[v34] = nil
			else
				table.insert(tbl18, v34)
			end
		end
		tbl14.SortItemLabels(tbl18)
		return tbl18, tbl19
	end
	tbl14.RefreshMergeItems = function()
		local v33, v34 = tbl14.GetMergeCandidates()
		local tbl18 = {}
		local tbl19 = flags["Select Items for Merge"] or {}
		for _, v35 in tbl19 do
			local tbl20 = tbl12.MergeItemsByLabel[v35] or {}
			for _, v36 in tbl20 do
				local tbl21 = v34[v35] or {}
				for _, v37 in tbl21 do
					if v37.Key == v36.Key then
						table.insert(tbl18, v35)
						break
					end
				end
			end
		end
		tbl12.MergeItems = v33
		tbl12.MergeItemsByLabel = v34
		if tbl13.MergeItemsDropdown then
			local v36 = getthreadidentity()
			setthreadidentity(8)
			tbl13.MergeItemsDropdown.SetValues(v33)
			tbl13.MergeItemsDropdown:SetValue(tbl18, true)
			setthreadidentity(v36)
		end
		tbl12.MergeDirty = false
	end
	tbl14.AutoMerge = function()
		if tbl12.Alive then
			local now = os.clock()
			local mergeRetryAt = tbl12.MergeRetryAt
			if mergeRetryAt then
				if now < mergeRetryAt then
					return
				end
			elseif now < 0 then
				return
			end
			if tbl12.MergePending then
				if tbl12.MergePending.Revision < tbl12.InventoryRevision then
					tbl12.MergePending = nil
					tbl12.MergeDirty = true
				else
					local at = tbl12.MergePending.At
					if os.clock() - at < 5 then
						return
					end
					tbl12.MergeNextAttempt[tbl12.MergePending.Key] = os.clock() + 30
					tbl12.MergePending = nil
				end
			end
			if tbl12.MergeDirty then
				tbl14.RefreshMergeItems()
			end
			local tbl18 = flags["Select Items for Merge"] or {}
			for _, v33 in tbl18 do
				local tbl19 = tbl12.MergeItemsByLabel[v33] or {}
				for _, v34 in tbl19 do
					if not tbl12.Alive then
						return
					end
					if not flags["Auto Merge"] then
						return
					end
					local now2 = os.clock()
					local v35 = tbl12.MergeNextAttempt[v34.Key]
					if v35 then
						if now2 < v35 then
							continue
						end
					elseif now2 < 0 then
						continue
					end
					local v36 = tbl13.BackpackServiceModule:CanMerge(localPlayer2, v34.Type, v34.Id)
					local mergeInfo = tbl13.BackpackServiceModule:GetMergeInfo(localPlayer2, v34.Type, v34.Id)
					if not (v36 and mergeInfo) then
						continue
					end
					if
						type(mergeInfo.cost) ~= "number"
						or (mergeInfo.cost < 0)
						or (tbl13.Profile:GetCurrencyAmount(localPlayer2, "GoldenHexes") < mergeInfo.cost)
					then
						continue
					end
					local v38 = tbl13.BackpackServiceModule:GetItemsOfType(localPlayer2, v34.Type)[v34.Id]
					local itemDisplay = tbl13.BackpackServiceModule:GetItemDisplay(v34.Type, v34.Id, v38 and v38.tier)
					if not itemDisplay then
						continue
					end
					local inventoryRevision = tbl12.InventoryRevision
					local revision = tbl12.Revision
					local ok, result, result2 = pcall(function()
						return tbl13.BackpackServiceModule:RequestMerge(localPlayer2, v34.Type, v34.Id)
					end)
					if not tbl12.Alive then
						return
					end
					if revision ~= tbl12.Revision then
						return
					end
					if ok and result == true then
						local str3 = itemDisplay.name .. " merged"
						local key = v34.Key
						if type(result2) == "table" then
							if result2.rewardId then
								str3 ..= " into " .. result2.rewardId
								key ..= ":" .. result2.rewardId
							elseif result2.rewardType == "tier" then
								str3 ..= " to tier " .. tostring(result2.tier)
								key ..= ":tier:" .. tostring(result2.tier)
							elseif result2.rewardType == "hexite-crystals" then
								str3 = "+" .. tostring(result2.rewardAmount) .. " Hexite Crystals"
								key ..= ":hexite:" .. tostring(result2.rewardAmount)
							end
						end
						tbl14.ResultNotifications("Auto Merge", str3, key)
						tbl12.MergePending = { Key = v34.Key, Revision = inventoryRevision, At = os.clock() }
						return
					end
					if ok and result ~= false then
						return
					end
					tbl12.MergeRetryAt = os.clock() + 5
					local featureError = tbl14.FeatureError
					local key = v34.Key
					local tostring_ = tostring
					if ok then
						result2 = result2 or result
					else
						result2 = result
					end
					local str3 = itemDisplay.name .. " merge failed"
					featureError("Auto Merge", key .. ":" .. tostring_(result2), str3)
					return
				end
			end
			return
		end
	end
	tbl14.GetPositionColumns = function(arg)
		if arg == "Left" then
			return { 1, 2, 3, 4, 5, 6, 7 }
		end
		if arg ~= "Right" then
			return { 4, 3, 5, 2, 6, 1, 7 }
		end
		return { 7, 6, 5, 4, 3, 2, 1 }
	end
	tbl14.AutoPositioning = function(arg)
		if table.find({ "Preparation", "BattleSetup" }, service:GetAttribute("Phase")) then
			local islandByController = tbl13.Island:GetIslandByController("Player", localPlayer2.UserId)
			local matchStateByIsland, v34
			if islandByController then
				matchStateByIsland = tbl13.Island:GetMatchStateByIsland(islandByController)
				v34 = islandByController:FindFirstChild("Board") and islandByController.Board:FindFirstChild("Cells")
			else
				matchStateByIsland = islandByController
				v34 = islandByController
			end
			if not matchStateByIsland or not v34 then
				return
			end
			local attribute = service:GetAttribute("Round")
			local children = matchStateByIsland.Board:GetChildren()
			local tbl18 = {}
			local flag3 = false
			for _, v36 in children do
				if v36:GetAttribute("PiltoverGadgetId") == "PiltoverAccelerator" then
					flag3 = true
				end
				local attribute2
				if v36:GetAttribute("LocationContextLocked") then
					attribute2 = v36:GetAttribute("Position")
				else
					attribute2 = nil
				end
				attribute2 = attribute2 or ""
				table.insert(
					tbl18,
					v36.Name .. ":" .. tostring(v36:GetAttribute("StarLevel") or 1) .. ":" .. tostring(attribute2)
				)
			end
			for _, v38 in v34:GetChildren() do
				local attribute2 = v38:GetAttribute("SpecialHexHoverText")
				if attribute2 then
					table.insert(tbl18, v38.Name .. ":" .. attribute2)
					flag3 = true
				end
			end
			table.sort(tbl18)
			local positionBoardSignature = table.concat(tbl18, "|")
			local v37 = service:FindFirstChild("Timeline")
			v37 = v37 and v37:FindFirstChild(tostring(attribute))
			local attribute2 = service:GetAttribute("Timer")
			local flag4
			if v37 then
				local flag5 = v37:GetAttribute("Type") == tbl13.Mapping.RoundType.PvP
				if flag5 then
					flag4 = type(attribute2) == "number" and attribute2 > 0 and attribute2 <= 3
				else
					flag4 = flag5
				end
			else
				flag4 = v37
			end
			if
				tbl12.PositionRound == attribute
				and tbl12.PositionBoardSignature == positionBoardSignature
				and (not flag4 or tbl12.PositionLateRound == attribute)
			then
				return
			end
			local tbl19
			if arg then
				tbl19 = { "Random" }
			else
				tbl19 = flags["Select Position for Positioning"] or {}
			end
			local n91 = #tbl19
			if n91 == 0 then
				return
			end
			local n92 = tonumber(attribute) or 0
			local positionRandomMode = tbl19[n92 % #tbl19 + 1]
			local tbl20
			if flag3 then
				tbl20 = { "Left", "Right" }
			else
				tbl20 = { "Center", "Left", "Right" }
			end
			if positionRandomMode == "Random" then
				if tbl12.PositionRandomRound ~= attribute then
					tbl12.PositionRandomRound = attribute
					tbl12.PositionRandomMode = tbl20[math.random(1, #tbl20)]
				end
				positionRandomMode = tbl12.PositionRandomMode
				if flag3 and positionRandomMode == "Center" then
					positionRandomMode = "Left"
				end
			end
			local positionLateMode
			if flag4 then
				if tbl12.PositionLatePlanRound ~= attribute then
					local positionMode = tbl12.PositionMode or positionRandomMode
					local n93 = table.find(tbl20, positionMode) or 1
					tbl12.PositionLateMode = tbl20[n93 % #tbl20 + 1]
					tbl12.PositionLatePlanRound = attribute
				end
				positionLateMode = tbl12.PositionLateMode
			elseif tbl12.PositionLateRound ~= attribute then
				positionLateMode = positionRandomMode
			else
				positionLateMode = tbl12.PositionMode or positionRandomMode
			end
			local str3 = ":" .. positionLateMode .. ":" .. positionBoardSignature
			local positionPlanKey = tostring(attribute) .. str3
			local function fn51(arg2)
				for _, v38 in arg2 do
					if v38.Token.Parent ~= matchStateByIsland.Board then
						return
					end
					if v38.Token:GetAttribute("Position") ~= v38.Cell.Name then
						if
							not tbl13.IslandPermissions:CanPerformAction(
								islandByController,
								tbl13.Mapping.IslandAction.PlaceUnit,
								{ unitTokenGUID = v38.Token.Name, targetCell = v38.Cell }
							)
						then
							return
						end
						if tbl13.GameHandler:IsPlacementAllowed(v38.Token.Name, v38.Cell) then
							tbl13.GameHandler:RequestPlaceUnitByGUID(v38.Token.Name, v38.Cell)
							return
						end
						return
					end
				end
				tbl12.PositionRound = attribute
				tbl12.PositionBoardSignature = positionBoardSignature
				tbl12.PositionMode = positionLateMode
				if flag4 then
					tbl12.PositionLateRound = attribute
					return
				end
			end
			if tbl12.PositionPlanKey ~= positionPlanKey then
				local v38 = tbl14.GetPositionColumns(positionLateMode)
				table.sort(children, function(arg2, arg3)
					local unitCostById = tbl13.UnitShop:GetUnitCostById(arg2:GetAttribute("Id")) or 0
					local unitCostById2 = tbl13.UnitShop:GetUnitCostById(arg3:GetAttribute("Id")) or 0
					local attribute3 = arg2:GetAttribute("StarLevel") or 1
					local attribute4 = arg3:GetAttribute("StarLevel") or 1
					local v39 = tbl14.GetDeployPriority(unitCostById, attribute3)
					local v40 = tbl14.GetDeployPriority(unitCostById2, attribute4)
					if v39 ~= v40 then
						return v39 > v40
					end
					if unitCostById ~= unitCostById2 then
						return unitCostById > unitCostById2
					end
					if attribute3 ~= attribute4 then
						return attribute3 > attribute4
					end
					return arg2.Name < arg3.Name
				end)
				local tbl21 = {}
				local tbl22 = {}
				local tbl23 = {}
				local v39 = tbl13.Catalog:Get("Trait", "Targon")
				local tbl24 = {}
				for _, v44 in tbl13.Catalog:Get("Augment", "All") do
					if not (v44.SpecialHex and v44.Image) then
						continue
					end
					local traits = v44.Affinity and v44.Affinity.Traits and v44.Affinity.Traits[1]
					local v45 = traits and tbl13.Catalog:Get("Trait", traits)
					local image = v44.Image
					if not (v45 and v44.DisplayName == v45.DisplayName .. " Hex" and traits) then
						traits = true
					end
					tbl24[image] = traits
				end
				for _, v46 in v34:GetChildren() do
					local v47 = v46:FindFirstChild("SpecialHexSourceIcon")
					if not v47 then
						continue
					end
					local v48 = v47:FindFirstChild("Container")
					if not v48 then
						continue
					end
					local v49 = v48:FindFirstChild("Icon")
					if not v49 then
						continue
					end
					local name = v46.Name
					local flag5 = tbl24[v49.Image]
					if not flag5 and v39 then
						flag5 = v49.Image == v39.DisplayImage
					end
					tbl23[name] = flag5 or nil
				end
				for _, v46 in children do
					if v46:GetAttribute("LocationContextLocked") then
						tbl21[v46:GetAttribute("Position")] = true
					end
					if v46:GetAttribute("PiltoverGadgetId") == "PiltoverAccelerator" then
						local v48, v49 = tbl13.HexGridUtils.SplitHexKey(v46:GetAttribute("Position"))
						if v48 and v49 then
							table.insert(tbl22, { v48, v49 })
						end
					end
				end
				local tbl25 = {}
				local tbl26 = {}
				local v45
				for v47, v48 in tbl23 do
					if type(v48) ~= "string" then
						continue
					end
					local exitTo3 = nil
					for _, v50 in children do
						v45 = v50
						if
							not (tbl26[v45.Name] or v45:GetAttribute("LocationContextLocked") or v45:GetAttribute("IgnoreForTraits"))
						then
							local v51 = tbl13.Catalog:Get("Unit", v45:GetAttribute("Id"))
							if v51 and not table.find(v51.Traits or {}, v48) then
								exitTo3 = 1
								break
							end
						end
					end
					if exitTo3 == 1 then
						tbl25[v47] = v45.Name
						tbl26[v45.Name] = true
					end
				end
				local positionPlan = {}
				local n93 = 0
				local n94 = 0
				local v46, v47, v48, str4
				for _, v50 in children do
					if v50:GetAttribute("LocationContextLocked") then
						continue
					end
					local join = false
					local join2 = false
					local v51 = tbl13.Catalog:Get("Unit", v50:GetAttribute("Id"))
					local tbl27
					if not v51 then
						tbl27 = v51
						join = true
					elseif v51.ClassArchetype and v51.ClassArchetype.ClassType == "Assassin" then
						tbl27 = { 3, 2, 4, 1 }
						join2 = true
					else
						tbl27 = v51.RecommendedPlacement == "backline"
						join = true
					end
					if join then
						if tbl27 then
							tbl27 = { 1, 2, 3, 4 }
						else
							join2 = true
						end
					end
					if join2 then
						tbl27 = tbl27 or { 4, 3, 2, 1 }
					end
					local flag5 = n93 <= n94
					local function fn52(arg2, arg3)
						local str5 = tostring(arg2) .. "," .. tostring(arg3)
						local v53 = tbl23[str5]
						local flag6 = v53 == true
						if not flag6 then
							flag6 = type(v53) == "string" and v51 and not table.find(v51.Traits or {}, v53)
						end
						local flag7 = false
						for _, v54 in tbl22 do
							if tbl13.HexGridUtils.GetHexDistanceBetweenCells(arg2, arg3, v54[1], v54[2]) == 1 then
								flag7 = true
								break
							end
						end
						if tbl25[str5] == v50.Name then
							return 4, flag6, flag7
						end
						if flag6 then
							if flag7 then
								return 3, flag6, flag7
							end
							if flag5 then
								return 2, true, false
							end
							return 1, true, false
						end
						if not flag7 then
							return 0, false, false
						end
						if flag5 then
							return 1, false, true
						end
						return 2, false, true
					end
					if (#tbl22 > 0) or next(tbl23) then
						local v52 = table.clone(tbl27)
						local function fn53(arg2)
							local n95 = 0
							for _, v53 in v38 do
								local str5 = tostring(arg2) .. "," .. tostring(v53)
								local v55 = tbl21[str5]
								if not v55 then
									local v56 = tbl25[str5]
									if (not v56 or tbl25[str5] == v50.Name) and v34:FindFirstChild(str5) then
										local v57 = fn52(arg2, v53)
										n95 = math.max(n95, v57)
									end
								end
							end
							return n95
						end
						table.sort(tbl27, function(arg2, arg3)
							local v53 = fn53(arg2)
							local v54 = fn53(arg3)
							if v53 ~= v54 then
								return v53 > v54
							end
							return table.find(v52, arg2) < table.find(v52, arg3)
						end)
					end
					local exitTo4 = nil
					local flag6
					for _, v52 in tbl27 do
						v47 = v52
						local v53 = table.clone(v38)
						if (#tbl22 > 0) or next(tbl23) then
							table.sort(v53, function(arg2, arg3)
								local v54 = fn52(v47, arg2)
								local v55 = fn52(v47, arg3)
								if v54 ~= v55 then
									return v54 > v55
								end
								return table.find(v38, arg2) < table.find(v38, arg3)
							end)
						end
						flag6 = false
						local exitTo2 = nil
						for _, v54 in v53 do
							v46 = v54
							str4 = tostring(v47) .. "," .. tostring(v46)
							v48 = v34:FindFirstChild(str4)
							if
								not tbl21[str4]
								and v48
								and (not tbl25[str4] or tbl25[str4] == v50.Name)
								and (
									v50:GetAttribute("Position") == str4
									or (
										tbl13.IslandPermissions:CanPerformAction(
											islandByController,
											tbl13.Mapping.IslandAction.PlaceUnit,
											{ unitTokenGUID = v50.Name, targetCell = v48 }
										) and tbl13.GameHandler:IsPlacementAllowed(v50.Name, v48)
									)
								)
							then
								exitTo2 = 1
								break
							end
						end
						if exitTo2 == 1 then
							exitTo4 = 1
							break
						elseif flag6 then
							exitTo4 = 2
							break
						end
					end
					if exitTo4 ~= 1 then
						continue
					end
					tbl21[str4] = true
					table.insert(positionPlan, { Token = v50, Cell = v48 })
					local v52, v53, v54 = fn52(v47, v46)
					if v53 then
						n93 += 1
					end
					flag6 = true
					if v54 then
						n94 += 1
					end
				end
				tbl12.PositionPlanKey = positionPlanKey
				tbl12.PositionPlan = positionPlan
				fn51(positionPlan)
				return
			end
			fn51(tbl12.PositionPlan)
			return
		end
	end
	tbl14.MatchesUnitFilters = function(arg, arg2, arg3)
		local v33 = tbl13.Catalog:Get("Unit", arg)
		if not v33 then
			return false
		end
		if arg3 then
			local tbl18 = {}
			local tbl19 = {}
			local tbl20 = flags["Select Primary Trait for Auto Play"] or {}
			local tbl21 = flags["Select Secondary Trait for Auto Play"] or {}
			tbl19[1] = tbl20
			tbl19[2] = tbl21
			for _, v35 in tbl19 do
				local tbl22
				if type(v35) == "table" then
					tbl22 = v35
				else
					tbl22 = nil
				end
				if not tbl22 then
					if v35 ~= "" then
						tbl22 = { v35 }
					else
						tbl22 = {}
					end
				end
				for _, v37 in tbl22 do
					if not table.find(tbl18, v37) then
						table.insert(tbl18, v37)
					end
				end
			end
			local flag3 = false
			for _, v34 in v33.Traits or {} do
				if table.find(tbl18, v34) then
					flag3 = true
					break
				end
			end
			if #tbl18 == 0 then
				return false
			end
			if arg2 == "Sell Units" then
				local flag4 = not flag3
				if not flag3 then
					return flag4
				end
			end
			local flag4 = arg2 ~= "Sell Units"
			if flag4 then
				return flag3
			end
			return flag4
		end
		local tbl18 = flags["Select Units for " .. arg2] or {}
		local tbl19 = flags["Select Traits for " .. arg2] or {}
		local tbl20 = flags["Select Costs for " .. arg2] or {}
		if #tbl18 == 0 and #tbl19 == 0 and #tbl20 == 0 then
			return false
		end
		local flag3
		if #tbl18 > 0 then
			flag3 = false
			for _, v34 in tbl18 do
				if tbl12.UnitIds[v34] == arg then
					flag3 = true
					break
				end
			end
		else
			flag3 = true
		end
		if not flag3 then
			return false
		end
		local flag4
		if #tbl19 > 0 then
			flag4 = false
			for _, v34 in v33.Traits or {} do
				if table.find(tbl19, v34) then
					flag4 = true
					break
				end
			end
		else
			flag4 = true
		end
		if not flag4 then
			return false
		end
		if #tbl20 > 0 then
			local find = table.find
			local v34 = table.pack(tostring(tbl13.UnitShop:GetUnitCostById(arg)))
			v34.n = 2 + v34.n - 1
			table.move(v34, 1, v34.n, 2, v34)
			v34[1] = tbl20
			if not find(table.unpack(v34, 1, v34.n)) then
				return false
			end
		end
		return true
	end
	tbl14.RefreshAutoPlayStarSliders = function()
		local autoPlayStarSliders = tbl13.AutoPlayStarSliders or {}
		for k, v33 in autoPlayStarSliders do
			v33.SetVisible(tbl14.MatchesUnitFilters(k, "Buy Units", true))
		end
	end
	tbl14.GetUnitStarLimit = function(arg, arg2)
		if arg2 then
			local v33 = flags["Select Stars for Auto Play " .. arg]
			if v33 then
				return v33
			end
			local unitCostById = tbl13.UnitShop:GetUnitCostById(arg)
			if unitCostById and not (unitCostById <= 3) then
				return 3
			end
			return 2
		end
		local v33 = flags["Select Stars for Buy " .. arg]
		if v33 then
			return v33
		end
		return 0
	end
	tbl14.GetAutoPlayPurchasePriority = function(arg, arg2, arg3)
		local v33 = flags["Select Primary Trait for Auto Play"]
		local v34 = flags["Select Secondary Trait for Auto Play"]
		local v35 = tbl13.Catalog:Get("Unit", arg)
		if not v35 then
			return 0
		end
		local find = table.find
		local flag3 = find(v35.Traits or {}, v33) ~= nil
		local flag4 = table.find(v35.Traits or {}, v34) ~= nil
		if not (flag3 or flag4) then
			return 0
		end
		local tbl18 = {}
		local tbl19 = {}
		local flag5 = false
		local flag6 = false
		for _, v37 in { arg3.Board, arg3.Bench } do
			for _, v38 in v37:GetChildren() do
				if v38:GetAttribute("IgnoreForTraits") then
					continue
				end
				local attribute = v38:GetAttribute("Id")
				local v39 = tbl13.Catalog:Get("Unit", attribute)
				if attribute == arg then
					flag5 = true
					if v37 == arg3.Board then
						flag6 = true
						if not v39 then
							continue
						end
					end
				end
				if not v39 then
					continue
				end
				if table.find(v39.Traits or {}, v33) then
					tbl18[attribute] = true
					tbl19[attribute] = true
				elseif table.find(v39.Traits or {}, v34) then
					tbl19[attribute] = true
				end
			end
		end
		local n91 = 0
		for _ in tbl18 do
			n91 += 1
		end
		local n92 = 0
		for _ in tbl19 do
			n92 += 1
		end
		local maxBoardUnits = tbl13.IslandPermissions:GetMaxBoardUnits(arg2)
		if flag3 then
			if not flag5 and (maxBoardUnits <= n91) then
				return 0
			end
			if flag6 or (n91 <= maxBoardUnits) then
				return 2
			end
			return 0
		end
		if n91 >= maxBoardUnits then
			return 0
		end
		if flag5 then
			if flag6 then
				return 1
			end
			return 0
		end
		if n92 < maxBoardUnits then
			return 1
		end
		return 0
	end
	local function isBelowStarLimit(arg, arg2, arg3)
		local v33 = tbl14.GetUnitStarLimit(arg, arg3)
		if v33 <= 0 then
			return true
		end
		for _, v34 in { "Board", "Bench" } do
			local children
			if arg2 then
				local v35 = arg2:FindFirstChild(v34)
				if v35 then
					children = v35:GetChildren()
				else
					children = nil
				end
			else
				children = nil
			end
			children = children or {}
			for _, v35 in children do
				if v35:GetAttribute("Id") ~= arg then
					continue
				end
				local attribute = v35:GetAttribute("StarLevel")
				if attribute then
					if v33 <= attribute then
						return false
					end
					continue
				end
				if v33 <= 1 then
					return false
				end
			end
		end
		return true
	end
	tbl14.IsBelowStarLimit = isBelowStarLimit
	tbl14.SelectDuplicatorTarget = function(arg, arg2)
		local tbl18 = {}
		local tbl19 = {}
		for _, v34 in arg do
			if v34.Stars >= 3 then
				tbl19[v34.Id] = true
			end
		end
		for _, v34 in arg do
			if (arg2 < v34.Cost) or tbl19[v34.Id] then
				continue
			end
			local tbl20 = tbl18[v34.Id]
			if not tbl20 then
				tbl20 = { Cost = v34.Cost, Ones = 0, Twos = 0, Target = v34.Key }
				tbl18[v34.Id] = tbl20
			end
			if v34.Stars == 1 then
				tbl20.Ones = tbl20.Ones + 1
				tbl20.Target = v34.Key
			elseif v34.Stars == 2 then
				tbl20.Twos = tbl20.Twos + 1
			end
		end
		local v33 = nil
		local v34 = nil
		for _, v36 in tbl18 do
			if not (not (v36.Ones < 2) or ((v36.Ones >= 1) and (v36.Twos >= 1))) then
				continue
			end
			local n91
			if v36.Twos >= 2 then
				n91 = 1
				if (arg2 >= 4) and (v36.Cost <= 3) and n91 ~= 1 then
					continue
				end
			elseif v36.Twos == 0 then
				n91 = 2
				if (arg2 >= 4) and (v36.Cost <= 3) and n91 ~= 1 then
					continue
				end
			else
				n91 = 3
				if (arg2 >= 4) and (v36.Cost <= 3) and n91 ~= 1 then
					continue
				end
			end
			if
				not v33
				or (n91 < v34)
				or (n91 == v34 and ((v33.Cost < v36.Cost) or (v36.Cost == v33.Cost and (v36.Target < v33.Target))))
			then
				v33 = v36
				v34 = n91
			end
		end
		if v33 then
			return v33.Target, v34
		end
		return v33, v34
	end
	tbl14.IsMergeStateReady = function(arg)
		for _, v33 in { arg.Board, arg.Bench } do
			for _, v34 in v33:GetChildren() do
				if tbl13.OwnedCopies.IsMergeable(v34) and not v34:FindFirstChild("Items") then
					return false
				end
			end
		end
		return true
	end
	local function watchLootDrop(arg)
		local connection
		local function fn51()
			if tbl12.Alive then
				local islandByController = tbl13.Island:GetIslandByController("Player", localPlayer2.UserId)
				if not islandByController then
					return
				end
				if arg:GetAttribute("LootDropTeamId") ~= islandByController:GetAttribute("TeamId") then
					return
				end
				local matchStateByIsland = tbl13.Island:GetMatchStateByIsland(islandByController)
				if not matchStateByIsland then
					return
				end
				if not tbl14.IsMergeStateReady(matchStateByIsland) then
					return
				end
				if not tbl13.Loot:CanGrantLootToIsland(islandByController, arg) then
					return
				end
				if connection then
					connection:Disconnect()
				end
				tbl13.Loot:RequestPickUpLootByIsland(islandByController, arg, { collectorPlayedPickup = true })
				return
			end
		end
		connection = arg:GetAttributeChangedSignal("LootChestReserved"):Connect(fn51)
		table.insert(tbl15, connection)
		fn51()
	end
	tbl14.WatchLootDrop = watchLootDrop
	tbl14.AutoCollectLoot = function(arg)
		local matchStateByIsland = tbl13.Island:GetMatchStateByIsland(arg)
		if not matchStateByIsland then
			return false
		end
		if not tbl14.IsMergeStateReady(matchStateByIsland) then
			return false
		end
		local attribute = arg:GetAttribute("TeamId")
		for _, v33 in tbl13.CollectionService:GetTagged("LootDrop") do
			if v33:GetAttribute("LootDropTeamId") ~= attribute then
				continue
			end
			if tbl13.Loot:CanGrantLootToIsland(arg, v33) then
				tbl13.Loot:RequestPickUpLootByIsland(arg, v33, { collectorPlayedPickup = true })
				return true
			end
		end
		return false
	end
	tbl14.ReleaseDuplicatorAim = function()
		tbl12.DuplicatorAim = nil
		if tbl13.DuplicatorNativeAim then
			restorefunction(tbl13.DuplicatorNativeAim)
			tbl13.DuplicatorNativeAim = nil
			return
		end
	end
	tbl14.AimDuplicator = function(arg, arg2, position, arg3)
		local duplicatorAim = tbl12.DuplicatorAim
		if not duplicatorAim then
			local v33 = filtergc(
				"function",
				{ Name = "sendAim", Constants = { "ViewportPointToRay", "ScreenPointToRay", "Characters" } },
				true
			)
			if not v33 then
				return false
			end
			duplicatorAim = { Tool = arg, Guid = arg2, Position = position, Until = os.clock() + 3 }
			tbl12.DuplicatorAim = duplicatorAim
			local v34 = nil
			v34 = hookfunction(
				v33,
				newcclosure(function(arg4)
					local duplicatorAim2 = tbl12.DuplicatorAim
					local character = localPlayer2.Character
					local v35 = character and character:FindFirstChild("HumanoidRootPart")
					if
						tbl12.Alive
						and flags["Auto Play"]
						and duplicatorAim2
						and arg4 == duplicatorAim2.Tool
						and arg4.Parent == character
						and v35
					then
						local until_ = duplicatorAim2.Until
						if os.clock() < until_ then
							local n91 = duplicatorAim2.Position - v35.Position
							if n91.Magnitude > 0 then
								tbl13.WorldGearAim:Fire(arg4, duplicatorAim2.Position, v35.Position, n91.Unit)
								return
							end
							return
						end
					end
					return v34(arg4)
				end)
			)
			tbl13.DuplicatorNativeAim = v33
		end
		if duplicatorAim.Tool ~= arg or duplicatorAim.Guid ~= arg2 then
			tbl14.ReleaseDuplicatorAim()
			return false
		end
		duplicatorAim.Position = position
		local n91 = position - arg3.Position
		if n91.Magnitude > 0 then
			tbl13.WorldGearAim:Fire(arg, position, arg3.Position, n91.Unit)
		end
		local attribute = arg:GetAttribute("WorldGearAimPosition")
		local flag3 = typeof(attribute) == "Vector3"
		if flag3 then
			return (attribute - position).Magnitude <= 0.5
		end
		return flag3
	end
	tbl14.AutoUseDuplicators = function(arg, arg2)
		if not table.find({ "Preparation", "BattleSetup" }, service:GetAttribute("Phase")) then
			return false
		end
		local character = localPlayer2.Character
		local v35, v36
		if character then
			v36 = character:FindFirstChildOfClass("Humanoid")
			v35 = character:FindFirstChild("HumanoidRootPart")
		else
			v36 = nil
		end
		if not v36 then
			return false
		end
		if v36.Health <= 0 then
			return false
		end
		if not v35 then
			return false
		end
		local islandPermissions = tbl13.IslandPermissions
		if not islandPermissions:IsActionAvailable(arg, tbl13.Mapping.IslandAction.UseWorldGear) then
			return false
		end
		if tbl12.DuplicatorPending then
			local duplicatorPending = tbl12.DuplicatorPending
			local n91 = 0
			for _, v37 in { arg2.Board, arg2.Bench } do
				for _, v41 in v37:GetChildren() do
					local id = duplicatorPending.Id
					if v41:GetAttribute("Id") == id then
						n91 += 3 ^ ((v41:GetAttribute("StarLevel") or 1) - 1)
					end
				end
			end
			if duplicatorPending.Copies < n91 then
				local key = duplicatorPending.Key
				tbl14.ResultNotifications(
					"Auto Play",
					tbl13.Catalog:Get("Unit", duplicatorPending.Id).DisplayName .. " duplicated",
					key
				)
				tbl12.DuplicatorPending = nil
				tbl14.ReleaseDuplicatorAim()
			else
				local until_ = duplicatorPending.Until
				if os.clock() < until_ then
					return true
				end
				tbl12.DuplicatorPending = nil
				tbl14.ReleaseDuplicatorAim()
			end
		end
		local now = os.clock()
		local duplicatorUntil = tbl12.DuplicatorUntil
		if duplicatorUntil then
			if now < duplicatorUntil then
				return false
			end
		elseif now < 0 then
			return false
		end
		local tbl18 = {}
		for _, v37 in { arg2.Board, arg2.Bench } do
			for _, v41 in v37:GetChildren() do
				local attribute = v41:GetAttribute("Id")
				if not tbl14.MatchesUnitFilters(attribute, "Deploy Units", true) then
					continue
				end
				table.insert(tbl18, {
					Id = attribute,
					Key = v41.Name,
					Cost = tbl13.UnitShop:GetUnitCostById(attribute) or 0,
					Stars = v41:GetAttribute("StarLevel") or 1,
				})
			end
		end
		for _, v40 in tbl13.WorldGear:GetOwnedGearTokens(arg) do
			local definition = tbl13.WorldGear:GetDefinition(v40:GetAttribute("GearId"))
			if not (definition and definition.DuplicatorRarity ~= nil and tbl13.WorldGear:IsEnabledForToken(v40)) then
				continue
			end
			local attribute = v40:GetAttribute("Charges")
			if attribute and (attribute <= 0) then
				continue
			end
			local attribute2 = v40:GetAttribute("NextUseAt") or 0
			if workspace:GetServerTimeNow() < attribute2 then
				continue
			end
			local goldCost = tbl13.Design:Get("WorldGearConfig", "Gears", definition.Id, "GoldCost")
				or definition.GoldCost
				or 0
			local attribute3 = arg2:GetAttribute("Gold")
			if attribute3 then
				if attribute3 < goldCost then
					continue
				end
			elseif goldCost > 0 then
				continue
			end
			local duplicatorRarity = definition.DuplicatorRarity or 0
			local n91
			if duplicatorRarity == 0 then
				n91 = 5
			elseif duplicatorRarity <= 1 then
				n91 = 2
			else
				n91 = duplicatorRarity <= 3
				if n91 then
					n91 = 3
				else
					n91 = 5
				end
			end
			local tbl19 = {}
			for _, v42 in tbl18 do
				if definition.AllowsUnit(v42.Id, v42.Stars) then
					table.insert(tbl19, v42)
				end
			end
			local v41 = tbl14.SelectDuplicatorTarget(tbl19, n91)
			if v41 then
				local v42 = nil
				for _, v43 in { arg2.Board, arg2.Bench } do
					v42 = v43:FindFirstChild(v41)
					if not v42 then
						continue
					end
					break
				end
				if not v42 then
					continue
				end
				if v42.Parent ~= arg2.Board then
					local attribute4 = v42:GetAttribute("Id")
					v42 = nil
					for _, v46 in arg2.Board:GetChildren() do
						if
							v46:GetAttribute("Id") == attribute4
							and definition.AllowsUnit(attribute4, v46:GetAttribute("StarLevel") or 1)
						then
							v42 = v46
							break
						end
					end
				end
				if not v42 then
					continue
				end
				local unitFromTokenOnBoard = tbl13.UnitsManager:GetUnitFromTokenOnBoard(v42, arg)
				local cFrame = unitFromTokenOnBoard
					and tbl13.BoardSimulationRuntime:HasPose(unitFromTokenOnBoard)
					and tbl13.BoardSimulationRuntime:GetCFrame(unitFromTokenOnBoard)
				local v43 = arg.Board.Cells:FindFirstChild(v42:GetAttribute("Position"))
				local position
				if cFrame then
					position = cFrame.Position
				else
					position = nil
				end
				position = position or v43 and v43.Position
				local n92 = tbl13.Design:Get("WorldGearConfig", "Gears", definition.Id, "SelectRange")
				if not n92 then
					n92 = 80
					if not position then
						continue
					end
				end
				if not position or (n92 < (position - v35.Position).Magnitude) then
					continue
				end
				local v44 = nil
				for _, v45 in { character, localPlayer2.Backpack } do
					for _, v46 in v45:GetChildren() do
						if v46:IsA("Tool") then
							local name = v40.Name
							if v46:GetAttribute("TokenGuid") == name then
								v44 = v46
								break
							end
						end
					end
					if not v44 then
						continue
					end
					break
				end
				if not v44 then
					continue
				end
				if v44.Parent ~= character then
					v36:EquipTool(v44)
					return true
				end
				if not v44.Enabled or ((position - v35.Position).Magnitude <= 0) then
					continue
				end
				if not tbl14.AimDuplicator(v44, v42.Name, position, v35) then
					return true
				end
				local attribute4 = v42:GetAttribute("Id")
				local n93 = 0
				for _, v46 in tbl18 do
					if v46.Id == attribute4 then
						n93 += 3 ^ (v46.Stars - 1)
					end
				end
				tbl12.DuplicatorPending = {
					Copies = n93,
					Id = attribute4,
					Key = v40.Name .. ":" .. tostring(os.clock()),
					Until = os.clock() + 3,
				}
				v44:Activate()
				tbl12.DuplicatorUntil = os.clock() + 5
				return true
			end
		end
		return false
	end
	tbl14.GetDeployPriority = function(arg, arg2)
		if arg2 >= 2 then
			if arg >= 4 then
				return 4
			end
			if arg ~= 3 then
				return 2
			end
			return 3
		end
		if arg >= 4 then
			return 1
		end
		return 0
	end
	tbl14.SelectAutoPlayTeam = function(arg, arg2, arg3, arg4, arg5)
		local tbl18 = {}
		for _, v34 in arg do
			local v35 = tbl18[v34.Id]
			if not v35 or (v35.Stars < v34.Stars) or (v34.Stars == v35.Stars and (v34.Key < v35.Key)) then
				tbl18[v34.Id] = v34
			end
		end
		local tbl19 = {}
		for _, v33 in tbl18 do
			table.insert(tbl19, v33)
		end
		table.sort(tbl19, function(arg6, arg7)
			return arg6.Id < arg7.Id
		end)
		local tbl20 = { ["0"] = { Counts = {}, Cost = 0, Stars = 0, Priority = 0, Units = {} } }
		local function fn52(arg7, arg8)
			local tbl21 = { tostring(arg7) }
			for _, v33 in arg3 do
				local tbl22 = arg5[v33] or {}
				local count
				if #tbl22 > 0 then
					count = tbl22[#tbl22].count
				else
					count = nil
				end
				count = count or 0
				local insert = table.insert
				local v34 = table.pack(tostring(math.min(arg8[v33] or 0, count)))
				insert(tbl21, table.unpack(v34, 1, v34.n))
			end
			return table.concat(tbl21, ":")
		end
		for _, v34 in tbl19 do
			local v35 = table.clone(tbl20)
			for _, v37 in tbl20 do
				if arg2 <= #v37.Units then
					continue
				end
				local v38 = table.clone(v37.Counts)
				for _, v40 in v34.Traits do
					if arg4.unlocked[v40] then
						v38[v40] = (v38[v40] or 0) + 1
					end
				end
				local v39 = table.clone(v37.Units)
				table.insert(v39, v34.Key)
				local tbl21 = {
					Counts = v38,
					Cost = v37.Cost + v34.Cost,
					Stars = v37.Stars + v34.Stars,
					Priority = v37.Priority + (arg2 + 1) ^ tbl14.GetDeployPriority(v34.Cost, v34.Stars),
					Units = v39,
				}
				local v40 = fn52(#v39, v38)
				local v41 = v35[v40]
				if
					not v41
					or (v41.Priority < tbl21.Priority)
					or (
						tbl21.Priority == v41.Priority
						and ((v41.Cost < tbl21.Cost) or (tbl21.Cost == v41.Cost and (v41.Stars < tbl21.Stars)))
					)
				then
					v35[v40] = tbl21
				end
			end
			tbl20 = v35
		end
		local v33 = nil
		local v34 = nil
		local v35 = nil
		for _, v37 in tbl20 do
			local n91 = 0
			local n92 = 0
			for _, v39 in arg3 do
				local n93 = math.max((v37.Counts[v39] or 0) + (arg4.bonus[v39] or 0), arg4.overrides[v39] or 0)
				local tbl21 = arg5[v39] or {}
				local n94 = 0
				for _, v41 in tbl21 do
					if v41.count <= n93 then
						n94 = math.max(n94, v41.count)
					end
				end
				if n94 > 0 then
					n92 += n94
					n91 = math.max(n91, n94)
				end
			end
			local flag3 = not v33 or #v37.Units > #v33.Units
			if not flag3 then
				flag3 = #v37.Units == #v33.Units
				if not flag3 then
					continue
				end
				flag3 = n91 > v34
			end
			if not flag3 then
				flag3 = n91 == v34
				if not flag3 then
					continue
				end
				flag3 = n92 > v35
			end
			if not flag3 then
				flag3 = n92 == v35
				if not flag3 then
					continue
				end
				flag3 = v37.Priority > v33.Priority
			end
			if not flag3 then
				flag3 = v37.Priority == v33.Priority
				if not flag3 then
					continue
				end
				flag3 = v37.Cost > v33.Cost
			end
			if not flag3 and not (v37.Cost == v33.Cost and (v37.Stars > v33.Stars)) then
				continue
			end
			v33 = v37
			v34 = n91
			v35 = n92
		end
		local units
		if v33 then
			units = v33.Units
		else
			units = nil
		end
		units = units or {}
		local tbl21 = {}
		for _, v37 in arg do
			if not table.find(units, v37.Key) then
				table.insert(tbl21, v37)
			end
		end
		table.sort(tbl21, function(arg6, arg7)
			local v36 = tbl14.GetDeployPriority(arg6.Cost, arg6.Stars)
			local v37 = tbl14.GetDeployPriority(arg7.Cost, arg7.Stars)
			if v36 ~= v37 then
				return v36 > v37
			end
			if arg6.Cost ~= arg7.Cost then
				return arg6.Cost > arg7.Cost
			end
			if arg6.Stars ~= arg7.Stars then
				return arg6.Stars > arg7.Stars
			end
			return arg6.Key < arg7.Key
		end)
		for _, v37 in tbl21 do
			if arg2 <= #units then
				return units
			end
			table.insert(units, v37.Key)
		end
		return units
	end
	tbl14.GetOccupiedBoardSlots = function(arg)
		local n91 = 0
		for _, v33 in arg.Board:GetChildren() do
			if not v33:GetAttribute("IgnoreBoardCapacity") then
				n91 += 1
			end
		end
		return n91
	end
	tbl14.OptimizeAutoPlayTeam = function(arg, arg2)
		if not table.find({ "Preparation", "BattleSetup" }, service:GetAttribute("Phase")) then
			return false
		end
		local tbl18 = {}
		local tbl19 = {}
		local tbl20 = flags["Select Primary Trait for Auto Play"] or {}
		local tbl21 = flags["Select Secondary Trait for Auto Play"]
		tbl21 = tbl21 or {}
		tbl19[1] = tbl20
		tbl19[2] = tbl21
		for _, v36 in tbl19 do
			local tbl22
			if type(v36) == "table" then
				tbl22 = v36
			else
				tbl22 = nil
			end
			if not tbl22 then
				if v36 ~= "" then
					tbl22 = { v36 }
				else
					tbl22 = {}
				end
			end
			for _, v39 in tbl22 do
				if not table.find(tbl18, v39) then
					table.insert(tbl18, v39)
				end
			end
		end
		local n91 = #tbl18
		if n91 == 0 then
			return false
		end
		local maxBoardUnits = tbl13.IslandPermissions:GetMaxBoardUnits(arg)
		local traitCountingRulesForIsland = tbl13.Trait:GetTraitCountingRulesForIsland(arg)
		if not traitCountingRulesForIsland then
			return false
		end
		local tbl22 = {}
		local tbl23 = {}
		local str3 = tostring(maxBoardUnits)
		local str4 = table.concat(tbl18, ",")
		local v35 = table.pack(service2:JSONEncode(traitCountingRulesForIsland))
		tbl23[1] = str3
		tbl23[2] = str4
		table.move(v35, 1, v35.n, 3, tbl23)
		for _, v36 in { arg2.Board, arg2.Bench } do
			for _, v40 in v36:GetChildren() do
				if v40:GetAttribute("IgnoreForTraits") then
					continue
				end
				local attribute = v40:GetAttribute("Id")
				local attribute2 = v40:GetAttribute("StarLevel") or 1
				table.insert(tbl22, {
					Cost = tbl13.UnitShop:GetUnitCostById(attribute) or 0,
					Id = attribute,
					Key = v40.Name,
					Stars = attribute2,
					Traits = tbl13.Catalog:Get("Unit", attribute).Traits or {},
				})
				table.insert(tbl23, v40.Name .. ":" .. tostring(attribute2))
			end
		end
		table.sort(tbl23)
		local v36 = flags["Select Primary Trait for Auto Play"] or ""
		local v37 = flags["Select Secondary Trait for Auto Play"] or ""
		local str5
		if type(v36) ~= "table" then
			str5 = v36
		else
			str5 = table.concat(v36, ",")
		end
		local str6
		if type(v37) ~= "table" then
			str6 = v37
		else
			str6 = table.concat(v37, ",")
		end
		local teamPlanSignature = str5 .. ">" .. str6 .. "|" .. table.concat(tbl23, "|")
		if tbl12.TeamPlanSignature ~= teamPlanSignature then
			local v39 = flags["Select Primary Trait for Auto Play"]
			if type(v39) == "table" then
				v39 = v39[1]
			end
			tbl12.TeamPlan = tbl14.SelectAutoPlayTeam(
				tbl22,
				maxBoardUnits,
				tbl18,
				traitCountingRulesForIsland,
				tbl13.Trait:GetBreakpointTiersByTrait(),
				v39
			)
			tbl12.TeamPlanSignature = teamPlanSignature
		end
		local tbl24 = {}
		local teamPlan = tbl12.TeamPlan
		for _, v44 in teamPlan do
			tbl24[v44] = true
		end
		local cells = arg.Board.Cells
		for _, v45 in tbl12.TeamPlan do
			if not arg2.Bench:FindFirstChild(v45) then
				continue
			end
			local tbl25 = {}
			local v48 = nil
			for _, v50 in arg2.Board:GetChildren() do
				local attribute = v50:GetAttribute("Position")
				tbl25[attribute] = true
				if not (tbl24[v50.Name] or v50:GetAttribute("IgnoreBoardCapacity")) then
					v48 = cells:FindFirstChild(attribute)
				end
			end
			if tbl14.GetOccupiedBoardSlots(arg2) < maxBoardUnits then
				for _, v52 in cells:GetChildren() do
					if
						not tbl25[v52.Name]
						and tbl13.IslandPermissions:CanPerformAction(
							arg,
							tbl13.Mapping.IslandAction.PlaceUnit,
							{ unitTokenGUID = v45, targetCell = v52 }
						)
						and tbl13.GameHandler:IsPlacementAllowed(v45, v52)
					then
						v48 = v52
						break
					end
				end
			elseif not v48 then
				continue
			end
			if
				v48
				and tbl13.IslandPermissions:CanPerformAction(
					arg,
					tbl13.Mapping.IslandAction.PlaceUnit,
					{ unitTokenGUID = v45, targetCell = v48 }
				)
			then
				if tbl13.GameHandler:IsPlacementAllowed(v45, v48) then
					tbl13.GameHandler:RequestPlaceUnitByGUID(v45, v48)
					return true
				end
				continue
			end
		end
		return false
	end
	tbl14.AutoDeployUnits = function(arg)
		local islandByController = tbl13.Island:GetIslandByController("Player", localPlayer2.UserId)
		if not islandByController then
			return
		end
		local matchStateByIsland = tbl13.Island:GetMatchStateByIsland(islandByController)
		local v34 = islandByController:FindFirstChild("Board")
		if v34 then
			v34 = islandByController.Board:FindFirstChild("Cells")
			if matchStateByIsland then
				if not v34 then
					return
				end
				if tbl13.PendingDeployUnit then
					if tbl13.PendingDeployUnit.Parent ~= matchStateByIsland.Board then
						local deployDeadline = tbl12.DeployDeadline
						if os.clock() < deployDeadline then
							return
						end
						tbl13.PendingDeployUnit = nil
					else
						local resultNotifications = tbl14.ResultNotifications
						local v35
						if arg then
							v35 = "Auto Play"
						else
							v35 = nil
						end
						if not v35 then
							v35 = "Auto Deploy Units"
						end
						resultNotifications(v35, tbl12.PendingDeployLabel, tbl13.PendingDeployUnit.Name)
						tbl13.PendingDeployUnit = nil
					end
				end
				local tbl18 = {}
				for _, v37 in matchStateByIsland.Board:GetChildren() do
					tbl18[v37:GetAttribute("Position")] = true
				end
				for _, v37 in tbl12.BuyUnitNames do
					local v38 = tbl12.UnitIds[v37]
					if not tbl14.MatchesUnitFilters(v38, "Deploy Units", arg) then
						continue
					end
					for _, v39 in matchStateByIsland.Bench:GetChildren() do
						if v39:GetAttribute("Id") ~= v38 then
							continue
						end
						for _, v40 in v34:GetChildren() do
							if tbl18[v40.Name] then
								continue
							end
							if
								tbl13.IslandPermissions:CanPerformAction(
									islandByController,
									tbl13.Mapping.IslandAction.PlaceUnit,
									{ unitTokenGUID = v39.Name, targetCell = v40 }
								) and tbl13.GameHandler:IsPlacementAllowed(v39.Name, v40)
							then
								tbl13.PendingDeployUnit = v39
								tbl12.PendingDeployLabel = tbl13.Catalog:Get("Unit", v38).DisplayName
								tbl12.DeployDeadline = os.clock() + 3
								tbl13.GameHandler:RequestPlaceUnitByGUID(v39.Name, v40)
								return
							end
						end
					end
				end
				return
			end
		elseif matchStateByIsland then
			return
		end
	end
	tbl14.IsCarouselUnitLocked = function(arg, arg2)
		if tbl13.CarouselLockUtil.getPurchaseLockReason(arg, arg2) then
			return true
		end
		local carouselUnitModelByToken = tbl13.Carousel:GetCarouselUnitModelByToken(arg2)
		if not carouselUnitModelByToken then
			return true
		end
		local flag3 = carouselUnitModelByToken:GetAttribute("IsLocked") == true
		if flag3 then
			return flag3
		end
		return (tonumber(carouselUnitModelByToken:GetAttribute("LockOverlay_UnlockTimestamp")) or 0)
			> workspace:GetServerTimeNow()
	end
	tbl14.NeedsAutoPlayUnits = function(arg, arg2)
		local v33 = flags["Select Primary Trait for Auto Play"]
		if not v33 then
			return false
		end
		if v33 == "" then
			return false
		end
		local tbl18 = {}
		local tbl19 = {}
		for _, v34 in { arg2.Board, arg2.Bench } do
			for _, v35 in v34:GetChildren() do
				if v35:GetAttribute("IgnoreForTraits") then
					continue
				end
				local attribute = v35:GetAttribute("Id")
				if tbl14.MatchesUnitFilters(attribute, "Deploy Units", true) then
					tbl18[attribute] = true
					local v36 = tbl13.Catalog:Get("Unit", attribute)
					if v36 and table.find(v36.Traits or {}, v33) then
						tbl19[attribute] = true
					end
				end
			end
		end
		local n92 = 0
		for _ in tbl18 do
			n92 += 1
		end
		local n93 = 0
		for _ in tbl19 do
			n93 += 1
		end
		local maxBoardUnits = tbl13.IslandPermissions:GetMaxBoardUnits(arg)
		if n92 < maxBoardUnits then
			return true
		end
		local traitCountingRulesForIsland = tbl13.Trait:GetTraitCountingRulesForIsland(arg)
		if not traitCountingRulesForIsland then
			return false
		end
		local n94 = traitCountingRulesForIsland.bonus[v33] or 0
		local n95 = math.max(n93 + n94, traitCountingRulesForIsland.overrides[v33] or 0)
		for _, v35 in tbl13.Trait:GetBreakpointTiersByTrait()[v33] or {} do
			if (n95 < v35.count) and (v35.count <= maxBoardUnits + n94) then
				return true
			end
		end
		return false
	end
	tbl14.AutoRollCarousel = function()
		local islandByController = tbl13.Island:GetIslandByController("Player", localPlayer2.UserId)
		local matchStateByIsland
		if islandByController then
			matchStateByIsland = tbl13.Island:GetMatchStateByIsland(islandByController)
		else
			matchStateByIsland = nil
		end
		if matchStateByIsland then
			if islandByController:GetAttribute("Eliminated") then
				return
			end
			if tbl12.RollState ~= matchStateByIsland then
				tbl12.RollState = matchStateByIsland
				tbl12.LastRollRound = nil
			end
			if service:GetAttribute("Phase") ~= "Preparation" then
				return
			end
			if service:GetAttribute("ShowdownClaimsOpen") ~= true then
				return
			end
			if not matchStateByIsland:GetAttribute("ShowdownAddUnitsAvailable") then
				return
			end
			if not service:GetAttribute("ShowdownGatheringOpen") then
				return
			end
			if not tbl13.CarouselActivation.isOnline() then
				return
			end
			local lastRollRound = tonumber(service:GetAttribute("Round"))
			if not lastRollRound then
				return
			end
			if lastRollRound < 2 then
				return
			end
			if tbl12.LastRollRound and (lastRollRound - tbl12.LastRollRound < 2) then
				return
			end
			if tbl13.CarouselLockUtil.getAddLockReason(matchStateByIsland) then
				return
			end
			if not tbl14.NeedsAutoPlayUnits(islandByController, matchStateByIsland) then
				return
			end
			local tokens = service.Services.Carousel.Tokens
			if #tokens:GetChildren() == 0 then
				return
			end
			for _, v34 in tokens:GetChildren() do
				local attribute = v34:GetAttribute("Id")
				local unitCostById, n92
				if attribute then
					unitCostById = tbl13.UnitShop:GetUnitCostById(attribute)
					n92 = tbl14.GetAutoPlayPurchasePriority(attribute, islandByController, matchStateByIsland)
					if not n92 then
						n92 = 0
						if not unitCostById then
							continue
						end
					end
				else
					unitCostById = attribute
					n92 = 0
					if not unitCostById then
						continue
					end
				end
				if not (unitCostById and ((unitCostById > math.floor(lastRollRound / 10)) or n92 == 2)) then
					continue
				end
				local attribute2 = matchStateByIsland:GetAttribute("Gold")
				if attribute2 then
					if not ((unitCostById <= attribute2) and (n92 > 0)) then
						continue
					end
				elseif not ((unitCostById <= 0) and (n92 > 0)) then
					continue
				end
				if tbl14.IsBelowStarLimit(attribute, matchStateByIsland, true) then
					return
				end
			end
			local matchConfiguration = tbl13.Match:GetMatchConfiguration("Gameplay", "Shop", "PurchaseUnit")
			if not matchConfiguration then
				return
			end
			if not matchConfiguration.GoldCost then
				return
			end
			if not matchConfiguration.Units then
				return
			end
			if
				(matchStateByIsland:GetAttribute("Gold") or 0) < tbl13.AddUnitCost.Get(matchStateByIsland, matchConfiguration)
			then
				return
			end
			if
				not tbl13.IslandPermissions:CanPerformAction(islandByController, tbl13.Mapping.IslandAction.ExtendCarousel, {})
			then
				return
			end
			tbl12.LastRollRound = lastRollRound
			tbl13.Carousel:RequestAddUnits()
			return
		end
	end
	tbl14.AutoBuyTeamSize = function(arg)
		local islandByController = tbl13.Island:GetIslandByController("Player", localPlayer2.UserId)
		local matchStateByIsland
		if islandByController then
			matchStateByIsland = tbl13.Island:GetMatchStateByIsland(islandByController)
		else
			matchStateByIsland = nil
		end
		if matchStateByIsland then
			if islandByController:GetAttribute("Eliminated") then
				return
			end
			if tbl12.TeamSizePending then
				local attribute = matchStateByIsland:GetAttribute("SpatulasBought") or 0
				if tbl12.TeamSizePending.Bought < attribute then
					local resultNotifications = tbl14.ResultNotifications
					local v34
					if arg then
						v34 = "Auto Play"
					else
						v34 = nil
					end
					v34 = v34 or "Auto Buy Team Size"
					resultNotifications(v34, "+1 Team Size", tostring(islandByController) .. ":" .. tostring(attribute))
					tbl12.TeamSizePending = nil
					return
				end
				local until_ = tbl12.TeamSizePending.Until
				if os.clock() < until_ then
					return
				end
				tbl12.TeamSizePending = nil
				return
			end
			if not tbl13.UnitShop:IsSpatulaShopEnabled() then
				return
			end
			if not tbl13.UnitShop:IsSpatulaShopUnlocked() then
				return
			end
			if tbl13.UnitShop:IsSpatulaShopSoldOut(islandByController) then
				return
			end
			local spatulaShopPrice = tbl13.UnitShop:GetSpatulaShopPrice(islandByController)
			if not spatulaShopPrice then
				return
			end
			local attribute = matchStateByIsland:GetAttribute("Gold")
			if attribute then
				if attribute < spatulaShopPrice then
					return
				end
			elseif spatulaShopPrice > 0 then
				return
			end
			tbl12.TeamSizePending =
				{ Bought = matchStateByIsland:GetAttribute("SpatulasBought") or 0, Until = os.clock() + 5 }
			tbl13.PurchaseTeamSize:FireServer()
			return
		end
	end
	tbl14.AutoBuyUnits = function(arg)
		local islandByController = tbl13.Island:GetIslandByController("Player", localPlayer2.UserId)
		local matchStateByIsland = islandByController and tbl13.Island:GetMatchStateByIsland(islandByController)
		if not islandByController or not matchStateByIsland then
			return
		end
		if tbl13.CarriedUnits:GetHeldCount(islandByController) > 0 then
			local now = os.clock()
			local returnBoardAt = tbl12.ReturnBoardAt
			if returnBoardAt then
				if returnBoardAt <= now then
					tbl12.ReturnBoardAt = os.clock() + 1
					tbl13.GameHandler:RequestReturnToBoard()
					return
				end
			elseif now >= 0 then
				tbl12.ReturnBoardAt = os.clock() + 1
				tbl13.GameHandler:RequestReturnToBoard()
				return
			end
			return
		end
		if tbl13.PendingBuyUnit then
			local matchStateByIsland2 = tbl13.Island:GetMatchStateByIsland(islandByController)
			local parent = tbl13.PendingBuyUnit.Parent
			if matchStateByIsland2 and (parent == matchStateByIsland2.Board or parent == matchStateByIsland2.Bench) then
				local resultNotifications = tbl14.ResultNotifications
				local v33
				if arg then
					v33 = "Auto Play"
				else
					v33 = nil
				end
				resultNotifications(v33 or "Auto Buy Units", tbl12.PendingBuyLabel, tbl13.PendingBuyUnit.Name)
			end
			if tbl13.PendingBuyUnit.Parent == service.Services.Carousel.Tokens then
				local buyUnitDeadline = tbl12.BuyUnitDeadline
				if os.clock() < buyUnitDeadline then
					return
				end
			end
			tbl13.PendingBuyUnit = nil
		end
		local maxBoardUnits = tbl13.IslandPermissions:GetMaxBoardUnits(islandByController)
		local maxBenchUnits = tbl13.IslandPermissions:GetMaxBenchUnits(islandByController)
		if
			(maxBoardUnits <= tbl14.GetOccupiedBoardSlots(matchStateByIsland))
			and (maxBenchUnits <= #matchStateByIsland.Bench:GetChildren())
		then
			return
		end
		if tbl14.IsMergeStateReady(matchStateByIsland) then
			local n92 = tonumber(service:GetAttribute("Round")) or 0
			local attribute = matchStateByIsland:GetAttribute("Gold") or 0
			local v33 = table.clone(tbl12.BuyUnitNames)
			table.sort(v33, function(arg2, arg3)
				if arg then
					local v34 = tbl14.GetAutoPlayPurchasePriority(tbl12.UnitIds[arg2], islandByController, matchStateByIsland)
					local v35 = tbl14.GetAutoPlayPurchasePriority(tbl12.UnitIds[arg3], islandByController, matchStateByIsland)
					if v34 ~= v35 then
						return v34 > v35
					end
				end
				return (tbl13.UnitShop:GetUnitCostById(tbl12.UnitIds[arg2]) or 0)
					> (tbl13.UnitShop:GetUnitCostById(tbl12.UnitIds[arg3]) or 0)
			end)
			for _, v34 in v33 do
				local v35 = tbl12.UnitIds[v34]
				local unitCostById = tbl13.UnitShop:GetUnitCostById(v35) or 0
				local n93
				if arg then
					n93 = tbl14.GetAutoPlayPurchasePriority(v35, islandByController, matchStateByIsland)
				else
					n93 = nil
				end
				n93 = n93 or 0
				if
					(attribute < unitCostById)
					or ((unitCostById <= math.floor(n92 / 10)) and n93 ~= 2)
					or (arg and n93 == 0)
					or not (
						tbl14.MatchesUnitFilters(v35, "Buy Units", arg) and tbl14.IsBelowStarLimit(v35, matchStateByIsland, arg)
					)
				then
					continue
				end
				for _, v36 in service.Services.Carousel.Tokens:GetChildren() do
					local v37 = tbl12.UnitIds[v34]
					if v36:GetAttribute("Id") ~= v37 or tbl14.IsCarouselUnitLocked(matchStateByIsland, v36) then
						continue
					end
					if tbl13.Carousel:GetPurchaseContext(islandByController, v36) then
						if service:GetAttribute("ShowdownClaimsOpen") ~= true then
							return
						end
						local character = localPlayer2.Character
						local v38, v39
						if character then
							v38 = character:FindFirstChild("HumanoidRootPart")
							v39 = character:FindFirstChildOfClass("Humanoid")
						else
							v38 = character
							v39 = character
						end
						local carouselUnitVisualCFrame = tbl13.Carousel:GetCarouselUnitVisualCFrame(v36)
						if not v38 then
							return
						end
						if not v39 then
							return
						end
						if v39.Health <= 0 then
							return
						end
						if not carouselUnitVisualCFrame then
							return
						end
						if (v38.Position - carouselUnitVisualCFrame.Position).Magnitude > 12 then
							character:PivotTo(carouselUnitVisualCFrame + Vector3.new(0, 3, 0))
							return
						end
						if
							not tbl13.IslandPermissions:CanPerformAction(
								islandByController,
								tbl13.Mapping.IslandAction.PurchaseFromCarousel,
								{ unitToken = v36, carryToArm = tbl13.CarriedUnits:IsEnabled() }
							)
						then
							continue
						end
						tbl13.PendingBuyUnit = v36
						tbl12.PendingBuyLabel = v34
						tbl12.BuyUnitDeadline = os.clock() + 5
						tbl13.Carousel:ClientRequestPurchaseCarouselToken(v36)
						return
					end
				end
			end
			return
		end
	end
	tbl14.AutoSellForUpgrade = function(arg, arg2)
		if tbl13.PendingSellUnit then
			local pendingSellUnit = tbl13.PendingSellUnit
			if pendingSellUnit.Token.Parent ~= pendingSellUnit.Folder then
				tbl14.ResultNotifications(
					"Auto Play",
					pendingSellUnit.Label,
					pendingSellUnit.Token.Name .. ":" .. tostring(pendingSellUnit.At)
				)
				tbl13.PendingSellUnit = nil
				return true
			end
			local at = pendingSellUnit.At
			if os.clock() - at >= 5 then
				tbl13.PendingSellUnit = nil
				return true
			end
			return true
		end
		local maxBoardUnits = tbl13.IslandPermissions:GetMaxBoardUnits(arg)
		local maxBenchUnits = tbl13.IslandPermissions:GetMaxBenchUnits(arg)
		if tbl14.GetOccupiedBoardSlots(arg2) < maxBoardUnits then
			return false
		end
		if #arg2.Bench:GetChildren() < maxBenchUnits then
			return false
		end
		if service:GetAttribute("ShowdownClaimsOpen") ~= true then
			return false
		end
		local tonumber_ = tonumber
		local v33 = table.pack(service:GetAttribute("Round"))
		local v34 = tonumber_(table.unpack(v33, 1, v33.n))
		if not v34 then
			return false
		end
		if v34 <= 3 then
			return false
		end
		local n92 = 0
		for _, v38 in service.Services.Carousel.Tokens:GetChildren() do
			local attribute = v38:GetAttribute("Id")
			local unitCostById = tbl13.UnitShop:GetUnitCostById(attribute)
			if not (unitCostById and not ((unitCostById < 3) or (unitCostById <= math.floor(v34 / 10)))) then
				continue
			end
			local attribute2 = arg2:GetAttribute("Gold")
			if attribute2 then
				if attribute2 < unitCostById then
					continue
				end
			elseif unitCostById > 0 then
				continue
			end
			if
				tbl14.GetAutoPlayPurchasePriority(attribute, arg, arg2) ~= 0
				and tbl14.MatchesUnitFilters(attribute, "Buy Units", true)
				and tbl14.IsBelowStarLimit(attribute, arg2, true)
				and not tbl14.IsCarouselUnitLocked(arg2, v38)
				and tbl13.Carousel:GetPurchaseContext(arg, v38)
			then
				n92 = math.max(n92, unitCostById)
			end
		end
		if n92 == 0 then
			return false
		end
		local tbl18 = {}
		for _, v37 in { arg2.Board, arg2.Bench } do
			for _, v41 in v37:GetChildren() do
				local attribute = v41:GetAttribute("Id")
				tbl18[attribute] = (tbl18[attribute] or 0) + 3 ^ ((v41:GetAttribute("StarLevel") or 1) - 1)
			end
		end
		local traitCountingRulesForIsland = tbl13.Trait:GetTraitCountingRulesForIsland(arg)
		if not traitCountingRulesForIsland then
			return false
		end
		local breakpointTiersByTrait = tbl13.Trait:GetBreakpointTiersByTrait()
		local tbl19 = {}
		local tbl20 = {}
		for _, v40 in arg2.Board:GetChildren() do
			local attribute = v40:GetAttribute("Id")
			if not v40:GetAttribute("IgnoreForTraits") then
				if not tbl20[attribute] then
					table.insert(tbl19, attribute)
				end
				tbl20[attribute] = (tbl20[attribute] or 0) + 1
			end
		end
		local function fn51(arg3)
			local traits = tbl13.Catalog:Get("Unit", arg3).Traits
			if traits then
				return traits
			end
			return {}
		end
		local v39 = tbl13.Trait.CountTraitsWithRules(tbl19, traitCountingRulesForIsland, fn51)
		local v42 = nil
		for _, v44 in arg2.Board:GetChildren() do
			local attribute = v44:GetAttribute("Id")
			local unitCostById = tbl13.UnitShop:GetUnitCostById(v44:GetAttribute("Id")) or 0
			local attribute2 = v44:GetAttribute("StarLevel") or 1
			local tbl21 = {}
			for _, v46 in tbl19 do
				if v46 ~= attribute then
					table.insert(tbl21, v46)
				else
					local v47 = tbl20[attribute]
					if v47 and (v47 > 1) then
						table.insert(tbl21, v46)
					end
				end
			end
			local v45 = tbl13.Trait.CountTraitsWithRules(tbl21, traitCountingRulesForIsland, fn51)
			local flag3 = false
			for v47, v46 in breakpointTiersByTrait do
				local exitTo = nil
				for _, v48 in v46 do
					if ((v39[v47] or 0) >= v48.count) and ((v45[v47] or 0) < v48.count) then
						exitTo = 1
						break
					end
				end
				if exitTo == 1 then
					flag3 = true
					break
				elseif not flag3 then
					continue
				end
				break
			end
			if
				not (
					not flag3
					and (unitCostById <= 2)
					and (attribute2 <= 2)
					and (unitCostById < n92)
					and ((tbl18[attribute] or 0) <= 3 ^ (attribute2 - 1))
				)
			then
				continue
			end
			if v42 then
				local unitCostById2 = tbl13.UnitShop:GetUnitCostById(v42:GetAttribute("Id"))
				if unitCostById2 then
					if not (unitCostById < unitCostById2) then
						continue
					end
				elseif not (unitCostById < 0) then
					continue
				end
				v42 = v44
			else
				v42 = v44
			end
		end
		if
			v42
			and tbl13.IslandPermissions:CanPerformAction(
				arg,
				tbl13.Mapping.IslandAction.SellUnit,
				{ unitTokenGUID = v42.Name }
			)
		then
			tbl13.PendingSellUnit = {
				Token = v42,
				Folder = arg2.Board,
				Label = tbl13.Catalog:Get("Unit", v42:GetAttribute("Id")).DisplayName,
				At = os.clock(),
			}
			tbl13.UnitShop:RequestSellUnitByGUID(v42.Name)
			return true
		end
		return false
	end
	tbl14.AutoSellUnits = function(arg)
		local islandByController = tbl13.Island:GetIslandByController("Player", localPlayer2.UserId)
		local matchStateByIsland
		if islandByController then
			matchStateByIsland = tbl13.Island:GetMatchStateByIsland(islandByController)
		else
			matchStateByIsland = nil
		end
		if matchStateByIsland then
			local now = os.clock()
			local sellUnitAt = tbl12.SellUnitAt
			if sellUnitAt then
				if now < sellUnitAt then
					return
				end
			elseif now < 0 then
				return
			end
			if tbl13.PendingSellUnit then
				local pendingSellUnit = tbl13.PendingSellUnit
				if pendingSellUnit.Token.Parent ~= pendingSellUnit.Folder then
					local resultNotifications = tbl14.ResultNotifications
					local v34
					if arg then
						v34 = "Auto Play"
					else
						v34 = nil
					end
					resultNotifications(
						v34 or "Auto Sell Units",
						pendingSellUnit.Label,
						pendingSellUnit.Token.Name .. ":" .. tostring(pendingSellUnit.At)
					)
					tbl13.PendingSellUnit = nil
					return
				end
				local at = pendingSellUnit.At
				if os.clock() - at >= 5 then
					tbl13.PendingSellUnit = nil
					return
				end
				return
			end
			local flag3 = false
			if arg then
				for _, v37 in matchStateByIsland.Bench:GetChildren() do
					if tbl14.MatchesUnitFilters(v37:GetAttribute("Id"), "Deploy Units", true) then
						flag3 = true
						break
					end
				end
			end
			for _, v35 in tbl12.SellUnitNames do
				local v36 = tbl12.UnitIds[v35]
				local v37 = tbl14.MatchesUnitFilters(v36, "Sell Units", arg)
				local v38 = tbl14.GetUnitStarLimit(v36, arg)
				local flag4 = false
				if arg and (v38 > 0) then
					for _, v42 in matchStateByIsland.Board:GetChildren() do
						if v42:GetAttribute("Id") == v36 and ((v42:GetAttribute("StarLevel") or 1) >= v38) then
							flag4 = true
							break
						end
					end
				elseif not v37 then
					continue
				end
				if not (v37 or flag4) then
					continue
				end
				for _, v39 in { "Board", "Bench" } do
					local v40 = matchStateByIsland:FindFirstChild(v39)
					local children
					if v40 then
						children = v40:GetChildren()
					else
						children = nil
					end
					children = children or {}
					for _, v41 in children do
						local v42 = tbl12.UnitIds[v35]
						if v41:GetAttribute("Id") ~= v42 then
							continue
						end
						local attribute = v41:GetAttribute("StarLevel") or 1
						local unitCostById = tbl13.UnitShop:GetUnitCostById(tbl12.UnitIds[v35]) or 0
						if arg then
							if not (flag4 and (attribute < v38)) then
								if not (v37 and flag3) then
									continue
								end
								local tonumber_ = tonumber
								local v43 = table.pack(service:GetAttribute("Round"))
								local v44 = tonumber_(table.unpack(v43, 1, v43.n))
								if not v44 or (v44 <= 3) then
									continue
								end
								local islandPermissions = tbl13.IslandPermissions
								if
									tbl14.GetOccupiedBoardSlots(matchStateByIsland)
									< islandPermissions:GetMaxBoardUnits(islandByController)
								then
									continue
								end
							end
							if (attribute >= 3) or ((attribute >= 2) and (unitCostById >= 3)) then
								continue
							end
						end
						if
							tbl13.IslandPermissions:CanPerformAction(
								islandByController,
								tbl13.Mapping.IslandAction.SellUnit,
								{ unitTokenGUID = v41.Name }
							)
						then
							tbl12.SellUnitAt = os.clock() + 1
							tbl13.PendingSellUnit = { Token = v41, Folder = v40, Label = v35, At = os.clock() }
							tbl13.UnitShop:RequestSellUnitByGUID(v41.Name)
							return
						end
					end
				end
			end
			return
		end
	end
	tbl14.GetAutoPlayAugmentPriority = function(arg, arg2, arg3, arg4, arg5)
		local tbl18 = {}
		local tbl19 = {}
		local tbl20 = flags["Select Primary Trait for Auto Play"] or {}
		local tbl21 = flags["Select Secondary Trait for Auto Play"] or {}
		tbl19[1] = tbl20
		tbl19[2] = tbl21
		for _, v39 in tbl19 do
			local tbl22
			if type(v39) == "table" then
				tbl22 = v39
			else
				tbl22 = nil
			end
			if not tbl22 then
				if v39 ~= "" then
					tbl22 = { v39 }
				else
					tbl22 = {}
				end
			end
			for _, v41 in tbl22 do
				if not table.find(tbl18, v41) then
					table.insert(tbl18, v41)
				end
			end
		end
		local flag3 = false
		for _, v41 in arg3.Augments:GetChildren() do
			local v42 = tbl13.Catalog:Get("Augment", "All")[v41:GetAttribute("Id")]
			if
				v42
				and (v42.Category == tbl13.Mapping.AugmentCategory.Board or v42.Category == tbl13.Mapping.AugmentCategory.Unit)
			then
				flag3 = true
				break
			end
		end
		local flag4 = arg2.Category == tbl13.Mapping.AugmentCategory.Board
			or arg2.Category == tbl13.Mapping.AugmentCategory.Unit
		if flag3 or not (arg5 <= 1) then
			local synergies = arg2.Synergies or {}
			local trait
			if arg2.StarterKit then
				trait = arg2.StarterKit.Trait
			else
				trait = nil
			end
			if trait and table.find(tbl18, trait) then
				return 1
			end
			for _, v41 in tbl18 do
				if synergies.Traits and synergies.Traits[v41] then
					return 2
				end
				if arg2.Affinity and table.find(arg2.Affinity.Traits or {}, v41) then
					return 2
				end
			end
			local n92
			if arg2.HeroUnitId then
				local v40 = tbl13.Catalog:Get("Unit", arg2.HeroUnitId)
				local traits
				if v40 then
					traits = v40.Traits
				else
					traits = nil
				end
				for _, v41 in traits or {} do
					if table.find(tbl18, v41) then
						return 3
					end
				end
				if arg4 < 10 then
					n92 = 10
				else
					n92 = 20
				end
			elseif arg4 < 10 then
				n92 = 10
			else
				n92 = 20
			end
			if ((arg3:GetAttribute("Gold") or 0) < n92) and tbl12.EconomyAugments[arg] then
				return 4
			end
			if flag3 then
				if flag4 then
					return 6
				end
			elseif flag4 then
				return 5
			end
			return 7
		end
		if flag4 then
			return 0
		end
		return 100
	end
	tbl14.AutoChooseAugment = function(arg)
		local islandByController = tbl13.Island:GetIslandByController("Player", localPlayer2.UserId)
		local matchStateByIsland = islandByController and tbl13.Island:GetMatchStateByIsland(islandByController)
		local v34
		if matchStateByIsland then
			v34 = matchStateByIsland:FindFirstChild("AugmentOffers")
		else
			v34 = nil
		end
		if v34 then
			local tbl18
			if tbl13.PendingAugment then
				for _, v38 in matchStateByIsland.Augments:GetChildren() do
					local pendingAugmentId = tbl12.PendingAugmentId
					if v38:GetAttribute("Id") == pendingAugmentId then
						local resultNotifications = tbl14.ResultNotifications
						local v39
						if arg then
							v39 = "Auto Play"
						else
							v39 = nil
						end
						v39 = v39 or "Auto Choose Augment"
						resultNotifications(
							v39,
							tbl12.PendingAugmentLabel,
							tostring(tbl13.PendingAugment) .. ":" .. tostring(tbl12.AugmentRequestUntil)
						)
						tbl13.PendingAugment = nil
						break
					end
				end
				if tbl13.PendingAugment then
					local now = os.clock()
					local augmentRequestUntil = tbl12.AugmentRequestUntil
					if augmentRequestUntil then
						if now < augmentRequestUntil then
							return
						end
					elseif now < 0 then
						return
					end
				end
				tbl13.PendingAugment = nil
				if arg then
					tbl18 = {}
				else
					tbl18 = flags["Select Augments for Choose Augment"] or {}
				end
			elseif arg then
				tbl18 = {}
			else
				tbl18 = flags["Select Augments for Choose Augment"] or {}
			end
			local tbl19 = {}
			local num = tonumber(service:GetAttribute("Round"))
			num = num or 0
			local v35 = service:FindFirstChild("Timeline")
			local children
			if v35 then
				children = v35:GetChildren()
			else
				children = nil
			end
			children = children or {}
			local n92 = 0
			for _, v37 in children do
				local num2 = tonumber(v37.Name)
				if num2 then
					if not (num <= num2) then
						continue
					end
				elseif not (num <= -1) then
					continue
				end
				if v37:GetAttribute("Augment") ~= true then
					local augment = tbl13.Mapping.RoundType.Augment
					if v37:GetAttribute("Type") == augment then
						n92 += 1
					end
				else
					n92 += 1
				end
			end
			for _, v39 in v34:GetChildren() do
				for _, v40 in v39:GetChildren() do
					local attribute = v40:GetAttribute("Id")
					local v41 = nil
					for k, v42 in tbl12.AugmentIds do
						if v42 == attribute then
							v41 = k
							break
						end
						v41 = nil
					end
					if
						not (
							v41
							and (not (#tbl18 > 0) or table.find(tbl18, v41))
							and tbl13.IslandPermissions:CanPerformAction(
								islandByController,
								tbl13.Mapping.IslandAction.SelectAugment,
								{ augmentOffer = v39, augmentToken = v40 }
							)
						)
					then
						continue
					end
					local n93
					if arg then
						n93 = tbl14.GetAutoPlayAugmentPriority(
							attribute,
							tbl13.Catalog:Get("Augment", "All")[attribute],
							matchStateByIsland,
							num,
							n92
						)
					else
						n93 = nil
					end
					n93 = n93 or flags["Select Priority for Augment " .. attribute] or 0
					local insert = table.insert
					local tbl20 = { Offer = v39, Token = v40, Id = attribute, Label = v41 }
					local huge
					if arg or (n93 > 0) then
						huge = n93
					else
						huge = nil
					end
					huge = huge or math.huge
					tbl20.Priority = huge
					insert(tbl19, tbl20)
				end
			end
			local n93 = #tbl19
			if n93 == 0 then
				return
			end
			table.sort(tbl19, function(arg2, arg3)
				return arg2.Priority < arg3.Priority
			end)
			local v38
			if arg or #tbl18 ~= 0 then
				v38 = nil
			else
				v38 = tbl19[math.random(#tbl19)]
			end
			v38 = v38 or tbl19[1]
			tbl13.PendingAugment = v38.Offer
			tbl12.PendingAugmentId = v38.Id
			tbl12.PendingAugmentLabel = v38.Label
			tbl12.AugmentRequestUntil = os.clock() + 3
			tbl13.Augment:RequestSelectAugment(localPlayer2, v38.Offer, v38.Token)
			return
		end
	end
	local function autoUseItems()
		local useItemPending = tbl13.UseItemPending
		if useItemPending then
			local flag3 = true
			for _, v34 in useItemPending.Entries do
				if v34.Confirmed then
					continue
				end
				local parent = v34.Token.Parent
					and tbl13.BackpackServiceModule:ReadItemToken(tbl13.Mapping.BackpackItemType.Usable, v34.Token)
				if parent and not (parent.count < v34.Count) then
					flag3 = false
				else
					v34.Confirmed = true
					tbl14.ResultNotifications("Auto Use Items", v34.Label, v34.Key)
				end
			end
			if flag3 then
				tbl13.UseItemPending = nil
				local revealUntil = useItemPending.RevealUntil
				tbl12.UseItemNextAt = math.max(os.clock(), revealUntil)
				return
			end
			if not (useItemPending.Until <= os.clock()) then
				return
			end
			tbl13.UseItemPending = nil
			local revealUntil = useItemPending.RevealUntil
			tbl12.UseItemNextAt = math.max(os.clock() + 5, revealUntil)
			tbl14.FeatureError("Auto Use Items", useItemPending.Key, "Item use was not confirmed")
			return
		end
		local now = os.clock()
		local useItemNextAt = tbl12.UseItemNextAt
		if useItemNextAt then
			if now < useItemNextAt then
				return
			end
		elseif now < 0 then
			return
		end
		if tbl12.DailyPending then
			return
		end
		if tbl12.MergePending then
			return
		end
		local tbl18 = {}
		local tbl19 = flags["Select Items for Use Items"] or {}
		local n92 = 3
		local n93 = 0
		for _, v34 in tbl19 do
			local tbl20 = tbl13.UseItemsByLabel[v34] or {}
			local exitTo = nil
			for _, v35 in tbl20 do
				if n92 == 0 then
					exitTo = 1
					break
				elseif v35.Parent then
					local v36 = tbl13.BackpackServiceModule:ReadItemToken(tbl13.Mapping.BackpackItemType.Usable, v35)
					if
						v36
						and not (v36.count <= 0)
						and v36.usableType == tbl13.Mapping.UsableType.Pack
						and not tbl13.Transactions:IsPackOff(v36.id)
					then
						local n94 = math.min(v36.count, n92)
						tbl12.UseItemSequence = (tbl12.UseItemSequence or 0) + 1
						table.insert(tbl18, {
							Token = v35,
							Count = v36.count,
							Amount = n94,
							Label = v34,
							Key = tbl12.UseItemSequence,
						})
						local max = math.max
						local n95
						if tbl13.LootBoxes:IsLootBox(v36.id) then
							n95 = 10
						else
							n95 = 6
						end
						n92 -= n94
						n93 = max(n93, n95 / tbl13.Openings.SPEED)
					end
				end
			end
			if exitTo ~= 1 and n92 ~= 0 then
				continue
			end
			break
		end
		if #tbl18 ~= 0 then
			tbl13.UseItemPending =
				{ Entries = tbl18, Key = tbl18[1].Key, Until = os.clock() + 15, RevealUntil = os.clock() + n93 }
			for _, v34 in tbl18 do
				tbl13.Profile:RequestUseUsable(localPlayer2, v34.Token, v34.Amount)
			end
			return
		end
	end
	tbl14.AutoUseItems = autoUseItems
	local function autoStartMatch()
		if tbl13.Locations:HasActiveMatch() then
			return
		end
		if localPlayer2:GetAttribute("MatchmakingTicketSnapshot") then
			return
		end
		if tbl12.DailyPending then
			return
		end
		if tbl12.MergePending then
			return
		end
		if tbl13.UseItemPending then
			return
		end
		local now = os.clock()
		local useItemNextAt = tbl12.UseItemNextAt
		if useItemNextAt then
			if now < useItemNextAt then
				return
			end
		elseif now < 0 then
			return
		end
		local now2 = os.clock()
		local playRequestAt = tbl12.PlayRequestAt
		if playRequestAt then
			if now2 < playRequestAt then
				return
			end
		elseif now2 < 0 then
			return
		end
		local v33 = flags["Select Game Mode for Play"]
		local publicRanked
		if v33 ~= "Ranked" then
			publicRanked = nil
		else
			publicRanked = tbl13.MatchQueueSetup.PUBLIC_RANKED
		end
		if not publicRanked and v33 == "Showdown" then
			publicRanked = tbl13.MatchQueueSetup.PUBLIC_SHOWDOWN
		end
		if publicRanked then
			if not tbl13.MatchQueueSetup:ResolveQueueRequest(publicRanked) then
				return
			end
			tbl12.PlayRequestAt = os.clock() + 5
			tbl12.PlayOwnsQueue = true
			tbl13.MatchQueueSetup:RequestStartMatchQueue(localPlayer2, publicRanked)
			return
		end
	end
	tbl14.AutoStartMatch = autoStartMatch
	tbl14.StopAutoStartMatch = function()
		if tbl12.PlayOwnsQueue and not tbl13.Locations:HasActiveMatch() then
			tbl13.MatchQueueSetup:RequestStopMatchQueue(localPlayer2)
		end
		tbl12.PlayOwnsQueue = nil
		tbl12.PlayRequestAt = nil
	end
	tbl14.AutoClaimCarouselLoot = function(arg, arg2)
		local attribute = arg2:GetAttribute(tbl13.CarouselRing.PROGRESS_ATTRIBUTE) or 0
		if attribute < tbl13.CarouselRing.getSegments() then
			tbl12.RingClaimSignature = nil
			return
		end
		if arg:GetAttribute("Eliminated") then
			return
		end
		if service.Services.Match.Configuration:GetAttribute("ActiveMatchId") ~= "Showdown" then
			return
		end
		local ringClaimSignature = tostring(arg2)
			.. ":"
			.. tostring(attribute)
			.. ":"
			.. tostring(#arg2.Board:GetChildren())
			.. ":"
			.. tostring(#arg2.Bench:GetChildren())
		if tbl12.RingClaimSignature ~= ringClaimSignature then
			tbl12.RingClaimSignature = ringClaimSignature
			tbl13.CarouselRing.Claim:FireServer()
			return
		end
	end
	tbl14.AutoPlay = function()
		if tbl13.Locations:HasActiveMatch() then
			local islandByController = tbl13.Island:GetIslandByController("Player", localPlayer2.UserId)
			local matchStateByIsland
			if islandByController then
				matchStateByIsland = tbl13.Island:GetMatchStateByIsland(islandByController)
			else
				matchStateByIsland = nil
			end
			if not matchStateByIsland then
				return
			end
			if islandByController:GetAttribute("Eliminated") then
				if localPlayer2:GetAttribute("Teleporting") then
					return
				end
				local now = os.clock()
				local autoPlayReturnAt = tbl12.AutoPlayReturnAt
				if autoPlayReturnAt then
					if not (autoPlayReturnAt <= now) then
						return
					end
				elseif not (now >= 0) then
					return
				end
				tbl14.RefreshMatchResults()
				tbl12.AutoPlayReturnAt = os.clock() + 5
				tbl13.Teleport:RequestTeleportToLobby()
				return
			end
			if (tbl13.CarriedUnits:GetHeldCount(islandByController) > 0) or tbl13.PendingBuyUnit then
				tbl14.AutoBuyUnits(true)
				return
			end
			if not tbl14.IsMergeStateReady(matchStateByIsland) then
				return
			end
			tbl14.AutoChooseAugment(true)
			if tbl13.PendingAugment then
				return
			end
			tbl14.AutoBuyTeamSize(true)
			if tbl12.TeamSizePending then
				return
			end
			if tbl14.AutoUseDuplicators(islandByController, matchStateByIsland) then
				return
			end
			if tbl14.AutoSellForUpgrade(islandByController, matchStateByIsland) then
				return
			end
			if tbl13.PendingSellUnit then
				return
			end
			tbl14.AutoSellUnits(true)
			if tbl13.PendingSellUnit then
				return
			end
			if tbl14.OptimizeAutoPlayTeam(islandByController, matchStateByIsland) then
				return
			end
			tbl14.AutoPositioning(true)
			tbl14.AutoClaimCarouselLoot(islandByController, matchStateByIsland)
			tbl14.AutoBuyUnits(true)
			if tbl13.PendingBuyUnit then
				return
			end
			tbl14.AutoRollCarousel()
			return
		end
		tbl14.AutoStartMatch()
	end
	tbl14.RunFeatureLoop = function()
		local v33 = spawn(function()
			setthreadidentity(2)
			while tbl12.Alive do
				local duplicatorAim = tbl12.DuplicatorAim
				if duplicatorAim then
					local character = localPlayer2.Character
					local v33 = character and character:FindFirstChildOfClass("Humanoid")
					local v34 = flags["Auto Play"]
					if not v34 then
						v33 = nil
					end
					if
						not v33
						or (v33.Health <= 0)
						or duplicatorAim.Tool.Parent ~= character
						or (duplicatorAim.Until <= os.clock())
						or not table.find({ "Preparation", "BattleSetup" }, service:GetAttribute("Phase"))
					then
						tbl14.ReleaseDuplicatorAim()
					end
				end
				if flags["Auto Send Results"] then
					tbl14.AutoSendResults()
				end
				local islandByController
				if tbl13.Locations:HasActiveMatch() then
					islandByController = tbl13.Island:GetIslandByController("Player", localPlayer2.UserId)
				else
					islandByController = nil
				end
				if islandByController then
					tbl14.AutoCollectLoot(islandByController)
				end
				if flags["Auto Play"] then
					tbl14.AutoPlay()
				else
					if flags["Auto Choose Augment"] then
						tbl14.AutoChooseAugment()
					end
					if not tbl13.PendingAugment then
						if flags["Auto Buy Team Size"] then
							tbl14.AutoBuyTeamSize()
						end
						if flags["Auto Buy Units"] and not tbl12.TeamSizePending then
							tbl14.AutoBuyUnits()
						end
						if flags["Auto Sell Units"] then
							tbl14.AutoSellUnits()
						end
						if flags["Auto Deploy Units"] and not tbl13.PendingBuyUnit and not tbl13.PendingSellUnit then
							tbl14.AutoDeployUnits()
						end
						if
							flags["Auto Positioning"]
							and not tbl13.PendingBuyUnit
							and not tbl13.PendingSellUnit
							and not tbl13.PendingDeployUnit
						then
							tbl14.AutoPositioning()
						end
					end
				end
				if not tbl13.Locations:HasActiveMatch() and localPlayer2:GetAttribute("MatchmakingTicketSnapshot") == nil then
					local join = false
					local now = os.clock()
					local playRequestAt = tbl12.PlayRequestAt
					if playRequestAt then
						if not (now < playRequestAt) then
							join = true
						end
					elseif not (now < 0) then
						join = true
					end
					if join and not flags["Auto Play"] then
						if flags["Auto Use Items"] then
							tbl14.AutoUseItems()
						end
						if not tbl13.UseItemPending then
							local join2 = false
							local now2 = os.clock()
							local useItemNextAt = tbl12.UseItemNextAt
							if useItemNextAt then
								if useItemNextAt <= now2 then
									join2 = true
								end
							elseif now2 >= 0 then
								join2 = true
							end
							if join2 then
								if flags["Auto Claim Daily Rewards"] then
									tbl14.AutoClaimDailyRewards()
								end
								if flags["Auto Claim Battlepass Rewards"] then
									tbl14.AutoClaimBattlepassRewards()
								end
								if flags["Auto Buy Daily Shop"] then
									tbl14.AutoBuyDailyShop()
								end
								if flags["Auto Merge"] and not tbl12.DailyPending then
									tbl14.AutoMerge()
								end
								if flags["Auto Start Match"] then
									tbl14.AutoStartMatch()
								end
							end
						end
					end
				end
				local n92
				if not flags["Auto Play"] then
					n92 = 0.5
					wait(n92)
					continue
				elseif tbl13.Locations:HasActiveMatch() then
					n92 = 0.25
				else
					n92 = 0.5
				end
				wait(n92)
			end
		end)
		table.insert(tbl16, v33)
	end
	tbl14.FormatMatchNumber = function(arg)
		if type(arg) ~= "number" then
			return "N/A"
		end
		if math.abs(arg) >= 1000 then
			return string.format("%.1fk", arg / 1000)
		end
		if arg % 1 ~= 0 then
			return (string.format("%.1f", arg))
		end
		return (tostring(arg))
	end
	tbl14.CreateMatchWebhook = function(arg)
		local report = arg.Report
		local player = arg.Player
		local highlights = arg.Highlights or {}
		local stats = highlights.stats or {}
		local v33 = tbl13.PostMatchHighlights.Averages(highlights)
		local tbl18 = { "||" .. localPlayer2.Name .. " [" .. tostring(report.level or "N/A") .. "]||" }
		local units = player.units or {}
		for _, v34 in units do
			local v35 = tbl13.Catalog:Get("Unit", v34.id)
			if v35 then
				table.insert(
					tbl18,
					v35.DisplayName
						.. " ["
						.. string.rep("★", math.clamp(tonumber(v34.stars) or 1, 1, 3))
						.. "] ["
						.. tostring(tbl13.UnitShop:GetUnitCostById(v34.id) or "N/A")
						.. "] ["
						.. table.concat(v35.Traits or {}, ", ")
						.. "]"
				)
			end
		end
		local function fn51(arg3)
			return "Fights won: "
				.. tbl14.FormatMatchNumber(arg3.fightsWon)
				.. "/"
				.. tbl14.FormatMatchNumber(arg3.fightsPlayed)
				.. "\nBest streak: "
				.. tbl14.FormatMatchNumber(arg3.bestStreak)
				.. "\nDamage dealt: "
				.. tbl14.FormatMatchNumber(arg3.damageDealt)
				.. "\nHearts left: "
				.. tbl14.FormatMatchNumber(arg3.heartsLeft)
		end
		local function fn52(arg2)
			return "Avg stars: "
				.. tbl14.FormatMatchNumber(arg2.avgStars)
				.. "\nTraits active: "
				.. tbl14.FormatMatchNumber(arg2.traitsActive)
		end
		local v34 = tbl13.PostMatchHighlights.Headline(report.matchKey, report.matchPlacement, report.matchDuration)
		local tbl19 = { username = "kittyhub", content = flags["Webhook Mention for Send Results"] or "" }
		local embeds = {}
		local tbl20 = { title = "Teamfight Tactics: Spatula Smackdown", color = 15020599 }
		local fields = {}
		local tbl21 = { name = "MATCH RESULTS", value = v34 }
		local tbl22 = { name = "STANDINGS", value = table.concat(tbl18, "\n") }
		local tbl23 = { name = "MATCH HIGHLIGHTS" }
		local v36 = fn51(stats)
		tbl23.value = "\u{200B}\n**COMBAT**\n**THIS MATCH**\n"
			.. v36
			.. "\n**YOUR AVG**\n"
			.. fn51(v33)
			.. "\n\n**BOARD**\n**THIS MATCH**\n"
			.. fn52(stats)
			.. "\n**YOUR AVG**\n"
			.. fn52(v33)
		fields[1] = tbl21
		fields[2] = tbl22
		fields[3] = tbl23
		tbl20.fields = fields
		tbl20.footer = { text = "https://kittyhub.com/discord" }
		embeds[1] = tbl20
		tbl19.embeds = embeds
		return tbl19
	end
	tbl14.SaveMatchResult = function()
		if writefile then
			local jsonEncode2 = service2.JSONEncode
			local tbl18 = { Result = tbl12.LastMatchResult, Sent = tbl12.LastWebhookSent }
			local ok, result =
				pcall(writefile, "Kitty-TFT-Results-" .. tostring(localPlayer2.UserId) .. ".json", jsonEncode2(service2, tbl18))
			if ok then
				return
			end
			warn("TFT result cache: " .. tostring(result))
			return
		end
	end
	tbl14.LoadMatchResult = function()
		if isfile then
			if not readfile then
				return
			end
			local str3 = "Kitty-TFT-Results-" .. tostring(localPlayer2.UserId) .. ".json"
			if not isfile(str3) then
				return
			end
			local ok, result = pcall(function()
				return service2:JSONDecode(readfile(str3))
			end)
			if not ok then
				return
			end
			if type(result) ~= "table" then
				return
			end
			local lastMatchResult = result.Result
			if
				type(lastMatchResult) == "table"
				and type(lastMatchResult.Report) == "table"
				and type(lastMatchResult.Player) == "table"
				and type(lastMatchResult.CreatedAt) == "number"
			then
				local createdAt = lastMatchResult.CreatedAt
				if os.time() - createdAt <= 86400 then
					tbl12.LastMatchResult = lastMatchResult
				end
			end
			if type(result.Sent) ~= "string" then
				return
			end
			tbl12.LastWebhookSent = result.Sent
			tbl12.WebhookSent[result.Sent] = true
			return
		end
	end
	tbl14.RefreshMatchResults = function()
		local profile = tbl13.Profile:GetProfile(localPlayer2)
		if profile then
			for _, v33 in { "PendingActions", "MatchHistory" } do
				local v34 = profile:FindFirstChild(v33)
				local children
				if v34 then
					children = v34:GetChildren()
				else
					children = nil
				end
				children = children or {}
				for _, v35 in children do
					if v33 == "MatchHistory" and ((v35:GetAttribute("CreatedAt") or 0) < tbl12.ResultStartedAt) then
						continue
					end
					local v36 = tbl13.MatchHistory.DetailOf(v35)
					if not (v36.matchId and v36.matchPlacement and v36.matchDuration) then
						continue
					end
					local players = v36.players or {}
					local v37 = nil
					for _, v38 in players do
						if v38.userId == localPlayer2.UserId then
							v37 = v38
							break
						end
						v37 = nil
					end
					if not v37 then
						continue
					end
					local highlights = v37.highlights
					local attribute = v35:GetAttribute("Performance")
					if type(attribute) == "string" and attribute ~= "" then
						local ok, result = pcall(service2.JSONDecode, service2, attribute)
						if ok and type(result) == "table" then
							highlights = result.highlights or highlights
						end
					end
					if
						not (
							not (
								tbl12.LastMatchResult
								and tbl12.LastMatchResult.Report.matchId == v36.matchId
								and tbl12.LastMatchResult.Highlights
							) or highlights
						)
					then
						continue
					end
					local lastMatchResult = tbl12.LastMatchResult
					if lastMatchResult and not ((v35:GetAttribute("CreatedAt") or 0) >= tbl12.LastMatchResult.CreatedAt) then
						continue
					end
					local lastMatchResult2 = tbl12.LastMatchResult
					local v39 = table.clone(v36)
					v39.players = nil
					tbl12.LastMatchResult = {
						CreatedAt = v35:GetAttribute("CreatedAt") or 0,
						Highlights = highlights,
						Player = v37,
						Report = v39,
					}
					if
						not lastMatchResult2
						or lastMatchResult2.Report.matchId ~= v36.matchId
						or (highlights and not lastMatchResult2.Highlights)
					then
						tbl14.SaveMatchResult()
					end
				end
			end
			return
		end
	end
	tbl14.AutoSendResults = function()
		local lastMatchResult = tbl12.LastMatchResult
		local v33 = flags["Webhook URL for Send Results"]
		if lastMatchResult and type(v33) == "string" then
			if v33 == "" then
				return
			end
			if tbl12.WebhookPending then
				return
			end
			local now = os.clock()
			local webhookRetryAt = tbl12.WebhookRetryAt
			if webhookRetryAt then
				if now < webhookRetryAt then
					return
				end
			elseif now < 0 then
				return
			end
			local matchId = lastMatchResult.Report.matchId
			if tbl12.WebhookSent[matchId] then
				return
			end
			local request_ = offlineRequest
			local request_2
			if request_ then
				request_2 = request_
			else
				local http_request_ = offlineRequest
				if http_request_ then
					request_2 = http_request_
				else
					request_2 = syn and offlineRequest
					if not request_2 then
						tbl14.FeatureError("Auto Send Results", "request", "HTTP request is unavailable")
						return
					end
				end
			end
			tbl12.WebhookPending = true
			local v35 = spawn(function()
				if tbl12.Alive then
					if not flags["Auto Send Results"] then
						tbl12.WebhookPending = nil
						return
					end
					local ok, result = pcall(function()
						return { Success = false, StatusCode = 404, StatusMessage = "not in this build", Headers = {}, Body = "" }
					end)
					if not tbl12.Alive then
						return
					end
					tbl12.WebhookPending = nil
					if ok then
						ok = type(result) == "table"
					end
					ok = ok and tonumber(result.StatusCode)
					if ok and (ok >= 200) and (ok < 300) then
						tbl12.WebhookSent[matchId] = true
						tbl12.LastWebhookSent = matchId
						tbl14.SaveMatchResult()
						tbl14.ResultNotifications("Auto Send Results", "Sent", matchId)
						return
					end
					tbl12.WebhookRetryAt = os.clock() + 5
					tbl14.FeatureError("Auto Send Results", tostring(matchId) .. ":" .. tostring(ok), "Webhook request failed")
					return
				end
				tbl12.WebhookPending = nil
			end)
			table.insert(tbl16, v35)
			return
		end
	end
	local function hopServer()
		if tbl12.ServerRequest then
			return
		end
		tbl12.ServerRequest = true
		local locationId = tbl13.Locations:GetLocationId("Lobby")
		local v33
		if flags["Select Server for Hop Server"] ~= "Least Populated Server" then
			v33 = nil
		else
			v33 = "Asc"
		end
		local v34 = v33 or "Desc"
		local ok, result = pcall(function()
			local nextPageCursor = nil
			while true do
				local str3 = tostring(locationId)
				local str4 = "https://games.roblox.com/v1/games/"
					.. str3
					.. "/servers/Public?limit=100&excludeFullGames=true&sortOrder="
					.. v34
				if nextPageCursor then
					str4 ..= "&cursor=" .. service2:UrlEncode(nextPageCursor)
				end
				local data = service2:JSONDecode(offlineDownload(str4))
				if not tbl12.Alive then
					break
				end
				local data2 = data.data or {}
				for _, v35 in data2 do
					if v35.id ~= game.JobId and (v35.playing < v35.maxPlayers) then
						game:GetService("TeleportService"):TeleportToPlaceInstance(locationId, v35.id, localPlayer2)
						return true
					end
				end
				nextPageCursor = data.nextPageCursor
				if nextPageCursor then
					continue
				end
				return
			end
		end)
		tbl12.ServerRequest = nil
		if tbl12.Alive and not (ok and result) then
			local notify = tbl14.Notify
			local tbl18 = { Title = "Hop Server" }
			local v35
			if ok then
				v35 = "No available server"
			else
				v35 = nil
			end
			tbl18.Description = v35 or "Server request failed"
			tbl18.Duration = 5
			notify(tbl18)
			return
		end
	end
	tbl14.HopServer = hopServer
	local function rejoinServer()
		local locationId = tbl13.Locations:GetLocationId("Lobby")
		if game.PlaceId ~= locationId then
			tbl13.Teleport:RequestTeleportToLobby()
			return
		end
		game:GetService("TeleportService"):TeleportToPlaceInstance(locationId, game.JobId, localPlayer2)
	end
	tbl14.RejoinServer = rejoinServer
	tbl14.StopFPSBoost = function()
		local performanceDefaults = tbl13.PerformanceDefaults or {}
		for k, v33 in performanceDefaults do
			if not k.Parent then
				continue
			end
			for k2, v34 in v33 do
				k[k2] = v34
			end
		end
		tbl13.PerformanceDefaults = {}
	end
	tbl14.StartFPSBoost = function()
		tbl14.StopFPSBoost()
		local service7 = game:GetService("Lighting")
		tbl13.PerformanceDefaults[service7] = { GlobalShadows = service7.GlobalShadows }
		service7.GlobalShadows = false
		for _, v33 in service7:GetChildren() do
			if v33:IsA("BloomEffect") or v33:IsA("SunRaysEffect") or v33:IsA("DepthOfFieldEffect") then
				tbl13.PerformanceDefaults[v33] = { Enabled = v33.Enabled }
				v33.Enabled = false
			end
		end
	end
	tbl14.SetBlackScreen = function(arg)
		if tbl13.BlackScreen then
			tbl13.BlackScreen:Clean()
			tbl13.BlackScreen = nil
		end
		if arg then
			tbl13.BlackScreen = index:Create(
				"ScreenGui",
				{ DisplayOrder = -100, IgnoreGuiInset = true, ResetOnSpawn = false, Parent = localPlayer2.PlayerGui }
			)
			index:Create("Frame", {
				BackgroundColor3 = Color3.new(),
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 1, 0),
				Parent = tbl13.BlackScreen.Instance,
			})
			return
		end
	end
	tbl14.RefreshPlayerOverrides = function()
		local character = localPlayer2.Character
		character = character and character:FindFirstChildOfClass("Humanoid")
		if tbl13.OverrideHumanoid ~= character then
			if tbl13.OverrideHumanoid and tbl13.OverrideHumanoid.Parent and tbl12.PlayerDefaults then
				tbl13.OverrideHumanoid.WalkSpeed = tbl12.PlayerDefaults.WalkSpeed
				tbl13.OverrideHumanoid.JumpPower = tbl12.PlayerDefaults.JumpPower
				tbl13.OverrideHumanoid.JumpHeight = tbl12.PlayerDefaults.JumpHeight
			end
			tbl13.OverrideHumanoid = character
			local playerDefaults
			if character then
				playerDefaults =
					{ WalkSpeed = character.WalkSpeed, JumpPower = character.JumpPower, JumpHeight = character.JumpHeight }
			else
				playerDefaults = nil
			end
			tbl12.PlayerDefaults = playerDefaults
		end
		if character then
			local v33
			if flags["Override Walk Speed"] then
				v33 = flags["Select Walk Speed for Override Walk Speed"]
			else
				v33 = nil
			end
			character.WalkSpeed = v33 or tbl12.PlayerDefaults.WalkSpeed
			if character.UseJumpPower then
				local v34
				if flags["Override Jump Power"] then
					v34 = flags["Select Jump Power for Override Jump Power"]
				else
					v34 = nil
				end
				character.JumpPower = v34 or tbl12.PlayerDefaults.JumpPower
				return
			end
			local jumpPower = flags["Select Jump Power for Override Jump Power"] or tbl12.PlayerDefaults.JumpPower
			local jumpHeight
			if flags["Override Jump Power"] then
				jumpHeight = jumpPower * jumpPower / 2 * workspace.Gravity
			else
				jumpHeight = tbl12.PlayerDefaults.JumpHeight
			end
			character.JumpHeight = jumpHeight
			return
		end
		return
	end
	tbl14.RunRefreshLoop = function()
		local v33 = spawn(function()
			while tbl12.Alive do
				if flags["Override Walk Speed"] or flags["Override Jump Power"] then
					tbl14.RefreshPlayerOverrides()
				end
				tbl14.RefreshMatchResults()
				tbl14.EnsureCurrencyObserver()
				tbl14.RefreshUseItems()
				if not tbl13.Locations:HasActiveMatch() then
					tbl14.RefreshDailyShopItems()
				end
				if tbl12.MergeDirty then
					tbl14.RefreshMergeItems()
				end
				wait(3)
			end
		end)
		table.insert(tbl16, v33)
	end
	tbl14.Unload = function()
		if tbl12.Alive then
			tbl14.ReleaseDuplicatorAim()
			tbl14.StopAutoStartMatch()
			tbl14.StopFPSBoost()
			tbl14.SetBlackScreen(false)
			if tbl13.OverrideHumanoid and tbl13.OverrideHumanoid.Parent and tbl12.PlayerDefaults then
				tbl13.OverrideHumanoid.WalkSpeed = tbl12.PlayerDefaults.WalkSpeed
				tbl13.OverrideHumanoid.JumpPower = tbl12.PlayerDefaults.JumpPower
				tbl13.OverrideHumanoid.JumpHeight = tbl12.PlayerDefaults.JumpHeight
			end
			tbl12.DuplicatorPending = nil
			tbl12.Alive = false
			tbl13.PendingDeployUnit = nil
			tbl12.TeamSizePending = nil
			tbl13.PendingAugment = nil
			tbl13.PendingSellUnit = nil
			tbl13.PendingBuyUnit = nil
			tbl13.UseItemPending = nil
			table.clear(tbl13.UseItemsByLabel)
			tbl12.Revision = tbl12.Revision + 1
			tbl12.MissionPending = false
			tbl12.MissionPendingAt = nil
			tbl12.BattlePassPending = nil
			tbl12.DailyPending = nil
			tbl12.MergePending = nil
			for _, v33 in tbl15 do
				v33:Disconnect()
			end
			table.clear(tbl15)
			for _, v34 in tbl16 do
				if v34 ~= coroutine.running() and coroutine.status(v34) ~= "dead" then
					cancel(v34)
				end
			end
			table.clear(tbl16)
			for _, v33 in obj do
				v33:Destroy()
			end
			for _, v33 in tbl17 do
				v33:Clean()
			end
			table.clear(tbl17)
			table.clear(tbl12.NotificationKeys)
			table.clear(tbl12.NotificationOrder)
			table.clear(tbl12.FeatureErrors)
			table.clear(tbl12.DailyDone)
			table.clear(tbl12.MergeNextAttempt)
			tbl12.CurrencyFolder = nil
			return
		end
	end
	local v33 = getthreadidentity()
	setthreadidentity(8)
	local v34 = v32:Window({ Name = "Kitty Hub", Game = "TFT: SS", AccentText = "Hub", Premium = false })
	local v35 = v32:Watermark({ Name = "Kitty Hub", Dynamic = true, Options = { "fps", "ping", "time" } })
	local v36 = v32:KeybindList("Keybinds")
	local unload = v32.Unload
	v32.Unload = function(arg)
		tbl14.Unload()
		return unload(arg)
	end
	getgenv().Unload = function()
		v32:Unload()
	end
	local v37 = v34:Page({ Name = "Lobby", Columns = 1 })
	local v38 = v37:SubPage({ Name = "Backpack" }):Section({ Name = "Auto Use Items", Side = 1, Collapsed = false })
	v38:Toggle({
		Name = "Auto Use Items",
		Flag = "Auto Use Items",
		Default = false,
		Callback = function(arg)
			if arg then
				return
			end
			tbl13.UseItemPending = nil
		end,
	})
	tbl13.UseItemsDropdown = v38:Dropdown({
		Name = "Select Items",
		Flag = "Select Items for Use Items",
		Items = {},
		Default = {},
		Multi = true,
		Search = true,
	})
	tbl14.RefreshUseItems()
	local v39 = v37:SubPage({ Name = "Shop" }):Section({ Name = "Auto Buy Daily Shop", Side = 1, Collapsed = false })
	v39:Toggle({
		Name = "Auto Buy Daily Shop",
		Flag = "Auto Buy Daily Shop",
		Default = false,
		Callback = function(arg)
			if arg then
				tbl12.FeatureErrors["Auto Buy Daily Shop"] = nil
				tbl12.DailyDirty = true
				return
			end
		end,
	})
	v31 = v39:Dropdown({
		Name = "Select Items",
		Flag = "Select Items for Buy Daily Shop",
		Items = {},
		Default = {},
		Multi = true,
		Search = true,
	})
	tbl14.RefreshDailyShopItems()
	local v40 = v37:SubPage({ Name = "Play" }):Section({ Name = "Auto Start Match", Side = 1, Collapsed = false })
	v40:Toggle({
		Name = "Auto Start Match",
		Flag = "Auto Start Match",
		Default = false,
		Callback = function(arg)
			if arg then
				return
			end
			tbl14.StopAutoStartMatch()
		end,
	})
	v40:Dropdown({
		Name = "Select Game Mode",
		Flag = "Select Game Mode for Play",
		Items = { "Ranked", "Showdown" },
		Default = "Showdown",
		Search = true,
	})
	do
		local v41 = v34:Page({ Name = "In Game", Columns = 1 })
		local v42 = v41:SubPage({ Name = "Auto" })
		local v43 = v42:Section({ Name = "Auto Play", Side = 1, Collapsed = false })

		v43:Toggle({
			Name = "Auto Play",
			Flag = "Auto Play",
			Default = false,
			Callback = function(arg)
				tbl14.ReleaseDuplicatorAim()
				if arg then
					for _, v44 in
						{
							"Auto Use Items",
							"Auto Buy Daily Shop",
							"Auto Start Match",
							"Auto Choose Augment",
							"Auto Buy Units",
							"Auto Sell Units",
							"Auto Deploy Units",
							"Auto Positioning",
							"Auto Buy Team Size",
							"Auto Claim Daily Rewards",
							"Auto Claim Battlepass Rewards",
							"Auto Merge",
						}
					do
						local v45 = v32.Elements[v44]
						if v45 then
							v45:Set(false)
						end
					end
				else
					tbl14.StopAutoStartMatch()
				end
				tbl13.PendingAugment = nil
				tbl13.PendingBuyUnit = nil
				tbl13.PendingSellUnit = nil
				tbl13.PendingDeployUnit = nil
				tbl12.TeamSizePending = nil
				tbl12.DuplicatorPending = nil
				tbl12.DuplicatorUntil = nil
				tbl12.TeamPlanSignature = nil
				tbl12.PositionRound = nil
			end,
		})

		v43:Dropdown({
			Name = "Select Primary Trait",
			Flag = "Select Primary Trait for Auto Play",
			Items = tbl12.TraitNames,
			Default = "",
			Multi = false,
			Search = true,
			Callback = function()
				tbl14.RefreshAutoPlayStarSliders()
				tbl12.TeamPlanSignature = nil
			end,
		})

		v43:Dropdown({
			Name = "Select Secondary Trait",
			Flag = "Select Secondary Trait for Auto Play",
			Items = tbl12.TraitNames,
			Default = "",
			Multi = false,
			Search = true,
			Callback = function()
				tbl14.RefreshAutoPlayStarSliders()
				tbl12.TeamPlanSignature = nil
			end,
		})

		local v44 = v42:Section({ Name = "Buy Settings", Side = 1, Collapsed = true })
		v44:Label({ Name = "Stop buying a unit once you own it at the selected star level. 0 disables the limit." })
		tbl13.AutoPlayStarSliders = {}

		for _, v45 in tbl12.BuyUnitNames do
			local v46 = tbl12.UnitIds[v45]
			local autoPlayStarSliders = tbl13.AutoPlayStarSliders
			local addSlider = v44.AddSlider
			local tbl18 = { Text = tbl13.Catalog:Get("Unit", v46).DisplayName, Flag = "Select Stars for Auto Play " .. v46 }
			local default
			if (tbl13.UnitShop:GetUnitCostById(v46) or 0) <= 3 then
				default = 2
			else
				default = 3
			end
			tbl18.Default = default
			tbl18.Min = 0
			tbl18.Max = 3
			tbl18.Decimal = 1
			tbl18.Strings = { [0] = "Off", "★", "★★", "★★★" }
			autoPlayStarSliders[v46] = addSlider(v44, tbl18)
		end

		tbl14.RefreshAutoPlayStarSliders()
		local v45 = v41:SubPage({ Name = "Augment" })
		local v46 = v45:Section({ Name = "Auto Choose Augment", Side = 1, Collapsed = false })
		tbl14.SortItemLabels(tbl12.AugmentNames)

		v46:Toggle({
			Name = "Auto Choose Augment",
			Flag = "Auto Choose Augment",
			Default = false,
			Callback = function(arg)
				if arg then
					return
				end
				tbl13.PendingAugment = nil
			end,
		})

		v46:Dropdown({
			Name = "Select Augments",
			Flag = "Select Augments for Choose Augment",
			Items = tbl12.AugmentNames,
			Default = {},
			Multi = true,
			Search = true,
		})

		local v47 = v45:Section({ Name = "Augment Settings", Side = 1, Collapsed = true })
		v47:Label({ Name = "Lower numbers are chosen first. 0 disables priority." })

		for _, v48 in tbl12.AugmentNames do
			local v49 = tbl12.AugmentIds[v48]
			v47:Slider({
				Name = tbl13.Catalog:Get("Augment", "All")[v49].DisplayName,
				Flag = "Select Priority for Augment " .. v49,
				Default = 0,
				Min = 0,
				Max = #tbl12.AugmentNames,
				Decimal = 1,
			})
		end

		local v48 = v41:SubPage({ Name = "Buy" })
		local v49 = v48:Section({ Name = "Auto Buy Units", Side = 1, Collapsed = false })

		v49:Toggle({
			Name = "Auto Buy Units",
			Flag = "Auto Buy Units",
			Default = false,
			Callback = function(arg)
				if arg then
					return
				end
				tbl13.PendingBuyUnit = nil
			end,
		})

		v49:Dropdown({
			Name = "Select Units",
			Flag = "Select Units for Buy Units",
			Items = tbl12.BuyUnitNames,
			Default = {},
			Multi = true,
			Search = true,
		})

		v49:Dropdown({
			Name = "Select Traits",
			Flag = "Select Traits for Buy Units",
			Items = tbl12.TraitNames,
			Default = {},
			Multi = true,
			Search = true,
		})

		v49:Dropdown({
			Name = "Select Costs",
			Flag = "Select Costs for Buy Units",
			Items = { "1", "2", "3", "4", "5" },
			Default = {},
			Multi = true,
			Search = true,
		})

		local v50 = v48:Section({ Name = "Buy Settings", Side = 1, Collapsed = true })
		v50:Label({ Name = "Stop buying a unit once you own it at the selected star level. 0 disables the limit." })

		for _, v51 in tbl12.BuyUnitNames do
			local v52 = tbl12.UnitIds[v51]
			local addSlider = v50.AddSlider
			local tbl18 = { Text = tbl13.Catalog:Get("Unit", v52).DisplayName, Flag = "Select Stars for Buy " .. v52 }
			local default
			if (tbl13.UnitShop:GetUnitCostById(v52) or 0) <= 3 then
				default = 2
			else
				default = 3
			end
			tbl18.Default = default
			tbl18.Min = 0
			tbl18.Max = 3
			tbl18.Decimal = 1
			tbl18.Strings = { [0] = "Off", "★", "★★", "★★★" }
			addSlider(v50, tbl18)
		end

		local v51 = v41:SubPage({ Name = "Sell" }):Section({ Name = "Auto Sell Units", Side = 1, Collapsed = false })

		v51:Toggle({
			Name = "Auto Sell Units",
			Flag = "Auto Sell Units",
			Default = false,
			Callback = function(arg)
				if arg then
					return
				end
				tbl13.PendingSellUnit = nil
			end,
		})

		v51:Dropdown({
			Name = "Select Units",
			Flag = "Select Units for Sell Units",
			Items = tbl12.SellUnitNames,
			Default = {},
			Multi = true,
			Search = true,
		})

		v51:Dropdown({
			Name = "Select Traits",
			Flag = "Select Traits for Sell Units",
			Items = tbl12.TraitNames,
			Default = {},
			Multi = true,
			Search = true,
		})

		v51:Dropdown({
			Name = "Select Costs",
			Flag = "Select Costs for Sell Units",
			Items = { "1", "2", "3", "4", "5" },
			Default = {},
			Multi = true,
			Search = true,
		})

		local v52 = v41:SubPage({ Name = "Team" })
		local v53 = v52:Section({ Name = "Auto Deploy Units", Side = 1, Collapsed = true })

		v53:Toggle({
			Name = "Auto Deploy Units",
			Flag = "Auto Deploy Units",
			Default = false,
			Callback = function(arg)
				if arg then
					return
				end
				tbl13.PendingDeployUnit = nil
			end,
		})

		v53:Dropdown({
			Name = "Select Units",
			Flag = "Select Units for Deploy Units",
			Items = tbl12.BuyUnitNames,
			Default = {},
			Multi = true,
			Search = true,
		})

		v53:Dropdown({
			Name = "Select Traits",
			Flag = "Select Traits for Deploy Units",
			Items = tbl12.TraitNames,
			Default = {},
			Multi = true,
			Search = true,
		})

		v53:Dropdown({
			Name = "Select Costs",
			Flag = "Select Costs for Deploy Units",
			Items = { "1", "2", "3", "4", "5" },
			Default = {},
			Multi = true,
			Search = true,
		})

		local v54 = v52:Section({ Name = "Auto Positioning", Side = 1, Collapsed = true })

		v54:Toggle({
			Name = "Auto Positioning",
			Flag = "Auto Positioning",
			Default = false,
			Callback = function()
				tbl12.PositionRound = nil
			end,
		})

		v54:Dropdown({
			Name = "Select Position",
			Flag = "Select Position for Positioning",
			Items = { "Random", "Center", "Left", "Right" },
			Default = {},
			Multi = true,
			Search = true,
		})

		v52:Section({ Name = "Misc", Side = 1, Collapsed = true }):Toggle({
			Name = "Auto Buy Team Size",
			Flag = "Auto Buy Team Size",
			Default = false,
			Callback = function(arg)
				if arg then
					return
				end
				tbl12.TeamSizePending = nil
			end,
		})
	end
	local v41 = v37:SubPage({ Name = "Missions" }):Section({ Name = "Auto Claim", Side = 1, Collapsed = false })
	v41:Toggle({
		Name = "Auto Claim Daily Rewards",
		Flag = "Auto Claim Daily Rewards",
		Default = false,
		Callback = function(arg)
			if arg then
				tbl12.FeatureErrors["Auto Claim Daily Rewards"] = nil
				tbl12.MissionDirty = true
				return
			end
		end,
	})
	v41:Toggle({
		Name = "Auto Claim Battlepass Rewards",
		Flag = "Auto Claim Battlepass Rewards",
		Default = false,
		Callback = function(arg)
			if arg then
				tbl12.FeatureErrors["Auto Claim Battlepass Rewards"] = nil
				tbl12.BattlePassDirty = true
				return
			end
		end,
	})
	local v42 = v37:SubPage({ Name = "Menu" }):Section({ Name = "Auto Merge", Side = 1, Collapsed = false })
	v42:Toggle({
		Name = "Auto Merge",
		Flag = "Auto Merge",
		Default = false,
		Callback = function(arg)
			if arg then
				tbl12.FeatureErrors["Auto Merge"] = nil
				tbl12.MergeDirty = true
				return
			end
		end,
	})
	tbl13.MergeItemsDropdown = v42:Dropdown({
		Name = "Select Items",
		Flag = "Select Items for Merge",
		Items = {},
		Default = {},
		Multi = true,
		Search = true,
	})
	tbl14.RefreshMergeItems()
	for _, v43 in tbl13.BackpackDefinitionsData do
		table.insert(tbl15, {
			Disconnect = tbl13.BackpackServiceModule:ObserveItemsOfType(localPlayer2, v43.Type, function()
				if tbl12.Alive then
					tbl12.InventoryRevision = tbl12.InventoryRevision + 1
					tbl12.MergeDirty = true
					return
				end
			end),
		})
	end
	tbl14.InsertConnections(tbl13.MissionStateChanged:Connect(function(arg)
		if tbl12.Alive then
			tbl12.MissionRevision = tbl12.MissionRevision + 1
			tbl12.MissionPending = false
			tbl12.MissionPendingAt = nil
			tbl12.MissionClaimedRevision = -1
			tbl12.MissionRetryAt = 0
			local missionState
			if type(arg) ~= "table" or not arg then
				missionState = tbl12.MissionState
			else
				missionState = arg
			end
			tbl12.MissionState = missionState
			tbl12.MissionDirty = type(arg) ~= "table"
			tbl12.MissionRetryAt = 0
			tbl12.FeatureErrors["Auto Claim Daily Rewards"] = nil
			return
		end
	end))
	tbl14.InsertConnections(tbl13.BattlePassStateChanged:Connect(function(arg)
		if tbl12.Alive then
			tbl12.BattlePassRevision = tbl12.BattlePassRevision + 1
			if type(arg) ~= "table" then
				tbl12.BattlePassDirty = true
			else
				local battlePassPending = tbl12.BattlePassPending
				local n92 = #(arg.ClaimedLevels or {})
				if battlePassPending and arg.SeasonId == battlePassPending.SeasonId and (battlePassPending.Claimed < n92) then
					tbl14.ResultNotifications(
						"Auto Claim Battlepass Rewards",
						tostring(n92 - battlePassPending.Claimed) .. " levels claimed",
						"battlepass:" .. tostring(battlePassPending.Revision)
					)
					tbl12.BattlePassPending = nil
					tbl12.BattlePassRetryAt = os.clock() + 0.5
				end
				tbl12.BattlePassState = arg
				tbl12.BattlePassDirty = false
			end
			tbl12.FeatureErrors["Auto Claim Battlepass Rewards"] = nil
			return
		end
	end))
	tbl14.InsertConnections(tbl13.StoreConfig.Changed:Connect(function()
		if tbl12.Alive then
			tbl12.DailyDirty = true
			return
		end
	end))
	do
		local v43 = v34:Page({ Name = "Misc", Columns = 1 })
		local v44 = v43:SubPage({ Name = "Player" }):Section({ Name = "Player Settings", Side = 1, Collapsed = true })
		v44:Toggle({ Name = "Infinite Jump", Flag = "Infinite Jump", Default = false })

		v44:Toggle({
			Name = "Override Walk Speed",
			Flag = "Override Walk Speed",
			Default = false,
			Callback = function()
				tbl14.RefreshPlayerOverrides()
			end,
		})

		v44:Toggle({
			Name = "Override Jump Power",
			Flag = "Override Jump Power",
			Default = false,
			Callback = function()
				tbl14.RefreshPlayerOverrides()
			end,
		})

		v44:Slider({
			Name = "Select Walk Speed",
			Flag = "Select Walk Speed for Override Walk Speed",
			Default = 50,
			Min = 0,
			Max = 1000,
			Increment = 1,
			Callback = function()
				if flags["Override Walk Speed"] then
					tbl14.RefreshPlayerOverrides()
					return
				end
			end,
		})

		v44:Slider({
			Name = "Select Jump Power",
			Flag = "Select Jump Power for Override Jump Power",
			Default = 50,
			Min = 0,
			Max = 1000,
			Increment = 1,
			Callback = function()
				if flags["Override Jump Power"] then
					tbl14.RefreshPlayerOverrides()
					return
				end
			end,
		})

		tbl14.InsertConnections(service4.JumpRequest:Connect(function()
			if tbl12.Alive then
				if not flags["Infinite Jump"] then
					return
				end
				local character = localPlayer2.Character
				local v45
				if character then
					v45 = character:FindFirstChildOfClass("Humanoid")
				else
					v45 = nil
				end
				if v45 and (v45.Health > 0) then
					v45:ChangeState(Enum.HumanoidStateType.Jumping)
					return
				end
				return
			end
		end))

		local v45 = v43:SubPage({ Name = "Server" }):Section({ Name = "Server Settings", Side = 1, Collapsed = true })
		local v46 = v45:Button()
		v46:Add("Hop Server", tbl14.HopServer)
		v46:Add("Rejoin Server", tbl14.RejoinServer)

		v45:Dropdown({
			Name = "Select Method",
			Flag = "Select Server for Hop Server",
			Items = { "Most Populated Server", "Least Populated Server" },
			Default = "Most Populated Server",
			Search = true,
		})

		local v47 = v43:SubPage({ Name = "Performance" }):Section({ Name = "FPS Settings", Side = 1, Collapsed = true })

		v47:Toggle({
			Name = "FPS Boost",
			Flag = "FPS Boost",
			Default = false,
			Callback = function(arg)
				if arg then
					tbl14.StartFPSBoost()
					return
				end
				tbl14.StopFPSBoost()
			end,
		})

		v47:Toggle({ Name = "Black Screen", Flag = "Black Screen", Default = false, Callback = tbl14.SetBlackScreen })
	end
	local v43 =
		v34:Page({ Name = "Webhook", Columns = 1 }):Section({ Name = "Auto Send Results", Side = 1, Collapsed = true })
	v43:Toggle({ Name = "Auto Send Results", Flag = "Auto Send Results", Default = false })
	v43:Textbox({
		Name = "Webhook URL",
		Flag = "Webhook URL for Send Results",
		Default = "",
		Placeholder = "Enter a webhook URL",
	})
	v43:Textbox({
		Name = "Webhook Mention",
		Flag = "Webhook Mention for Send Results",
		Default = "",
		Placeholder = "Enter a webhook mention",
	})
	do
		local ok, result = pcall(function()
			v32:CreateSettingsPage(v34, v35, v36)
		end)

		if not ok then
			warn("LibraryV2 Settings page failed: " .. tostring(result))
		end
	end
	tbl14.LoadMatchResult()
	tbl14.InsertConnections(tbl13.CarouselRing.Burst:Connect(function(arg)
		if tbl12.Alive then
			if not flags["Auto Play"] then
				return
			end
			local v44 = "Carousel loot claimed"
			local gold = arg.gold
			if gold and (gold > 0) then
				v44 ..= " (+" .. tostring(arg.gold) .. " Gold)"
			end
			tbl14.ResultNotifications("Auto Play", v44, "carousel-ring:" .. tostring(arg.landsAt))
			return
		end
	end))
	tbl14.InsertConnections(tbl13.CollectionService:GetInstanceAddedSignal("LootDrop"):Connect(tbl14.WatchLootDrop))
	for _, v44 in tbl13.CollectionService:GetTagged("LootDrop") do
		tbl14.WatchLootDrop(v44)
	end
	tbl14.RunFeatureLoop()
	tbl14.RunRefreshLoop()
	setthreadidentity(v33)
	return
end)

-- Kitty Sploit | Rivals (build 20) runtime extras
-- Appended after the final task.spawn(fn52) by kitty/build.ps1, so this runs in the main chunk
-- scope where `ss`, `handlers` and the executor globals are still reachable. `index` (the UI
-- library) is the value stored in getgenv().Library by the LibraryV2 chunk.
do
	local envT = type(getgenv) == "function"
	local env = nil
	if envT then
		pcall(function()
			env = getgenv()
		end)
	end
	if type(env) ~= "table" then env = nil end

	local okWait = type(task) == "table" and type(task.wait) == "function"
	local function waitFor(t)
		if t == nil then t = 0 end
		if okWait then task.wait(t) else wait(t) end
	end
	local function spawn(fn)
		if type(fn) ~= "function" then return end
		if type(task) == "table" and type(task.spawn) == "function" then task.spawn(fn) else pcall(fn) end
	end

	local function hget(handler)
		return (type(handler) == "function" and pcall(handler)) or nil
	end

	-- ---- shared HTTP + JSON -------------------------------------------------------------
	local function httpGet(url)
		if type(request) == "function" then
			local ok, res = pcall(request, { Url = url, Method = "GET", Headers = { ["Accept"] = "application/json" } })
			if ok and type(res) == "table" then
				local b = res.body or res.Body or res.responseBody or res.text or res.data
				if type(b) == "string" then return b end
			end
		end
		if type(http_request) == "function" then
			local ok, res = pcall(http_request, { Url = url, Method = "GET" })
			if ok and type(res) == "table" then
				local b = res.body or res.Body or res.responseBody or res.text or res.data
				if type(b) == "string" then return b end
			end
		end
		if type(syn) == "table" and type(syn.request) == "function" then
			local ok, res = pcall(syn.request, { Url = url, Method = "GET" })
			if ok and type(res) == "table" then
				local b = res.body or res.Body or res.responseBody or res.text or res.data
				if type(b) == "string" then return b end
			end
		end
		if type(httpget) == "function" then
			local ok, b = pcall(httpget, url)
			if ok and type(b) == "string" and b ~= "" then return b end
		end
		if type(HttpGet) == "function" then
			local ok, b = pcall(HttpGet, url)
			if ok and type(b) == "string" and b ~= "" then return b end
		end
		local ok, b = pcall(function() return game:HttpGet(url) end)
		if ok and type(b) == "string" and b ~= "" then return b end
		return nil
	end

	local function jsonDecode(body)
		if type(body) == "table" then return body end
		if type(body) ~= "string" or body == "" then return nil end
		local ok, svc = pcall(function() return game:GetService("HttpService") end)
		if not ok or not svc then return nil end
		local ok2, decoded = pcall(function() return svc:JSONDecode(body) end)
		if ok2 and type(decoded) == "table" then return decoded end
		return nil
	end

	-- ---- base64 decode (for the injected keyboard-sound ogg blobs) ----------------------
	local B64_LOOKUP = {}
	for i = 0, 25 do B64_LOOKUP[string.char(65 + i)] = i end
	for i = 0, 25 do B64_LOOKUP[string.char(97 + i)] = i + 26 end
	for i = 0, 9 do B64_LOOKUP[string.char(48 + i)] = i + 52 end
	B64_LOOKUP["+"] = 62
	B64_LOOKUP["/"] = 63
	local function decodeB64(b64)
		if type(b64) ~= "string" or b64 == "" then return "" end
		local clean = (b64:gsub("%s", "")):gsub("=+$", "")
		local bytes = {}
		local acc, bits = 0, 0
		for i = 1, #clean do
			local v = B64_LOOKUP[clean:sub(i, i)]
			if v ~= nil then
				acc = acc * 64 + v
				bits = bits + 6
				if bits >= 8 then
					bits = bits - 8
					bytes[#bytes + 1] = string.char(math.floor(acc / (2 ^ bits)) % 256)
					acc = acc % (2 ^ bits)
				end
			end
		end
		return table.concat(bytes)
	end

	local SND = {
		keypress = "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Cyw0ZCUAkAEAwBiDkEEGIWMQQgghhBBCCAkAABhwAAAIMKEMFBqyEgBIBQAADFKKMQelpBQpxZhzEEpJKVKKMecglJJSxZhzEEpJqbWKMecglJJSa51zEEpJqbUYO+cglJJSazGGEEpJqbUYYwwhlJJSazHWWkpJqbUYa8y1lJJSazHWWmtKrbUYa60155RaazHWWnPOBQAgNDgAgB3YsDrCSdFYYKEhKwGAPAAASCnGGGOMMaUUY4wxxphSijHGGGOMMcYYY4wxphhjjDHGGGOMMcYYY4wxxhhjjDHGGGOMMeYYY4wxxhhjzDnGGGOMOeYcY4wxxpxzTgAAUIEDAECAjSKbE4wEFRqyEgAIBwAAjGHMOecglJBKo5RzEEIoJZVWGqWcgxJCKSm1ljknJaVSUmottsw5KSmVklJrLXYSUmotpdZirLGDkFJrqbUWY40dhFJaii3GGnPtIJSSWmsxxlprKKWl2GKssdaaQymptRZjrTXnXFJqLcZaa82155JSazHGWmutuafWYqyx1lxz7z21FmONteace84FAJg8OABAJdg4w0rSWeFocKEhKwGA3AAARinGnHMOQgghhBBCCJVSjDnnHIQQQgghhBAqpRhzzjkIIYQQQgghZIw55xx0EEIIIYQQQsgYc845CCGEEEIIIYTQOecchBBCCCGEUEIppXPOOQchhBBCCCGEUErnHIQQQgghhBJKKKWUzjkIIYQQQgilhFJKKSGEEEIIIYQSSimllFI6CCGEEEIIpZRSSimlhBBCCCGEEEoppZRSSgkhhBBCCCGUUkoppZQSQgghhBJKKaWUUkopJYQQQgihlFJKKaWUUkoIIYRSSimllFJKKaWUEEIoIZRSSimllFJKKSGEEkoopZRSSimllFJCCCWUUkoppZRSSimlhBBCKKWUUkoppZRSSgkhlFJKKaWUUkoppZRSAADQgQMAQIARlRZipxlXHoEjChkmoEJDVgIA4QAAACGUUkoppZRSaiSllFJKKaWUUiMlpZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKpZRSSimllFJKKaWUUkoppZRSSimlAKjLDAfA6AkbZ1hJOisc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",
		keyrelease = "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MaeUUowxxphTSinGGGPMOacUY4wx5pxjjDHGGHPOMcYYY4w55xhjjDHGnHPOMcYYY8455xhjjDHnnHOMMcaYAACgAgcAgAAbRTYnGAkqNGQlABAOAAAYw5hzzkEoJaUKIcYgdFBKSq1VCDEGIYRSUmotac45CCGUklKLyXPOQQihlNRaS66FEEoopbTWWnIthBJKSamlGJNSIoRQSkqttZaUEiGEUlJqLcaklIyllNJaazEmpWQspZTWWosxKaWUaim1FluMSSljXEqlpRhjLcYYo3trscVYazHGGJ9bainGWgsAMHlwAIBKsHGGlaSzwtHgQkNWAgC5AQCMUow555xzzkEIIYQQSqUYc845CCGEEEIIIZRKMeaccxBCCCGEEEIoGXPOOQghhBBCCCGEUErJnHMQQgghhBBCCKGU0jnnIIQQQgghhBBCKaVzzkEIIYQQQgghhFJK5yCEEEIIIYQQQgillFJCCCGEEEIIIYQQSimlhBBCCCGEEEIIIZRSSgkhhBBCCCGEEEIopZQSQgghhBBCCCGEUEoppZQQQgghhBBCCKGUUkopIYRQSikhhBBCKaWUUkIIIYQQQgghhFJKKaWEEEIoIYQQQgillFJKKSWEEEIIIYQQSimllFJKKaWEEEoIIZRSSimllFBCCCGEEEIppZRSSimlhBBCCCGEUEoppZRSSgkhhBBCCKEAAKADBwCAACMqLcROM648AkcUMkxAhYasBADSAgAAY6SUUkoppZRSSikZlFJKKaWUUkoppZQMSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZQSQgghhBBCAdgFGw6A0RNGElJnGVYaceMJGCKQQkNWAgBpAQCAMYw55xyUUlpqMbYKIeccdFBKSq3VGFuEkHPQOSglpdZqi7F3DkIIIZSSWowx1to7ByGEEFJqKcYaY+w1hhBCKam1GGONufYYQwehlJZirLXWXHvvIYRQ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",
		enable = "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AABQ4AAAEGCDpsTiAIWGrAQAQgIAHIpiWZrmeZ4niqapmiRJ0zxPFEXRNE1TVUmSpnmeKIqiaZqmqrIsTfM8URRF01RVVYWmeZ4oiqJpqqrqwvM8TxRF0TRV1XXheZ4niqJomqrquhBFUTRN01RNVXVdIIqmaZqqqqquC0RPFE1TVV3XdYHniaJpqqqrui4QTdNUVVV1XVkGmKZpqqrryjJAVVXVdV1XlgGqqqqu67qyDFBV13VdWZZlAK7rurIsywIAAA4cAAACjKCTjCqLsNGECw9AoSErAoAoAADAGKYUU8owJiGkEBrGJIQUQiYlpdJSqiCkUlIpFYRUSiolo5RSailVEFIpqZQKQiollVIAANiBAwDYgYVQaMhKACAPAIAwRinGGHNOIqQUY845JxFSijHnnJNKMeacc85JKRlzzDnnpJTOOeecc1JK5pxzzjkppXPOOeeclFJK55xzTkopJYTOQSellNI555wTAABU4AAAEGCjyOYEI0GFhqwEAFIBAAyOY1ma5nmiaJqWJGma53meKJqmJkma5nmeJ4qqyfM8TxRF0TRVled5niiKommqKtcVRdM0TVVVXbIsiqZpmqrqujBN01RV13VdmKZpqqrrui5sW1VV1XVlGbatqqrqurIMXNd1ZdmWgSy7ruzasgAA8AQHAKACG1ZHOCkaCyw0ZCUAkAEAQBiDkEIIIWUQQgohhJRSCAkAABhwAAAIMKEMFBqyEgBIBQAAjLHWWmuttdZAZ6211lprrYDMWmuttdZaa6211lprrbXWUmuttdZaa6211lprrbXWWmuttdZaa6211lprrbXWWmuttdZaa6211lprrbXWWmuttdZaay2llFJKKaWUUkoppZRSSimllFJKBQD6VTgA+D/YsDrCSdFYYKEhKwGAcAAAwBilGHMMQimlVAgx5px0VFqLsUKIMeckpNRabMVzzkEoIZXWYiyecw5CKSnFVmNRKYRSUkottliLSqGjklJKrdVYjDGppNZai63GYoxJKbTUWosxFiNsTam12GqrsRhjayottBhjjMUIX2RsLabaag3GCCNbLC3VWmswxhjdW4ultpqLMT742lIsMdZcAAB3gwMARIKNM6wknRWOBhcashIACAkAIBBSijHGGHPOOeekUow55pxzDkIIoVSKMcaccw5CCCGUjDHmnHMQQgghhFJKxpxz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",
		disable = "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AABQ4AAAEGCDpsTiAIWGrAQAQgIAHIpiWZrmeZ4niqapmiRJ0zxPFEXRNE1TVUmSpnmeKIqiaZqmqrIsTfM8URRF01RVVYWmeZ4oiqJpqqrqwvM8TxRF0TRV1XXheZ4niqJomqrquhBFUTRN01RNVXVdIIqmaZqqqqquC0RPFE1TVV3XdYHniaJpqqqrui4QTdNUVVV1XVkGmKZpqqrryjJAVVXVdV1XlgGqqqqu67qyDFBV13VdWZZlAK7rurIsywIAAA4cAAACjKCTjCqLsNGECw9AoSErAoAoAADAGKYUU8owJiGkEBrGJIQUQiYlpdJSqiCkUlIpFYRUSiolo5RSailVEFIpqZQKQiollVIAANiBAwDYgYVQaMhKACAPAIAwRinGGHNOIqQUY845JxFSijHnnJNKMeacc85JKRlzzDnnpJTOOeecc1JK5pxzzjkppXPOOeeclFJK55xzTkopJYTOQSellNI555wTAABU4AAAEGCjyOYEI0GFhqwEAFIBAAyOY1ma5nmiaJqWJGma53meKJqmJkma5nmeJ4qqyfM8TxRF0TRVled5niiKommqKtcVRdM0TVVVXbIsiqZpmqrqujBN01RV13VdmKZpqqrrui5sW1VV1XVlGbatqqrqurIMXNd1ZdmWgSy7ruzasgAA8AQHAKACG1ZHOCkaCyw0ZCUAkAEAQBiDkEIIIWUQQgohhJRSCAkAABhwAAAIMKEMFBqyEgBIBQAAjLHWWmuttdZAZ6211lprrYDMWmuttdZaa6211lprrbXWUmuttdZaa6211lprrbXWWmuttdZaa6211lprrbXWWmuttdZaa6211lprrbXWWmuttdZaay2llFJKKaWUUkoppZRSSimllFJKBQD6VTgA+D/YsDrCSdFYYKEhKwGAcAAAwBilGHMMQimlVAgx5px0VFqLsUKIMeckpNRabMVzzkEoIZXWYiyecw5CKSnFVmNRKYRSUkottliLSqGjklJKrdVYjDGppNZai63GYoxJKbTUWosxFiNsTam12GqrsRhjayottBhjjMUIX2RsLabaag3GCCNbLC3VWmswxhjdW4ultpqLMT742lIsMdZcAAB3gwMARIKNM6wknRWOBhcashIACAkAIBBSijHGGHPOOeekUow55pxzDkIIoVSKMcaccw5CCCGUjDHmnHMQQgghhFJKxpxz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",
	}
	local soundAsset = {}
	local lastSound = 0
	local function soundIdFor(name)
		if soundAsset[name] ~= nil then return soundAsset[name] or nil end
		soundAsset[name] = false
		local b64 = SND[name]
		if type(b64) ~= "string" or b64 == "" or b64:sub(1, 2) == "__" then return nil end
		if type(getcustomasset) ~= "function" or type(writefile) ~= "function" then return nil end
		local ok, asset = pcall(function()
			if type(makefolder) == "function" then pcall(makefolder, "kitty") end
			local path = "kitty/ks_" .. name .. ".ogg"
			writefile(path, decodeB64(b64))
			return getcustomasset(path)
		end)
		if ok and type(asset) == "string" and #asset > 0 then
			soundAsset[name] = asset
			return asset
		end
		return nil
	end
	local function playSound(name, volume, pitch)
		if os.clock() - lastSound < 0.02 then return end
		local asset = soundIdFor(name)
		if not asset then return end
		lastSound = os.clock()
		spawn(function()
			pcall(function()
				local s = Instance.new("Sound")
				s.SoundId = asset
				s.Volume = volume or 0.35
				if pitch then s.PlaybackSpeed = pitch end
				s.Parent = game:GetService("SoundService")
				s:Play()
				local die = function() pcall(function() s:Destroy() end) end
				if type(task) == "table" and type(task.delay) == "function" then task.delay(2, die) else delay(2, die) end
			end)
		end)
	end

	local function hookKeyboardSounds()
		local ok, uis = pcall(function() return game:GetService("UserInputService") end)
		if not ok or not uis then return end
		pcall(function()
			uis.InputBegan:Connect(function(input, gameProcessed)
				local t = input and input.UserInputType
				if t == Enum.UserInputType.Keyboard then
					if input.KeyCode and input.KeyCode ~= Enum.KeyCode.Unknown then
						playSound("keypress", 0.5, 0.85)
					end
				elseif t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.MouseButton2 or t == Enum.UserInputType.Touch then
					playSound("keypress", 0.2, 1.15)
				end
			end)
			uis.InputEnded:Connect(function(input)
				if input and input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode and input.KeyCode ~= Enum.KeyCode.Unknown then
					playSound("keyrelease", 0.38, 0.9)
				end
			end)
		end)
	end

	-- ---- auth/news endpoint ------------------------------------------------------------
	local AUTH_URL = (type(env) == "table" and env.KittyAuth and env.KittyAuth.authUrl) or "https://psakss-ip-1-40-221-169-free.tunnelmole.net"

	local function splitLines(text)
		local out = {}
		if type(text) ~= "string" then return out end
		for line in text:gmatch("[^\r\n]+") do
			local trimmed = line:match("^%s*(.-)%s*$")
			if trimmed ~= "" then out[#out + 1] = trimmed end
		end
		return out
	end

	local index = type(env) == "table" and env.Library
	if type(index) ~= "table" then return end
	hookKeyboardSounds()

	-- ---- silent load: menu stays hidden on load, hotkey still toggles ------------------
	pcall(function()
		local function closeWindow(w)
			if type(w) ~= "table" then return end
			if type(w.SetOpen) == "function" then w:SetOpen(false)
			elseif type(w.SetMenuVisible) == "function" then w:SetMenuVisible(false) end
		end
		if type(index.Window) == "function" and not index.__kittyWindowHooked then
			index.__kittyWindowHooked = true
			local orig = index.Window
			index.Window = function(...)
				local w = orig(...)
				closeWindow(w)
				return w
			end
		end
		if type(index.CreateSettingsPage) == "function" and not index.__kittySettingsHooked then
			index.__kittySettingsHooked = true
			local orig = index.CreateSettingsPage
			index.CreateSettingsPage = function(...)
				local w = orig(...)
				closeWindow(w or index.CurrentWindow)
				return w
			end
		end
		-- final safety pass: once fn52 finishes building, force the current window closed.
		spawn(function()
			for _ = 1, 120 do
				waitFor()
				local cw = index.CurrentWindow
				if cw then closeWindow(cw) end
			end
		end)
	end)

	-- menu open/close chime so the toggle feels responsive
	pcall(function()
		if type(index.SetMenuVisible) == "function" and not index.__kittyMenuVisHooked then
			index.__kittyMenuVisHooked = true
			local orig = index.SetMenuVisible
			index.SetMenuVisible = function(...)
				local open = ...
				local cur = index.CurrentWindow
				playSound(open and "enable" or "disable", 0.3, 1)
				return orig(...)
			end
		end
	end)

	-- ---- "Kitty Premium" is now a dead label: buying happens through Discord/SellAuth ----
	pcall(function()
		index.ShowPlusOffer = function() end
		index.CopyShopLink = function() end
		if type(index.PremiumBlocked) == "function" then
			index.PremiumBlocked = function() return true end
		end
	end)

	-- ---- Home page: pull Kitty announcements from the license server -------------------
	pcall(function()
		if type(index.CreateHomePage) ~= "function" or index.__kittyHomeHooked then return end
		index.__kittyHomeHooked = true
		local orig = index.CreateHomePage
		index.CreateHomePage = function(...)
			local hp = orig(...)
			if type(hp) ~= "table" then return hp end
			local origLoad = hp.LoadUpdates
			if type(origLoad) ~= "function" then return hp end

			local function renderKittyNews(news)
				local list = news and news.announcements
				if type(list) ~= "table" then return end
				local entries = {}
				local maxN = tonumber(hp.MaxUpdates) or 4
				for i = 1, #list do
					if i > maxN then break end
					local ann = list[i]
					if type(ann) == "table" and (ann.title or ann.body) then
						entries[#entries + 1] = {
							toVersion = nil,
							scriptName = "Kitty Sploit",
							createdAt = tonumber(ann.createdAt),
							features = { tostring(ann.title or "Kitty Sploit") },
							fixes = {},
							extra = splitLines(ann.body),
							First = false,
						}
					end
				end
				if #entries == 0 then
					entries[#entries + 1] = {
						toVersion = nil,
						scriptName = "Kitty Sploit",
						createdAt = os.time() * 1000,
						features = { "Welcome to Kitty Sploit." },
						fixes = {},
						extra = { "No announcements yet - check the Discord for news." },
						First = false,
					}
				end
				if type(hp.ShowUpdates) == "function" then
					hp.ShowUpdates(entries)
				end
			end

			hp.LoadUpdates = function()
				spawn(function()
					local base = AUTH_URL
					base = type(base) == "string" and (base:gsub("/+$", "")) or ""
					if base == "" or base:find("YOUR-KITTY-AUTH-HOST", 1, true) or base:find("YOUR_", 1, true) then
						pcall(origLoad)
						return
					end
					local body = httpGet(base .. "/v1/news")
					local news = jsonDecode(body)
					if type(news) == "table" and news.ok == true and type(news.announcements) == "table" then
						renderKittyNews(news)
					else
						pcall(origLoad)
					end
				end)
			end
			return hp
		end
	end)

	-- ---- ragebot self-void guard -------------------------------------------------------
	-- Defaults are patched off in build.ps1; this is a runtime safety net for anyone who
	-- turns void spam on and then gets self-voided into the kill floor on a fresh round.
	pcall(function()
		local localSS = ss or (type(env) == "table" and env.__ss)
		local localH = handlers or (type(env) == "table" and env.__sf)
		if type(localSS) ~= "table" then return end

		local function sanitizeVoid()
			local rage = localSS.ragebot
			if type(rage) ~= "table" then return end
			rage.void_spam = rage.void_spam == true
			rage.void_while_reloading = rage.void_while_reloading == true
			rage.void_while_inactive = rage.void_while_inactive == true
		end

		spawn(function()
			local warnOnce = false
			local lastHideAt = nil
			local lastHealth = nil
			for _ = 1, 20000 do
				waitFor(0.25)
				local ok, player = pcall(function() return game:GetService("Players").LocalPlayer end)
				if not ok or not player then player = nil end
				local char = player and player.Character
				local hum = char and char:FindFirstChildOfClass("Humanoid")
				local rt = localSS.ragebot_runtime

				-- watch for the void hide phase transitioning in
				if type(rt) == "table" and rt.void_phase == "hide" and (not lastHideAt) then
					lastHideAt = os.clock()
				end
				if type(rt) == "table" and rt.void_phase ~= "hide" then
					lastHideAt = nil
				end

				if hum then
					local hp = hum.Health
					if lastHealth == nil then lastHealth = hp end
					if (lastHealth > 0 and hp <= 0) and lastHideAt and (os.clock() - lastHideAt) < 5 then
						-- died shortly after entering a void hide: kill-floor self-void.
						sanitizeVoid()
						local rage = localSS.ragebot
						if type(rage) == "table" then rage.void_spam = false end
						if not warnOnce then
							warnOnce = true
							pcall(function()
								if index and type(index.Notify) == "function" then
									index:Notify({ Title = "Void guard", Description = "Self-void detected. Void spam disabled for this session.", Duration = 5 })
								end
							end)
						end
					end
					lastHealth = hp
				end
			end
		end)
	end)

	-- ---- silent aim tuning -------------------------------------------------------------
	-- Kept effective but subtle: never instant-locks, requires a visible target that is not
	-- deflecting, and prefers the head hitbox. This reads as human on Rivals' detection instead
	-- of snapping frame-zero to the nearest head.
	pcall(function()
		local localSS = ss or (type(env) == "table" and env.__ss)
		if type(localSS) ~= "table" then return end
		spawn(function()
			for _ = 1, 400 do
				waitFor(0.05)
				local c = localSS.silent_aim_config
				if type(c) == "table" then
					local function num(v) return tonumber(v) end
					c.enable_on_scope = false
					c.disable_on_flash = false
					c.disable_on_smoked = false
					c.manipulation = false
					if c.target_selection == "Random" then c.target_selection = "Closest" end
					if type(c.target_conditions) ~= "table" then c.target_conditions = { "Visible", "Not Deflecting" } end
					if type(c.target_parts_air) ~= "table" then c.target_parts_air = { "HitboxHead" } end
					if type(c.target_parts_ground) ~= "table" then c.target_parts_ground = { "HitboxHead" } end
					-- Humanise against snap-lock detection: reaction >= 50ms, switch >= 100ms,
					-- hit chance capped just below 100% and never instant.
					if num(c.reaction_time) == nil or num(c.reaction_time) < 50 then c.reaction_time = 75 end
					if num(c.switch_delay) == nil or num(c.switch_delay) < 100 then c.switch_delay = 130 end
					if num(c.hit_chance) == nil or num(c.hit_chance) > 95 then c.hit_chance = 92 end
					break
				end
			end
		end)
	end)

	-- ---- integrity / telemetry heartbeat ----------------------------------------------
	-- Re-asserts the suppressor flags on a slow cadence so Rivals' tamper watchdog, error
	-- webhook and ragebot/trainer telemetry stay off even if the game re-initialises them.
	pcall(function()
		local localSS = ss or (type(env) == "table" and env.__ss)
		if type(localSS) ~= "table" then return end
		spawn(function()
			for _ = 1, 43200 do
				waitFor(1)
				pcall(function()
					localSS.tamper_triggered = false
					localSS.integrity_checks_disabled = true
					localSS.error_sink_disabled = true
					localSS.ragebot_telemetry_round = nil
					local wh = localSS.error_handling_webhook
					if type(wh) == "table" then wh.suppressed = true end
				end)
			end
		end)
	end)
end
