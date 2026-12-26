-- EYEVENT: загрузчик. Запуск одной строкой, вместо NAME твой ник на GitHub:
-- loadstring(game:HttpGet("https://raw.githubusercontent.com/NAME/Eyevent/main/run.lua"))("NAME")
-- Сам скрипт большой, поэтому качается один раз и лежит в папке Eyevent. Новая версия скачается сама.
local who = ...
local VERSION, SIZE = "19.1", 15963634

who = type(who) == "string" and who:match("^[%w%-]+$") or nil
local old = false -- английский текст, если Roblox не на русском
pcall(function()
	local id = game:GetService("LocalizationService").RobloxLocaleId:lower()
	old = not (id:find("ru") or id:find("uk"))
end)
local function say(ru, en)
	return old and en or ru
end

-- маленькая надпись внизу экрана, пока идёт загрузка
local gui, line
pcall(function()
	local home = type(gethui) == "function" and gethui() or game:GetService("CoreGui")
	gui = Instance.new("ScreenGui")
	gui.Name, gui.IgnoreGuiInset, gui.ResetOnSpawn, gui.DisplayOrder = "EyeventLoader", true, false, 1000
	line = Instance.new("TextLabel")
	line.AnchorPoint, line.Position, line.Size = Vector2.new(0.5, 1), UDim2.new(0.5, 0, 1, -46), UDim2.new(0, 330, 0, 38)
	line.BackgroundColor3, line.BackgroundTransparency, line.BorderSizePixel = Color3.fromRGB(12, 14, 24), 0.15, 0
	line.TextColor3, line.TextSize, line.Font, line.TextWrapped = Color3.fromRGB(236, 240, 255), 15, Enum.Font.GothamMedium, true
	line.Text = "Eyevent"
	local round = Instance.new("UICorner")
	round.CornerRadius, round.Parent = UDim.new(0, 12), line
	line.Parent, gui.Parent = gui, home
end)
local function show(str)
	if line then
		line.Text = str
	end
end
local function finish(str)
	if str then
		show(str)
		warn("Eyevent: " .. str)
	end
	if gui then
		task.delay(str and 9 or 0, function()
			gui:Destroy()
		end)
	end
end

if not who then
	return finish(say("В строке запуска не указан ник GitHub", "GitHub name is missing in the launch line"))
end

local DIR, FILE = "Eyevent", "Eyevent/main_" .. VERSION .. ".lua"
local files = type(readfile) == "function" and type(writefile) == "function" and type(isfile) == "function"
local function good(src)
	-- файл пришёл целиком: размер похож и на месте последняя строка
	return type(src) == "string" and #src > SIZE * 0.97 and src:sub(-300):find("AV.loadConfigs", 1, true) ~= nil
end
local function get(url)
	local ok, body = pcall(function()
		return game:HttpGet(url)
	end)
	if ok and good(body) then
		return body
	end
	local ask = type(request) == "function" and request or type(http_request) == "function" and http_request
	if ask then
		local fine, back = pcall(ask, {Url = url, Method = "GET"})
		if fine and type(back) == "table" and good(back.Body) then
			return back.Body
		end
	end
	return nil
end

local src
if files then
	local ok, saved = pcall(function()
		return isfile(FILE) and readfile(FILE) or nil
	end)
	src = ok and good(saved) and saved or nil
end
if not src then
	show(say("Eyevent: первая загрузка, около 16 МБ. Подожди...", "Eyevent: first download, about 16 MB. Please wait..."))
	task.wait(0.1)
	for try = 1, 3 do
		src = get("https://raw.githubusercontent.com/" .. who .. "/Eyevent/main/Eyevent.lua?v=" .. VERSION)
		if src then
			break
		end
		task.wait(try)
	end
	if not src then
		return finish(say("Не скачалось. Проверь интернет и запусти ещё раз", "Download failed. Check your internet and run it again"))
	end
	if files then
		pcall(function()
			if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(DIR) then
				makefolder(DIR)
			end
			-- прошлые версии больше не нужны
			if type(listfiles) == "function" and type(delfile) == "function" then
				for _, f in ipairs(listfiles(DIR)) do
					if f:match("main_[%d%.]+%.lua$") then
						delfile(f)
					end
				end
			end
			writefile(FILE, src)
		end)
	end
end
show(say("Eyevent: запускаю...", "Eyevent: starting..."))
task.wait()
local run, err = loadstring(src, "=Eyevent")
if not run then
	return finish(say("Скрипт не запустился: ", "The script did not start: ") .. tostring(err):sub(1, 120))
end
finish()
return run()
