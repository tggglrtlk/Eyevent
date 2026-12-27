-- EYEVENT: загрузчик. Запуск одной строкой, вместо NAME твой ник на GitHub:
-- loadstring(game:HttpGet("https://raw.githubusercontent.com/NAME/Eyevent/main/run.lua"))("NAME")
-- Картинки (14 МБ) качаются один раз. Новая версия - это только код, около 2 МБ
local who = ...
local VERSION, CODE = "19.3", 2464946
local PICTURES, HEAVY = "a284fddb", 14719877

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

local SITE = "https://raw.githubusercontent.com/" .. who .. "/Eyevent/main/"
local DIR = "Eyevent"
local MAIN, PICS = DIR .. "/main_" .. VERSION .. ".lua", DIR .. "/pictures_" .. PICTURES .. ".lua"
local files = type(readfile) == "function" and type(writefile) == "function" and type(isfile) == "function"
local assets = files and (type(getcustomasset) == "function" or type(getsynasset) == "function")
-- файл пришёл целиком: размер похож и на месте последняя строка
local function good(src, size, tail)
	return type(src) == "string" and #src > size * 0.97 and src:sub(-300):find(tail, 1, true) ~= nil
end
local function get(name, size, tail)
	local url = SITE .. name
	for try = 1, 3 do
		local ok, body = pcall(function()
			return game:HttpGet(url)
		end)
		if ok and good(body, size, tail) then
			return body
		end
		local ask = type(request) == "function" and request or type(http_request) == "function" and http_request
		if ask then
			local fine, back = pcall(ask, {Url = url, Method = "GET"})
			if fine and type(back) == "table" and good(back.Body, size, tail) then
				return back.Body
			end
		end
		task.wait(try)
	end
	return nil
end
local function read(file)
	local ok, saved = pcall(function()
		return isfile(file) and readfile(file) or nil
	end)
	return ok and saved or nil
end
-- убрать из папки старое: match - какие файлы
local function clean(dir, match)
	if type(listfiles) == "function" and type(delfile) == "function" then
		pcall(function()
			for _, f in ipairs(listfiles(dir)) do
				if f:match(match) then
					pcall(delfile, f)
				end
			end
		end)
	end
end
local function save(file, src)
	pcall(function()
		if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(DIR) then
			makefolder(DIR)
		end
		writefile(file, src)
	end)
end

-- 1. код
local src = files and read(MAIN) or nil
if not good(src, CODE, "AV.loadConfigs") then
	show(say("Eyevent: загружаю версию ", "Eyevent: loading version ") .. VERSION .. say(", 2 МБ...", ", 2 MB..."))
	task.wait(0.1)
	src = get("Eyevent.lua?v=" .. VERSION, CODE, "AV.loadConfigs")
	if not src then
		return finish(say("Не скачалось. Проверь интернет и запусти ещё раз", "Download failed. Check your internet and run it again"))
	end
	if files then
		clean(DIR, "main_[%d%.]+%.lua$")
		save(MAIN, src)
	end
end

-- 2. картинки: один раз. Без них скрипт тоже работает, просто проще выглядит
local END = "EYEVENT PICTURES END"
if assets then
	local have = false
	pcall(function()
		have = isfile(PICS)
	end)
	if not have then
		show(say("Eyevent: первая загрузка картинок, 14 МБ. Это один раз, подожди...", "Eyevent: downloading pictures, 14 MB. Only once, please wait..."))
		task.wait(0.1)
		local body = get("pictures.lua?v=" .. PICTURES, HEAVY, END)
		if body then
			clean(DIR, "pictures_%w+%.lua$")
			clean(DIR .. "/cache", "p18_[%w_]+%.%w+$") -- картинки обновились, прежние распакованные не нужны
			save(PICS, body)
		else
			show(say("Картинки докачаю в следующий раз", "Pictures will be downloaded next time"))
			task.wait(1.5)
		end
	end
end
local g = type(getgenv) == "function" and getgenv() or _G
g.EyeventPictures = function()
	local body = read(PICS)
	if not good(body, HEAVY, END) then
		return nil
	end
	local fn = loadstring(body, "=EyeventPictures")
	return fn and fn() or nil
end
g.EYEVENT_LINE = ('loadstring(game:HttpGet("%srun.lua"))("%s")'):format(SITE, who)

-- 3. запуск
show(say("Eyevent: запускаю...", "Eyevent: starting..."))
task.wait()
local run, err = loadstring(src, "=Eyevent")
if not run then
	return finish(say("Скрипт не запустился: ", "The script did not start: ") .. tostring(err):sub(1, 120))
end
finish()
return run()
