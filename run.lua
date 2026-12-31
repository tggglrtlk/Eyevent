-- EYEVENT: загрузчик. Запуск одной строкой, вместо NAME твой ник на GitHub:
-- loadstring(game:HttpGet("https://raw.githubusercontent.com/NAME/Eyevent/main/run.lua"))("NAME")
-- Картинки и заставка (21 МБ) качаются один раз. Новая версия - это обычно только код, около 2 МБ
local who = ...
local VERSION, CODE = "21.5", 2449826
local BIG = {
	{file = "pictures", hash = "50a188a9", size = 15787479, get = "EyeventPictures", ru = "картинки, 15 МБ", en = "pictures, 15 MB"},
	{file = "movie", hash = "6caad9ae", size = 6336102, get = "EyeventMovie", ru = "заставка, 6 МБ", en = "intro, 6 MB"},
	{file = "extra", hash = "76213a0c", size = 9106404, get = "EyeventExtra", ru = "объёмные эффекты, 5 МБ", en = "effects, 5 MB"},
}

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
local MAIN = DIR .. "/main_" .. VERSION .. ".lua"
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

-- 2. картинки и кадры заставки: один раз. Без них скрипт тоже работает, просто проще выглядит
local END = "EYEVENT PICTURES END"
local g = type(getgenv) == "function" and getgenv() or _G
for i, q in ipairs(BIG) do
	local path = DIR .. "/" .. q.file .. "_" .. q.hash .. ".lua"
	if assets then
		local have = false
		pcall(function()
			have = isfile(path)
		end)
		if not have then
			show(say("Eyevent: первая загрузка, " .. q.ru .. " (" .. i .. " из " .. #BIG .. "). Это один раз, подожди...", "Eyevent: first download, " .. q.en .. " (" .. i .. " of " .. #BIG .. "). Only once, please wait..."))
			task.wait(0.1)
			local body = get(q.file .. ".lua?v=" .. q.hash, q.size, END)
			if body then
				clean(DIR, q.file .. "_%w+%.lua$")
				-- картинки обновились, прежние распакованные не нужны
				clean(DIR .. "/cache", q.file == "movie" and "p18_m3%w*_%d+%.%w+$" or q.file == "extra" and "p18_x_%w+%.%w+$" or "p18_[%w_]+%.%w+$")
				save(path, body)
			else
				show(say("Не докачалось: " .. q.ru .. ". Попробую в следующий раз", "Not downloaded: " .. q.en .. ". Next time"))
				task.wait(1.5)
			end
		end
	end
	g[q.get] = function()
		local body = read(path)
		if not good(body, q.size, END) then
			-- файл битый: убираем, при следующем запуске скачается целый
			if body and type(delfile) == "function" then
				pcall(delfile, path)
			end
			return nil
		end
		local fn = loadstring(body, "=" .. q.get)
		return fn and fn() or nil
	end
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
