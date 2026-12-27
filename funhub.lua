getgenv().LuaShieldOK = true
-- deobfuscated by elusive and saturday

local spilled7 = {}; local spilled6 = {}; local spilled4 = {}; local spilled3 = {}; 

if getgenv then
	spilled4.genv = getgenv() or {}
else
	spilled4.genv = {}
end

if spilled4.genv.FunHub and spilled4.genv.FunHub.Unload then
	pcall(spilled4.genv.FunHub.Unload)
end

spilled4.instance = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
spilled3.n6 = bit32.bxor(474636278, 469925794)

local spilled = {}; function spilled.fn20_0()
	spilled4.instance = gethui() or spilled4.instance
end

spilled3.n7 = bit32.bxor(474636278, 80303900)
pcall(spilled.fn20_0)
spilled6.tbl = { alive = true, cleanups = {}, conns = {} }
spilled6.tbl.connect = (function(arg) return function(F,N)local e=F:Connect(N); arg .conns[# arg .conns+1]=e;if# arg .conns>( arg .trim or 600)then N,F={},ipairs;for Q,Q in F( arg .conns)do if type(Q)=="function"then N[#N+1]=Q;elseif Q.Connected then N[#N+1]=Q;end;end; arg .conns, arg .trim=N,#N*2+600;end;return e;end end)(spilled6.tbl)
spilled6.tbl2 = {}
local HttpService = game:GetService("HttpService")
local tbl7 = {}
local flag = false

pcall(function()
	local data = isfile("FunHub_Settings.json") and HttpService:JSONDecode(readfile("FunHub_Settings.json"))
	if type(data) ~= "table" then
		return
	end
	tbl7 = data
end)

spilled6.tbl2.save = function()
	pcall(function()
		writefile("FunHub_Settings.json", HttpService:JSONEncode(tbl7))
	end)
end

spilled6.tbl2.get = function(F,N)if  tbl7 [F]==nil then return N;end;N= tbl7 ;return N[F];end

spilled6.tbl2.set = function(arg, arg2)
	tbl7[arg] = arg2
	if flag then
		return
	end
	flag = true

	task.delay(0.5, function()
		flag = false
		spilled6.tbl2.save()
	end)
end

spilled6.tbl.stop = function()
	if spilled6.tbl.alive then
		spilled6.tbl.alive = false
		spilled6.tbl2.save()

		for _, conn in ipairs(spilled6.tbl.conns) do
			if type(conn) ~= "function" then
				conn:Disconnect()
			else
				pcall(conn)
			end
		end

		for _, cleanup in ipairs(spilled6.tbl.cleanups) do
			pcall(cleanup)
		end

		spilled4.genv.FunHub = nil
		return
	end
end

spilled4.UserInputService = game:GetService("UserInputService")
spilled4.TweenService = game:GetService("TweenService")
spilled4.color = Color3.fromRGB
spilled7.n9 = bit32.bxor(474636278, 3722042233)

spilled6.theme = {
	bg = Color3.new(0.043137256056070328, 0.050980392843484879, 0.086274512112140656),
	hdr = Color3.new(0.050980392843484879, 0.070588238537311554, 0.12549020349979401),
	row = Color3.new(0.074509806931018829, 0.10196078568696976, 0.17254902422428131),
	soft = Color3.new(0.058823529630899429, 0.08235294371843338, 0.14117647707462311),
	hover = Color3.new(0.094117648899555206, 0.13725490868091583, 0.23921568691730499),
	text = Color3.new(0.87450981140136719, 0.90980392694473267, 0.97254902124404907),
	title = Color3.new(0.93333333730697632, 0.95686274766922, 1),
	mute = Color3.new(0.43529412150382996, 0.51372551918029785, 0.65098041296005249),
	slate = Color3.new(0.35686275362968445, 0.60784316062927246, 0.98039215803146362),
	sel = Color3.new(0.11764705926179886, 0.33725491166114807, 0.62745100259780884),
	white = Color3.new(0.93333333730697632, 0.95686274766922, 1),
	btn = Color3.new(0.078431375324726105, 0.10980392247438431, 0.18823529779911041),
	close = Color3.new(0.078431375324726105, 0.10980392247438431, 0.18823529779911041),
	track = Color3.new(0.10196078568696976, 0.13725490868091583, 0.22745098173618317),
	fill = Color3.new(0.35686275362968445, 0.60784316062927246, 0.98039215803146362),
	off = Color3.new(0.17254902422428131, 0.20000000298023224, 0.28235295414924622),
	border = Color3.new(0.10980392247438431, 0.15294118225574493, 0.25098040699958801),
	accentB = Color3.new(0.49803921580314636, 0.56862747669219971, 0.70196080207824707),
}

spilled4.colorSequence = ColorSequence.new(spilled6.theme.slate:Lerp(Color3.new(0, 0, 0), 0.25), Color3.new(1, 1, 1))
spilled4.font = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
spilled4.font2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
spilled4.font3 = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
spilled4.mouseButton1 = Enum.UserInputType.MouseButton1
spilled4.touch = Enum.UserInputType.Touch
spilled4.mouseMovement = Enum.UserInputType.MouseMovement
spilled6.tbl3 = { rows = {}, open = true, syncing = false, order = 0, edges = {}, tints = {} }
spilled4.n8 = bit32.bxor(spilled7.n9, 14261097)
spilled6.tbl3.accented = setmetatable({}, { __mode = "k" })
spilled7.mobile = spilled4.UserInputService.TouchEnabled and not spilled4.UserInputService.KeyboardEnabled
spilled7.n10 = bit32.band(spilled4.n8, 4294967295)
spilled7.n11 = bit32.band(spilled7.n10, 65535)
spilled7.n12 = bit32.band(56185 * spilled7.n11 + bit32.lshift(bit32.band(56185 * bit32.rshift(spilled7.n10, 16) + 56793 * spilled7.n11, 65535), 16), 4294967295)
spilled7.n13 = spilled7.n12 % 4294967296 - spilled7.n12 % 4294967296 % 1
spilled6.tbl3.mobile = spilled7.mobile
spilled6.tbl3.size = 1
spilled6.tbl3.esp = 1
spilled6.tbl3.names = {}

if spilled6.tbl3.mobile then
	spilled7.viewportSize = workspace.CurrentCamera.ViewportSize
	spilled7.n__7 = math.min(spilled7.viewportSize.X, spilled7.viewportSize.Y)
	spilled7.flag2 = spilled7.n__7 < 600
	

	if spilled7.flag2 then
		spilled3.size = math.clamp((spilled7.n__7 - 60) / 420, 0.5, 0.75)
	else
		spilled3.size = 0.9
	end

	spilled6.tbl3.size = spilled3.size
	if spilled7.flag2 then
		return
	end
	spilled6.tbl3.esp = 0.9
end

spilled6.tbl3.spot = function(arg)
	return UDim2.new(arg.X.Scale, arg.X.Offset * spilled6.tbl3.size, arg.Y.Scale, arg.Y.Offset * spilled6.tbl3.size)
end

spilled6.tbl3.tap = function(num)
	if spilled6.tbl3.mobile then
		return num + 8
	end
	return num
end

spilled6.fn = (function(arg, arg2) return function(F,Q,s)local G,T,O=Instance.new(F),pairs,Q or{};for F,Q in T(O)do G[F]=Q;if Q== arg .slate or Q== spilled4.colorSequence then  arg2 .accented[G]= arg2 .accented[G]or{}; arg2 .accented[G][F]=true;end;end;if s then G.Parent=s;end;return G;end end)(spilled6.theme, spilled6.tbl3)

spilled4.fn2 = function(tbl8, arg, arg2, arg3)
	if arg2 then
		arg3 = spilled6.theme.slate or arg3
	end

	tbl8[arg] = arg3
	spilled6.tbl3.accented[tbl8] = spilled6.tbl3.accented[tbl8] or {}
	spilled6.tbl3.accented[tbl8][arg] = true
end

spilled6.fn3 = (function(callback2) return function(F,N)local e={CornerRadius=N};return  callback2 ("UICorner",e,F);end end)(spilled6.fn)

spilled4.fn4 = function(arg, arg2)
	local UIStroke = spilled6.fn("UIStroke", { Color = spilled6.theme.white, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, arg)
	spilled6.fn("UIGradient", { Color = spilled4.colorSequence, Rotation = arg2 or 205.421 }, UIStroke)
	return UIStroke
end

spilled6.tbl3.fade = (function(arg) return function(F,N,e) arg :Create(F,TweenInfo.new(N,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),e):Play();end end)(spilled4.TweenService)
local str = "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"

local ok, logoId = pcall(function()
	local tbl8 = {}
	local list = {}

	for i = 1, 64 do
		tbl8[("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"):byte(i)] = i - 1
	end

	local n = 0
	local n14 = 0

	for i = 1, #str do
		local num = tbl8[("/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAMCAgICAgMCAgIDAwMDBAYEBAQEBAgGBgUGCQgKCgkICQkKDA8MCgsOCwkJDRENDg8QEBEQCgwSExIQEw8QEBD/2wBDAQMDAwQDBAgEBAgQCwkLEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBD/wAARCACAAIADAREAAhEBAxEB/8QAHwAAAQUBAQEBAQEAAAAAAAAAAAECAwQFBgcICQoL/8QAtRAAAgEDAwIEAwUFBAQAAAF9AQIDAAQRBRIhMUEGE1FhByJxFDKBkaEII0KxwRVS0fAkM2JyggkKFhcYGRolJicoKSo0NTY3ODk6Q0RFRkdISUpTVFVWV1hZWmNkZWZnaGlqc3R1dnd4eXqDhIWGh4iJipKTlJWWl5iZmqKjpKWmp6ipqrKztLW2t7i5usLDxMXGx8jJytLT1NXW19jZ2uHi4+Tl5ufo6erx8vP09fb3+Pn6/8QAHwEAAwEBAQEBAQEBAQAAAAAAAAECAwQFBgcICQoL/8QAtREAAgECBAQDBAcFBAQAAQJ3AAECAxEEBSExBhJBUQdhcRMiMoEIFEKRobHBCSMzUvAVYnLRChYkNOEl8RcYGRomJygpKjU2Nzg5OkNERUZHSElKU1RVVldYWVpjZGVmZ2hpanN0dXZ3eHl6goOEhYaHiImKkpOUlZaXmJmaoqOkpaanqKmqsrO0tba3uLm6wsPExcbHyMnK0tPU1dbX2Nna4uPk5ebn6Onq8vP09fb3+Pn6/9oADAMBAAIRAxEAPwD1/wAa+NPDvw98O3PifxPei3s7cYAAy8rn7saL/ExxwPqTgAmv2bF4ylgqTrVnZL+rI/C8Fgq2YVlQoK7f4eb8j4N+MPx68W/Fe9ljurh9O0CN91vpkcn7sAdHlPHmP3yeB2A7/muZ5xXzKVm7Q6L/AD7s/VsoyLD5VBOK5qnWX+XZf0zwfW/iBZ2bNb6TGt1IOshP7sfTu36fWvJse5Y5C+8Va9fk+dqUqKf4IjsX9Ov40h2M1jJMpkkm3EEDDEknIPP6fqKBkdNK4BVAAGTigVyQDPegkAme9OwAe1Va5SGxyyRHdG7KfVTis5IpGpY+Kte09h5OpSuo/glO9f16fhUomx1+ifEGzvGW31aNbWQ8CRT+7P17r+v1oE0fQHwT/aG8Y/B+/hitLl9T8OyPuudKlk/dkN1eJufLfvkcHuDxj08vzStgJWTvHqv8ux4ubZJh80i3JWn0l/n3X9I/RDwD458M/Enwza+K/Cd8LmyuflIIxJDIMbo5F/hcZGR7gjIIJ+6w+Kp4umqtJ3TPy/GYKtgazo1lZr8fNeR+dHx7+MV78WPFs11FcSR+H9OZo9Mt2+UBO8zD+++M+wwO3PxOcZnLMq7afuLZfr6s/T8jyiGVYdJr95L4n+nov+CfNvivxVLqkr2FjIVs1OCR/wAtfc+3tXmxie0cwU9KGgEAHvUNFIMECkhic96tIAFFhMki2BwZI1cDqpJGePUUWIuAGOtUkMOSPlrRRAcBRy3Buwzb71Lp3FzCbT6mo5TQacilygdP4T8WS6XKlhfyFrJjgMeTEfUe3tUtCZ9Pfs6/G6/+DnjSC8muZJfDmpskWrWy/MDH2mQf30zkY6jK98j0Msx8sDVu/he6/X5Hi51lUM0w7il76+F/p6P/AIJ4N4wvLqSGPQ9OVnuLzG5VBJKE4wMc8nj8DXJSpOep7DdjhtU0fUNGvZ9N1OxuLW6tXMc0M8TRyRuOqsrcgj0NbtexJ3KXHpWL1KGkZGKlqwEe08mpsAq9aaACfStFEBUJ5707ASKm+mogPRAqBcVqoPsS2hwUk4pqlLsS5IeLdj0FN02txp3IniaPqMZ6Vm4WKuI8LlPN2MY1IVmCnCseg/Q1m1YdxuzNRyhc9D8FahdeTLoeoo0dzZfdR/vBPQ/Q/oRSq0nDULmHq+p3kWvTanZXUkM0Eo8l0YqUKHggj3Ga76KUIJEN3Zm+Idc1bxLqdzretahc3t/eyNNc3NxKZJJpGOSzMeSST1qa7VUDK2n1rn5Srk9xeXFzaWtjIyeVaB1ixGoYBmLHLAZbk8ZJx0HFKwXK2zp8vWk4jNHw7oV54j1ux0GwjL3F9MkEY9WY4H8678FQ+tVFAyrVvY0+c+9tL/4I5/GWQBta+JXg3TcAFlWW4lYfgseP1rTnwkXZXl8v8zzvrlT7asdro3/BHbS4l87xN8cIVb+IWOiyyfkXkX+VdKqYX/nxf5mH9otO3tLfI7TSP+CVX7OOk8eIvHHi/VMdTCtvaj/2etLqStToKPzb/Q5K2Z219p+BuW37EP7FHhfDjwJrOuyp/Bea5LtP1EQQflXdhsuxld6ySXp/wTgrcQU47K/zMrxt8Mf2dfBfh+5vdK+CXg/TIk/1ck9s93J+LTO36CvqsuyzkletPmXorflf8TxMTnNetLlpaH5k/EbUtNvfFmsS6Vaw21rNdPJBBDGEREJzgKOABxXynEKoxxMvZH3mVe0+rx9ocb5c0xOyNnRBukx/CuQM/r/KvBtc9G9ieHTbmRH2hmUEFlUZVuwq1Qb2FzENxAqNsUcDqe+alw5R3L3hq6NlrNtJuwrOI29w3H9c/hWVaPNBoaepJc2FwzMzDJfJP412LCtaEcyZTk0udFL8H8KTwzRSkV7m3QPuiGxW6Ieq/XtXLOFh3K7Jg46VztalJijODx179xQo3K3Pcf2KPB//AAmn7TfgDS2j3wrrdtPMMZykbiR//HUavZwSeHpzqx6I8rHv93yPqfu5qfii1tLiVEBlbjvj3/8AZv0rko4Ry8jwamJOK8VeOF0iwl1S+vrXTbRP9bPPIsca+m5mIA545PevZoYON0nqedVrvoeAeNP2ofg9pCOtz43i1KbP3NPVrgf99D5P1r6TCYR9EebKnXrbo8d8Q/tr+E0QromgXM5AGDNKFyfQquTx9a9pYSlHef4CWXVXufP3xr/aS1jxvpMi3H+iWcROET5clhwMZJ5x3JqMVmOHwdB2PRy7J2qqe7PlW4up7qd7iZyzucknrX5djMU8XK9j7yCUI8osXzVkvMo7fw58RNT8OeGdZ8KWljp72mvRwx3byWcTSqIpN6+XIV3Rnd12kZ6HNerhcQqC1Iepxt4xknd2Ockt0A/lXBX1baNIlUMVkWReCrAj8K5+mpaPSEutO1CKOWNUscLsKkZDD23ZPTH519Uq9HEdLHFdo1dE8FaN4k1+20+58R2Wk2tw2DdXxfyYOCcsEBYjgDgHtT+rGarW3OQ1rw7FbySeQ6yqrEB1BwcfUZ/yK8/E4XQ6YSZzE1i2/C/jXlPDWNU7D7bS555BFbwtLK3RFGSarD4SWI1pozeIUdz62/4JpaTaj4/za9IP+QFpN5eK3oxjMKn85hXuYPDP6nOPWTX56/gePmte1j9Kr/xmv2u4czMd0rLgnpgAV3UMrvbQ+RniNTyD9oPRG+MXgVvBCeKINEt3voLm4kltZLjzVjJIUKhXBzg8mvUoYN4eSfJzGtHEpVLnjOh/slfBjTES48ReMPFeuTIclIRBp8TH3I85gPoR9a7Pq2LlslD8fw0/M6P7QpI+c/2m4/BPgLxWLLwBo0llaRII3he8knZm7uXfJyTu4GBx0rkzLFPLqVn70vuOzLo/XptvY+c9X1e/1qcSXcmUH3Y14UH1x618ZicViMW9D67D4ejhkfd/7KH7I6/Gj4V2vi+P4VCDcsls928ohS6dCQZIvNf5s98DG7IHAr3MJi8rw1BRxitP0b/I+PzN5nOu3hXeC9D5u/aa+A0nwO8b/wBm29w8ljfxtNbrJ9+Mq210btwe4rkznLqNBKvQ+GR62RZs8dTtV+JbnjqODxmvBue5a5YP2fYodcNzk5681VxoqXSwH/j33HaBu3AAhscjgngHv39B0rCqrlo6jQdUntxHc2klnO8iPBLEYc7AMfM25cAtzgjng9O/p4fEHLy2O58Kara2E8Y1WwjMb4DovG33H48/hX0eFxEXZVTlrxstD1jxv8P/AAcmgQ6toFneRw6l5j6fdS6nAxJAQOsyA5jKnft5Gcj0r1sVh6El+6PLw9atfVnhVn4EvrjWYdImi2+dNHEJuCg3sBu4PQZr5b+zf39z1niWo3PTvG3wqvPg54x1vwLq1pt1LTpXh82RD+9hP+qlTP3kZeQRxyfSvsMqo4WphG6Ftj5/EYirUmvaHpf7AEcfh+y8eeJp4wr+RZWKnHRZJjI35iHFeTgcI3OPqxZxXXLY9p1n4rTq0nkzdXYn5f8AaNfW4bC+R8va55r47+Nmo6LbpNFulkkJ2hcDGMdfbmtcRy0Eb4fDe2epwEHxq+Jviq8Nh4c0iSaVz8sdvBJcS/8AjoP8q4ni4rdnd9QpxV5M6XT/ANhD9oP463MWq+JLe18MWbEyS3OsTASMvbEKbn9cZAzXyOe4yhXdoyu/JHp4LExwHwHqOl/sg/szfs+RwXfizxNc+NPEUKhjB5ax2wb/AHAxbHTq3boelLLMNUl/Dpcq7vf7uhw5nm86rtTlc9i8X/tm+A/CXgez8KaBf2dnbW9qLeaS0jCcc5jijUAKBnqPzHe4cOUoYmWIxL66L/g/1Y5FjcbiaEcNTjbz7n5jftL/ABpm+L3jo6rblksbVTDag9do/iP1OT+NePxBjvaqNCj8MT6vI8s+oULy+JnjnnFO2a8FPQ+gWpIlxLvV4pGjYd161SYDzFvHXFO1wLFpFIsm+2LrtALAHHGTz+AzV0NDNo2rS6aZ9kjc9q9GMrbktG0fF1/GgtDGrJEoRNxzgD+vvXUsXJLcjkXYs6F4k1KS7MEU7IpjfZGpxltpwM9RzgfUiurD4tdTmxELrQ+4vhD+1F8PPix4Q034e/tDeA7LxVfaXELK21Jgo1GJFUKNzZEhx6qw3ckjINddDASqv6xganLLrHp/TPl8eq2DfvxvHoej6J8Of2Xbe1u7fwn4q1nw5ZXsiTXFobu4VXdQwVm3q/I3tjnua7E8zw2rjd+Vv1PJljaVb+Ki1B8E/wBmKGPF98RLq73HJD6tKoP4Rqtaf2hnP8n5f5i+s4ZbfkW18IfsZ+GibiXQrfV5U6NIk9yT+MpI/lXO6Gb4p66eo1jaeybNG9/ad+GngTTzb+BvA1np8EIwks/lWkXvgDn8K1hw1ia+uJqmKxM5P93E+fPip+3RrepwSW8XiAwW5J/0bTx5SH6ucM34Dua6Vgcsy7WWr+864YDF4z+IfKvjD49eIfEErw6Vtj808sOv1J6k/jWWI4khTVqCPbwWRQh/FPNdU1fV9SmZtSnlkDH5lJ4NfMYrNsRiv4p7+GwlDD9DFnRy258kmvHlrqd6fYqyQiRgLdPuqA/u3c1jyu5VyWOCRfvj6VSi3oS2bOn6dG9uHaZWkaQp5YUlgoGd/TGOcdc8HjHNddCgZuRL4V8N3Piq+uLLTr2xga3tZ7oveXKW6OkSM7KpcgFyBhUHLHgZNZ0KSqK5ozLe5aJ8DnHvUSr20Fyjodav7eRpLW5aJnRonKn70bDDKfUEcEd6j6wHKEeoHnyjz35q4YlLclwuakfiq4jEXnxiVonDJJuZZUx/dcHI/WvQpZrJNJGM8Mpp3Psn9nPxP4Y1PwNPb+MvEFwdUt5/3RmujxAUXAB/iwwb86/R8P7WWHTPzfOqEo1/3MTttV8UfCmyBL6+05UHA89v59BXR9Za0seZDD4qX2T5N8c/FTXUvbvVrHUp4EabbBFHIVCISccD6fia8zMsx+pr2yPs8BlcKqVNo861DxZ4n1pnlm1CV3JyWzkj8Wya+PxOd43EaJn0NHLMNR3Mr7JqM2ZLh2dm5JY5JrzHHEvWbOvkpL4SxaxvEU3Dhc5NXr1FZdCS4nikfzFbk/wjoPoOgq0ovcTJbeG2ugyEguvLKRz+HqapKlsO5LL4ekD7owFz7da1WE62DnLJ8MvhGi2yqzAcHkfUdq0WCb2RLmizB4Yu7C9WW8jECKzABmBJx7Cq+rfV/wCKJSvsedpdSgjJr5NV2dvKSfaAwJZMtjg56VXNcVj3f9l79jf4k/tVDU7rwXq+i6ZY6PLFFeXGpzOpBkDEbURWLfcPP09a7nh6UaMa1VtX28zlr45UH7M+wPB3/BHS3tZRcePvjPBNx88VhpMhX8JHlT27fgalYnDPRUr/AD/yuebXx9l8Vjwr4+f8E6vG3wg8LT/Euz8XaRfeHJNUFnDCvmfaIYHdljlk+ULzgZwxwWA5616EMFQxWI9hRbi0r2/4Jlh85bpR9pE9osv+CaUfgnUPB2la98XbjUrHxVeNpzXVppnlfYpDbvNGQrOTIGMRTqMZB9q9KhnM6dKcesOnf56nDXxEa9WNla5s/Ez/AIJ36B4B8TeC5rXxjq2qeG9Z1m30nXLryUiuLPzWCxuv3htZjtyeASOua6MNxC8RCbcLTSutb3MK/wC50Ur/AC2Oo13/AIJ2fAmz+L3hnwVqepeJbvQ9a0u/nZjepHKt3AY8AMqY2lGfI25yMg1wvM6uLwNSq4q8WvxsXHE1MPVUObc4v45fsV/s+fCz4tfC/wAOaMmuRaT4svWstQ8/UFkeMeZGqvGWXCn95jkEcCjLJKvh6laUVzx2/q462Oqt2TOt+N//AAT8+C2h33ggabr2vwRa9r8Oh30ha3MixyxSEPHtiX5g0Y65GCanDY+WNU/bQT5VdW02KWOq0Op5B8dv+Cc3h74eeNPAWg+H/iNdy6Z421ZdGku7yzQzWFwduxtqMBKp3dODn61nQqU8bSqVHCzh57/l2OxZk6XmN8T/APBLHxDoPjDw34UsfixpmoHxI14kVzNp8tusDwQ+bhlDOTuXOCOmKwpVqNSlOq01y209dDX+1L1Iw79Sv4i/4JV/tA6H/pOgaz4S1tVBOyG9eBz9PNjUZ/GlTxOElq5OPyv+VzV5gr2scVdfDjWPBKav4D+I/h600jXdOginNtf4jndC+AYnVikm7qGUkHaeRivt8JVw2IoXTTON4l+0vTM628XfDnwkF0oeFmlvoR895JMJWU9VZFxtP1JP4d08RQw5XsK1bW55T4x1mysbh/siRTxksyXGRuwTkdBXi5hiVLY9LDxdrM8TzgH9PrX5+kevYekjqDtbGRtPuD2rRSsS1c/RD/gkl46h0jxT4n8KByDfW0Vwik8bkLL0/wCBj8q+koQWLyxL+X/M+TzpujWUmfWf7TfgnwN4ntdS8ZeIviZqWjXo0mSDTNPTVlhs5rqJHdG8vBLsSQDgjIr0cmq18PajShe+9/M8KrODd0YvxV1QePP2JHW3RPm8O2l8oXokkDRu+PxVvzrpw2GeHzRt+f4q441rRUX3/U6XUPGT6r8H/hx4gkO02d94cv8AdnPOY42/SU1xSy9PES87/iR9Zadn0Ow174y+HbXxbpXgLxTDbrb+JreUWks33XuoZEYQnjqyspX/AGk9TWSyioo+1p9P8v6+Rr9Yv6HIfFr4jMnxc+F0thuBgvdSjZs/eR7XkfmBXpZdlP8AstZS62/C5zVcRefMvsmH8bv2k9D8E6z4Xtda+F+na9NqM7DT7m4ZCbSXzUXKloyUySvIIPA9Kzw+Sb++4m8cU8Qm0ti38bPHN/q134FXUNsEFv4ss53iQ/dKxy5yT14JH411YDK40FNx1bVrnBUxbrN36HIftT+NrzxL8Qvg9o+i2c7vD4miv92OvlyxFmx2AC9feryvALC0KvP9rT7r/wCZ2U8T7ZNv7K/M9Nbx1Prfx08JyandJHb6DpOp37xpGcI03lwJ05/56da4KuVKGDmqO8mvwdzJYn3+Zly6+IHwh1L4+WTn4g6pB4usbH+z4NI+0SR2c4ZWkBdAu2RwHJALDt1rh/svFQwt3D3eprzw5vadD4e/4KX+PNf1n4jaHb3/AISl0m306yaG0vhMk6XkLvuL704AyCNp5U5z1rvw1GnhMDJ/Fd+h7WTtYiq/yPiK71gGTIkdvevJxGL8z6lQSKzalG6MhDfN3rm+tJ7hynONEYpGjbqpIPHpXgHQg255ppPoM93/AGM/iNa/Db416ZqOp3YtrC8V7S6kY4VY2U/MfYNtJ+lfW8NaqVB9T53iDDvEYa63R9dftN/Fv4Z+Pvh1Poema/Fe6lDOk9qIlY/MAQQCR3yK+4WG+q6ux8dhKdZVotrQ8+/Z+/bN0zwp4FPw38eaK2owaeJLeNVKtmMk5jZWGGXk/ga8ujicPipXvyyW56mPyyte9LVMk+KH7bcWtafY6F4Z0S203SrG5tZo7dmA3pburJGAvCKCqj5egA5NdtOrgMLrJ3Zjh8nrVXqcD8Wf2rNR+Kg02WWwt7GTSJ2uLZrbO9Gbr8x+g61nHNMBQ/h6nRh8lrU7qWtzTX9qf4h319oPinWtGS8TRGc287RlFZ2jaMlmTk/eGTg8/WuhY3DLW/usj+xHZpPcxviP+1DL8QdW0DU9WsbNX0O6F1BHExKuwdWwe/O0Z5oWPwG1x4fJquGUrPcv/Er9r/XvHNlbwzx2Fi9pepfQtbSksJF6df8A61CzHL6KsiaGSSi29zurL9vh49Lje+8OWdzdJGUMpudoJOMkLyRnHQGp+t4GeqlY53kdZOybLHwg/a08OJrPiHxv48mup9Q1fybS1+ywjy4baPJKAEjqzA/hW0vYV1FQmuUWIy2tRSp04ndn9qv4AWerT+J7Hw28Os3By96tmPtMnGOZCSR+GKpUYpWdS6+Vjj+o416W0Plr9q39oiL4vXdvBZ25t4rFPKhicjeqA5Jb3JNfMZ9mWHwlD2FHVyPpsjy6pQqe1qHzg075G3ivg1Js+tsTQMZXVAOWIFaKVkFifxNp5stau4yAFeQyJz2bn+uPwrlhqi2Q6dqU+mLOtvHA32iBrd/NhWTCN127gdrccMMEdjXXRq+xM2JaieN/OgV1MZBMi/wemT9eK7MM6sX7aiS0mrM0hqWvXBCT6hLs9AcZ/Ku/+0cXiNHI5/q1GO0R9loVzfS7LYPI56gLk/zqY4WS1uN2NY+F7m2Zw8BV48bgxGVz6gmtPq76sFoVbrzLGNlc7N3tWNvYGi1Kz6nOjI1vN8i5wvpWXt3IXLqQJcJPI73R64201Jtlcuhc1C403zt2nbirKC25dpBx0x7HP860xDp20IUTCa8Ys4kPKcD3rzPrUlojWMEQSX1xnCSsv0NCxtZaJl+zTEfUL+YDfezH0zI3+NYvF4jrNkqhFdCFCe5JPvXO5N/FqacqQ5m24wM+/Y/SncZreE7aK81y2hmh8xVJkIzjG0Eg/nj+VTFxUHfUDqvG+jm7tU1OFcyWwIk909fwP8zRQnZ8rBnErEQQCK7oxMmXYo5IFwHYLJjcoPDAEHB/T+ddEHYC1bR+duPmKm3uxwPzrWEkiWrm9ZahbadsfT5EklH35EbBHp9O9dkcT3M3Ep61qWorIH1ISxStGkoDkHejjKkY7EEEexFZYjF2WgKJh3WqLPHtbBPbArhlir7m0YmeLvy+FNYyxJahYVrgyYyuKzeK7A4lsadqVzo764ZYRa200do375N+5lLKAmdxGAx3AY5AJBIrRyquj7UmyuZLsWxmuDmZokRu5XGBS5mUkJJ0U5657j1pcwx0U3kSB/Kjkxn5ZFyOhH9f0FJu4CFyKLkHoXgDRWtLR9VuFxJdDbGD2j9fxP8AIVLYHWEBgVYAg8EGpA4nxDo82is97ZQh7RzluM+Uf8PQ16FLE3VpbktHOyXSJFG0cuWbO6Mg/IOxz3zWkqySBIrNfy8YxWftwcQF7KO9WsRclxIXuGY5bJ79eh9a5nWGokJkbscVLrGijYZvNZOrcaVh/mMDwcU0yR+7cOqj6nFWpdAIupqW7IsRumKybARcZ5p8wDpo/JlaLzI3x/EjZBobuB03hLwpNqsqX9/GUslOQDwZj6D29TSE2ekqqqAqgAAYAHYUEi0AIyqwKsAQRgg9xQBymt+ArW8Jn0qVbaTr5bD92fp3X9fpTuByF54W17TyfO06V1H8cY3r+nT8aBmZKJFdi8JiP93BGPz5ouO1iNWPNIGrigpkl1Y8EDDY5xxSYxm72qGApb2q0yBd3tVp3AcTUtliJHJIdscbMfRRms2wNKx8K6/qDDydNlRT/HKNi/r1/CqsK52WieAbSzHmas8d05IbywvyAj3PJ6+w9QadhNnWKqqoVQAAMADoBTELQB//2Q=="):byte(i)]

		if num then
			n = n * 64 + num
			n14 += 6

			if n14 >= 8 then
				n14 -= 8
				local n15 = 2 ^ n14
				local n16 = math.floor(n / n15)
				list[#list + 1] = string.char(n16)
				n -= n16 * n15
			end
		end
	end

	writefile("FunHub_logo.jpg", table.concat(list))
	return getcustomasset("FunHub_logo.jpg")
end)

if ok then
	logoId = logoId or nil
else
	logoId = nil
end

spilled6.tbl3.logoId = logoId

spilled6.tbl3.logo = function(arg, num, num2, arg2)
	if spilled6.tbl3.logoId then
		local ImageLabel = spilled6.fn("ImageLabel", {
			Name = "Logo",
			Size = UDim2.fromOffset(num, num2),
			Position = arg2,
			BackgroundTransparency = 1,
			Image = spilled6.tbl3.logoId,
		}, arg)

		spilled6.fn3(ImageLabel, UDim.new(0.27000001072883606, 0))
		return ImageLabel
	end

	return (spilled6.fn("TextLabel", {
		Name = "Logo",
		Size = UDim2.fromOffset(num, num2),
		Position = arg2,
		BackgroundTransparency = 1,
		Text = "F",
		TextColor3 = spilled6.theme.slate,
		TextSize = math.floor(num2 * 0.85),
		FontFace = spilled4.font2,
	}, arg))
end

spilled6.tbl3.flakes = {}
spilled6.tbl3.cats = {}
spilled6.tbl3.found = {}

spilled6.tbl3.shade = function(arg, arg2)
	return spilled6.fn("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(1, 1, 1), arg2) }, arg)
end

function spilled.onAccent_1()
	local slate = spilled6.theme.slate
	if not (0.299 * slate.R + 0.587 * slate.G + 0.114 * slate.B > 0.68) then
		return Color3.new(1, 1, 1)
	end
	return Color3.new(0.054901961237192154, 0.062745101749897, 0.094117648899555206)
end

spilled6.tbl3.onAccent = spilled.onAccent_1

spilled6.tbl3.snow = function(arg, arg2, arg3)
	local Frame2 = spilled6.fn("Frame", {
		Name = "Snow",
		Size = UDim2.new(1, -8, 1, -4),
		Position = UDim2.new(0, 4, 0, 2),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 0,
	}, arg)

	for i = 1, arg2 do
		local flag2 = math.random() < 0.25
		local n

		if flag2 then
			n = math.random(11, 15) or math.random(2, 4)
		else
			n = math.random(2, 4)
		end

		local n14 = math.random(20, 60) / 100
		local v15

		if flag2 then
			v15 = spilled6.fn("TextLabel", {
				Size = UDim2.fromOffset(n, n),
				BackgroundTransparency = 1,
				Text = "*",
				Font = Enum.Font.FredokaOne,
				TextScaled = true,
				TextColor3 = Color3.new(0.83921569585800171, 0.89411765336990356, 1),
				TextTransparency = n14,
				ZIndex = 0,
			}, Frame2)
		else
			v15 = spilled6.fn("Frame", {
				Size = UDim2.fromOffset(n, n),
				BackgroundColor3 = Color3.new(0.78431373834609985, 0.85490196943283081, 1),
				BackgroundTransparency = n14,
				BorderSizePixel = 0,
				ZIndex = 0,
			}, Frame2)

			spilled6.fn3(v15, UDim.new(1, 0))
		end

		spilled6.tbl3.flakes[#spilled6.tbl3.flakes + 1] = {
			holder = arg3,
			x = math.random(),
			y = math.random(),
			px = n,
			push = 0,
			speed = math.random(18, 40),
			sway = math.random(3, 9),
			at = math.random() * 6.28,
			lbl = v15,
			sky = Frame2,
		}
	end
end

spilled4.fn5 = function()
	spilled6.tbl3.order = spilled6.tbl3.order + 1
	return spilled6.tbl3.order
end

for _, v15 in ipairs({ "FunHub", "FunHub_Banner", "FunHub_Toasts", "FunHub_Intro", "FunHub_Snow", "FunHub_Flakes" }) do
	spilled7.instance2 = spilled4.instance:FindFirstChild(v15)

	if spilled7.instance2 then
		spilled7.instance2:Destroy()
	end
end

spilled6.tbl3.kept = {}
spilled6.tbl3.inside = function(F,L,N,e)local Q,s=game:GetService("GuiService"):GetGuiInset(),workspace.CurrentCamera.ViewportSize;local G=-Q.Y;return math.clamp(N,-F.X,math.max(s.X-L.X,0)-F.X),math.clamp(e,G-F.Y,math.max(s.Y+G-L.Y,G)-F.Y);end
spilled6.tbl3.nudge = function(F,L,N,e)F.Position=UDim2.new(L.X.Scale,L.X.Offset+N,L.Y.Scale,L.Y.Offset+e);end

spilled4.fn6 = function(arg, gui, arg2)
	local flag2
	local num
	local v15
	local v16
	local v17
	spilled6.tbl3.kept[#spilled6.tbl3.kept + 1] = gui
	arg.Active = true

	arg.InputBegan:Connect(function(input)
		if input.UserInputType ~= spilled4.mouseButton1 and input.UserInputType ~= spilled4.touch then
			return
		end
		local position = input.Position
		local position2 = gui.Position
		local absolutePosition = gui.AbsolutePosition
		flag2 = true
		num = position
		v15 = position2
		v16 = absolutePosition
		v17 = input

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				flag2 = false

				if arg2 then
					local position3 = gui.Position
					spilled6.tbl2.set(arg2, { position3.X.Scale, position3.X.Offset, position3.Y.Scale, position3.Y.Offset })
					return
				end
			end
		end)
	end)

	local connect = spilled6.tbl.connect
	local inputChanged = spilled4.UserInputService.InputChanged
	local _upv528 = spilled4.mouseMovement
	local _upv529 = spilled6.tbl3
	local _upv530 = spilled6.tbl3
	local function fn21(F)local D= flag2 and(F.UserInputType== _upv528  or F== v17 );if D then local L=F.Position- num ; _upv529.nudge ( gui , v15 , _upv530.inside ( v16 , gui .AbsoluteSize,L.X,L.Y));end;end
	connect(inputChanged, fn21)

	if arg2 then
		local list = spilled6.tbl2.get(arg2, nil)
		if type(list) == "table" and #list == 4 then
			gui.Position = UDim2.new(list[1], list[2], list[3], list[4])
			return
		end
	end
end

local tbl8 = {}

function spilled.fn21_2(arg)
	local text = spilled6.tbl2.get("funhub:key:" .. arg, "")
	if type(text) == "string" and text ~= "" then
		return text
	end
	return nil
end

spilled4.fn7 = function(label, arg, arg2, arg3)
	local v15 = arg3 or spilled.fn21_2(arg2)
	local v16 = spilled6.tbl3.names[arg2] or arg
	label.RichText = true
	local str2

	if v15 then
		str2 = " <font color=\"rgb(111,131,166)\">(" .. v15 .. ")</font>"
	else
		str2 = ""
	end

	label.Text = v16 .. str2
end



spilled4.fn8 = function(gui, arg, arg2, arg3, arg4)
	local v15 = arg4 or arg2
	tbl8[v15] = arg3
	spilled4.fn7(arg, arg2, v15)

	gui.MouseButton2Click:Connect(function()
		local flag2 = spilled4.tbl9 and spilled4.tbl9.id == v15

		if spilled4.tbl9 then
			spilled4.tbl9.stop()
			if flag2 then
				return
			end
		elseif flag2 then
			return
		end

		spilled4.fn7(arg, arg2, v15, "...")
		local connection

		spilled4.tbl9 = {
			id = v15,
			stop = function()
				connection:Disconnect()
				spilled4.tbl9 = nil
				spilled4.fn7(arg, arg2, v15)
			end,
		}

		connection = spilled4.UserInputService.InputBegan:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.Keyboard then
				return
			end
			local set = spilled6.tbl2.set
			local str2 = "funhub:key:" .. v15
			local name

			if input.KeyCode ~= Enum.KeyCode.Backspace then
				name = input.KeyCode.Name
			else
				name = ""
			end

			set(str2, name)
			spilled6.tbl3.keySetAt = os.clock()
			spilled4.tbl9.stop()
		end)
	end)
end



spilled7.n16 = bit32.band(spilled7.n13, spilled4.n8)

spilled4.ScreenGui = spilled6.fn("ScreenGui", {
	Name = "FunHub",
	ResetOnSpawn = false,
	IgnoreGuiInset = false,
	DisplayOrder = 1000,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	Enabled = false,
}, spilled4.instance)

spilled4.Frame = spilled6.fn("Frame", {
	Size = UDim2.new(0, 350, 0, 400),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	AnchorPoint = Vector2.new(0.5, 0.5),
	BackgroundColor3 = spilled6.theme.bg,
	BackgroundTransparency = 0.08,
	BorderSizePixel = 0,
}, spilled4.ScreenGui)

spilled6.fn3(spilled4.Frame, UDim.new(0, 14))
spilled6.tbl3.edge = spilled4.fn4(spilled4.Frame)
spilled6.tbl3.edge.Thickness = 1.5

spilled6.tbl3.haze = spilled6.fn("Frame", {
	Name = "Haze",
	Size = UDim2.new(1, 0, 0, 150),
	BackgroundColor3 = spilled6.theme.slate,
	BorderSizePixel = 0,
	ZIndex = 0,
}, spilled4.Frame)

spilled6.fn3(spilled6.tbl3.haze, UDim.new(0, 14))
spilled6.fn("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0.78, 1) }, spilled6.tbl3.haze)
spilled7.n17 = bit32.band(spilled7.n16, 4294967295)
spilled7.n18 = bit32.band(spilled4.n8, 4294967295)
spilled7.n19 = bit32.band(spilled7.n17, 65535)
spilled7.n20 = bit32.rshift(spilled7.n17, 16)
spilled7.n21 = bit32.band(spilled7.n18, 65535)
spilled7.n22 = bit32.band(spilled7.n19 * spilled7.n21 + bit32.lshift(bit32.band(spilled7.n19 * bit32.rshift(spilled7.n18, 16) + spilled7.n20 * spilled7.n21, 65535), 16), 4294967295)
spilled7.n23 = spilled7.n22 % 4294967296 - spilled7.n22 % 4294967296 % 1
spilled4.UIScale = spilled6.fn("UIScale", { Scale = spilled6.tbl3.size }, spilled4.Frame)
spilled4.Frame2 = spilled6.fn("Frame", { Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1 }, spilled4.Frame)
spilled7.n24 = bit32.bxor(spilled4.n8, spilled7.n23)

spilled7.TextLabel = spilled6.fn("TextLabel", {
	Size = UDim2.new(0, 0, 1, 0),
	AutomaticSize = Enum.AutomaticSize.X,
	Position = UDim2.new(0, 14, 0, 0),
	BackgroundTransparency = 1,
	Text = "FUNHUB",
	TextColor3 = Color3.new(1, 1, 1),
	TextSize = 21,
	FontFace = spilled4.font2,
	TextXAlignment = Enum.TextXAlignment.Left,
}, spilled4.Frame2)

spilled6.tbl3.titleTint = spilled6.fn("UIGradient", {
	Color = ColorSequence.new(Color3.new(1, 1, 1), spilled6.theme.slate:Lerp(Color3.new(1, 1, 1), 0.5)),
}, spilled7.TextLabel)

spilled7.Frame4 = spilled6.fn("Frame", {
	Size = UDim2.new(0, 56, 0, 22),
	Position = UDim2.new(1, -10, 0.5, 0),
	AnchorPoint = Vector2.new(1, 0.5),
	BackgroundTransparency = 1,
}, spilled4.Frame2)

spilled6.fn("UIListLayout", {
	FillDirection = Enum.FillDirection.Horizontal,
	VerticalAlignment = Enum.VerticalAlignment.Center,
	HorizontalAlignment = Enum.HorizontalAlignment.Right,
	Padding = UDim.new(0, 6),
}, spilled7.Frame4)

for i, v15 in ipairs({ "×" }) do
	local TextButton = spilled6.fn("TextButton", {
		Size = UDim2.fromOffset(spilled6.tbl3.tap(22), spilled6.tbl3.tap(22)),
		BackgroundColor3 = spilled6.theme.btn,
		BorderSizePixel = 0,
		Text = v15,
		TextColor3 = spilled6.theme.text,
		TextSize = 17,
		FontFace = spilled4.font,
		AutoButtonColor = false,
		LayoutOrder = i,
	}, spilled7.Frame4)

	spilled6.fn3(TextButton, UDim.new(1, 0))
	spilled4.fn4(TextButton)
	spilled7.mouseEnter__2 = TextButton.MouseEnter
	spilled7.connect__2 = spilled7.mouseEnter__2.Connect

	local function fn26()
		local fade = spilled6.tbl3.fade
		fade(TextButton, 0.15, { BackgroundColor3 = Color3.new(0.88627451658248901, 0.28235295414924622, 0.32156863808631897) })
	end

	spilled7.connect__2(spilled7.mouseEnter__2, fn26)

	TextButton.MouseLeave:Connect(function()
		spilled6.tbl3.fade(TextButton, 0.2, { BackgroundColor3 = spilled6.theme.btn })
	end)

	spilled7.mouseButton1Click__2 = TextButton.MouseButton1Click
	spilled7.connect2__2 = spilled7.mouseButton1Click__2.Connect

	local function fn27()
		spilled6.tbl3.setOpen(false)
	end

	spilled7.connect2__2(spilled7.mouseButton1Click__2, fn27)
end

spilled4.fn6(spilled4.Frame2, spilled4.Frame, "funhub:winpos")
spilled7.n25 = bit32.bxor(spilled7.n24, spilled7.n23)

local Frame5 = spilled6.fn("Frame", {
	Name = "Tabs",
	Size = UDim2.new(1, -24, 0, 34),
	Position = UDim2.new(0, 12, 0, 45),
	BackgroundColor3 = Color3.new(0.058823529630899429, 0.070588238537311554, 0.11372549086809158),
	BackgroundTransparency = 0.08,
	BorderSizePixel = 0,
}, spilled4.Frame)

spilled6.fn3(Frame5, UDim.new(1, 0))
spilled4.fn4(Frame5, 35).Transparency = 0.55

local Frame6 = spilled6.fn("Frame", {
	Name = "Slot",
	Size = UDim2.new(0.25, -6, 1, -6),
	Position = UDim2.new(0, 3, 0, 3),
	BackgroundTransparency = 1,
}, Frame5)

spilled4.Frame3 = spilled6.fn("Frame", {
	Name = "Glide",
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundColor3 = spilled6.theme.slate,
	BorderSizePixel = 0,
}, Frame6)

spilled6.fn3(spilled4.Frame3, UDim.new(1, 0))
spilled6.tbl3.shade(spilled4.Frame3, Color3.new(0.58823531866073608, 0.63529413938522339, 0.80392158031463623))
spilled4.fn4(spilled4.Frame3, 205).Transparency = 0.35
local Frame7 = spilled6.fn("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ClipsDescendants = true }, spilled4.Frame)
spilled4.list = {}
spilled4.list2 = {}
spilled6.tbl3.bodies = {}
spilled6.tbl3.tabText = {}

spilled6.tbl3.paintTabs = function()
	for i, v15 in ipairs(spilled6.tbl3.tabText) do
		local fade = spilled6.tbl3.fade
		local label = {}
		local white

		if i == spilled6.tbl3.tab then
			white = spilled6.tbl3.onAccent() or spilled6.theme.white
		else
			white = spilled6.theme.white
			label.TextColor3 = white
			fade(v15, 0.12, label)
			continue
		end

		label.TextColor3 = white
		fade(v15, 0.12, label)
	end
end

local udim2 = UDim2.new(0, 12, 0, 120)
spilled3.n14 = 355747097

spilled4.fn22 = function(tab)
	local tab2 = spilled6.tbl3.tab or tab
	spilled6.tbl3.tab = tab
	spilled6.tbl3.paintTabs()
	spilled6.tbl2.set("funhub:tab", tab)
	local udim22 = UDim2.new((tab - 1) / 4, 3, 0, 3)
	local udim23 = UDim2.new(0.25, -6, 1, -6)

	if tab2 == tab then
		local v15 = spilled4.list2[tab]
		spilled4.list2[tab].Visible = true
		v15.Position = udim2
		Frame6.Position = udim22
		Frame6.Size = udim23
		return
	end

	local n

	if not (tab2 < tab) then
		n = -1
	else
		n = 1
	end

	local tweenInfo = TweenInfo.new(0.38, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

	for i, gui in ipairs(spilled4.list2) do
		gui.Visible = i == tab or i == tab2
	end

	spilled4.list2[tab].Position = UDim2.new(0, 12 + n * 350, 0, 120)
	spilled4.TweenService:Create(spilled4.list2[tab], tweenInfo, { Position = udim2 }):Play()
	local n26 = n * 350
	spilled4.TweenService:Create(spilled4.list2[tab2], tweenInfo, { Position = UDim2.new(0, 12 - n26, 0, 120) }):Play()

	task.delay(0.38, function()
		if spilled6.tbl3.tab ~= tab2 then
			spilled4.list2[tab2].Visible = false
			return
		end
	end)

	local fade = spilled6.tbl3.fade

	local tbl10 = {
		Position = UDim2.new((math.min(tab, tab2) - 1) / 4, 3, 0, 3),
		Size = UDim2.new((math.abs(tab - tab2) + 1) / 4, -6, 1, -6),
	}

	if n26 == n26 then
		fade(Frame6, 0.13, tbl10)
	end

	task.delay(0.11, function()
		if spilled6.tbl3.tab ~= tab then
			return
		end
		spilled4.TweenService:Create(Frame6, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = udim22, Size = udim23 }):Play()
	end)
end

spilled3.fn23 = function(arg, num)
	local n, TextButton, label

	n = #spilled4.list + 1

	TextButton = spilled6.fn("TextButton", {
		Name = arg,
		Size = UDim2.new(0.25, 0, 1, 0),
		Position = UDim2.fromScale((n - 1) / 4, 0),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 2,
	}, Frame5)

	label = { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = arg }

	label.TextColor3 = spilled6.theme.white
	label.TextSize = 16
	label.FontFace = spilled4.font
	local v15 = TextButton
	local TextLabel2 = spilled6.fn("TextLabel", label, v15)
	spilled6.tbl3.tabText[n] = TextLabel2
	local mouseEnter = TextButton.MouseEnter
	local connect = mouseEnter.Connect

	local function fn26()
		if spilled6.tbl3.tab ~= n then
			if spilled6.tbl3.mobile then
				return
			end
			spilled6.tbl3.fade(TextLabel2, 0.12, { TextColor3 = spilled6.theme.slate })
			return
		end
	end

	connect(mouseEnter, fn26)
	local mouseLeave = TextButton.MouseLeave
	mouseLeave:Connect(spilled6.tbl3.paintTabs)

	local gui = {
		Size = UDim2.new(1, -16, 1, -141),
		Position = UDim2.new(0, 12, 0, 120),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		ScrollBarThickness = 3,
		ScrollBarImageTransparency = 0.6,
		ScrollBarImageColor3 = spilled6.theme.slate,
	}

	gui.Visible = false
	local flag2 = spilled6.fn
	mouseLeave = "ScrollingFrame"
	v15 = Frame7

	local gui2 = flag2(mouseLeave, gui, v15)

	local Frame8 = spilled6.fn("Frame", {
		Name = "Body",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
	}, gui2)

	local n26 = bit32.bor(555234449, num)
	local UIListLayout = spilled6.fn("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, Frame8)

	local function fn27()
		gui2.CanvasSize = UDim2.fromOffset(0, UIListLayout.AbsoluteContentSize.Y / math.max(spilled4.UIScale.Scale, 0.01) + 8)
	end

	UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(fn27)
	spilled4.UIScale:GetPropertyChangedSignal("Scale"):Connect(fn27)
	spilled6.tbl3.bodies[gui2] = { frame = Frame8, last = 0, lag = 0 }
	local list3 = spilled4.list2
	spilled4.list[n] = TextButton
	list3[n] = gui2
	local mouseButton1Click = TextButton.MouseButton1Click
	local connect2 = mouseButton1Click.Connect

	local function fn28()
		spilled4.fn22(n)
	end

	connect2(mouseButton1Click, fn28)
	local n27 = n26 + 3577480773
	spilled3.n14 = n27 % 4294967296 - n27 % 4294967296 % 1
	return gui2
end

spilled3.fn24 = function(arg, arg2)
	local Frame8 = spilled6.fn("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		LayoutOrder = spilled4.fn5(),
	}, spilled6.tbl3.bodies[arg].frame)

	spilled6.fn("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) }, Frame8)

	local TextLabel2 = spilled6.fn("TextLabel", {
		Size = UDim2.new(1, -12, 0, 22),
		BackgroundTransparency = 1,
		Text = arg2,
		TextColor3 = spilled6.theme.white,
		TextSize = 16,
		FontFace = spilled4.font,
		TextXAlignment = Enum.TextXAlignment.Left,
		LayoutOrder = 0,
	}, Frame8)

	spilled6.fn("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingLeft = UDim.new(0, 14) }, TextLabel2)

	spilled6.fn3(spilled6.fn("Frame", {
		Size = UDim2.new(0, 3, 0, 13),
		Position = UDim2.new(0, -10, 0.5, -6),
		BackgroundColor3 = spilled6.theme.slate,
		BorderSizePixel = 0,
	}, TextLabel2), UDim.new(1, 0))

	local label = {
		Size = UDim2.new(0, 50, 0, 14),
		Position = UDim2.new(1, -54, 0.5, -7),
		BackgroundTransparency = 1,
		Text = "",
	}

	local slate = spilled6.theme.slate
	label.TextColor3 = slate
	label.TextSize = 13
	label.FontFace = spilled4.font
	label.TextXAlignment = Enum.TextXAlignment.Right
	local TextLabel3 = spilled6.fn("TextLabel", label, TextLabel2)

	local Frame9 = spilled6.fn("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		LayoutOrder = 1,
	}, Frame8)

	local Frame10 = spilled6.fn("Frame", {
		Size = UDim2.new(1, -10, 0, 0),
		Position = UDim2.new(0, 2, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Color3.new(0.058823529630899429, 0.070588238537311554, 0.11372549086809158),
		BackgroundTransparency = 0.08,
		BorderSizePixel = 0,
	}, Frame9)

	spilled6.fn3(Frame10, UDim.new(0, 12))
	spilled4.fn4(Frame10, 35).Transparency = 0.55
	spilled6.fn("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, -2) }, Frame10)
	local Frame11 = spilled6.fn("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, Frame10)
	spilled6.fn("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 0) }, Frame11)
	spilled6.tbl3.cats[Frame11] = { count = TextLabel3, rows = {}, tab = table.find(spilled4.list2, arg) }
	return Frame11
end

spilled6.tbl3.wash = function(arg)
	local Frame8 = spilled6.fn("Frame", {
		Name = "Wash",
		Size = UDim2.new(1, -10, 1, 14),
		Position = UDim2.new(0, 8, 0, -7),
		BackgroundColor3 = spilled6.theme.slate,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 0,
	}, arg)

	spilled6.fn3(Frame8, UDim.new(0, 7))
	return Frame8
end

spilled6.tbl3.switch = (function(callback2, arg, callback3, callback4, arg2) return function(s)local G= callback2 ("Frame",{Name="Track",Size=UDim2.fromOffset(44,22),Position=UDim2.new(1,-54,0.5,-11),BackgroundColor3= arg .off,BorderSizePixel=0},s); callback3 (G,UDim.new(1,0)); callback2 ("UIGradient",{Rotation=90,Color=ColorSequence.new( callback4 (255,255,255), callback4 (205,212,236))},G);local s= callback2 ("UIStroke",{Color= arg .off,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},G);local T= callback2 ("Frame",{Name="Knob",AnchorPoint=Vector2.new(0,0.5),Size=UDim2.fromOffset(14,14),Position=UDim2.new(0,4,0.5,0),BackgroundColor3= callback4 (255,255,255),BorderSizePixel=0,ZIndex=2},G); callback3 (T,UDim.new(1,0));local O,D,K={},ipairs,{{5.6,-2.8,1.4,47},{9.4,1.3,-0.1,-48}};for k,w in D(K)do O[k]= callback2 ("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(w[1],2),Position=UDim2.new(0.5,w[2],0.5,w[3]),Rotation=w[4],BackgroundColor3= arg .slate,BackgroundTransparency=1,BorderSizePixel=0,ZIndex=3},T); callback3 (O[k],UDim.new(1,0));end;local function L(e,D,K)local k,w,n=D and 0 or 0.2, arg2 .fade,{};n.BackgroundColor3=e and  arg .slate or  callback4 (24,28,42);w(G,k,n);w,n,D= arg2 .fade,{},e and  arg .slate:Lerp( callback4 (255,255,255),0.25)or(K and  arg .slate or  callback4 (62,71,99));n.Color=D;w(s,k,n); arg2 .fade(T,k,{Size=e and UDim2.fromOffset(24,16)or UDim2.fromOffset(14,14),Position=e and UDim2.new(1,-27,0.5,0)or UDim2.new(0,4,0.5,0),BackgroundColor3=e and  callback4 (255,255,255)or  callback4 (118,129,162)});n=ipairs;for s,G in n(O)do D,s,K,w= arg2 .fade,{}, arg .slate, callback4 (0,0,0);s.BackgroundColor3=K:Lerp(w,0.15);s.BackgroundTransparency=e and 0 or 1;D(G,k,s);end;end;return L;end end)(spilled6.fn, spilled6.theme, spilled6.fn3, spilled4.color, spilled6.tbl3)

spilled3.fn25 = function(arg, arg2, arg3)
	local Frame8 = spilled6.fn("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, LayoutOrder = spilled4.fn5() }, arg)
	local tbl10 = { PaddingTop = UDim.new(0, 8) }
	tbl10.PaddingBottom = UDim.new(0, 8)
	spilled6.fn("UIPadding", tbl10, Frame8)

	local Frame9 = spilled6.fn("Frame", {
		Size = UDim2.new(1, -8, 1, 0),
		BackgroundColor3 = Color3.new(0.058823529630899429, 0.078431375324726105, 0.15686275064945221),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
	}, Frame8)

	spilled6.fn3(Frame9, UDim.new(0, 10))
	local Frame10 = spilled6.fn("Frame", { Name = "Plate", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 }, Frame9)
	local wash = spilled6.tbl3.wash(Frame10)
	spilled6.tbl3.found[#spilled6.tbl3.found + 1] = { title = arg2, list = arg, row = Frame8, wash = wash }

	local TextLabel2 = spilled6.fn("TextLabel", {
		Size = UDim2.new(1, -70, 1, 0),
		Position = UDim2.new(0, 14, 0, 0),
		BackgroundTransparency = 1,
		Text = arg2,
		TextColor3 = spilled6.theme.white,
		TextSize = 17,
		FontFace = spilled4.font3,
		TextXAlignment = Enum.TextXAlignment.Left,
		RichText = true,
	}, Frame10)

	local Frame11 = spilled6.fn("Frame", {
		Name = "Tint",
		Size = wash.Size,
		Position = wash.Position,
		BackgroundColor3 = spilled6.theme.slate,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 0,
	}, Frame10)

	spilled6.fn3(Frame11, UDim.new(0, 7))
	spilled6.fn("UIGradient", { Transparency = NumberSequence.new(1, 0) }, Frame11)
	local switch = spilled6.tbl3.switch(Frame10)

	local TextButton = spilled6.fn("TextButton", {
		Size = UDim2.new(1, 0, 1, 16),
		Position = UDim2.new(0, 0, 0, -8),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 5,
	}, Frame9)

	local hover = spilled6.tbl3.found[#spilled6.tbl3.found]
	hover.cont = Frame9
	local numberSequence = NumberSequence.new
	local v15 = NumberSequenceKeypoint.new(0, 0.9)
	local v16 = NumberSequenceKeypoint.new(0.5, 0)
	local new = NumberSequenceKeypoint.new
	local tbl11 = { Transparency = numberSequence({ v15, v16, new(1, 0.9) }) }
	hover.light = spilled6.fn("UIGradient", tbl11, wash)

	local Frame12 = spilled6.fn("Frame", {
		Name = "Tick",
		AnchorPoint = Vector2.new(0, 0.5),
		Size = UDim2.new(0, 3, 0, 0),
		Position = UDim2.new(0, 8, 0.5, 0),
		BackgroundColor3 = spilled6.theme.slate,
		BorderSizePixel = 0,
	}, Frame10)

	spilled6.fn3(Frame12, UDim.new(1, 0))
	local mouseEnter = TextButton.MouseEnter
	local connect = mouseEnter.Connect

	local function fn26()
		if spilled6.tbl3.mobile then
			return
		end
		spilled6.tbl3.hover = hover
		hover.x = nil
		spilled6.tbl3.fade(wash, 0.15, { BackgroundTransparency = 0.7 })
		spilled4.TweenService:Create(Frame12, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.new(0, 3, 0, 16) }):Play()
		switch(hover.on, false, true)
	end

	connect(mouseEnter, fn26)
	local mouseLeave = TextButton.MouseLeave
	local connect2 = mouseLeave.Connect

	local function fn27()
		if spilled6.tbl3.hover == hover then
			spilled6.tbl3.hover = nil
		end

		spilled6.tbl3.fade(wash, 0.25, { BackgroundTransparency = 1 })
		spilled6.tbl3.fade(Frame12, 0.15, { Size = UDim2.new(0, 3, 0, 0) })
		switch(hover.on, false, false)
	end

	connect2(mouseLeave, fn27)
	local tbl12 = { on = nil, plate = Frame10 }
	local v17 = spilled6.tbl3.cats[arg]
	local rows = v17.rows
	rows[#v17.rows + 1] = tbl12
	local _upv524 = spilled6.tbl3
	local _upv525 = spilled6.tbl3
	local _upv526 = spilled6.tbl3
	local _upv527 = spilled4.color
	tbl12.paint = function()local F=false;if  arg3 .get then local K,k=pcall( arg3 .get);F=K and k==true;else end;if F== tbl12 .on then return;end;local L= tbl12 .on==nil; tbl12 .on=F;local N,K=ipairs,0;for k,k in N( v17 .rows)do K=if k.on then K+1 else K;end; v17 .count.Text=K.."/"..# v17 .rows; hover .on=F; switch (F,L, _upv524.hover == hover );local N,e= _upv525.fade ,L and 0;local Q,s=e or 0.2,{};s.BackgroundTransparency=F and 0.8 or 1;N( Frame11 ,Q,s);e,Q= _upv526.fade ,L and 0;L,s=Q or 0.2,{};s.TextColor3=F and  _upv527 (255,255,255)or  _upv527 (176,188,214);e( TextLabel2 ,L,s);end

	local function fn28()
		local on = tbl12.on
		arg3.fire()
		tbl12.paint()
		local flag2 = tbl12.on ~= on
		if flag2 then
			spilled6.tbl3.toast(arg2, tbl12.on)
			return
		end
	end

	local mouseButton1Click = TextButton.MouseButton1Click
	local connect3 = mouseButton1Click.Connect
	connect3(mouseButton1Click, fn28)
	spilled4.fn8(TextButton, TextLabel2, arg2, fn28)
	spilled6.tbl3.rows[#spilled6.tbl3.rows + 1] = tbl12
	tbl12.paint()
	return tbl12
end

spilled3.fn9 = function(arg, arg2, num, num2, callback2, callback3)
	local Frame8 = spilled6.fn("Frame", { Size = UDim2.new(1, 0, 0, 46), BackgroundTransparency = 1, LayoutOrder = spilled4.fn5() }, arg)
	spilled6.fn("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, Frame8)
	local Frame9 = spilled6.fn("Frame", { Size = UDim2.new(1, -8, 1, 0), BackgroundTransparency = 1 }, Frame8)
	spilled6.tbl3.found[#spilled6.tbl3.found + 1] = { title = arg2, list = arg, row = Frame8, wash = spilled6.tbl3.wash(Frame9) }

	spilled6.fn("TextLabel", {
		Size = UDim2.new(1, -14, 0, 18),
		Position = UDim2.new(0, 14, 0, 0),
		BackgroundTransparency = 1,
		Text = arg2,
		TextColor3 = spilled6.theme.text,
		TextSize = 17,
		FontFace = spilled4.font3,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, Frame9)

	local TextLabel2 = spilled6.fn("TextLabel", {
		Size = UDim2.new(0, 40, 0, 18),
		Position = UDim2.new(1, -54, 0, 0),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = spilled6.theme.mute,
		TextSize = 16,
		FontFace = spilled4.font,
	}, Frame9)

	local Frame10 = spilled6.fn("Frame", {
		Size = UDim2.new(1, -28, 0, 6),
		Position = UDim2.new(0, 14, 1, -10),
		BackgroundColor3 = spilled6.theme.track,
		BorderSizePixel = 0,
	}, Frame9)

	spilled6.fn3(Frame10, UDim.new(1, 0))
	local Frame11 = spilled6.fn("Frame", { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = spilled6.theme.fill, BorderSizePixel = 0 }, Frame10)
	spilled6.fn3(Frame11, UDim.new(1, 0))

	local Frame12 = spilled6.fn("Frame", {
		Size = UDim2.new(0, 14, 0, 14),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		BackgroundColor3 = spilled6.theme.text,
		BorderSizePixel = 0,
		ZIndex = 2,
	}, Frame10)

	spilled6.fn3(Frame12, UDim.new(1, 0))

	local TextButton = spilled6.fn("TextButton", {
		Size = UDim2.new(1, 0, 0, 24),
		Position = UDim2.new(0, 0, 0.5, -12),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 3,
	}, Frame10)

	local flag2 = false
	local v15

	local function fn26(arg3)
		if spilled6.tbl3.mobile then
			local scrollingFrame = TextButton:FindFirstAncestorWhichIsA("ScrollingFrame")
			if scrollingFrame then
				scrollingFrame.ScrollingEnabled = not arg3
				return
			end
		end
	end

	local function fn27(text)
		local n = math.clamp(math.floor((tonumber(text) or num) + 0.5), num, num2)
		local n26 = (n - num) / (num2 - num)
		Frame11.Size = UDim2.new(n26, 0, 1, 0)
		Frame12.Position = UDim2.new(n26, 0, 0.5, 0)
		TextLabel2.Text = tostring(n)
		return n
	end

	local function fn28(num3)
		callback3(fn27(num + math.clamp((num3 - Frame10.AbsolutePosition.X) / math.max(Frame10.AbsoluteSize.X, 1), 0, 1) * (num2 - num)))
	end

	local inputBegan = TextButton.InputBegan
	local connect = inputBegan.Connect

	connect(inputBegan, function(input)
		if input.UserInputType ~= spilled4.mouseButton1 and input.UserInputType ~= spilled4.touch then
			return
		end
		flag2 = true
		v15 = input
		fn26(true)
		fn28(input.Position.X)
	end)

	local connect2 = spilled6.tbl.connect
	local inputChanged = spilled4.UserInputService.InputChanged
	local _upv523 = spilled4.mouseMovement
	local function fn29(F)local s= flag2 and(F.UserInputType== _upv523  or F== v15 );if s then  fn28 (F.Position.X);end;end
	connect2(inputChanged, fn29)

	spilled6.tbl.connect(spilled4.UserInputService.InputEnded, function(input)
		if flag2 then
			if input.UserInputType == spilled4.mouseButton1 then
				flag2 = false
				fn26(false)
				return
			end

			if input == v15 then
				flag2 = false
				fn26(false)
				return
			end
		end
	end)

	fn27(callback2())
end

spilled6.tbl3.bounce = function(gui, arg)
	local UIScale2 = spilled6.fn("UIScale", {}, gui)
	if spilled6.tbl3.mobile then
		return
	end

	gui.MouseEnter:Connect(function()
		spilled4.TweenService:Create(UIScale2, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = arg }):Play()
	end)

	gui.MouseLeave:Connect(function()
		spilled6.tbl3.fade(UIScale2, 0.15, { Scale = 1 })
	end)
end

spilled6.tbl3.pops = {}
spilled6.tbl3.pop = (function(arg, callback2, arg2) return function(F,Q)local s,G= arg .pops[F],F:FindFirstChild("Pop")or  callback2 ("UIScale",{Name="Pop",Scale= arg .size},F);local N=s or{at=F.Position};if Q and F.Visible then if not s then return;end;end;N.id=(N.id or 0)+1; arg .pops[F]=N;local T=N.id;s=F.AbsoluteSize/math.max(G.Scale,0.01)* arg .size;local O=N.at+UDim2.fromOffset(s.X*0.15,s.Y*0.15);if Q and not F.Visible then G.Scale=0.7* arg .size;F.Position=O;F.Visible=true;end;s=TweenInfo.new(Q and 0.24 or 0.14,Q and Enum.EasingStyle.Back or Enum.EasingStyle.Quad,Q and Enum.EasingDirection.Out or Enum.EasingDirection.In); arg2 :Create(G,s,{Scale=(Q and 1 or 0.7)* arg .size}):Play(); arg2 :Create(F,s,{Position=Q and N.at or O}):Play();task.delay(s.Time+0.01,function()if N.id~=T then return;end; arg .pops[F]=nil;if not Q then F.Visible=false;end;G.Scale,F.Position= arg .size,N.at;end);end end)(spilled6.tbl3, spilled6.fn, spilled4.TweenService)

spilled6.tbl3.setOpen = function(arg)
	local tbl10 = spilled6.tbl3
	local open

	if arg then
		open = true
	else
		open = false
	end

	tbl10.open = open
	spilled6.tbl2.set("funhub:winOpen", spilled6.tbl3.open)
	spilled6.tbl3.motion = (spilled6.tbl3.motion or 0) + 1
	local motion = spilled6.tbl3.motion

	if spilled6.tbl3.open then
		if not spilled4.Frame.Visible then
			spilled4.Frame.Visible = true
			local Frame8 = spilled4.Frame
			spilled4.UIScale.Scale = 0.88 * spilled6.tbl3.size
			Frame8.BackgroundTransparency = 1
		end

		spilled4.TweenService:Create(spilled4.UIScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = spilled6.tbl3.size }):Play()
		spilled6.tbl3.fade(spilled4.Frame, 0.2, { BackgroundTransparency = 0.08 })
		return
	end

	spilled6.tbl3.fade(spilled4.UIScale, 0.14, { Scale = 0.88 * spilled6.tbl3.size })
	spilled6.tbl3.fade(spilled4.Frame, 0.14, { BackgroundTransparency = 1 })

	task.delay(0.13, function()
		if spilled6.tbl3.motion ~= motion then
			return
		end
		spilled4.Frame.Visible = false
	end)
end

spilled3.n15 = bit32.bxor(spilled7.n25, 3382158287)

spilled6.tbl3.toastGui = spilled6.fn("ScreenGui", {
	Name = "FunHub_Toasts",
	ResetOnSpawn = false,
	DisplayOrder = 1003,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, spilled4.instance)

local Frame8 = spilled6.fn("Frame", {
	AnchorPoint = Vector2.new(0, 1),
	Position = UDim2.new(0, 16, 1, -16),
	Size = UDim2.new(0, 210, 0, 230),
	BackgroundTransparency = 1,
}, spilled6.tbl3.toastGui)

spilled6.tbl3.toastFlow = spilled6.fn("UIListLayout", {
	VerticalAlignment = Enum.VerticalAlignment.Bottom,
	Padding = UDim.new(0, 6),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, Frame8)

if spilled6.tbl3.mobile then
	spilled7.toastFlow = spilled6.tbl3.toastFlow
	spilled7.top = Enum.VerticalAlignment.Top
	Frame8.AnchorPoint = Vector2.new(0, 0)
	Frame8.Position = UDim2.new(0, 10, 0, 6)
	spilled7.toastFlow.VerticalAlignment = spilled7.top
	spilled6.fn("UIScale", { Scale = spilled6.tbl3.size }, Frame8)
end

spilled6.tbl3.toasts = {}
spilled6.tbl3.toastN = 0
spilled6.tbl3.toast = (function(arg, callback2, arg2, callback3, callback4, arg3) return function(F,O,D) arg .toastN= arg .toastN+1;while true do local K=# arg .toasts;if not(K>=4)then break;end;table.remove( arg .toasts,1):Destroy();end;local K= callback2 ("Frame",{Size=UDim2.new(1,0,0,44),BackgroundTransparency=1,LayoutOrder= arg .toastN}, Frame8 ); arg .toasts[# arg .toasts+1]=K;local e= callback2 ("Frame",{Name="Card",Size=UDim2.fromScale(1,1),Position=UDim2.new(-1,-40,0,0),BackgroundColor3= arg2 .bg,BackgroundTransparency=0.15,BorderSizePixel=0},K); callback3 (e,UDim.new(0,10)); callback4 (e); callback3 ( callback2 ("Frame",{Size=UDim2.fromOffset(8,8),Position=UDim2.new(0,14,0.5,-4),BackgroundColor3=O and  arg2 .slate or  arg2 .accentB,BorderSizePixel=0},e),UDim.new(1,0)); callback2 ("TextLabel",{Size=UDim2.new(1,-44,0,16),Position=UDim2.fromOffset(32,6),BackgroundTransparency=1,Text=F,TextColor3= arg2 .white,TextSize=15,FontFace= arg3 ,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd},e); callback2 ("TextLabel",{Size=UDim2.new(1,-44,0,14),Position=UDim2.fromOffset(32,23),BackgroundTransparency=1,Text=D or(O and"Enabled"or"Disabled"),TextColor3=O and  arg2 .slate or  arg2 .mute,TextSize=13,FontFace= arg3 ,TextXAlignment=Enum.TextXAlignment.Left},e);D,O= arg .fade,{};O.Position=UDim2.new(0,0,0,0);D(e,0.25,O);task.delay(2.2,function()if not(K.Parent)then return;end;local F,N= arg .fade,{};N.Position=UDim2.new(-1,-40,0,0);F(e,0.22,N);task.wait(0.24);F=table.find( arg .toasts,K);if F then table.remove( arg .toasts,F);end;K:Destroy();end);end end)(spilled6.tbl3, spilled6.fn, spilled6.theme, spilled6.fn3, spilled4.fn4, spilled4.font)

spilled6.tbl3.intro = function(callback2)
	spilled6.tbl3.introGui = spilled6.fn("ScreenGui", { Name = "FunHub_Intro", ResetOnSpawn = false, DisplayOrder = 1004 }, spilled4.instance)
	spilled6.tbl3.blur = spilled6.fn("BlurEffect", { Name = "FunHubIntro", Size = 0 }, game:GetService("Lighting"))

	local CanvasGroup = spilled6.fn("CanvasGroup", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 230, 0, 214),
		BackgroundColor3 = spilled6.theme.bg,
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
		GroupTransparency = 1,
	}, spilled6.tbl3.introGui)

	spilled6.fn3(CanvasGroup, UDim.new(0, 18))
	local UIScale2 = spilled6.fn("UIScale", { Scale = 0.85 }, CanvasGroup)
	spilled6.tbl3.logo(CanvasGroup, 128, 128, UDim2.new(0, 51, 0, 22))

	local Frame9 = spilled6.fn("Frame", {
		Size = UDim2.new(0, 150, 0, 4),
		Position = UDim2.new(0, 40, 0, 174),
		BackgroundColor3 = spilled6.theme.off,
		BorderSizePixel = 0,
	}, CanvasGroup)

	spilled6.fn3(Frame9, UDim.new(1, 0))
	local Frame10 = spilled6.fn("Frame", { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = spilled6.theme.slate, BorderSizePixel = 0 }, Frame9)
	spilled6.fn3(Frame10, UDim.new(1, 0))
	spilled6.tbl3.fade(spilled6.tbl3.blur, 0.15, { Size = 14 })
	spilled6.tbl3.fade(CanvasGroup, 0.12, { GroupTransparency = 0 })
	local tween = spilled4.TweenService:Create(UIScale2, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 })
	local play = tween.Play
	play(tween)

	task.spawn(function()
		task.wait(0.05)
		spilled4.TweenService:Create(Frame10, TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut), { Size = UDim2.new(1, 0, 1, 0) }):Play()
		task.wait(0.5)
		spilled6.tbl3.fade(CanvasGroup, 0.12, { GroupTransparency = 1 })
		spilled6.tbl3.fade(UIScale2, 0.12, { Scale = 1.08 })
		spilled6.tbl3.fade(spilled6.tbl3.blur, 0.15, { Size = 0 })
		task.wait(0.08)
		pcall(callback2)
		task.wait(0.15)
		spilled6.tbl3.introGui:Destroy()
		spilled6.tbl3.blur:Destroy()
	end)
end

local TextButton = spilled6.fn("TextButton", {
	Size = UDim2.new(0, 60, 0, 34),
	Position = UDim2.new(0, 15, 0, 120),
	BackgroundColor3 = spilled6.theme.btn,
	BackgroundTransparency = 0.1,
	Text = "Fun",
	TextColor3 = spilled6.theme.white,
	TextSize = 21,
	FontFace = spilled4.font,
	AutoButtonColor = false,
	BorderSizePixel = 0,
}, spilled4.ScreenGui)

spilled6.fn3(TextButton, UDim.new(0, 18))
spilled4.fn4(TextButton)
TextButton.TextSize = 21
spilled6.tbl3.bounce(TextButton, 1.06)
spilled4.fn6(TextButton, TextButton, "funhub:btnpos")


TextButton.MouseButton1Down:Connect(function()
	spilled3.absolutePosition = TextButton.AbsolutePosition
end)

TextButton.MouseButton1Click:Connect(function()
	if spilled6.tbl3.introBusy then
		return
	end
	local absolutePosition2 = TextButton.AbsolutePosition
	if spilled3.absolutePosition and (absolutePosition2 - spilled3.absolutePosition).Magnitude > 6 then
		return
	end
	spilled6.tbl3.setOpen(not spilled6.tbl3.open)
end)

spilled4.tbl4 = {}
local Stats = game:GetService("Stats")

spilled7.center = Enum.VerticalAlignment.Center
spilled3.left = Enum.TextXAlignment.Left

spilled4.tbl4.gui = spilled6.fn("ScreenGui", {
	Name = "FunHub_Banner",
	ResetOnSpawn = false,
	IgnoreGuiInset = false,
	DisplayOrder = 999,
	Enabled = false,
}, spilled4.instance)

spilled7.n30 = spilled3.n15

spilled4.Frame9 = spilled6.fn("Frame", {
	Name = "Bar",
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, -120),
	Size = UDim2.new(0, 300, 0, 46),
	BackgroundColor3 = spilled6.theme.bg,
	BackgroundTransparency = 0.08,
	BorderSizePixel = 0,
}, spilled4.tbl4.gui)

spilled6.fn3(spilled4.Frame9, UDim.new(0, 15))
spilled6.fn("UIScale", { Scale = spilled6.tbl3.size }, spilled4.Frame9)
spilled6.tbl3.barEdge = spilled4.fn4(spilled4.Frame9)
spilled6.tbl3.barEdge.Thickness = 1.5

spilled7.Frame11 = spilled6.fn("Frame", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundColor3 = spilled6.theme.slate,
	BorderSizePixel = 0,
	ZIndex = 0,
}, spilled4.Frame9)

spilled6.fn3(spilled7.Frame11, UDim.new(0, 15))
spilled6.fn("UIGradient", { Transparency = NumberSequence.new(0.72, 1) }, spilled7.Frame11)
spilled7.n31 = bit32.bxor(spilled3.n15, 238301274)

local Frame12 = spilled6.fn("Frame", {
	Name = "Row",
	Size = UDim2.new(1, -24, 1, 0),
	Position = UDim2.new(0, 9, 0, 0),
	BackgroundTransparency = 1,
	ZIndex = 2,
}, spilled4.Frame9)

spilled4.n26 = bit32.bxor(spilled7.n31, spilled7.n30)

local UIListLayout = spilled6.fn("UIListLayout", {
	FillDirection = Enum.FillDirection.Horizontal,
	VerticalAlignment = spilled7.center,
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, 11),
}, Frame12)

spilled7.signal = UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize")
spilled7.connect = spilled7.signal.Connect

function spilled.fn27_3()
	local Frame13 = spilled4.Frame9
	Frame13.Size = UDim2.fromOffset(math.ceil(UIListLayout.AbsoluteContentSize.X / spilled6.tbl3.size) + 24, 46)
end

spilled7.connect(spilled7.signal, spilled.fn27_3)
local n32 = 0

function spilled.fn28_4(arg, num)
	n32 += 1
	return spilled6.fn("Frame", { Size = UDim2.new(0, num, 1, 0), BackgroundTransparency = 1, LayoutOrder = n32 }, Frame12)
end

spilled4.fn26 = function(arg, num, num2, num3, num4, arg2, num5, num6, arg3, arg4, arg5)
	local tbl10 = {
		Position = UDim2.fromOffset(num, num2),
		Size = UDim2.fromOffset(num3, num4),
		BackgroundTransparency = 1,
		Text = arg2,
		TextSize = math.floor(num5 * 1.2 + 0.5),
		FontFace = arg3,
		TextColor3 = arg4,
		TextXAlignment = arg5 or spilled3.left,
	}

	local v15 = table.pack(spilled6.fn("TextLabel", tbl10, arg))
	local n = num3 % 4294967296 - num3 % 4294967296 % 1
	local n33 = bit32.band(n, 4294967295)
	local n34 = bit32.band(n33, 65535)
	local n35 = bit32.band(52698 * n34 + bit32.lshift(bit32.band(52698 * bit32.rshift(n33, 16) + 62399 * n34, 65535), 16), 4294967295)
	local n36 = bit32.band(bit32.bnot(n), 4294967295)
	local n37 = bit32.band(n36, 65535)
	local n38 = bit32.band(52698 * n37 + bit32.lshift(bit32.band(52698 * bit32.rshift(n36, 16) + 62399 * n37, 65535), 16), 4294967295)
	local n39 = bit32.bxor(num6, 300940827) + 4089433562 + (n35 % 4294967296 - n35 % 4294967296 % 1 + (n38 % 4294967296 - n38 % 4294967296 % 1))
	return n39 % 4294967296 - n39 % 4294967296 % 1, table.unpack(v15, 1, v15.n)
end

function spilled.fn29_5(num)
	return (spilled6.fn("Frame", {
		Size = UDim2.new(0, 1, 0, 20),
		Position = UDim2.new(0, 0, 0.5, -10),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.86,
		BorderSizePixel = 0,
	}, spilled.fn28_4(bit32.bxor(num, 321436467), 1)))
end

spilled6.tbl3.logo(spilled.fn28_4(spilled7.n30 + 161843016, 30), 30, 30, UDim2.new(0, 0, 0, 8))
spilled7.v15 = spilled.fn28_4(bit32.bxor(spilled7.n30, 442433368), 98)
spilled7.n33 = bit32.band(spilled7.n30, 4294967295)
spilled7.n34 = bit32.band(spilled4.n26, 4294967295)
spilled7.n35 = bit32.band(spilled7.n33, 65535)
spilled7.n36 = bit32.rshift(spilled7.n33, 16)
spilled7.n37 = bit32.band(spilled7.n34, 65535)
spilled7.n38 = bit32.band(spilled7.n35 * spilled7.n37 + bit32.lshift(bit32.band(spilled7.n35 * bit32.rshift(spilled7.n34, 16) + spilled7.n36 * spilled7.n37, 65535), 16), 4294967295)
spilled7.n39 = spilled7.n38 % 4294967296 - spilled7.n38 % 4294967296 % 1
local funhub, v16 = spilled4.fn26(spilled7.v15, 0, 6, 98, 19, "FUNHUB", 17, bit32.bxor(spilled4.n26, 207586434), spilled4.font2, Color3.new(1, 1, 1))

spilled6.tbl3.barTint = spilled6.fn("UIGradient", {
	Color = ColorSequence.new(Color3.new(1, 1, 1), spilled6.theme.slate:Lerp(Color3.new(1, 1, 1), 0.35)),
}, v16)

local TextButton2 = spilled6.fn("TextButton", {
	Name = "Discord",
	Position = UDim2.new(0, 0, 0, 24),
	Size = UDim2.new(0, 98, 0, 14),
	BackgroundTransparency = 1,
	Text = "discord.gg/funhub",
	TextSize = 13,
	FontFace = spilled4.font3,
	TextColor3 = spilled6.theme.mute,
	TextXAlignment = spilled3.left,
	AutoButtonColor = false,
}, spilled7.v15)

spilled3.n27 = bit32.bxor(spilled7.n30, spilled7.n39)
local n40 = 0

TextButton2.MouseEnter:Connect(function()
	spilled6.tbl3.fade(TextButton2, 0.15, { TextColor3 = spilled6.theme.white })
end)

TextButton2.MouseLeave:Connect(function()
	spilled6.tbl3.fade(TextButton2, 0.2, { TextColor3 = spilled6.theme.mute })
end)

TextButton2.MouseButton1Click:Connect(function()
	if pcall(function()
		setclipboard("https://" .. "discord.gg/funhub")
	end) then
		n40 += 1
		local n = n40
		TextButton2.Text = "Copied!"

		task.delay(1.2, function()
			if n40 ~= n then
				return
			end
			TextButton2.Text = "discord.gg/funhub"
		end)

		return
	end
end)

spilled7.n41 = bit32.bxor(spilled4.n26, 262129688)
spilled.fn29_5(spilled7.n41)
spilled7.v17 = spilled.fn28_4(bit32.bxor(funhub, 17238450), 30)
local num, label = spilled4.fn26(spilled7.v17, 0, 7, 30, 18, "0", 16, bit32.bxor(spilled7.n39, 635724466), spilled4.font, spilled6.theme.white, Enum.TextXAlignment.Center)
spilled4.fn26(spilled7.v17, 0, 25, 30, 12, "FPS", 10, spilled3.n27 - 753317227, spilled4.font3, spilled6.theme.mute, Enum.TextXAlignment.Center)
spilled7.n42 = bit32.bxor(spilled7.n39, 639905320)
spilled.fn29_5(spilled7.n42)
spilled7.v18 = spilled.fn28_4(bit32.bxor(num, 17238450), 56)
local v19, label2 = spilled4.fn26(spilled7.v18, 0, 7, 34, 18, "0", 16, bit32.bxor(funhub, 300940827), spilled4.font, spilled6.theme.white, Enum.TextXAlignment.Center)
spilled7.n43 = bit32.band(spilled7.n39, 4294967295)
spilled7.n44 = bit32.band(funhub, 4294967295)
spilled7.n45 = bit32.band(spilled7.n43, 65535)
spilled7.n46 = bit32.rshift(spilled7.n43, 16)
spilled7.n47 = bit32.band(spilled7.n44, 65535)
spilled7.n48 = bit32.band(spilled7.n45 * spilled7.n47 + bit32.lshift(bit32.band(spilled7.n45 * bit32.rshift(spilled7.n44, 16) + spilled7.n46 * spilled7.n47, 65535), 16), 4294967295)
spilled4.n28 = spilled7.n48 % 4294967296 - spilled7.n48 % 4294967296 % 1
spilled4.n29 = 34
spilled4.fn26(spilled7.v18, 0, 25, spilled4.n29, 12, "PING", 10, bit32.bxor(num, 300940827), spilled4.font3, spilled6.theme.mute, Enum.TextXAlignment.Center)
local list3 = {}
spilled4.Frame10 = 1

for i = 1, 4, spilled4.Frame10 do
	spilled4.Frame10 = {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromOffset(38 + (i - 1) * 5, 30),
		Size = UDim2.fromOffset(3, 3 + i * 3),
		BackgroundColor3 = spilled6.theme.off,
		BorderSizePixel = 0,
	}

	list3[i] = spilled6.fn("Frame", spilled4.Frame10, spilled7.v18)
	spilled6.fn3(list3[i], UDim.new(1, 0))
end

spilled4.tbl4.show = function()
	spilled4.TweenService:Create(spilled4.Frame9, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, 0, 0, 8) }):Play()
end

local n49 = 0
local num2 = os.clock()
spilled7.connect2 = spilled6.tbl.connect
spilled7.renderStepped = game:GetService("RunService").RenderStepped
spilled7.v20 = (function(arg, arg2) return function() n49 +=1;local O=os.clock();if O- num2 <0.5 then return;end;local D,K=math.floor( n49 /(O- num2 )+0.5),0; n49 , num2 =0,O;pcall(function()K=math.floor( Stats .Network.ServerStatsItem["Data Ping"]:GetValue()+0.5);end); label .Text, label2 .Text=tostring(D),tostring(K);O=K<80 and 4 or K<140 and 3;D=O or K<220 and 2;local F,L=D or 1,ipairs;for N,e in L( list3 )do D,O= arg .fade,{};O.BackgroundColor3=N<=F and  arg2 .slate or  arg2 .off;D(e,0.25,O);end;end end)(spilled6.tbl3, spilled6.theme)
spilled7.connect2(spilled7.renderStepped, spilled7.v20)
local tbl10 = {}

for _, key in ipairs({ "Main", "Visual", "Player", "Utils" }) do
	spilled7.n__4 = bit32.bxor(spilled4.n26, 298068632)
	spilled7.n50 = bit32.bxor(spilled4.n26, spilled3.n14)
	tbl10[key] = spilled3.fn23(key, spilled7.n__4)
	spilled4.n26 = bit32.bxor(spilled7.n50, 355747096)
end

spilled4.fn22(math.clamp(tonumber(spilled6.tbl2.get("funhub:tab", 1)) or 1, 1, #spilled4.list))

local color2 = Color3.new(0.43529412150382996, 0.51372551918029785, 0.65098041296005249)
spilled7.n51 = spilled3.n27 + 1320797162

local Frame13 = spilled6.fn("Frame", {
	Name = "Search",
	Size = UDim2.new(1, -24, 0, 28),
	Position = UDim2.new(0, 12, 0, 86),
	BackgroundColor3 = Color3.new(0.058823529630899429, 0.070588238537311554, 0.11372549086809158),
	BackgroundTransparency = 0.08,
	BorderSizePixel = 0,
}, spilled4.Frame)

spilled6.fn3(Frame13, UDim.new(1, 0))
local UIStroke = spilled6.fn("UIStroke", { Color = spilled6.theme.border, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Frame13)

spilled7.Frame14 = spilled6.fn("Frame", {
	Size = UDim2.new(0, 9, 0, 9),
	Position = UDim2.new(0, 11, 0, 9),
	BackgroundTransparency = 1,
}, Frame13)

spilled6.fn3(spilled7.Frame14, UDim.new(1, 0))
local UIStroke2 = spilled6.fn("UIStroke", { Color = color2, Thickness = 1.5 }, spilled7.Frame14)
spilled7.n52 = bit32.bxor(spilled4.n26, spilled4.n28)

spilled7.TextButton3 = {
	Size = UDim2.new(0, 5, 0, 2),
	Position = UDim2.new(0, 8, 0, 9),
	Rotation = 45,
	BackgroundColor3 = color2,
	BorderSizePixel = 0,
}

local Frame15 = "Frame"
local gui = spilled7.Frame14
local TextButton4 = spilled6.fn(Frame15, spilled7.TextButton3, gui)
spilled7.n53 = bit32.band(spilled7.n51, 4294967295)
spilled7.n54 = bit32.band(spilled7.n53, 65535)
spilled7.n55 = bit32.band(spilled7.n54 * 4974 + bit32.lshift(bit32.band(spilled7.n54 * 0 + bit32.rshift(spilled7.n53, 16) * 4974, 65535), 16), 4294967295)
spilled7.n56 = spilled7.n55 % 4294967296 - spilled7.n55 % 4294967296 % 1
spilled7.label3 = { Name = "Input", Size = UDim2.new(1, -62, 1, 0) }
local flag2 = false

if not flag2 then
	spilled7.label3.Position = UDim2.new(0, 30, 0, 0)
	spilled7.label3.BackgroundTransparency = 1
	spilled7.label3.Text = ""
	spilled7.label3.PlaceholderText = "Search"
	spilled7.label3.PlaceholderColor3 = color2
	spilled7.label3.TextColor3 = spilled6.theme.white
	spilled7.label3.TextSize = 15
	spilled7.label3.FontFace = spilled4.font
	spilled7.label3.TextXAlignment = Enum.TextXAlignment.Left
	spilled7.label3.ClearTextOnFocus = false
	spilled7.label3.ClipsDescendants = true
	local TextBox = spilled6.fn("TextBox", spilled7.label3, Frame13)

	local TextButton5 = spilled6.fn("TextButton", {
		Size = UDim2.new(0, 24, 0, 28),
		Position = UDim2.new(1, -28, 0, 0),
		BackgroundTransparency = 1,
		Text = "×",
		TextColor3 = color2,
		TextSize = 21,
		FontFace = spilled4.font,
		AutoButtonColor = false,
		Visible = false,
	}, Frame13)

	spilled7.n57 = spilled4.n28 + 2217507610
	spilled7.n58__2 = bit32.bxor(spilled7.n52, spilled7.n56)

	local Frame16 = spilled6.fn("Frame", {
		Name = "Results",
		Size = UDim2.new(1, -24, 0, 30),
		Position = UDim2.new(0, 12, 0, 118),
		BackgroundColor3 = spilled6.theme.bg,
		BackgroundTransparency = 0.02,
		BorderSizePixel = 0,
		Visible = false,
		Active = true,
		ClipsDescendants = true,
		ZIndex = 15,
	}, spilled4.Frame)

	spilled6.fn3(Frame16, UDim.new(0, 10))
	spilled4.fn4(Frame16)

	local TextLabel2 = spilled6.fn("TextLabel", {
		Size = UDim2.new(1, -20, 0, 20),
		Position = UDim2.new(0, 12, 0, 5),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = color2,
		TextSize = 13,
		FontFace = spilled4.font,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, Frame16)

	local list4 = {}
	local list5 = {}
	local n59 = 1
	spilled7.n60__2 = bit32.rshift(spilled7.n57, 28)
	local spilled2 = {}; function spilled2.fn30_0(F)return(F:lower():gsub("[^%w%s]"," "):gsub("%s+"," "):gsub("^ ",""):gsub(" $",""));end

	function spilled2.fn31_1(text, text2)
		local tbl11 = {}

		for i = 0, #text2 do
			tbl11[i] = i
		end

		for i = 1, #text do
			local tbl12 = { [0] = i }

			for i2 = 1, #text2 do
				local min = math.min
				local n = tbl12[i2 - 1] + 1
				local n61 = tbl11[i2] + 1
				local num3 = tbl11[i2 - 1]
				local n62

				if text:sub(i, i) == text2:sub(i2, i2) then
					n62 = 0
				else
					n62 = 1
				end

				tbl12[i2] = min(n, n61, num3 + n62)
			end

			tbl11 = tbl12
		end

		return tbl11[#text2]
	end

	spilled6.tbl3.guess = function(arg, list6)
		local function fn32(num3, text)
			local str2 = text:lower()
			local n = bit32.bxor(num3, 342094028)
			return str2:gsub("[^%w]", ""), n
		end

		local v21, v22 = fn32(79160059, arg)

		if v21 ~= "" then
			local n = 0.45
			local v23

			for _, v24 in ipairs(list6) do
				local text = fn32(79160059, v24)
				local n61 = spilled2.fn31_1(v21, text) / math.max(#v21, #text)
				local n62

				if text:sub(1, #v21) ~= v21 then
					if text:find(v21, 1, true) then
						n62 = math.min(n61, 0.1 + #text / 1000)
					else
						n62 = n61
					end
				else
					n62 = math.min(n61, 0.05 + #text / 1000)
				end

				for match in v24:gmatch("%S+") do
					local list7 = fn32(79160059, match)
					n62 = math.min(n62, spilled2.fn31_1(v21, list7) / math.max(#v21, #list7) + 0.1)
				end

				if n62 < n then
					n = n62
					v23 = v24
				end
			end

			return v23
		end
	end

	function spilled2.fn32_2(text, text2)
		if text2 ~= text then
			if text2:find(text, 1, true) then
				return -1 + #text2 / 1000
			end
			local n = 0
			local n61 = 0

			for match in text:gmatch("%S+") do
				local n62 = 1

				for match2 in text2:gmatch("%S+") do
					local min = math.min
					local n63, min2, n64

					if match2:sub(1, #match) == match then
						n63 = 0.05
					else
						n63 = spilled2.fn31_1(match, match2) / math.max(#match, #match2)
					end

					min2 = min
					n64 = n62
					n62 = min2(n64, n63)
				end

				if not (n62 > 0.5) then
					n += n62
					n61 += 1
					continue
				end

				return nil
			end

			if not (n61 > 0) then
				return nil
			end
			return n / n61 + #text2 / 1000
		end

		return -2
	end

	function spilled2.fn33_3()
		for i, gui2 in ipairs(list5) do
			local backgroundTransparency

			if i == n59 then
				backgroundTransparency = 0
			else
				backgroundTransparency = 1
			end

			gui2.BackgroundTransparency = backgroundTransparency
		end
	end

	function spilled2.fn34_4(arg)
		local v21 = list4[arg]
		if not v21 then
			return
		end
		TextBox.Text = ""
		TextBox:ReleaseFocus()
		Frame16.Visible = false
		local tab = spilled6.tbl3.cats[v21.list].tab
		spilled4.fn22(tab)

		task.spawn(function()
			task.wait(0.05)
			local gui2 = spilled4.list2[tab]

			spilled6.tbl3.fade(gui2, 0.25, {
				CanvasPosition = Vector2.new(0, math.max(0, math.min(v21.row.AbsolutePosition.Y - gui2.AbsolutePosition.Y + gui2.CanvasPosition.Y - 40, gui2.AbsoluteCanvasSize.Y - gui2.AbsoluteWindowSize.Y))),
			})

			local UIStroke3 = spilled6.fn("UIStroke", {
				Name = "Mark",
				Color = spilled6.theme.slate,
				Thickness = 2,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			}, v21.wash)

			task.wait(0.6)
			spilled6.tbl3.fade(UIStroke3, 0.8, { Transparency = 1 })
			task.wait(0.85)
			UIStroke3:Destroy()
		end)
	end

	function spilled2.fn35_5()
		for _, instance2 in ipairs(list5) do
			instance2:Destroy()
		end

		list5 = {}
		list4 = {}
		n59 = 1
		TextButton5.Visible = TextBox.Text ~= ""
		local text = spilled2.fn30_0(TextBox.Text:sub(1, 40))

		if text ~= "" then
			for _, v21 in ipairs(spilled6.tbl3.found) do
				local v22 = spilled2.fn32_2(text, spilled2.fn30_0(v21.title))

				if v22 then
					list4[#list4 + 1] = { title = v21.title, list = v21.list, row = v21.row, wash = v21.wash, score = v22 }
				end
			end

			table.sort(list4, function(arg, arg2)
				if arg.score ~= arg2.score then
					return arg.score < arg2.score
				end
				return arg.title < arg2.title
			end)

			while #list4 > 5 do
				table.remove(list4)
			end

			local text2

			if #list4 ~= 0 then
				if not (list4[1].score >= 0) then
					text2 = "Enter to open"
				else
					text2 = "Closest matches"
				end
			else
				text2 = "Nothing found"
			end

			TextLabel2.Text = text2

			for i, v21 in ipairs(list4) do
				local TextButton6 = spilled6.fn("TextButton", {
					Name = "Result" .. i,
					Size = UDim2.new(1, -12, 0, 28),
					Position = UDim2.fromOffset(6, 27 + (i - 1) * 30),
					BackgroundColor3 = spilled6.theme.hover,
					BorderSizePixel = 0,
					Text = "",
					AutoButtonColor = false,
				}, Frame16)

				spilled6.fn3(TextButton6, UDim.new(0, 7))

				spilled6.fn("TextLabel", {
					Size = UDim2.new(1, -90, 1, 0),
					Position = UDim2.new(0, 8, 0, 0),
					BackgroundTransparency = 1,
					Text = v21.title,
					TextColor3 = spilled6.theme.white,
					TextSize = 15,
					FontFace = spilled4.font,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
				}, TextButton6)

				spilled6.fn("TextLabel", {
					Size = UDim2.new(0, 70, 1, 0),
					Position = UDim2.new(1, -78, 0, 0),
					BackgroundTransparency = 1,
					Text = spilled4.list[spilled6.tbl3.cats[v21.list].tab].Name,
					TextColor3 = spilled6.theme.slate,
					TextSize = 13,
					FontFace = spilled4.font,
					TextXAlignment = Enum.TextXAlignment.Right,
				}, TextButton6)

				local mouseEnter = TextButton6.MouseEnter
				local connect3 = mouseEnter.Connect

				connect3(mouseEnter, function()
					n59 = i
					spilled2.fn33_3()
				end)

				local mouseButton1Click = TextButton6.MouseButton1Click
				local connect4 = mouseButton1Click.Connect

				connect4(mouseButton1Click, function()
					spilled2.fn34_4(i)
				end)

				list5[i] = TextButton6
			end

			local udim22 = UDim2.new
			local n

			if #list4 == 0 then
				n = 30
			else
				n = 33 + #list4 * 30
			end

			Frame16.Size = udim22(1, -24, 0, n)
			Frame16.Visible = true
			spilled2.fn33_3()
			return
		end

		Frame16.Visible = false
	end

	Frame13.MouseEnter:Connect(function()
		if TextBox:IsFocused() then
			return
		end
		spilled6.tbl3.fade(UIStroke, 0.15, { Color = Color3.new(0.32941177487373352, 0.38431373238563538, 0.54901963472366333) })
		spilled6.tbl3.fade(Frame13, 0.15, { BackgroundColor3 = spilled6.theme.btn })
	end)

	Frame13.MouseLeave:Connect(function()
		if not TextBox:IsFocused() then
			spilled6.tbl3.fade(UIStroke, 0.2, { Color = spilled6.theme.border })
		end

		spilled6.tbl3.fade(Frame13, 0.2, { BackgroundColor3 = Color3.new(0.058823529630899429, 0.070588238537311554, 0.11372549086809158) })
	end)

	local fn36 = (function(arg, arg2, arg3) return function(F)local T,O= arg .fade,{};O.Color=F and  arg2 .slate or  arg2 .border;T( UIStroke ,0.15,O);T,O= arg .fade,{};O.Color=F and  arg2 .slate or  color2 ;T( UIStroke2 ,0.15,O);T,O= arg .fade,{};O.BackgroundColor3=F and  arg2 .slate or  color2 ;T( arg3 ,0.15,O);end end)(spilled6.tbl3, spilled6.theme, TextButton4)
	TextBox:GetPropertyChangedSignal("Text"):Connect(spilled2.fn35_5)

	TextBox.Focused:Connect(function()
		fn36(true)
		spilled2.fn35_5()
	end)

	TextBox.FocusLost:Connect(function(enterPressed)
		fn36(false)
		if enterPressed then
			spilled2.fn34_4(n59)
			return
		end
		local delay = task.delay
		local seconds

		if spilled6.tbl3.mobile then
			seconds = 0.6
		else
			seconds = 0.18
		end

		delay(seconds, function()
			if TextBox:IsFocused() then
				return
			end
			Frame16.Visible = false
		end)
	end)

	TextButton5.MouseButton1Click:Connect(function()
		TextBox.Text = ""
	end)

	spilled6.tbl.connect(spilled4.UserInputService.InputBegan, function(input)
		if TextBox:IsFocused() then
			if #list4 ~= 0 then
				if input.KeyCode ~= Enum.KeyCode.Down then
					if input.KeyCode ~= Enum.KeyCode.Up then
						return
					end
					n59 = (n59 - 2) % #list4 + 1
					spilled2.fn33_3()
					return
				end

				n59 = n59 % #list4 + 1
				spilled2.fn33_3()
				return
			end

			return
		end
	end)

	function spilled2.fn37_6(arg, arg2)
		local gui2 = { Name = "Edge", Size = UDim2.new(1, -22, 0, 26) }
		local udim22

		if arg2 then
			udim22 = UDim2.new(0, 10, 0, 118)
		else
			udim22 = UDim2.new(0, 10, 1, -36)
		end

		gui2.Position = udim22
		gui2.BackgroundColor3 = spilled6.theme.bg
		gui2.BackgroundTransparency = 1
		gui2.BorderSizePixel = 0
		gui2.ZIndex = 6
		local Frame17 = spilled6.fn("Frame", gui2, spilled4.Frame)
		local n

		if arg2 then
			n = 90
		else
			n = -90
		end

		local tbl11 = { Rotation = n, Transparency = NumberSequence.new(0, 1) }
		spilled6.fn("UIGradient", tbl11, Frame17)
		return Frame17
	end

	local gui2 = spilled2.fn37_6(spilled7.n56 + 225626803, true)
	local gui3 = spilled2.fn37_6(bit32.bxor(spilled7.n58__2, 599003579), false)
	local n61 = 0
	spilled7.connect3__2 = spilled6.tbl.connect
	spilled7.renderStepped2 = game:GetService("RunService").RenderStepped
	spilled7.v21__2 = (function(arg, tbl11, arg2) return function(F)if  arg .open then if not( arg .tab)then return;end;else return;end;local T= tbl11 [ arg .tab];local N,O= arg .bodies[T],T.CanvasPosition.Y;local D=O-N.last;N.last=O;N.lag=math.clamp((N.lag+D)*math.exp(-F*9),-160,160);if math.abs(N.lag)<0.3 then N.lag=0;end;if N.lag~=0 or N.busy then N.busy=N.lag~=0;N.frame.Position=UDim2.fromOffset(0,N.lag);end; n61 =math.max( n61 -F*1.6,math.abs(D)>0.2 and 1 or 0);T.ScrollBarImageTransparency=0.6-0.6*math.min( n61 ,1);N,D=1-math.exp(-F*12),O<T.AbsoluteCanvasSize.Y-T.AbsoluteWindowSize.Y-3; gui2 .BackgroundTransparency= gui2 .BackgroundTransparency+((O>3 and 0.1 or 1)- gui2 .BackgroundTransparency)*N; gui3 .BackgroundTransparency= gui3 .BackgroundTransparency+((D and 0.1 or 1)- gui3 .BackgroundTransparency)*N;T= arg .hover;if T then O=math.clamp(( arg2 :GetMouseLocation().X-T.wash.AbsolutePosition.X)/math.max(T.wash.AbsoluteSize.X,1),0,1)-0.5;T.x=T.x and T.x+(O-T.x)*(1-math.exp(-F*18))or O;T.light.Offset=Vector2.new(T.x,0);end;end end)(spilled6.tbl3, spilled4.list2, spilled4.UserInputService)
	spilled7.connect3__2(spilled7.renderStepped2, spilled7.v21__2)

	spilled6.tbl3.snowGui = spilled6.fn("ScreenGui", {
		Name = "FunHub_Snow",
		ResetOnSpawn = false,
		IgnoreGuiInset = false,
		DisplayOrder = 1001,
	}, spilled4.instance)

	spilled6.tbl3.flakeGui = spilled6.fn("ScreenGui", {
		Name = "FunHub_Flakes",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 997,
	}, spilled4.instance)

	spilled7.n62__2 = bit32.bxor(spilled7.n58__2, 819533709)

	spilled7.position = spilled6.fn("Frame", {
		Name = "Fog",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.new(0.79607844352722168, 0.85098040103912354, 0.94117647409439087),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 8,
	}, spilled4.Frame)

	spilled6.fn3(spilled7.position, UDim.new(0, 14))
	spilled7.tbl11 = { Rotation = 90 }
	spilled7.numberSequence = NumberSequence.new
	spilled7.n63__2 = bit32.bor(spilled7.n60__2, spilled7.n62__2)
	spilled7.v22__2 = NumberSequenceKeypoint.new(0, 0)
	spilled7.v23__2 = NumberSequenceKeypoint.new(0.3, 0.25)
	spilled7.v24__2 = NumberSequenceKeypoint.new(0.75, 0.25)
	spilled7.new = NumberSequenceKeypoint.new
	spilled7.tbl11.Transparency = spilled7.numberSequence({ spilled7.v22__2, spilled7.v23__2, spilled7.v24__2, spilled7.new(1, 0) })
	spilled6.fn("UIGradient", spilled7.tbl11, spilled7.position)
	flag2 = spilled6.fn("NumberValue", { Value = 0 })
	local list6 = {}

	for i, v25 in ipairs({ 7, 3.5, 0 }) do
		list6[i] = {
			extra = v25,
			gui = spilled6.fn("CanvasGroup", {
				Name = "Word" .. i,
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				GroupTransparency = 1,
				ZIndex = 8,
			}, spilled4.Frame),
		}
	end

	local tbl12 = {}
	spilled7.tbl13 = {}
	spilled7.tbl14 = { 0, 1, 0, 0 }
	spilled7.tbl15 = {}

	while true do
		
		
		
		
		spilled7.tbl15[1] = 0
		spilled7.tbl15[2] = 0
		spilled7.tbl15[3] = 0.95
		spilled7.tbl15[4] = 0
		spilled7.tbl13[1] = spilled7.tbl14
		spilled7.tbl13[2] = spilled7.tbl15
		spilled7.tbl13[3] = { 0, 0.48, 0.8, 0.48 }
		spilled7.n69 = bit32.bxor(spilled7.n60__2, 4294967295)
		spilled4.n67 = bit32.bxor(spilled7.n62__2, 459696508)
		spilled4.n68 = bit32.bor(spilled7.n63__2, spilled7.n69)
		spilled7.tbl22 = tbl12
		spilled7.tbl22[1] = spilled7.tbl13

		spilled7.tbl22[2] = {
			{
				0,
				0,
				0,
				0.66,
				0.1,
				0.87,
				0.3,
				0.99,
				0.5,
				1.02,
				0.7,
				0.99,
				0.9,
				0.87,
				1,
				0.66,
				1,
				0,
			},
		}

		spilled7.tbl22[3] = { { 0, 1, 0, 0, 1, 1, 1, 0 } }
		spilled7.tbl22[4] = { { 0, 0, 0, 1 }, { 1, 0, 1, 1 }, { 0, 0.5, 1, 0.5 } }

		spilled7.tbl22[5] = {
			{
				0,
				0,
				0,
				0.66,
				0.1,
				0.87,
				0.3,
				0.99,
				0.5,
				1.02,
				0.7,
				0.99,
				0.9,
				0.87,
				1,
				0.66,
				1,
				0,
			},
		}

		spilled7.tbl22[6] = {
			{
				0,
				1,
				0,
				0,
				0.6,
				0,
				0.85,
				0.08,
				0.93,
				0.24,
				0.85,
				0.4,
				0.6,
				0.48,
				0,
				0.48,
			},
			{ 0.6, 0.48, 0.9, 0.57, 1, 0.74, 0.9, 0.92, 0.6, 1, 0, 1 },
		}

		local fn41 = (function(callback2, arg, callback3, arg2) return function(F,G,T,O,D,K)local k,w=math.sqrt((T-F)^2+(O-G)^2),ipairs;for n,c in w( list6 )do n=D+c.extra;local L= callback2 ("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromOffset(F,G),Size=UDim2.fromOffset(n,n),Rotation=math.deg(math.atan2(O-G,T-F)),BackgroundColor3= arg .bg,BorderSizePixel=0},c.gui); callback3 (L,UDim.new(1,0)); arg2 :Create(L,TweenInfo.new(K,Enum.EasingStyle.Linear),{Position=UDim2.fromOffset((F+T)/2,(G+O)/2),Size=UDim2.fromOffset(k+n,n)}):Play();end;task.wait(K);end end)(spilled6.fn, spilled6.theme, spilled6.fn3, spilled4.TweenService)
		spilled7.spawn__2 = task.spawn
		spilled7.callback2 = (function(arg, arg2, arg3, arg4, value) return function()while  arg .alive do while true do local F= arg .alive and not  arg2 .open;if not F then break;end;task.wait(0.3);end; arg2 .fade( arg3 ,2,{BackgroundTransparency=0.78});task.wait(2); arg4 .Value=1; value ();task.wait(4); arg2 .fade( arg4 ,2.5,{Value=0});task.wait(2.6);local F=ipairs;for L,L in F( list6 )do L.gui:ClearAllChildren();end;task.wait(2);end;end end)(spilled6.tbl, spilled6.tbl3, spilled7.position, flag2, (function(list7) return function()local F,O={},ipairs;for D,K in O( list7 )do local L=( 350 -6* 32 -5* 21 )/2+(D-1)*( 32 + 21 );if D==1 then F[#F+1]=L;elseif D==3 then F[#F+1]=L;elseif D==4 then F[#F+1]=L;end;D=ipairs;for N,Q in D(K)do N=#Q-3;for D=1,N,2 do local N,K,k,w=L+Q[D]* 32 , 212 +Q[D+1]* 66 ,L+Q[D+2]* 32 , 212 +Q[D+3]* 66 ; fn41 (N,K,k,w,7,math.sqrt((k-N)^2+(w-K)^2)/330);end;task.wait(0.06);end;end;O=F[math.random(#F)]; fn41 (O, 212 + 66 ,O, 212 + 66 +math.random(20,38),2,1.6);end end)(tbl12))
		spilled7.spawn__2(spilled7.callback2)
		local n70 = 1
		spilled3.v25 = (function(arg, arg2) return function()local F,s,G=pairs, arg .cats,1;for T,T in F(s)do G=if T.tab== arg .tab then 0.38 else G;end; n70 +=(G- n70 )*0.1;F=ipairs;for L,s in F( list6 )do s.gui.GroupTransparency=1- arg2 .Value* n70 *({0.22,0.3,0.6})[L];end;end end)(spilled6.tbl3, flag2)
		spilled7.n71__2 = bit32.band(spilled4.n67, 4294967295)
		spilled7.n72__2 = bit32.band(0, 65535)
		spilled7.n73 = bit32.rshift(0, 16)
		spilled7.n74__2 = bit32.band(spilled7.n71__2, 65535)
		spilled7.n75__2 = bit32.band(spilled7.n72__2 * spilled7.n74__2 + bit32.lshift(bit32.band(spilled7.n72__2 * bit32.rshift(spilled7.n71__2, 16) + spilled7.n73 * spilled7.n74__2, 65535), 16), 4294967295)
		spilled7.n76__2 = spilled7.n75__2 % 4294967296 - spilled7.n75__2 % 4294967296 % 1

		spilled7.Frame18 = spilled6.fn("Frame", {
			Name = "Ledge",
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			ZIndex = 9,
		}, spilled4.Frame)

		spilled4.tbl16 = {}
		spilled4.tbl17 = {}
		spilled4.tbl18 = {}
		local tbl23 = {}
		local tbl24 = {}
		local tbl25 = {}
		spilled3.fn38 = (function(tbl26, helper) return function()local F,Q=math.random()*6,math.random()*6;for s=1, 350 ,1 do  tbl26 [s]=4.6+0.6*math.sin(s*0.05+F);end;F=math.random(-20,10);while F< 350  do local s,G,T,O=math.random(38,105),math.random(75,125)/10,math.random(18,34),math.max(1,F);local D=math.min( 350 ,F+s);for L=O,D,1 do local O= helper ((L-F)/T)* helper ((F+s-L)/T); tbl26 [L]=math.max( tbl26 [L],4.6+(G-4.6+0.6*math.sin(L*0.08+Q))*O);end;F=F+s+math.random(-8,26);end;end end)(spilled4.tbl17, function(F)F=math.clamp(F,0,1);return F*F*(3-2*F);end)
		spilled3.fn38()

		for i = 1, 350 do
			spilled7.n__9 = math.min(i - 0.5, 350 - i + 0.5)

			if spilled7.n__9 < 14 then
				spilled4.tbl18[i] = 14 - math.sqrt(math.max(196 - (14 - spilled7.n__9) ^ 2, 0))
			else
				spilled4.tbl18[i] = 0
			end

			spilled4.tbl16[i] = spilled4.tbl17[i]

			if spilled7.n__9 > 1 then
				tbl23[i] = spilled6.fn("Frame", {
					Name = "Slab",
					BackgroundColor3 = Color3.new(0.89803922176361084, 0.89803922176361084, 0.89803922176361084),
					BorderSizePixel = 0,
					Size = UDim2.new(0, 1, 0, 0),
				}, spilled7.Frame18)

				spilled7.n77 = bit32.bxor(spilled4.n67, 388493001)

				tbl24[i] = spilled6.fn("Frame", {
					Name = "Tip",
					BackgroundColor3 = Color3.new(0.89803922176361084, 0.89803922176361084, 0.89803922176361084),
					BorderSizePixel = 0,
					Size = UDim2.new(0, 1, 0, 1),
					BackgroundTransparency = 1,
				}, spilled7.Frame18)

				spilled4.n67 = bit32.bxor(spilled7.n77, 388493001)
			end
		end

		local list7 = {}

		for i = 1, 80 do
			spilled7.n__8 = math.random(8, 342)

			list7[i] = {
				x = spilled7.n__8,
				deep = math.random(10, 110) / 10,
				gui = spilled6.fn("Frame", {
					Name = "Speck",
					Size = UDim2.new(0, 1, 0, 1),
					BackgroundColor3 = Color3.new(0.82745099067687988, 0.82745099067687988, 0.82745099067687988),
					BorderSizePixel = 0,
					Visible = false,
					ZIndex = 2,
				}, spilled7.Frame18),
			}

			list7[i].gui.Position = UDim2.fromOffset(spilled7.n__8 - 1, 400 - math.floor(spilled4.tbl18[spilled7.n__8] + list7[i].deep))
		end

		spilled3.fn39 = (function(tbl26, tbl27) return function()for F=1, 350 ,1 do local L= tbl23 [F];if L then if math.abs( tbl26 [F]-( tbl25 [F]or-9))>0.06 then  tbl25 [F]= tbl26 [F];local N= 400 - tbl27 [F];local Q=N- tbl26 [F];local s=math.ceil(Q);L.Position,L.Size=UDim2.fromOffset(F-1,s),UDim2.fromOffset(1,math.max(math.floor(N)-s,0)); tbl24 [F].Position, tbl24 [F].BackgroundTransparency=UDim2.fromOffset(F-1,s-1),1-math.clamp(s-Q,0,1);end;end;end;local F=ipairs;for L,N in F( list7 )do L= tbl26 [N.x]>N.deep+1.2;if L~=N.show then N.show,N.gui.Visible=L,L;end;end;end end)(spilled4.tbl16, spilled4.tbl18)
		spilled4.v26 = Vector2.new()
		spilled4.n64 = 1
		spilled4.v27 = Vector2.new(1, 1)
		spilled3.fn40 = function(F,s,G)F.Position=UDim2.fromScale(( spilled4.v26 .X+s* spilled4.n64 )/ spilled4.v27 .X,( spilled4.v26 .Y+( 400 +G)* spilled4.n64 )/ spilled4.v27 .Y);end

		local function fn42(arg, num3, arg2, num4, num5, arg3, arg4)
			local Frame19 = spilled6.fn("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(num3, num4),
				Size = UDim2.fromScale(num5, num5),
				BackgroundColor3 = arg3,
				BorderSizePixel = 0,
				ZIndex = arg4,
			}, arg)

			spilled6.fn3(Frame19, UDim.new(1, 0))
			return Frame19
		end

		spilled4.Frame17 = spilled6.fn("Frame", {
			Name = "Ball",
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			Visible = false,
		}, spilled6.tbl3.snowGui)

		for _, v31 in ipairs({
			{ 0.5, 0.5, 0.94 },
			{ 0.545, 0.47, 0.9 },
			{ 0.465, 0.45, 0.88 },
			{ 0.47, 0.545, 0.89 },
			{ 0.54, 0.54, 0.86 },
		}) do
			fn42(spilled4.Frame17, v31[1], bit32.bxor(spilled7.n76__2, 151665987), v31[2], v31[3], Color3.new(0.89803922176361084, 0.89803922176361084, 0.89803922176361084), 1)
		end

		for i = 1, 26 do
			spilled7.n__6 = math.random() * 6.28
			spilled7.n77__4 = 0.12 + 0.3 * math.random()
			fn42(spilled4.Frame17, 0.5 + math.cos(spilled7.n__6) * spilled7.n77__4, bit32.bxor(spilled4.n68, 4223420835), 0.5 + math.sin(spilled7.n__6) * spilled7.n77__4, 0.022 + math.random() * 0.02, Color3.new(0.82745099067687988, 0.82745099067687988, 0.82745099067687988), 2)
		end

		spilled4.n65 = bit32.bxor(spilled4.n67, 48626933)
		spilled4.tbl19 = { mass = 0, turn = 0, size = 0 }
		spilled3.v28 = (function(arg) return function()local F,e=math.min,math.sqrt( arg .mass/3.141592653589793);return F(e, 27 );end end)(spilled4.tbl19)
		spilled4.tbl20 = {}

		for i = 1, 10 do
			spilled7.n__5 = math.random(3, 5)

			spilled7.Frame19__3 = spilled6.fn("Frame", {
				Name = "Crumb",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Size = UDim2.fromOffset(spilled7.n__5, spilled7.n__5),
				BackgroundColor3 = Color3.new(0.89803922176361084, 0.89803922176361084, 0.89803922176361084),
				BorderSizePixel = 0,
				Visible = false,
			}, spilled6.tbl3.snowGui)

			spilled6.fn3(spilled7.Frame19__3, UDim.new(0.44999998807907104, 0))
			spilled4.tbl20[i] = { gui = spilled7.Frame19__3 }
		end

		local fn43 = (function(list8) return function(F,N,e,Q)local s=ipairs;for G,G in s( list8 )do if not(G.live)then G.live=true;G.x=F;G.y=N;G.vx=e;G.vy=Q;G.gui.Visible=true;return;end;end;end end)(spilled4.tbl20)
		spilled3.v29 = (function(tbl26) return function(F,e)local Q,s,G=math.max(1,math.floor(math.min(F,e))),math.min( 350 ,math.ceil(math.max(F,e))),0;for F=Q,s,1 do if  tbl26 [F]>0.6 then G=G+ tbl26 [F]-0.6; tbl26 [F]=0.6;else end;end;return G;end end)(spilled4.tbl16)
		spilled4.position2 = nil
		spilled4.vector2 = nil
		spilled4.mass = 0
		spilled7.connect4 = spilled6.tbl.connect
		spilled7.inputChanged__2 = spilled4.UserInputService.InputChanged
		spilled7.v31__2 = (function(arg, arg2) return function(F)if F.UserInputType== arg  then  spilled4.position2 =F.Position;elseif F.UserInputType== arg2  then  spilled4.position2 =F.Position;end;end end)(spilled4.mouseMovement, spilled4.touch)
		spilled7.connect4(spilled7.inputChanged__2, spilled7.v31__2)
		spilled7.n77__3 = bit32.band(spilled4.n68, 4294967295)
		spilled7.n78 = bit32.band(spilled7.n77__3, 65535)
		spilled7.n79 = bit32.band(spilled7.n78 * 14874 + bit32.lshift(bit32.band(spilled7.n78 * 0 + bit32.rshift(spilled7.n77__3, 16) * 14874, 65535), 16), 4294967295)
		spilled7.n63__2 = spilled7.n79 % 4294967296 - spilled7.n79 % 4294967296 % 1

		spilled6.tbl.connect(spilled4.UserInputService.InputBegan, function(input)
			if input.UserInputType ~= spilled4.touch then
				return
			end
			spilled4.position2 = input.Position
			spilled4.vector2 = nil
		end)

		spilled6.tbl.connect(spilled4.UserInputService.InputEnded, function(input)
			if input.UserInputType ~= spilled4.touch then
				return
			end
			spilled4.position2 = nil
			spilled4.vector2 = nil
		end)

		spilled3.v30 = (function(callback3, arg, callback4, gui4) return function(F,O,D,K)local k=O-F;local w,n=math.clamp(k/K,-1000,1000), callback3 ();if  arg .live then if  arg .falling then return;elseif D<-n*2-12 then return;elseif D>16 then return;end;local c,R=math.min(F,O)-n-6,math.max(F,O)+n+6;if  arg .x<c then return;elseif  arg .x>R then return;elseif math.abs(k)<0.2 then return;end; arg .vx= arg .vx+(w- arg .vx)*(1-math.exp(-K*26));R=O+(k>0 and 3 or-3)- arg .x;if math.abs(R)<n+40 then  arg .vx= arg .vx+math.clamp(R*5,-160,160);end;return;end;if D<-22 then return;elseif D>14 then return;elseif math.abs(k)<0.2 then return;elseif math.max(F,O)<1 then return;elseif math.min(F,O)> 350  then return;end;K=k>0 and 1 or-1; spilled4.mass += callback4 (F-K*3,O+K*5);if math.abs(w)>420 then if math.random()<0.3 then  fn43 (math.clamp(O,4, 350 -4),-8,w*0.35+math.random(-60,60),-math.random(90,230));end;end;if  spilled4.mass >55 then  arg .live, arg .falling, arg .mass=true,false, spilled4.mass ; arg .size=1; arg .x, arg .vx=math.clamp(O+K*3,3, 350 -3),w*0.8; arg .vy=0; spilled4.mass =0; arg .y=- callback3 (); gui4 .Visible=true;end;end end)(spilled3.v28, spilled4.tbl19, spilled3.v29, spilled4.Frame17)
		spilled3.tbl21 = {}

		for i = 1, 35 do
			
			

			if math.random() < 0.7 then
				spilled4.gui4 = { Name = "Flake" }
				spilled4.udim22 = UDim2.fromOffset(2, 2)
			else
				spilled4.gui4 = { Name = "Flake" }
				spilled4.udim22 = UDim2.fromOffset(3, 3)
			end

			spilled4.gui4.Size = spilled4.udim22
			spilled4.gui4.BackgroundColor3 = Color3.new(0.7450980544090271, 0.7450980544090271, 0.7450980544090271)
			spilled4.gui4.BackgroundTransparency = math.random(25, 65) / 100
			spilled4.gui4.BorderSizePixel = 0
			spilled7.Frame19__2 = spilled6.fn("Frame", spilled4.gui4, spilled6.tbl3.flakeGui)
			spilled6.fn3(spilled7.Frame19__2, UDim.new(0.40000000596046448, 0))

			spilled3.tbl21[i] = {
				gui = spilled7.Frame19__2,
				x = math.random(),
				y = math.random(),
				speed = math.random(24, 58),
				sway = math.random(4, 14),
				at = math.random() * 6.28,
			}
		end

		spilled3.n66 = bit32.bor(spilled7.n76__2, spilled4.n65)

		spilled7.Frame19 = spilled6.fn("Frame", {
			Name = "Snowfall",
			Size = UDim2.new(1, -4, 1, 0),
			Position = UDim2.new(0, 2, 0, 0),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			ZIndex = 0,
		}, spilled4.Frame)

		local list8 = {}

		for i = 1, 24 do
			
			

			if math.random() < 0.6 then
				spilled4.gui4 = { Name = "Flake" }
				spilled4.udim22 = UDim2.fromOffset(2, 2)
			else
				spilled4.gui4 = { Name = "Flake" }
				spilled4.udim22 = UDim2.fromOffset(3, 3)
			end

			spilled4.gui4.Size = spilled4.udim22
			spilled4.gui4.BackgroundColor3 = Color3.new(0.89803922176361084, 0.89803922176361084, 0.89803922176361084)
			spilled7.n__3 = bit32.bxor(spilled4.n65, 505974056)
			spilled4.gui4.BackgroundTransparency = math.random(20, 60) / 100
			spilled4.gui4.BorderSizePixel = 0
			spilled4.gui4.ZIndex = 0
			spilled7.Frame20 = spilled6.fn("Frame", spilled4.gui4, spilled7.Frame19)
			spilled6.fn3(spilled7.Frame20, UDim.new(1, 0))

			list8[i] = {
				gui = spilled7.Frame20,
				x = math.random(4, 342),
				y = math.random(0, 386),
				speed = math.random(22, 48),
				sway = math.random(3, 9),
				at = math.random() * 6.28,
			}

			spilled4.n65 = bit32.bxor(spilled7.n__3, 505974056)
		end

		spilled7.v32__2 = (function(tbl26, tbl27, tbl28) return function(F,T)local O=ipairs;for D,K in O( list8 )do K.y=K.y+K.speed*F;D=math.clamp(K.x+math.sin(T*0.8+K.at)*K.sway,1, 350 -1);local F=math.clamp(math.floor(D+1),1, 350 );if K.y>= 400 - tbl26 [F]- tbl27 [F]-1 then local L,Q=math.max(F-3,1),math.min(F+3, 350 );for F=L,Q,1 do  tbl27 [F]=math.max( tbl27 [F],math.min( tbl27 [F]+0.3, tbl28 [F]));end;K.x=math.random(4, 350 -8);K.y=-4;end;K.gui.Position=UDim2.fromScale(D/( 350 -4),K.y/ 400 );end;end end)(spilled4.tbl18, spilled4.tbl16, spilled4.tbl17)
		local n = 0
		local n80 = 0
		spilled3.fn39()
		spilled7.connect5 = spilled6.tbl.connect
		spilled7.renderStepped3 = game:GetService("RunService").RenderStepped
		spilled7.v33__2 = (function(arg, arg2, gui4, list9, callback3, callback4, callback5, arg3, callback6, gui5, callback7, callback8, callback9, list10, tbl26, tbl27, callback10) return function(F) arg .snowGui.Enabled, arg .flakeGui.Enabled= arg .open and  arg2 .Enabled, arg .open and  arg2 .Enabled;if not( arg .open)then  spilled4.vector2 =nil;return;end;F=math.clamp(F,0.004166666666666667,0.04); n +=F; spilled4.v26 , spilled4.n64 , spilled4.v27 = gui4 .AbsolutePosition,math.max( gui4 .AbsoluteSize.X/ 350 ,0.01), arg .snowGui.AbsoluteSize;local N,s= arg .flakeGui.AbsoluteSize,ipairs;for L,L in s( list9 )do L.y=L.y+L.speed*F/math.max(N.Y,1);if L.y>1.01 then L.x=math.random();L.y=-0.02;end;L.gui.Position=UDim2.fromScale(L.x+math.sin( n *0.7+L.at)*L.sway/math.max(N.X,1),L.y);end; callback3 (F, n );if  spilled4.position2 then N,s=( spilled4.position2 .X- spilled4.v26 .X)/ spilled4.n64 ,( spilled4.position2 .Y- spilled4.v26 .Y)/ spilled4.n64 ;local L=N>-90 and N< 350 +90 and s>-120 and s< 400 +40;if L then if  spilled4.vector2 then  callback4 ( spilled4.vector2 .X,N,s- 400 ,F);end;end; spilled4.vector2 =L and Vector2.new(N,s)or nil;end; callback5 ();if  arg3 .live then s,N= callback6 (), arg3 .x;if  arg3 .falling then  arg3 .vy= arg3 .vy+ 1500 *F; arg3 .x, arg3 .y= arg3 .x+ arg3 .vx*F, arg3 .y+ arg3 .vy*F;if  spilled4.v26 .Y+( 400 + arg3 .y-s)* spilled4.n64 > spilled4.v27 .Y+20 then  arg3 .live=false; gui5 .Visible=false; arg3 .mass=0; callback7 ();end;else  arg3 .vx= arg3 .vx*math.exp(-0.55*F);if math.abs( arg3 .vx)<4 then  arg3 .vx=0;end; arg3 .x= arg3 .x+ arg3 .vx*F;if  arg3 .x~=N then local L=math.min(s*0.45,9); arg3 .mass= arg3 .mass+ callback8 (math.min(N, arg3 .x)-L,math.max(N, arg3 .x)+L);end; arg3 .y=- callback6 ()-0.6;if  arg3 .x<1 or  arg3 .x> 350 -1 then  arg3 .falling=true; arg3 .vy=0;if math.abs( arg3 .vx)<60 then  arg3 .vx= arg3 .x<1 and-60 or 60;end;end;end; arg3 .size= arg3 .size+( callback6 ()- arg3 .size)*(1-math.exp(-F*14)); arg3 .turn=( arg3 .turn+math.deg(( arg3 .x-N)/math.max( arg3 .size,4)))%360;if not( arg3 .falling)then  arg3 .y=- arg3 .size-0.6;end; gui5 .Size=UDim2.fromScale( arg3 .size*2* spilled4.n64 / spilled4.v27 .X, arg3 .size*2* spilled4.n64 / spilled4.v27 .Y); gui5 .Rotation= arg3 .turn; callback9 ( gui5 , arg3 .x, arg3 .y);end;s=ipairs;for L,L in s( list10 )do if L.live then L.vy=L.vy+ 1500 *0.7*F;L.x,L.y=L.x+L.vx*F,L.y+L.vy*F;if L.vy>0 and L.y>-2 and L.y<14 and L.x>0 and L.x< 350  then L.live,L.gui.Visible=false,false;elseif  spilled4.v26 .Y+( 400 +L.y)* spilled4.n64 > spilled4.v27 .Y+10 then L.live,L.gui.Visible=false,false;else  callback9 (L.gui,L.x,L.y);end;end;end; spilled4.mass =math.max( spilled4.mass -F*6,0); n80 +=F;if  n80 <0.05 then return;end;s=false;for F=1, 350 ,1 do if  tbl26 [F]< tbl27 [F]-0.01 then  tbl26 [F]=math.min( tbl26 [F]+( tbl26 [F]<2.4 and 0.3 or 0.11)* n80 , tbl27 [F]);s=true;else end;end; n80 =0;if not s then return;end;for F=1,4,1 do s= 350 -1;for L=1,s,1 do F= tbl26 [L]- tbl26 [L+1];N=math.abs(F)-0.5;if N>0 then local e=(F>0 and 1 or-1)*N*0.4; tbl26 [L], tbl26 [L+1]= tbl26 [L]-e, tbl26 [L+1]+e;end;end;end; callback10 ();end end)(spilled6.tbl3, spilled4.ScreenGui, spilled4.Frame, spilled3.tbl21, spilled7.v32__2, spilled3.v30, spilled3.v25, spilled4.tbl19, spilled3.v28, spilled4.Frame17, spilled3.fn38, spilled3.v29, spilled3.fn40, spilled4.tbl20, spilled4.tbl16, spilled4.tbl17, spilled3.fn39)
		spilled7.connect5(spilled7.renderStepped3, spilled7.v33__2)
		spilled6.tbl3.refresh = (function(arg) return function()local F=ipairs;for N,N in F( arg .rows)do pcall(N.paint);end;end end)(spilled6.tbl3)

		spilled6.tbl.connect(spilled4.UserInputService.InputBegan, function(input, arg)
			if arg then
				return
			end

			if spilled6.tbl3.introBusy then
				return
			end

			if input.UserInputType ~= Enum.UserInputType.Keyboard then
				return
			end

			if spilled4.tbl9 then
				return
			end

			if os.clock() - (spilled6.tbl3.keySetAt or -9) < 0.15 then
				return
			end

			if input.KeyCode ~= Enum.KeyCode.LeftControl and input.KeyCode ~= Enum.KeyCode.RightControl then
				local name = input.KeyCode.Name

				for k, v34 in pairs(tbl8) do
					if spilled.fn21_2(k) == name then
						task.spawn(v34)
					end
				end

				return
			end

			spilled6.tbl3.setOpen(not spilled6.tbl3.open)
		end)

		local n81 = 0
		local n82 = 0
		spilled7.connect6 = spilled6.tbl.connect
		spilled7.heartbeat = game:GetService("RunService").Heartbeat
		spilled7.v34__2 = (function(arg) return function(F) n81 +=F;if  n81 <0.025 then return;end;F=math.min( n81 ,0.1); n82 +=F; n81 =0;if  arg .open then  arg .edge.UIGradient.Rotation=(205+ n82 *30)%360;end;local L,Q=ipairs, arg .edges;for s,s in L(Q)do if s.Parent.Visible then s.UIGradient.Rotation=(205+ n82 *30)%360;end;end; arg .barEdge.UIGradient.Rotation=(205+ n82 *30)%360;L,Q=ipairs, arg .flakes;for s,G in L(Q)do local L,Q=G.holder and G.holder.Visible and G.holder.Parent.Enabled;if L then Q=L;else s=G.holder;Q=if s then not s else  arg .open;end;if Q then s=math.max(G.sky.AbsoluteSize.Y,60);G.y=G.y+G.speed*F/s;L=G.holder;if if L then not L else  arg .pile then local L=4+G.x*342+math.sin( n82 +G.at)*G.sway+G.px/2;if  arg .pointer then local Q,T=L- arg .pointer.X,2+G.y*s- arg .pointer.Y;local O=math.sqrt(Q*Q+T*T);if O<34 then G.push=G.push+(Q>=0 and 1 or-1)*(34-O)*9*F;end;end;G.x,G.push=G.x+G.push*F*4/342,G.push*0.92;if G.x<-0.02 then G.x=G.x%1;elseif G.x>1.02 then G.x=G.x%1;end;if 2+G.y*s+G.px*0.6>400- arg .pile.at(L)then  arg .pile.land(L,G.px);G.y,G.x=-20/s,math.random();G.push=0;end;elseif G.y>1.02 then G.y,G.x=-28/s,math.random();end;G.lbl.Position=UDim2.new(G.x,math.sin( n82 +G.at)*G.sway,G.y,0);end;end;end end)(spilled6.tbl3)
		spilled7.connect6(spilled7.heartbeat, spilled7.v34__2)
		spilled7.spawn2__2 = task.spawn
		spilled7.callback3__2 = (function(instance2, arg, arg2) return function()while true do local F= instance2 .Parent and  arg .alive;if not F then break;end;if  arg2 .open then  arg2 .refresh();end;local L,N=ipairs, arg2 .kept;for Q,s in L(N)do if s.Visible then if not( arg2 .pops[s])then F,Q= arg2 .inside(s.AbsolutePosition,s.AbsoluteSize,0,0);if math.abs(F)+math.abs(Q)>0.5 then  arg2 .nudge(s,s.Position,F,Q);end;end;end;end;task.wait(0.4);end;end end)(spilled4.ScreenGui, spilled6.tbl, spilled6.tbl3)
		spilled7.spawn2__2(spilled7.callback3__2)
		flag2 = spilled6.theme.slate
		tbl12 = bit32.bxor(spilled7.n63__2, 4288351958)

		spilled4.n29 = function(arg, arg2)
			local abs = math.abs


			local flag3 = abs(arg.R - arg2.R) < 0.006

			if flag3 then
				flag3 = math.abs(arg.G - arg2.G) < 0.006
				if flag3 then
					return math.abs(arg.B - arg2.B) < 0.006
				end
			end

			return flag3
		end

		spilled7.n60__2 = spilled3.n66 + spilled4.n65
		spilled7.label4 = { Name = "ColorDot", AnchorPoint = Vector2.new(0.5, 0.5) }
		spilled7.udim22__3 = UDim2.fromOffset
		

		if spilled6.tbl3.mobile then
			if spilled6.tbl3.mobile then
				spilled4.udim23 = spilled7.udim22__3(22, 22)
			else
				spilled4.udim23 = spilled7.udim22__3(22, 16)
			end
		elseif spilled6.tbl3.mobile then
			spilled4.udim23 = spilled7.udim22__3(16, 22)
		else
			spilled4.udim23 = spilled7.udim22__3(16, 16)
		end

		spilled7.label4.Size = spilled4.udim23
		spilled7.udim24 = UDim2.new

		if spilled6.tbl3.mobile then
			spilled7.tbl15 = -58
		else
			spilled7.tbl15 = -48
		end

		spilled7.tbl14 = 1
		spilled7.position = spilled7.udim24(spilled7.tbl14, spilled7.tbl15, 0.5, 0)
		spilled7.label4.Position = spilled7.position
		spilled7.label4.BackgroundColor3 = spilled6.theme.slate
		spilled7.label4.BorderSizePixel = 0
		spilled7.label4.Text = ""
		spilled7.label4.AutoButtonColor = false
		spilled7.label4.ZIndex = 3
		TextButton4 = spilled6.fn("TextButton", spilled7.label4, spilled4.Frame2)
		spilled6.fn3(TextButton4, UDim.new(1, 0))
		spilled7.n62__2 = bit32.bxor(spilled4.n65, 23553524)

		spilled6.fn("UIStroke", {
			Color = Color3.new(1, 1, 1),
			Thickness = 1.5,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, TextButton4)

		spilled6.tbl3.bounce(TextButton4, 1.25)

		Frame15 = spilled6.fn("Frame", {
			Name = "Picker",
			Size = UDim2.new(0, 236, 0, 104),
			Position = UDim2.new(1, -248, 0, 44),
			BackgroundColor3 = spilled6.theme.bg,
			BackgroundTransparency = 0.03,
			BorderSizePixel = 0,
			Visible = false,
			Active = true,
			ZIndex = 20,
		}, spilled4.Frame)

		spilled6.fn3(Frame15, UDim.new(0, 12))
		spilled7.tbl13 = spilled7.n60__2
		if not (spilled7.tbl15 <= -48) then
			continue
		end
		break
	end

	spilled4.fn4(Frame15)

	spilled6.fn("TextLabel", {
		Size = UDim2.new(0, 100, 0, 16),
		Position = UDim2.new(0, 12, 0, 9),
		BackgroundTransparency = 1,
		Text = "Color",
		TextColor3 = spilled6.theme.white,
		TextSize = 15,
		FontFace = spilled4.font,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, Frame15)

	spilled7.n56 = spilled7.tbl13 + 1607270216

	spilled7.TextButton3 = spilled6.fn("TextButton", {
		Size = UDim2.new(0, 50, 0, 16),
		Position = UDim2.new(1, -62, 0, 9),
		BackgroundTransparency = 1,
		Text = "Reset",
		TextColor3 = spilled6.theme.mute,
		TextSize = 14,
		FontFace = spilled4.font,
		AutoButtonColor = false,
		TextXAlignment = Enum.TextXAlignment.Right,
	}, Frame15)

	spilled7.n52 = bit32.bxor(spilled7.n62__2, spilled7.n56)

	gui = spilled6.fn("TextButton", {
		Name = "Hue",
		Size = UDim2.new(1, -24, 0, 12),
		Position = UDim2.new(0, 12, 0, 78),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
	}, Frame15)

	spilled6.fn3(gui, UDim.new(1, 0))
	spilled7.tbl16 = {}

	for i = 0, 12 do
		spilled7.tbl16[i + 1] = ColorSequenceKeypoint.new(i / 12, Color3.fromHSV(math.min(i / 12, 0.999), 0.75, 1))
	end

	spilled6.fn("UIGradient", { Color = ColorSequence.new(spilled7.tbl16) }, gui)
	spilled7.n__2 = bit32.bxor(spilled7.n56, 2531865141)
	tbl12 = bit32.bxor(tbl12, spilled7.n__2)

	spilled4.Frame10 = spilled6.fn("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.new(0, 16, 0, 16),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 2,
	}, gui)

	spilled6.fn3(spilled4.Frame10, UDim.new(1, 0))
end

spilled7.n57__2 = spilled7.n52

spilled6.fn("UIStroke", {
	Color = Color3.new(0.054901961237192154, 0.062745101749897, 0.094117648899555206),
	Thickness = 1.5,
}, spilled4.Frame10)

spilled6.tbl3.setAccent = function(slate, arg)
	local slate2 = spilled6.theme.slate

	if not spilled4.n29(slate2, slate) then
		local value = spilled4.colorSequence.Keypoints[1].Value
		local theme2 = spilled6.theme
		local theme3 = spilled6.theme
		local theme4 = spilled6.theme
		local sel = slate:Lerp(Color3.new(0, 0, 0), 0.4)
		theme2.slate = slate
		theme3.fill = slate
		theme4.sel = sel
		spilled4.colorSequence = ColorSequence.new(slate:Lerp(Color3.new(0, 0, 0), 0.25), Color3.new(1, 1, 1))

		for k, v21 in pairs(spilled6.tbl3.accented) do
			for k2 in pairs(v21) do
				local v22 = k[k2]

				if typeof(v22) ~= "ColorSequence" then
					if spilled4.n29(v22, slate2) then
						k[k2] = slate
					end
				elseif spilled4.n29(v22.Keypoints[1].Value, value) then
					k[k2] = spilled4.colorSequence
				end
			end
		end

		for _, tint in ipairs(spilled6.tbl3.tints) do
			tint.Color = ColorSequence.new(Color3.new(1, 1, 1), slate:Lerp(Color3.new(1, 1, 1), 0.5))
		end

		local TextButton5 = TextButton4
		spilled4.Frame3.BackgroundColor3 = slate
		TextButton5.BackgroundColor3 = slate
		spilled6.tbl3.titleTint.Color = ColorSequence.new(Color3.new(1, 1, 1), slate:Lerp(Color3.new(1, 1, 1), 0.5))
		spilled6.tbl3.barTint.Color = ColorSequence.new(Color3.new(1, 1, 1), slate:Lerp(Color3.new(1, 1, 1), 0.35))

		for _, row in ipairs(spilled6.tbl3.rows) do
			row.on = nil
			pcall(row.paint)
		end

		spilled6.tbl3.paintTabs()
	end

	spilled4.Frame10.Position = UDim2.fromScale(slate:ToHSV(), 0.5)
	if arg then
		spilled6.tbl2.set("funhub:accent", slate:ToHex())
		return
	end
end

for i, v21 in ipairs({
	flag2,
	Color3.new(0.15686275064945221, 0.80392158031463623, 0.88235294818878174),
	Color3.new(0.23529411852359772, 0.80392158031463623, 0.47058823704719543),
	Color3.new(0.94117647409439087, 0.70588237047195435, 0.19607843458652496),
	Color3.new(1, 0.50980395078659058, 0.23529411852359772),
	Color3.new(0.94117647409439087, 0.29411765933036804, 0.3333333432674408),
	Color3.new(0.96078431606292725, 0.43137255311012268, 0.7450980544090271),
	Color3.new(0.58823531866073608, 0.4117647111415863, 1),
}) do
	spilled7.TextButton5 = spilled6.fn("TextButton", {
		Name = "Swatch" .. i,
		Size = UDim2.new(0, 21, 0, 21),
		Position = UDim2.fromOffset(12 + (i - 1) * 27, 40),
		BackgroundColor3 = v21,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
	}, Frame15)

	spilled6.tbl3.accented[spilled7.TextButton5] = nil
	spilled6.fn3(spilled7.TextButton5, UDim.new(1, 0))
	local UIScale2 = spilled6.fn("UIScale", {}, spilled7.TextButton5)

	spilled7.TextButton5.MouseEnter:Connect(function()
		spilled6.tbl3.fade(UIScale2, 0.1, { Scale = 1.15 })
	end)

	spilled7.TextButton5.MouseLeave:Connect(function()
		spilled6.tbl3.fade(UIScale2, 0.1, { Scale = 1 })
	end)

	spilled7.TextButton5.MouseButton1Click:Connect(function()
		spilled6.tbl3.setAccent(v21, true)
	end)
end

spilled7.TextButton3.MouseButton1Click:Connect(function()
	spilled6.tbl3.setAccent(flag2, true)
end)

local flag3 = false

function spilled.fn30_6(num3)
	local n = math.clamp((num3 - gui.AbsolutePosition.X) / math.max(gui.AbsoluteSize.X, 1), 0, 0.999)
	spilled6.tbl3.setAccent(Color3.fromHSV(n, 0.75, 1))
	spilled4.Frame10.Position = UDim2.fromScale(n, 0.5)
end

spilled4.n2 = bit32.bxor(spilled7.n52, spilled7.n57__2)

gui.InputBegan:Connect(function(input)
	if input.UserInputType ~= spilled4.mouseButton1 and input.UserInputType ~= spilled4.touch then
		return
	end
	flag3 = true
	spilled.fn30_6(input.Position.X)
end)

spilled7.connect3 = spilled6.tbl.connect
spilled7.inputChanged = spilled4.UserInputService.InputChanged
spilled7.n58 = spilled7.n56 - spilled4.n2
spilled7.v21 = (function(arg, arg2) return function(F)local s= flag3 and(F.UserInputType== arg  or F.UserInputType== arg2 );if s then  spilled.fn30_6 (F.Position.X);end;end end)(spilled4.mouseMovement, spilled4.touch)
spilled7.connect3(spilled7.inputChanged, spilled7.v21)

spilled6.tbl.connect(spilled4.UserInputService.InputEnded, function(input)
	if flag3 then
		if input.UserInputType ~= spilled4.mouseButton1 and input.UserInputType ~= spilled4.touch then
			return
		end
		flag3 = false
		spilled6.tbl2.set("funhub:accent", spilled6.theme.slate:ToHex())
		return
	end
end)

TextButton4.MouseButton1Click:Connect(function()
	Frame15.Visible = not Frame15.Visible
end)

spilled6.tbl.connect(spilled4.UserInputService.InputBegan, function(input)
	if Frame15.Visible then
		if input.UserInputType ~= spilled4.mouseButton1 and input.UserInputType ~= spilled4.touch then
			return
		end
		local function fn31(F)local N,e=F.AbsolutePosition,F.AbsoluteSize;F= input .Position.X>=N.X-6 and  input .Position.X<=N.X+e.X+6 and  input .Position.Y>=N.Y-6 and  input .Position.Y<=N.Y+e.Y+6;return F;end
		if not fn31(Frame15) and not fn31(TextButton4) then
			Frame15.Visible = false
			return
		end
		return
	end
end)

local ok2, result = pcall(function()
	return Color3.fromHex(spilled6.tbl2.get("funhub:accent", ""))
end)

spilled7.setAccent = spilled6.tbl3.setAccent

if ok2 then
	result = result or flag2
else
	result = flag2
end

spilled7.setAccent(result)

spilled6.tbl.cleanups[#spilled6.tbl.cleanups + 1] = function()
	for _, instance2 in ipairs({ spilled4.ScreenGui, spilled4.tbl4.gui, spilled6.tbl3.toastGui, spilled6.tbl3.introGui, spilled6.tbl3.snowGui, spilled6.tbl3.flakeGui, spilled6.tbl3.blur }) do
		instance2:Destroy()
	end
end

spilled7.gui2 = spilled4.tbl4.gui
spilled4.ScreenGui.Enabled = true
spilled7.gui2.Enabled = true
spilled4.n50 = bit32.band(spilled7.n57__2, spilled4.n2)
spilled6.tbl3.open = false
spilled4.Frame.Visible = false
spilled6.tbl3.introBusy = true
local flag4 = spilled6.tbl2.get("funhub:winOpen", true) ~= false

spilled6.tbl3.intro(function()
	spilled6.tbl3.introBusy = false

	if spilled6.tbl.alive then
		spilled4.tbl4.show()
		spilled6.tbl3.setOpen(flag4)
		return
	end
end)

spilled4.funHub = {
	Toast = spilled6.tbl3.toast,
	Open = spilled6.tbl3.setOpen,
	Unload = spilled6.tbl.stop,
	Section = function(arg, arg2)
		local v22 = spilled3.fn24(tbl10[arg], arg2)

		return {
			Toggle = function(on, callback2, arg3)
				local str2 = "on:" .. on

				local v23 = spilled3.fn25(v22, on, {
					get = function()
						return spilled6.tbl2.get(str2, false) == true
					end,
					fire = function()
						spilled6.tbl2.set(str2, not spilled6.tbl2.get(str2, false))
						task.spawn(callback2, spilled6.tbl2.get(str2))
					end,
				})

				if arg3 then
					spilled6.tbl3.dots(v23.plate, on, arg3)
				end

				if spilled6.tbl2.get(str2, false) then
					task.spawn(callback2, true)
				end

				return function(arg4)
					if spilled6.tbl2.get(str2, false) ~= arg4 then
						spilled6.tbl2.set(str2, arg4)
						task.spawn(callback2, arg4)
						spilled6.tbl3.refresh()
						return
					end
				end
			end,
			Panel = function(arg3, arg4, arg5)
				local v23 = spilled3.fn25(v22, arg3, {
					get = function()
						return spilled6.tbl3.panels.isOpen(arg4)
					end,
					fire = function()
						spilled6.tbl3.panels.setOpen(arg4, not spilled6.tbl3.panels.isOpen(arg4))
					end,
				})

				if arg5 then
					spilled6.tbl3.dots(v23.plate, arg3, arg5)
					return
				end
			end,
			Choice = function(arg3, arg4, arg5, arg6)
				spilled6.tbl3.choice(v22, arg3, arg4, arg5, arg6)
			end,
			Slider = function(value, arg3, arg4, arg5, callback2, arg6)
				local str2 = "value:" .. value

				spilled3.fn9(v22, value, arg3, arg4, function()
					return spilled6.tbl2.get(str2, arg5)
				end, function(arg7)
					spilled6.tbl2.set(str2, arg7)
					task.spawn(callback2, arg7)
				end)

				if arg6 then
					table.remove(spilled6.tbl3.found)
				end

				if spilled6.tbl2.get(str2) ~= nil then
					task.spawn(callback2, spilled6.tbl2.get(str2))
					return
				end
			end,
		}
	end,
}

spilled4.genv.FunHub = spilled4.funHub
spilled4.Players = game:GetService("Players")
spilled4.RunService = game:GetService("RunService")
spilled3.Lighting = game:GetService("Lighting")
spilled6.localPlayer = spilled4.Players.LocalPlayer
spilled4.humanoidStateType = Enum.HumanoidStateType
spilled4.ScreenGui2 = spilled6.fn("ScreenGui", { Name = "FunHub_ESP", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 990 }, spilled4.instance)
spilled4.n3 = bit32.bxor(spilled7.n58, spilled4.n50)

spilled6.tbl5 = {
	hits = setmetatable({}, { __mode = "k" }),
	resetting = false,
	jumpUntil = 0,
	fov = nil,
	stretched = false,
	own = setmetatable({}, { __mode = "k" }),
}

spilled6.tbl5.theirs = (function(arg) return function(F)local N,e,Q={},ipairs,getconnections and getconnections(F)or{};for F,s in e(Q)do F=s.Function;if F then if not( arg .own[F])then if isexecutorclosure then if not(isexecutorclosure(F))then N[#N+1]=F;end;else N[#N+1]=F;end;end;end;end;return N;end end)(spilled6.tbl5)
spilled6.tbl5.apart = function(F)local L,N,e=false,false;task.spawn(function()N,e=pcall(F);L=true;end);while true do local F=not L;if not F then break;end;task.wait();end;local F,L=N,e;return F,L;end

spilled6.tbl5.kick = function(arg)
	spilled6.tbl.leaving = true
	spilled6.localPlayer:Kick(arg)
end

spilled4.panels = {}
spilled4.fn10 = function(F)if type(F)=="function"then F();elseif type(F)=="thread"then pcall(task.cancel,F);elseif typeof(F)=="RBXScriptConnection"then F:Disconnect();else F:Destroy();end;end
local list4 = {}

spilled4.fn11 = function(_, callback2)
	local v22

	local function fn31(arg2)
		local list5 = v22
		local tbl11

		if arg2 then
			tbl11 = {}
		else
			tbl11 = nil
		end

		v22 = tbl11
		local n

		if list5 then
			n = #list5
		else
			n = 0
		end

		for i = n, 1, -1 do
			pcall(spilled4.fn10, list5[i])
		end

		if arg2 then
			local list6 = v22
			local n59 = 300
			local _upv467 = spilled4.fn10
			local function fn32(F)if  v22 == list6  then  list6 [# list6 +1]=F;else  _upv467 (F);end;if# list6 > n59 then local L,e=# list6 ,0;for s=1,L,1 do local L= list6 [s]; list6 [s]=nil;if typeof(L)~="RBXScriptConnection"then s=e+1; list6 [s]=L;e=s;else if L.Connected then local s=e+1; list6 [s]=L;e=s;else end;end;end; n59 =e*2+300;end;return F;end
			local v23 = table.pack(task.spawn(callback2, fn32))
			fn32(table.unpack(v23, 1, v23.n))
			return
		end
	end

	local n = #list4 + 1

	list4[n] = function()
		fn31(false)
	end

	return fn31
end

spilled6.tbl.cleanups[#spilled6.tbl.cleanups + 1] = function()
	for _, v22 in ipairs(list4) do
		v22()
	end

	spilled4.ScreenGui2:Destroy()
end

spilled4.v = (function(arg) return function(F,N,e)local Q=N;F( arg .Heartbeat:Connect(function(F)Q+=F;if Q>=N then e(Q);Q=0;end;end));end end)(spilled4.RunService)
spilled4.fn12 = function(F)return F:GetDescendants();end
local tbl11 = {}
spilled4.callback = (function(value, value_2, callback2) return function(N,e,Q,s)local G,T,O= value [e],{fn=Q,done=s};if G then O=G;else O={live={},new={}}; value [e]=O;O.conn=e.DescendantAdded:Connect(function(Q)if#O.live==0 then return;end;local s=O.job;if if s then s.over else not s then s={root=e,list={},who={},at=1};O.job, tbl11 [# tbl11 +1]=s,s;else end;s.list[#s.list+1],s.who[#s.who+1]=Q,O.live; value_2 ();end);end;O.new[#O.new+1]=T;N(function()T.dead=true;local N={};for Q,Q in ipairs(O.live)do if not(Q.dead)then N[#N+1]=Q;end;end;O.live=N;for Q,Q in ipairs(O.new)do if not(Q.dead)then return;end;end;if#N==0 then if  value [e]==O then O.conn:Disconnect(); value [e]=nil;end;end;end);if#O.new>1 then return;end;task.defer(function()local L,N={},table.clone(O.live);for Q,Q in ipairs(O.new)do if not(Q.dead)then L[#L+1],N[#N+1]=Q,Q;end;end;O.new={};if#L==0 then return;end;O.live=N; tbl11 [# tbl11 +1]={root=e,list= callback2 (e),subs=L,at=1}; value_2 ();end);end end)({}, (function(arg) return function()if  tbl11 .busy then return;end; tbl11 .busy=true;task.spawn(function()while true do local N=# tbl11 ;if not(N>0)then break;end;local e,Q=os.clock(),0;while true do N= tbl11 [1];local s,G=N.list[N.at],N.subs or N.who[N.at];N.at,Q=N.at+1,Q+1;if s and s:IsDescendantOf(N.root)then for T,T in ipairs(G)do if not(T.dead)then pcall(T.fn,s);end;end;end;if N.at>#N.list then table.remove( tbl11 ,1);N.over=true;for G,G in ipairs(N.subs or{})do if G.done then if not(G.dead)then pcall(G.done);end;end;end;end;s=# tbl11 ==0 or Q%8==0 and os.clock()-e>0.003;if s then break;end;end;if# tbl11 >0 then  table.insert( tbl11 ,(table.remove( tbl11 ,1))); arg .Heartbeat:Wait();end;end; tbl11 .busy=false;end);end end)(spilled4.RunService), spilled4.fn12)
spilled3.fn13 = function(F)local L={};for N,e in ipairs(F and F:GetChildren()or{})do N=e:IsA("BasePart")and e or(e:IsA("Accessory")or e:IsA("Tool"))and e:FindFirstChild("Handle");if N then L[#L+1]=N;end;end;return L;end
spilled4.fn14 = (function(player) return function()local F= player .Character;return F,F and(F:FindFirstChildOfClass("Humanoid")),F and(F:FindFirstChild("HumanoidRootPart"));end end)(spilled6.localPlayer)
spilled4.fn15 = function(F)return F:IsA("BasePart")and F or F:IsA("Model")and F.PrimaryPart or(F:FindFirstChildWhichIsA("BasePart",true));end
spilled4.fn16 = function()return workspace:WaitForChild("Plots",15);end

spilled4.fn31 = (function(player) return function(L)local Q,s=ipairs, table.pack (L:GetChildren());for G,T in Q( (function(L)return  unpack (L,1,L.n);end) (s))do if T:IsA("TextLabel")or T:IsA("TextButton")or T:IsA("TextBox")then L,G=tostring(T.Text or""), player .Name;if L:find(G,1,true)then return true;else local F= player .DisplayName;if L:find(F,1,true)then return true;end;end;end;if  spilled4.fn31 (T)then return true;end;end;end end)(spilled6.localPlayer)
spilled4.fn17 = (function(callback2) return function()local F=workspace:FindFirstChild("Plots");for N,N in ipairs(F and F:GetChildren()or{})do local e=N:FindFirstChild("PlotSign")and N.PlotSign:FindFirstChild("YourBase");local Q,s=pcall(function()return e:IsA("ValueBase")and e.Value or e.Enabled;end);if e and Q then if s==true then return N;end;end;end;local N,e=ipairs,F and F:GetChildren()or{};for Q,Q in N(e)do F=Q:FindFirstChild("PlotSign");if F then if  callback2 (F)then return Q;end;end;end;end end)(spilled4.fn31)

spilled4.tbl6 = {
	flyingcarpet = true,
	witchsbroom = true,
	santassleigh = true,
	cupidswings = true,
	waverider = true,
	flyingbee = true,
}

spilled3.v2 = (function(tbl12) return function(F)local N=F:FindFirstChildOfClass("Tool");F=N and  tbl12 [N.Name:lower():gsub("[%s'_%-]","")]or false;return F;end end)(spilled4.tbl6)
spilled4.v3 = (function(callback2, arg, arg2, arg3) return function(F,s,G,T,O)local D,K= callback2 ("BillboardGui",{Adornee=F,Size=UDim2.fromOffset(260* arg .esp,40* arg .esp),StudsOffset=Vector3.new(0,O or 2.5,0),AlwaysOnTop=true,LightInfluence=0}, arg2 ),{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=s,TextColor3=G,TextSize=math.floor((T or 15)* arg .esp+0.5),FontFace= arg3 ,TextStrokeTransparency=0.25};return D,( callback2 ("TextLabel",K,D));end end)(spilled6.fn, spilled6.tbl3, spilled4.ScreenGui2, spilled4.font)
spilled4.v4 = (function(callback2, arg) return function(F,e,Q,s)local G={Adornee=F,FillColor=e,OutlineColor=Q,FillTransparency=s,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop};return  callback2 ("Highlight",G, arg );end end)(spilled6.fn, spilled4.ScreenGui2)
local fn32 = (function(callback2, arg) return function(F,e)local Q={Adornee=F,Color3=e,LineThickness=0.05,SurfaceTransparency=1};return  callback2 ("SelectionBox",Q, arg );end end)(spilled6.fn, spilled4.ScreenGui2)
spilled4.fn18 = function(F)local L={};local function N(e)for Q,Q in ipairs(L[e]or{})do Q:Destroy();end;L[e]=nil;end;F(function()for F in pairs(L)do N(F);end;end);return L,N;end
spilled7.v22 = (function(callback2, arg, callback3, callback4, arg2, arg3, callback5, tbl12, arg4, arg5, arg6, arg7, callback6, arg8) return function(G)local T= callback2 (120,150,255);local O= callback2 (255,160,60);local D= callback2 (200,120,255);local K,k,w= callback2 (90,220,140),{["Flash Teleport"]=true,Flash=true,["Flash Item"]=true},{};local function n(c,R,f,g)local o={LayoutOrder=R,AutomaticSize=Enum.AutomaticSize.XY,BackgroundTransparency=1,Text="",TextSize=f,TextColor3=g,FontFace= arg ,TextStrokeTransparency=0.6};return  callback3 ("TextLabel",o,c);end;local function c(R,f,g)local o={LayoutOrder=f,Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,Image=g,ScaleType=Enum.ScaleType.Fit,Visible=false};return  callback3 ("ImageLabel",o,R);end;local function R()local f={away=0,glow= callback4 (nil,T,T,0.85)};f.glow.OutlineTransparency=0.15;f.frame= callback3 ("Frame",{AutomaticSize=Enum.AutomaticSize.XY,AnchorPoint=Vector2.new(0.5,1),BackgroundTransparency=1,Visible=false}, arg2 );local g=f.frame;f.scale= callback3 ("UIScale",{},g); callback3 ("UIListLayout",{HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2)},f.frame);f.info=n(f.frame,1,12, callback2 (190,200,225));f.pill= callback3 ("Frame",{LayoutOrder=2,AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3= arg3 .bg,BackgroundTransparency=0.2},f.frame); callback5 (f.pill,UDim.new(0,6));f.line= callback3 ("UIStroke",{Color=T,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},f.pill); callback3 ("UIPadding",{PaddingLeft=UDim.new(0,6),PaddingRight=UDim.new(0,6),PaddingTop=UDim.new(0,2),PaddingBottom=UDim.new(0,2)},f.pill); callback3 ("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4)},f.pill);f.dot= callback3 ("Frame",{LayoutOrder=1,Size=UDim2.fromOffset(6,6),BorderSizePixel=0},f.pill); callback5 (f.dot,UDim.new(1,0));f.name=n(f.pill,2,14, callback2 (255,255,255));f.admin=c(f.pill,3,"rbxassetid://95529031547606");f.carpet=c(f.pill,4,"rbxassetid://223080070");f.flash=c(f.pill,5,"rbxassetid://80101424917516");f.tool=c(f.pill,6,"");f.steal=n(f.pill,7,11,O);f.steal.Text="STEALING";f.far=n(f.pill,8,12, callback2 (150,160,185));f.time=n(f.frame,3,13, callback2 (255,205,90));return f;end;local function N(n)local c=w[n];if not c then return;end;if c.hum then if c.hum.Parent then c.hum.DisplayDistanceType=c.oldNames;end;end;c.glow:Destroy();c.frame:Destroy();w[n]=nil;end;local function n(c,f)local g=c.Character;return c:GetAttribute(f)or g:GetAttribute(f)or g.Head:GetAttribute(f);end;local function c(f)local g={"ragdoll","ragdolled","Ragdoll","Ragdolled","isRagdolled","IsRagdolled","isRagdoll","IsRagdoll"};for o,v22 in ipairs(g)do o=f:GetAttribute(v22);o=if o==nil then f.Character:GetAttribute(v22)else o;if o then if o~=0 then return true;end;end;end;end;local function f(g,o)o.admin.Visible=n(g,"AdminCommands")and true or false;o.carpet.Visible=o.carpet.Visible or n(g,"HasFlyingCarpet")==true;local n,list5=ipairs,{g.Character,g:FindFirstChildOfClass("Backpack")};for E,u in n(list5)do g,E=ipairs, table.pack (u:GetChildren());for n,n in g( (function(L)return  unpack (L,1,L.n);end) (E))do if n:IsA("Tool")then if  tbl12 [n.Name:lower():gsub("[%s'_%-]","")]then o.carpet.Visible=true;end;if k[n.Name]then o.flash.Visible=true;end;end;end;end;end;local function k(n)local g,o,tbl13=n.Character,{}, arg4 .hits[n]or{};local E=math.max(tonumber(n:GetAttribute("RagdollEndTime"))or 0,tonumber(g:GetAttribute("RagdollEndTime"))or 0)-workspace:GetServerTimeNow();if E>0 then o[1]=string.format("\240\159\164\184 Ragdolled %.1fs",E);end;n=tbl13.balloon;if n then if n.char==g then if n.ends>os.clock()then o[#o+1]=string.format("\240\159\142\136 Ballooned %.1fs",n.ends-os.clock());end;end;end;return table.concat(o,"   ");end;local function n(g)local o=g.Character;local head,E=o and(o:FindFirstChild("Head")),o and(o:FindFirstChildOfClass("Humanoid"));if head then if not E then N(g);return;end;else N(g);return;end;local u=w[g];if u then if u.hum~=E then N(g);u=nil;else end;else end;if u then else u=R();w[g]=u;u.hum,u.oldNames,u.glow.Adornee,u.name.Text=E,E.DisplayDistanceType,o,g.DisplayName;end;E.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None;u.head=head;if os.clock()-(u.checked or 0)>2 then u.checked=os.clock();f(g,u);end;E,head=g:GetAttribute("Stealing")==true,c(g);local c=E and O or head and D or T;u.glow.FillColor,u.glow.OutlineColor,u.line.Color=c,c,c;u.glow.FillTransparency=0.85;u.dot.BackgroundColor3=c==T and K or c;u.steal.Visible=E;u.time.Text=k(g);u.time.Visible=u.time.Text~="";head=o:FindFirstChildOfClass("Tool");u.tool.Image=head and head.TextureId or"";u.tool.Visible=u.tool.Image~=""and u.away<300;E=g:FindFirstChild("leaderstats");c=E and(E:FindFirstChild("Rebirths"));u.info.Text="@"..g.Name..(c and"  \194\183  R"..c.Value or"")..(head and"  \194\183  "..head.Name or"");u.info.Visible=u.away<90;u.far.Text=math.floor(u.away).."m";end;G(function()for T in pairs(w)do N(T);end;end);G( arg5 .PlayerRemoving:Connect(N));G( arg6 .RenderStepped:Connect(function()local N,Q=workspace.CurrentCamera,pairs;for T,T in Q(w)do if T.head then if T.head.Parent then local Q,O=N:WorldToViewportPoint(T.head.Position+Vector3.new(0,1.6,0));T.away=(N.CFrame.Position-T.head.Position).Magnitude;T.frame.Visible=O;T.frame.Position=UDim2.fromOffset(math.floor(Q.X),math.floor(Q.Y));T.frame.ZIndex=math.clamp(2000-math.floor(T.away),1,2000);T.scale.Scale=math.clamp(1.1-T.away/700,0.72,1)* arg7 .esp;else T.frame.Visible=false;end;else T.frame.Visible=false;end;end;end)); callback6 (G,0.1,function()local N,Q=ipairs, table.pack ( arg5 :GetPlayers());for e,e in N( (function(L)return  unpack (L,1,L.n);end) (Q))do if e~= arg8 then n(e);end;end;end);end end)(spilled4.color, spilled4.font, spilled6.fn, spilled4.v4, spilled4.ScreenGui2, spilled6.theme, spilled6.fn3, spilled4.tbl6, spilled6.tbl5, spilled4.Players, spilled4.RunService, spilled6.tbl3, spilled4.v, spilled6.localPlayer)
spilled3.v5 = spilled4.fn11(bit32.bxor(spilled4.n2, 20819844), spilled7.v22)
spilled7.v23 = (function(callback2, callback3, callback4, callback5, arg, callback6, callback7) return function(s)local G,T= callback2 (s);local L={}; callback3 (s,0.1,function()local N=pairs;for O in N(L)do local N=workspace;if O:IsDescendantOf(N)then local N,D=O:FindFirstAncestorWhichIsA("BasePart")or O:FindFirstAncestorOfClass("Model")and  callback4 (O:FindFirstAncestorOfClass("Model")),O.ContentText~=""and O.ContentText or O.Text;if N and D~=""and not G[O]then local K,k= callback5 (N,D, arg .white,22,2.2);G[O]={K,k};elseif G[O]then G[O][1].Enabled,G[O][2].Text=D~="",D;end;else L[O]=nil;T(O);end;end;end); callback6 (s, callback7 (),function(F)if F.Name=="RemainingTime"then if F:IsA("TextLabel")then L[F]=true;end;end;end);end end)(spilled4.fn18, spilled4.v, spilled4.fn15, spilled4.v3, spilled6.theme, spilled4.callback, spilled4.fn16)
spilled7.n59 = spilled4.n50 - 4274147452
spilled4.giant = spilled4.fn11(spilled7.n59 % 4294967296 - spilled7.n59 % 4294967296 % 1, spilled7.v23)
spilled7.v24 = (function(callback2, callback3, callback4, callback5, callback6, arg, arg2, callback7, callback8) return function(Q)local s= callback2 (Q); callback3 (Q,0.1,function()local N,e=ipairs, table.pack ( callback4 ():GetChildren());for Q,G in N( (function(L)return  unpack (L,1,L.n);end) (e))do Q=G:FindFirstChild("FriendPanel");local F=Q and( callback5 (Q));if F then if not(s[G])then local N,e= callback6 (F,"", arg .white,28,2.4);N.Size=UDim2.fromOffset(36* arg2 .esp,36* arg2 .esp);e.BackgroundTransparency=0; callback7 (e,UDim.new(1,0));s[G]={N,e};end;local F,N=s[G][2],Q:FindFirstChildWhichIsA("ImageLabel",true);local e=N and N.Image=="rbxassetid://110783679426495";F.Text=e and"X"or"\226\156\147";F.TextColor3=e and  callback8 (240,60,60)or  callback8 (60,230,110);F.BackgroundColor3=e and  callback8 (30,0,0)or  callback8 (0,30,10);end;end;end);end end)(spilled4.fn18, spilled4.v, spilled4.fn16, spilled4.fn15, spilled4.v3, spilled6.theme, spilled6.tbl3, spilled6.fn3, spilled4.color)
spilled3.v6 = spilled4.fn11(spilled4.n3 - 2441258553, spilled7.v24)
spilled7.v25 = (function(callback2, callback3, callback4, callback5, callback6) return function(Q)local s,G= callback2 (Q); callback3 (Q,0.5,function()for N in pairs(s)do if not(N.Parent)then G(N);end;end;local N,e=ipairs, table.pack (workspace:GetChildren());for Q,G in N( (function(L)return  unpack (L,1,L.n);end) (e))do Q=s[G];local N=(if Q then not Q else G:IsA("Model"))and G.Name:find("_Clone")and G:FindFirstChild("Head");if N then local e,Q,T,O={}, callback4 (G, callback5 (255,0,0), callback5 (0,0,0),0.4),G.Name:gsub("_Clone.*","").."'s clone", callback5 (255,255,255); (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (e,0,Q,( callback6 (N,T,O,16,3)));s[G]=e;end;end;end);end end)(spilled4.fn18, spilled4.v, spilled4.v4, spilled4.color, spilled4.v3)
spilled3.v7 = spilled4.fn11(bit32.bxor(spilled4.n2, 20819844), spilled7.v25)
spilled7.v26 = (function(callback2, callback3, callback4, instance2, callback5) return function(s)local G,T= callback2 (s);local N= callback3 (255,80,80); callback4 (s,0.2,function()for e in pairs(G)do if not(e.Parent)then T(e);end;end;local e,Q=workspace:FindFirstChild("ToolsAdds"),ipairs;local s=e and e:GetChildren()or{};for T,O in Q(s)do e=O:IsA("BasePart")and O.Name:match("^SubspaceTripmine(.*)");if e then if not(G[O])then local Q,s,D= instance2 :FindFirstChild(e),{}, fn32 (O,N);T=(Q and Q.DisplayName or e).." (@"..e..")'s Mine"; (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (s,0,D,( callback5 (O,T,N)));G[O]=s;end;end;end;end);end end)(spilled4.fn18, spilled4.color, spilled4.v, spilled4.Players, spilled4.v3)
spilled3.v8 = spilled4.fn11(bit32.bxor(spilled4.n50, 20819844), spilled7.v26)
spilled7.v27 = (function(callback2, callback3, arg, callback4, callback5, callback6, callback7, callback8) return function(s)local G,T= callback2 (s);local N= callback3 (157,207,255);local O= callback3 (194,155,255);local function e(D)local K,k=D:FindFirstChild("PlotSign"),ipairs;D=K and K:GetChildren()or{};for w,n in k(D)do w=n:FindFirstChildWhichIsA("TextLabel",true);n,K=w and w.Text:gsub("<[^>]+>",""):match("^(.-)'s Base"),ipairs;w=n and  arg :GetPlayers()or{};for D,D in K(w)do if D.Name==n then return true;elseif D.DisplayName==n then return true;end;end;end;end; callback4 (s,2,function()for Q in pairs(G)do local s=workspace;if not(Q:IsDescendantOf(s))then T(Q);end;end;local Q,s=ipairs, table.pack ( callback5 ():GetChildren());for D,K in Q( (function(L)return  unpack (L,1,L.n);end) (s))do D=K:FindFirstChild("DeliveryHitbox",true);if D and not e(K)then T(D);elseif D then if not(G[D])then local e= callback6 (D);if e then local Q,s,T,K={}, callback7 (D,N,O,0.42), fn32 (D,N), table.pack (math.max(4,e.Size.Y/2+2)); (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (Q,0,s,T,( callback8 (e,"DELIVERY",O,14, (function(L)return  unpack (L,1,L.n);end) (K))));G[D]=Q;end;end;end;end;end);end end)(spilled4.fn18, spilled4.color, spilled4.Players, spilled4.v, spilled4.fn16, spilled4.fn15, spilled4.v4, spilled4.v3)
spilled7.n60 = spilled4.n3 + 1853708743
spilled4.giant2 = spilled4.fn11(spilled7.n60 % 4294967296 - spilled7.n60 % 4294967296 % 1, spilled7.v27)
local fn33 = (function(player) return function(F)local N=F.Name:lower();if N:find("bullet")then return;elseif F:FindFirstAncestorOfClass("Tool")then return;elseif F:IsA("Model")or F:IsA("BasePart")then if F:IsA("Tool")then return;end;else return;end;local e=tonumber(N:match("sentry_?(%d+)")or N:match("doge?_?(%d+)"))or tonumber(F:GetAttribute("OwnerUserId"))or tonumber(F:GetAttribute("Owner"));if e== player .UserId then return;end;return N:find("sentry")and"Sentry"or N:find("dog")and"Attack Dog"or nil;end end)(spilled6.localPlayer)
local fn34 = (function(callback2) return function(N)local e={}; callback2 (N,workspace,function(L)if  fn33 (L)then e[L]=true;end;if L.Parent==workspace then N(L:GetPropertyChangedSignal("Name"):Connect(function()e[L]= fn33 (L)and true or nil;end));end;end);N(workspace.DescendantRemoving:Connect(function(F)e[F]=nil;end));return e;end end)(spilled4.callback)
spilled7.v28 = (function(callback2, callback3, callback4, callback5, callback6) return function(s)local G,T= callback2 (s);local N= fn34 (s); callback3 (s,0.2,function()for e in pairs(G)do if not(N[e])then T(e);end;end;local e=pairs;for Q in e(N)do local N=G[Q];local e=if N then not N else  callback4 (Q);if e then local s,T= fn33 (Q),{};N=s=="Sentry"and( callback5 (255,93,72))or( callback5 (255,193,73)); (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (T,0,( callback6 (e,s,N,15,2)));G[Q]=T;end;end;end);end end)(spilled4.fn18, spilled4.v, spilled4.fn15, spilled4.color, spilled4.v3)
spilled3.v9 = spilled4.fn11(bit32.bxor(spilled4.n2, 20819844), spilled7.v28)
spilled4.n4 = spilled4.n50 - spilled4.n2
spilled7.v29 = (function(arg, callback2, arg2, player, callback3) return function(e)local Q= fn34 (e);e( arg .Heartbeat:Connect(function()local L,N,e= callback2 ();if e then if N.Health<=0 then return;elseif  arg2 .resetting then return;end;else return;end;local s,G,T,O=L:FindFirstChild("Bat")or  player .Backpack:FindFirstChild("Bat"),pairs,1/0;for D in G(Q)do local Q= callback3 (D);local K=Q and(Q.Position-e.Position).Magnitude or 1/0;if K<T then T,O=K,D;else end;end;if s then if not O then return;end;else return;end;for Q,Q in ipairs(O:IsA("Model")and O:GetChildren()or{})do if Q:IsA("BasePart")then Q.CanCollide=false;end;end; callback3 (O).CanCollide=false; callback3 (O).CFrame=e.CFrame*CFrame.new(0,0,-5);if s.Parent~=L then N:EquipTool(s);end;s:Activate();G=s:FindFirstChildWhichIsA("RemoteEvent",true);if G then G:FireServer();end;end));end end)(spilled4.RunService, spilled4.fn14, spilled6.tbl5, spilled6.localPlayer, spilled4.fn15)
spilled3.v10 = spilled4.fn11(spilled4.n4 + 20819844, spilled7.v29)
spilled3.n5 = 0.5
spilled4.fn19 = nil
spilled7.v30 = (function(callback2, arg, callback3) return function(Q)local s={Base=true,PlotSign=true,FriendPanel=true,Cash=true,Laser=true,Decorations=true,Skin=true,Unlock=true,Purchases=true};local G,T= callback2 (),{};local function L(O)local D={};while O and O~=G do table.insert(D,1,O);O=O.Parent;end;return D[2],D[4],D[5];end;local function O(D)local K,k,w=L(D);if not K then return false;end;if K.Name~="AnimalPodiums"then return s[K.Name];end;if not k then return false;end;if k.Name=="Base"then return w and w.Name=="Decorations";end;return k.Name=="Claim"or k:IsA("Model")and k.Name~="Decorations";end;local function L(s)s.Transparency=T[s]+(1-T[s])*( arg .hidden and 0 or  spilled3.n5 );end; spilled4.fn19 =function()for F in pairs(T)do L(F);end;end;Q(function() spilled4.fn19 =nil;for F,N in pairs(T)do F.Transparency=N;end;end);Q(G.DescendantRemoving:Connect(function(F)T[F]=nil;end)); callback3 (Q,G,function(F)if F:IsA("BasePart")then if F.Transparency<1 then if not(T[F])then if O(F)then T[F]=F.Transparency;L(F);end;end;end;end;end);end end)(spilled4.fn16, spilled6.tbl5, spilled4.callback)
spilled7.n61 = spilled4.n3 + 1853708743
spilled3.v11 = spilled4.fn11(spilled7.n61 % 4294967296 - spilled7.n61 % 4294967296 % 1, spilled7.v30)
spilled7.v31 = (function(instance2, instance3, callback2) return function(e)local Q,s={ParticleEmitter=true,Trail=true,Beam=true,Fire=true,Smoke=true,Sparkles=true,PointLight=true,SpotLight=true,SurfaceLight=true},{};local function G(T,O,D)local K,k=pcall(function()return T[O];end);if K then if k==D then return;end;else return;end;s[T]=s[T]or{};if s[T][O]==nil then s[T][O]=k;end;pcall(function()T[O]=D;end);end;e(function()for T,O in pairs(s)do for D,K in pairs(O)do pcall(function()T[D]=K;end);end;end;end);e(workspace.DescendantRemoving:Connect(function(T)s[T]=nil;end));if setfpscap then setfpscap(999);end;G( instance2 ,"GlobalShadows",false);G( instance2 ,"EnvironmentDiffuseScale",0);G( instance2 ,"EnvironmentSpecularScale",0);G( instance2 ,"FogEnd",1000000000);local s=ipairs;for T,O in s( instance2 :GetChildren())do if O:IsA("PostEffect")then G(O,"Enabled",false);end;if O:IsA("Atmosphere")then T={"Density","Haze","Glare"};for L,L in ipairs(T)do G(O,L,0);end;end;end;s=workspace:FindFirstChildOfClass("Terrain");G(s,"Decoration",false);local L={"WaterWaveSize","WaterWaveSpeed","WaterReflectance"};for T,T in ipairs(L)do G(s,T,0);end;pcall(function()G(settings().Rendering,"QualityLevel",Enum.QualityLevel.Level01);end);local function L(s)while s and s~=workspace do if s:IsA("Model")then if  instance3 :FindFirstChild(s.Name)then return true;end;end;s=s.Parent;end;end; callback2 (e,workspace,function(F)if Q[F.ClassName]then G(F,"Enabled",false);elseif F:IsA("Decal")then G(F,"Transparency",1);elseif F:IsA("Animator")and not L(F)then for N,N in ipairs(F:GetPlayingAnimationTracks())do N:Stop(0);end;e(F.AnimationPlayed:Connect(function(N)N:Stop(0);end));elseif F:IsA("BasePart")then if not(L(F))then if F:IsA("MeshPart")then G(F,"TextureID","");end;G(F,"Material",Enum.Material.SmoothPlastic);G(F,"Reflectance",0);G(F,"CastShadow",false);end;end;end);end end)(spilled3.Lighting, spilled4.Players, spilled4.callback)
spilled7.n62 = bit32.band(bit32.band(spilled4.n2, 20819844), 4294967295)
spilled7.n63 = bit32.band(spilled7.n62, 65535)
spilled7.n64 = bit32.band(65534 * spilled7.n63 + bit32.lshift(bit32.band(65534 * bit32.rshift(spilled7.n62, 16) + 65535 * spilled7.n63, 65535), 16), 4294967295)
spilled7.n65 = bit32.band(spilled3.n6, 4294967295)
spilled7.n66 = bit32.band(spilled7.n65, 65535)
spilled7.n67 = bit32.band(0 * spilled7.n66 + bit32.lshift(bit32.band(0 * bit32.rshift(spilled7.n65, 16) + 32768 * spilled7.n66, 65535), 16), 4294967295)
spilled7.n68 = bit32.band(spilled3.n7, 4294967295)
spilled7.n69__2 = bit32.band(spilled7.n68, 65535)
spilled7.n70 = bit32.band(0 * spilled7.n69__2 + bit32.lshift(bit32.band(0 * bit32.rshift(spilled7.n68, 16) + 32768 * spilled7.n69__2, 65535), 16), 4294967295)
spilled7.n71 = bit32.band(bit32.bxor(spilled3.n7, spilled3.n6), 4294967295)
spilled7.n72 = bit32.band(spilled7.n71, 65535)
spilled7.n73__2 = bit32.band(0 * spilled7.n72 + bit32.lshift(bit32.band(0 * bit32.rshift(spilled7.n71, 16) + 32768 * spilled7.n72, 65535), 16), 4294967295)
spilled7.n74 = spilled4.n2 + (20819844 + (spilled7.n64 % 4294967296 - spilled7.n64 % 4294967296 % 1)) + (spilled7.n67 % 4294967296 - spilled7.n67 % 4294967296 % 1 + (spilled7.n70 % 4294967296 - spilled7.n70 % 4294967296 % 1 + (spilled7.n73__2 % 4294967296 - spilled7.n73__2 % 4294967296 % 1)))
spilled3.v12 = spilled4.fn11(spilled7.n74 % 4294967296 - spilled7.n74 % 4294967296 % 1, spilled7.v31)
spilled7.v32 = (function(arg, arg2, player) return function(e)local Q=CFrame.new(0,0,0,1,0,0,0,0.7,0,0,0,1);local function s(G)return CFrame.lookAt(G.Position,G.Position+G.LookVector.Unit,G.UpVector.Unit);end;local G,T,O=workspace.CurrentCamera;local D=G.FieldOfView;local function K()if O then if G.CFrame==O then G.CFrame=T;end;end;O=nil;end;local k=false;local w=game:GetService("ReplicatedStorage"):FindFirstChild("FlashShared",true);local n,c=pcall(require,w);local w;if n and type(c)=="table"and c.BuildComputeParams then local n=c.BuildComputeParams;local function R(f)local g=isreadonly and isreadonly(c);if g then setreadonly(c,false);end;local o=pcall(function()c.BuildComputeParams=f;end);if g then setreadonly(c,true);end;return o;end;k=R(function(c,f,...)return n(c,typeof(f)=="CFrame"and s(f)or f,...);end);e(function()R(n);end);w=k;else w=k;end; arg .stretched=true; arg2 :BindToRenderStep("FunHub_StretchUndo",Enum.RenderPriority.Camera.Value-2,K); arg2 :BindToRenderStep("FunHub_Stretch",Enum.RenderPriority.Last.Value-2,function()G=workspace.CurrentCamera;if  arg .resetting then return;elseif not w then if  player .Character then if  player .Character:FindFirstChild("Flash Teleport")then return;end;end;end;T=s(G.CFrame);O=T*Q;local F=G;F.CFrame,F.FieldOfView=O,100;end);e(function() arg2 :UnbindFromRenderStep("FunHub_Stretch"); arg2 :UnbindFromRenderStep("FunHub_StretchUndo");K(); arg .stretched=false;local F=G;F.FieldOfView= arg .fov or D;end);end end)(spilled6.tbl5, spilled4.RunService, spilled6.localPlayer)
spilled3.v13 = spilled4.fn11(bit32.bxor(spilled4.n4, 20819844), spilled7.v32)
spilled7.v33 = (function(callback2, player, callback3, arg, instance2, callback4) return function(G)local T={"Inverse","inverse","Inverted","inverted","InverseControls","FlipControls","ReverseControls","IsInverted","isInverted","ControlsInverted","InvertMovement","FlipMovement","Reversed","reversed","Confused","confused","Confusion","Dizzy","dizzy","Drunk","drunk","Negative","negative"};local function O(D,K)local k=D.Name:lower();for D,D in ipairs(K)do if k:find(D,1,true)then return true;end;end;end;local D,K={"bee","hive","honey","buzz"},{"inverse","invert","flipcontrol","reversecontrol","confus"};local k,w,w=workspace.CurrentCamera, callback2 ();local n=k.FieldOfView;local k= player .CameraMinZoomDistance;local c= player .CameraMaxZoomDistance;local R=w and w.CameraOffset or Vector3.new(0.0,0.0,0.0);local w,f=pcall(function()local g=require( player .PlayerScripts.PlayerModule);return g:GetControls();end);local g=w and f.moveFunction;local function o(instance3)if instance3 and next(instance3:GetAttributes())then for E,E in ipairs(T)do if instance3:GetAttribute(E)~=nil then instance3:SetAttribute(E,nil);end;end;end;end;local function T(arg2)o(arg2);if arg2:IsA("LuaSourceContainer")and O(arg2,K)then arg2:Destroy();elseif O(arg2,D)then if arg2:IsA("Sound")then arg2:Stop();arg2.Volume=0;elseif arg2:IsA("ScreenGui")then arg2.Enabled=false;elseif arg2:IsA("GuiObject")then arg2.Visible=false;elseif arg2:IsA("PostEffect")then arg2:Destroy();end;else return;end;end;local function fn35(E)local u,V=E.Name:lower(),E:IsA("ColorCorrectionEffect")and E.TintColor;if u=="blue"or u=="discoeffect"or u:find("yellow")or O(E,D)or O(E,K)or V and(E.Saturation<=-0.9 or E.Contrast<=-0.9 or V.R>=0.8 and V.G>=0.65 and V.B<=0.55)then E:Destroy();end;end; callback3 (G,0.1,function()local e,O,D= callback2 ();local L={ player ,e,O,D};for e,e in ipairs(L)do o(e);end;if O then O.CameraOffset=R;end;if g then if f.moveFunction~=g then f.moveFunction=g;end;end;if not( arg .stretched)then workspace.CurrentCamera.FieldOfView= arg .fov or n;end; player .CameraMinZoomDistance=k; player .CameraMaxZoomDistance=c;end);w=ipairs;for F,F in w( instance2 :GetChildren())do fn35(F);end;G( instance2 .DescendantAdded:Connect(fn35));G( player .CharacterAdded:Connect(function(F) callback4 (G,F,T);end));if  player .Character then  callback4 (G, player .Character,T);end; callback4 (G, player ,T);end end)(spilled4.fn14, spilled6.localPlayer, spilled4.v, spilled6.tbl5, spilled3.Lighting, spilled4.callback)
spilled7.n75 = spilled4.n3 + 1853708743
spilled3.v14 = spilled4.fn11(spilled7.n75 % 4294967296 - spilled7.n75 % 4294967296 % 1, spilled7.v33)
spilled6.tbl5.stand = function(F)if F.CFrame.UpVector.Y>0.7 then return;end;local L=F.CFrame.LookVector*Vector3.new(1,0,1);L=if L.Magnitude<0.05 then workspace.CurrentCamera.CFrame.LookVector*Vector3.new(1,0,1)else L;F.CFrame=CFrame.lookAt(F.Position,F.Position+(L.Magnitude>0.05 and L.Unit or Vector3.new(0,0,-1)));end
spilled7.v34 = (function(humanoid, arg, callback2, arg2, callback3, callback4, player) return function(e)local Q={};Q[ humanoid .Physics]=true;Q[ humanoid .Ragdoll]=true;Q[ humanoid .FallingDown]=true;Q[ humanoid .Dead]=true;local s,G={};e( arg .Heartbeat:Connect(function()local N,T,O= callback2 ();if O then if T.Health<=0 then return;elseif  arg2 .resetting then return;end;else return;end;if G~=N then G,s=N,{}; callback3 (e,N,function(e)if e:IsA("Motor6D")then local G=s;G[#G+1]=e;end;end);end;local e,G=T:GetState(), callback4 (N);N=Q[e]or T.PlatformStand or T.Sit;if N then if G then if e~= humanoid .Ragdoll then if e~= humanoid .FallingDown then if e~= humanoid .Dead then return;end;end;end;end;else return;end;T:ChangeState( humanoid .GettingUp);T:ChangeState( humanoid .Running);T.PlatformStand=false;T.Sit=false;T.AutoRotate=true;G=s;for L,L in ipairs(G)do L.Enabled=true;end; arg2 .stand(O);O.Velocity=Vector3.new(0.0,0.0,0.0);workspace.CurrentCamera.CameraSubject=T;task.spawn(pcall,function()require( player .PlayerScripts.PlayerModule):GetControls():Enable();end);end));end end)(spilled4.humanoidStateType, spilled4.RunService, spilled4.fn14, spilled6.tbl5, spilled4.callback, spilled3.v2, spilled6.localPlayer)
local fn35 = spilled4.fn11(bit32.bxor(spilled4.n2, 20819844), spilled7.v34)
spilled7.v35 = (function(arg, arg2, callback2, callback3) return function(N)local e;local function Q(s)if  arg .resetting then return;end;s.Health=s.MaxHealth;s:ChangeState( arg2 .GettingUp);end;N(function()if e then if e.Parent then local s=e;s:SetStateEnabled( arg2 .Dead,true);end;end;end); callback2 (N,0.1,function()local L,L= callback3 ();if not L or  arg .resetting then return;end;if L~=e then e=L;L.BreakJointsOnDeath=false;L.RequiresNeck=false;L:SetStateEnabled( arg2 .Dead,false);N(L.HealthChanged:Connect(function(e)if e<=0 then if not( arg .resetting)then L.Health=L.MaxHealth;end;end;end));N(L.Died:Connect(function()Q(L);end));N(L.StateChanged:Connect(function(N,N)if N== arg2 .Dead then Q(L);end;end));end;if L.Health<L.MaxHealth then L.Health=L.MaxHealth;end;end);end end)(spilled6.tbl5, spilled4.humanoidStateType, spilled4.v, spilled4.fn14)
spilled7.n76 = spilled4.n4 - 4274147452
spilled7.fn36 = spilled4.fn11(spilled7.n76 % 4294967296 - spilled7.n76 % 4294967296 % 1, spilled7.v35)
spilled7.v36 = (function(arg, callback2, callback3, arg2, humanoid) return function(e)local Q,s,G=0,0,false;e( arg .JumpRequest:Connect(function()Q=os.clock();end)); callback2 (e,0.05,function(L)local N,N,e= callback3 ();if e then if  arg2 .resetting then return;end;else return;end;local T,O,D=e.Velocity,N:GetState(),os.clock()-Q<0.5 or os.clock()< arg2 .jumpUntil;s=T.Y>0.5 and not D and s+L or 0;if s>2 then G=true;elseif O== humanoid .Flying then G=true;elseif T.Y<-1 then G=false;end;if T.Y>0.5 then if not D then if not G then e.Velocity=Vector3.new(T.X,0,T.Z);end;end;end;if G then if T.Y<-5 then e.Velocity=Vector3.new(T.X,-3,T.Z);end;end;if O== humanoid .GettingUp or O== humanoid .Physics then if e.CFrame.UpVector.Y>0.9 then N:ChangeState( humanoid .Running);end;end;O=N.MoveDirection;if O.Magnitude>0.01 then if Vector3.new(T.X,0,T.Z).Magnitude<8 then e.Velocity=Vector3.new(O.X*16,T.Y,O.Z*16);end;end;end);end end)(spilled4.UserInputService, spilled4.v, spilled4.fn14, spilled6.tbl5, spilled4.humanoidStateType)
spilled7.v37 = spilled4.fn11(bit32.bxor(spilled4.n3, 2482895417), spilled7.v36)
spilled7.v38 = (function(player, arg, callback2, arg2, humanoid, callback3) return function(Q)local s,G,T=0;Q( player .CharacterAdded:Connect(function()s=os.clock();end));local function O(D,K)local k={ player ,D};for D,D in ipairs(k)do if D:GetAttribute(K)then D:SetAttribute(K,nil);end;end;end;Q( arg .Heartbeat:Connect(function()local N,D,K= callback2 ();if K then if D.Health<=0 then return;elseif  arg2 .resetting then return;end;else return;end;if N:GetAttribute("InGummy")~=true then T=nil;if not( player :GetAttribute("Web"))then G=N:FindFirstChildOfClass("Tool")or G;if not(D.PlatformStand)then if not(N:FindFirstChildOfClass("Tool"))then G=nil;end;end;if os.clock()-s>1.5 then if not(K:FindFirstChild("WebTargetAttch"))then O(N,"BlockTools");end;end;end;return;end;O(N,"Web");O(N,"BlockTools");if D.PlatformStand then D.PlatformStand=false; arg2 .stand(K);D:ChangeState( humanoid .Running);end;if T==N then return;end;T=N;local F=G;task.delay(0.1,function()if  player .Character==N then if D.Health>0 then if F then if F.Parent== player .Backpack then if not(N:FindFirstChildOfClass("Tool"))then D:EquipTool(F);end;end;end;end;end;end);end)); callback3 (Q,workspace,function(F)if F.Name=="GummyBear"then task.defer(F.Destroy,F);end;end);end end)(spilled6.localPlayer, spilled4.RunService, spilled4.fn14, spilled6.tbl5, spilled4.humanoidStateType, spilled4.callback)
spilled7.v39 = spilled4.fn11(bit32.bxor(spilled4.n2, 20819844), spilled7.v38)
spilled7.v40 = (function(callback2, callback3, player, arg) return function(N)local e,Q; callback2 (N,0.1,function()local L,N,s= callback3 ();if s and L:GetAttribute("InGummy")~=true then if  player :GetAttribute("Web")==true then if not( player :GetAttribute("BlockTools")==true)then if not(s:FindFirstChild("WebTargetAttch"))then e,Q=nil,nil;return;end;end;else e,Q=nil,nil;return;end;else e,Q=nil,nil;return;end;e=e or os.clock();if Q==L then return;elseif N.Health<=0 then return;elseif  arg .resetting then return;elseif os.clock()-e<0.2 then return;end;Q=L;task.spawn(function()local e=workspace.CurrentCamera;local Q=e.CFrame;e.CameraType=Enum.CameraType.Scriptable;e.CFrame=Q;N.Sit=true;task.wait(0.05);if  player .Character==L then s.CFrame=CFrame.new(-99999,-99999,-99999);end;task.wait(0.05);N.Sit=false;task.wait(0.3);local L,L= callback3 ();if L then e.CameraSubject=L;end;e.CameraType=Enum.CameraType.Custom;end);end);end end)(spilled4.v, spilled4.fn14, spilled6.localPlayer, spilled6.tbl5)
spilled7.v41 = spilled4.fn11(spilled4.n4 + 20819844, spilled7.v40)
spilled7.v42 = (function(arg, player, part, arg2) return function(Q)local s={};s.W=Vector3.new(0,0,-1);s.S=Vector3.new(0,0,1);s.A=Vector3.new(-1,0,0);s.D=Vector3.new(1,0,0);s.E=Vector3.new(0,1,0);s.Q=Vector3.new(0,-1,0);local G=workspace.CurrentCamera;local T=G.CameraType;local O,D=G.CFrame:ToOrientation();G.CameraType=Enum.CameraType.Scriptable;Q(function()G.CameraType=T;end);local T,K;if  arg .mobile then pcall(function()T=require( player .PlayerScripts.PlayerModule):GetControls();end);Q( part .TouchStarted:Connect(function(F,L)if not L then if F.Position.X>G.ViewportSize.X*0.4 then K=F;end;end;end));Q( part .TouchEnded:Connect(function(F)if F==K then K=nil;end;end));Q( part .TouchMoved:Connect(function(F)if F==K then local L=D;local K,k,w=L-F.Delta.X*0.007,math.clamp,O;L=k(w-F.Delta.Y*0.007,-1.55,1.55);D,O=K,L;end;end));end;Q( arg2 .RenderStepped:Connect(function(F)local L=Enum.UserInputType.MouseButton2;if  part :IsMouseButtonPressed(L)then local e,Q= part :GetMouseDelta()*0.005235987755982988,D;local K,k,w=Q-e.X,math.clamp,O;Q=k(w-e.Y,-1.55,1.55);D,O=K,Q;end;local e,Q=Vector3.zero,pairs;for K,k in Q(s)do L=Enum.KeyCode[K];if  part :IsKeyDown(L)then e+=k;else end;end;if T then pcall(function()local Q=e;e=Q+T:GetMoveVector();end);end;L= part :IsKeyDown(Enum.KeyCode.LeftShift)and 180 or 60;G.CFrame=CFrame.new(G.CFrame.Position)*CFrame.fromOrientation(O,D,0)*CFrame.new(e*L*F);end));end end)(spilled6.tbl3, spilled6.localPlayer, spilled4.UserInputService, spilled4.RunService)
spilled7.n77__2 = spilled4.n3 + 1853708743
spilled7.v43 = spilled4.fn11(spilled7.n77__2 % 4294967296 - spilled7.n77__2 % 4294967296 % 1, spilled7.v42)
spilled7.n78__2 = bit32.band(spilled4.n3, spilled4.n2)
spilled7.v44 = (function(callback2, arg, arg2, callback3, arg3, arg4, arg5, arg6, callback4, callback5, arg7, arg8) return function(K)local k={"Stealing","steal","stolen","isStealing","IsSteal","issteal"};local w=K( callback2 ("Frame",{AnchorPoint=Vector2.new(0.5,1),Position=UDim2.fromScale(0.5,0.92),Size=UDim2.fromOffset(0,150),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Visible=false}, arg )); callback2 ("UIScale",{Scale= arg2 .mobile and  arg2 .size*0.75 or 1},w); callback2 ("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6)},w);local N={};for e=1,5,1 do local n= callback2 ("Frame",{LayoutOrder=e,Size=UDim2.fromOffset(90,150),BackgroundTransparency=1,Visible=false},w);local c= callback2 ("TextLabel",{Size=UDim2.new(1,0,0,65),BackgroundTransparency=1,Text="\226\172\135",TextScaled=true,TextColor3= callback3 (255,40,40),TextStrokeTransparency=0},n); arg3 :Create(c,TweenInfo.new(0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Position=UDim2.fromOffset(0,-10),TextColor3= callback3 (255,100,100)}):Play();local s,R= callback2 ("ImageLabel",{AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,65),Size=UDim2.fromOffset(56,56),BackgroundTransparency=1},n), callback2 ("TextLabel",{Position=UDim2.fromOffset(0,124),Size=UDim2.new(1,0,0,20),BackgroundTransparency=1,TextColor3= arg4 .white,TextSize=13,FontFace= arg5 ,TextTruncate=Enum.TextTruncate.AtEnd,TextStrokeTransparency=0.3},n);N[e]={slot=n,arrow=c,face=s,name=R};end;local e= callback2 ("TextLabel",{LayoutOrder=6,Size=UDim2.fromOffset(0,150),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,TextColor3= callback3 (255,70,70),TextSize=28,FontFace= arg6 ,TextStrokeTransparency=0.3},w); callback4 (K,0.25,function()local L,Q= callback5 (),{};local s,G=L and(L:FindFirstChild("StealHitbox",true)),ipairs;L=s and  arg7 :GetPlayers()or{};for T,O in G(L)do T=O~= arg8 and O.Character and O.Character:FindFirstChild("HumanoidRootPart");local F=T and s.CFrame:PointToObjectSpace(T.Position);if F then if math.abs(F.X)<=s.Size.X/2 then if math.abs(F.Z)<=s.Size.Z/2 then Q[#Q+1]=O;end;end;end;end;w.Visible=#Q>0;e.Text="\240\159\154\168 "..#Q..(#Q==1 and" Player Is"or" Players Are").." in Your Base \240\159\154\168";for F,L in ipairs(N)do G=Q[F];L.slot.Visible=G~=nil;if G then L.name.Text=G.Name;L.face.Image="rbxthumb://type=AvatarHeadShot&id="..G.UserId.."&w=100&h=100";L.arrow.Visible=false;for F,F in ipairs(k)do if G:GetAttribute(F)~=nil then L.arrow.Visible=true;end;end;end;end;end);end end)(spilled6.fn, spilled4.ScreenGui2, spilled6.tbl3, spilled4.color, spilled4.TweenService, spilled6.theme, spilled4.font3, spilled4.font, spilled4.v, spilled4.fn17, spilled4.Players, spilled6.localPlayer)
spilled7.v45 = spilled4.fn11(bit32.bxor(spilled4.n2, 20819844), spilled7.v44)
spilled7.v46 = (function(arg, callback2, player) return function(e)local function Q(s)local G=s.Text:gsub("<[^>]->",""):gsub("%s+"," ");local T,T=G:lower():find("you stole",1,true);s=T and G:sub(T+1):gsub("^%s*[:%-]?%s*",""):gsub("%s+[Ff][Rr][Oo][Mm]%s+.*$",""):gsub("[!%.%s]+$","");if s then if s~=""then  arg .kick("You stole "..s.."!");end;end;end; callback2 (e, player .PlayerGui,function(F)if not(F:IsA("TextLabel"))then if not(F:IsA("TextButton"))then return;end;end;local L=F:GetFullName():lower();if L:find("chat",1,true)then return;elseif L:find("bubble",1,true)then return;end;e(F:GetPropertyChangedSignal("Text"):Connect(function()Q(F);end));Q(F);end);end end)(spilled6.tbl5, spilled4.callback, spilled6.localPlayer)
spilled7.v47 = spilled4.fn11(spilled4.n4 + 20819844, spilled7.v46)
local ProximityPromptService = game:GetService("ProximityPromptService")
local fn37 = (function(player) return function()local F= player .PlayerGui:FindFirstChild("AdminPanel");return F and(F:FindFirstChild("AdminPanel"));end end)(spilled6.localPlayer)
spilled6.tbl5.lasts = { balloon = 15, jail = 10, inverse = 10, control = 10, tiny = 30, morph = 60 }
local tbl12 = {}
spilled6.tbl5.adminReady = (function(callback2) return function(F)local e= callback2 ();local L=e and e.Content.ScrollingFrame:FindFirstChild(F);e=L and not L.Timer.Visible and os.clock()-( tbl12 [F]or-9)>1.5 or false;return e;end end)(fn37)


spilled4.tbl13 = {
	cache = {},
	admin = function()
		local admin = spilled4.tbl13.cache.admin
		if admin and admin.remote.Parent then
			return admin
		end
		local now = os.clock()
		local triedAt = spilled4.tbl13.triedAt
		local n

		if triedAt then
			n = now - triedAt
		else
			n = now - -9
		end

		if not (n < 2) then
			spilled4.tbl13.triedAt = os.clock()
			if type(debug) ~= "table" then
				return
			end

			if type(debug.getconstants) ~= "function" then
				return
			end

			if type(debug.getupvalues) ~= "function" then
				return
			end
			local controllers = game:GetService("ReplicatedStorage"):FindFirstChild("Controllers")
			local v48, result2 = pcall(require, controllers and controllers:FindFirstChild("AdminPanelController"))
			v48 = v48 and type(result2) == "table" and result2.ExecuteCommand
			if type(v48) ~= "function" then
				return
			end
			local v49
			local v50

			for _, v51 in pairs(debug.getconstants(v48)) do
				if type(v51) == "string" and v51:match("^%x%x%x%x%x%x%x%x%-%x+%-%x+%-%x+%-%x+$") then
					if v49 then
						v50 = v50 or v51
					else
						v49 = v51
					end
				end
			end

			local v51

			for _, v52 in pairs(debug.getupvalues(v48)) do
				if type(v52) == "table" and type(rawget(v52, "RemoteFunction")) == "function" then
					v51 = v52
				end
			end

			if v49 and v50 then
				if v51 then
					local apart, v52 = spilled6.tbl5.apart(function()
						return v51:RemoteFunction(v49)
					end)

					if apart then
						if typeof(v52) ~= "Instance" then
							return
						end
						spilled4.tbl13.cache.admin = { remote = v52, key = v50 }
						return spilled4.tbl13.cache.admin
					end

					return
				end

				return
			end

			return
		end
	end,
}

function spilled.fn38_7(player, arg)
	if spilled6.tbl5.adminReady(arg) then
		local function fn39()
			local v48 = fn37()

			if v48 then
				local v49 = v48.Content.ScrollingFrame:FindFirstChild(arg)
				local v50 = v48.Profiles.ScrollingFrame:FindFirstChild(player.Name)

				if v49 then
					if v50 then
						firesignal(v49.Activated)
						firesignal(v50.Activated)
						return true
					end

					return false
				end
			end

			return false
		end

		local admin = spilled4.tbl13.admin()

		if admin then
			if spilled4.tbl13.remoteWorks ~= false then
				if spilled4.tbl13.remoteWorks ~= nil then
					task.spawn(function()
						pcall(function()
							admin.remote:InvokeServer(admin.key, player, arg)
						end)
					end)
				else
					local ok3, result2 = pcall(function()
						return admin.remote:InvokeServer(admin.key, player, arg)
					end)

					spilled4.tbl13.remoteWorks = ok3 and result2 ~= nil and result2 ~= false
					if not spilled4.tbl13.remoteWorks and not fn39() then
						return false
					end
				end
			elseif not fn39() then
				return false
			end
		elseif not fn39() then
			return false
		end

		tbl12[arg] = os.clock()

		if player ~= spilled6.localPlayer then
			local tbl14 = spilled6.tbl5.hits[player] or {}
			spilled6.tbl5.hits[player] = tbl14
			tbl14[arg] = { ends = os.clock() + (spilled6.tbl5.lasts[arg] or 0), char = player.Character }
			return true
		end

		return true
	end

	return false
end

local fn39 = (function(player) return function(...)local F,N=ipairs,{...};for e,Q in F(N)do e= player .Backpack:FindFirstChild(Q)or  player .Character and  player .Character:FindFirstChild(Q);if e then if e:IsA("Tool")then return e;end;end;end;end end)(spilled6.localPlayer)
spilled7.v48 = (function(tbl14) return function(F)local N=F:IsA("Tool")and  tbl14 [F.Name:lower():gsub("[%s'_%-]","")]or false;return N;end end)(spilled4.tbl6)
spilled6.tbl5.mounts = { "Flying Carpet", "Witch's Broom", "Santa's Sleigh", "Cupid's Wings", "Waverider", "Flying Bee" }
spilled7.n79__2 = bit32.bxor(spilled4.n2, 252943790)
spilled6.tbl5.mount = spilled6.tbl2.get("funhub:mount", "Flying Carpet")
local fn40 = (function(arg, callback2) return function(F)local e=F and F:FindFirstChild( arg .mount);if e then if  callback2 (e)then return e;end;end;local L,e=ipairs,F and F:GetChildren()or{};for F,F in L(e)do if  callback2 (F)then return F;end;end;end end)(spilled6.tbl5, spilled7.v48)
local fn41 = (function(arg) return function(F) arg .toolsBusy=os.clock()+F;end end)(spilled6.tbl5)
local v49 = (function(arg) return function()local F,N=os.clock(), arg .toolsBusy or 0;return F<N;end end)(spilled6.tbl5)
local fn42 = (function(callback2) return function(F)local N,e= callback2 ();e:EquipTool(F);e=os.clock()+0.6;while F.Parent~=N and os.clock()<e do task.wait();end;return F.Parent==N;end end)(spilled4.fn14)
local fn43 = (function(instance2) return function()local F= instance2 :GetAttribute("Stealing");return F==true;end end)(spilled6.localPlayer)
function spilled.fn44_8(F,L,N)local e,Q=F.CFrame:PointToObjectSpace(L),F.Size/2;return math.abs(e.X)<=Q.X and math.abs(e.Z)<=Q.Z and math.abs(e.Y)<=Q.Y+(N or 12);end
local fn45 = (function(callback2, callback3, callback4) return function()local F,F,F= callback2 ();local L,Q,s= callback3 (),ipairs,F and workspace.Plots:GetChildren()or{};for N,G in Q(s)do N=G~=L and G:FindFirstChild("StealHitbox",true);if N then if  callback4 (N,F.Position)then return true;end;end;end;return false;end end)(spilled4.fn14, spilled4.fn17, spilled.fn44_8)
local fn46 = (function(callback2, arg, arg2) return function()local F,F,F= callback2 ();local L,Q,s,G=ipairs,F and  arg :GetPlayers()or{},1/0;for N,T in L(Q)do local L,Q=T.Character and T.Character:FindFirstChild("HumanoidRootPart"),T.Character and T.Character:FindFirstChildOfClass("Humanoid");N=T~= arg2  and L and Q and Q.Health>0 and(L.Position-F.Position).Magnitude or 1/0;if N<s then s,G=N,T;else end;end;return G;end end)(spilled4.fn14, spilled4.Players, spilled6.localPlayer)
local callback2 = (function(callback2, arg, callback3, arg2, value, player, callback4, arg3, arg4) return function()local L,k,w= callback2 ();if  arg .resetting then return;elseif w then if k.Health<=0 then return;end;else return;end; arg .resetting=true;local n=workspace.CurrentCamera;local c= callback3 ("Part",{Anchored=true,CanCollide=false,CanQuery=false,CanTouch=false,Transparency=1,Size=Vector3.new(1.0,1.0,1.0)*0.1,CFrame=CFrame.new(n.Focus.Position)},workspace);n.CameraSubject=c;k:SetStateEnabled( arg2 .Dead,true);local Q,s,R,f=ipairs,{}, arg .mount,table.unpack; (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (s,0,R,f( value ));for F,F in Q(s)do if L:FindFirstChild(F)then break;end;f= player .Backpack:FindFirstChild(F);if f then k:EquipTool(f);task.wait(0.1);break;end;end;s,f= callback4 (L),w.CFrame;for F,F in ipairs(s)do F.LocalTransparencyModifier=1;F.CanCollide=false;end;R=os.clock()+5;while true do Q= player .Character==L;if not(Q and w.Parent and k.Health>0 and os.clock()<R)then break;end;w.Velocity=Vector3.new(9999999999,9999998,99999999); arg3 .Heartbeat:Wait();end;Q= player .Character~=L or not w.Parent or k.Health<=0;if Q then R=os.clock()+8;while true do k= player .Character==L or not  player .Character;if not(k and os.clock()<R)then break;end;task.wait();end;if  player .Character then  player .Character:WaitForChild("Humanoid",5);end;else for F,F in ipairs(s)do F.LocalTransparencyModifier=0;F.CanCollide=true;end;w.CFrame,w.Velocity=f,Vector3.new(0.0,0.0,0.0); arg4 .toast("Instant Reset",false,"didn't kill you");end;L,w= callback2 ();if w then n.CameraSubject=w;end;c:Destroy(); arg .resetting=false;end end)(spilled4.fn14, spilled6.tbl5, spilled6.fn, spilled4.humanoidStateType, { "Flying Carpet", "Cupid's Wings", "Witch's Broom", "Waverider", "Santa's Sleigh", "Carpet" }, spilled6.localPlayer, spilled3.fn13, spilled4.RunService, spilled6.tbl3)
local tbl14 = {}
spilled7.v50 = (function(player, callback3, callback4) return function(e)local Q,s=-5,0;e( player .CharacterAdded:Connect(function()Q=os.clock();end));local function L(...)if os.clock()-Q<5 then return;elseif os.clock()-s<3 then return;end;local Q,G=ipairs,{...};for T,T in Q(G)do local Q,G=pairs,type(T)=="string"and  tbl14 or{};for O in Q(G)do if T:lower():find(O,1,true)then s=os.clock(); callback3 ();return;end;end;end;end; callback4 (e,game:GetService("ReplicatedStorage"),function(F)if F:IsA("RemoteEvent")then e(F.OnClientEvent:Connect(L));end;end);end end)(spilled6.localPlayer, callback2, spilled4.callback)
local fn47 = spilled4.fn11(spilled7.n78__2 + 20819844, spilled7.v50)

function spilled.fn48_9(arg, arg2)
	local function fn49(arg3)
		local key = next(tbl14)
		local flag5 = key ~= nil
		tbl14[arg2] = arg3 or nil
		local flag6 = next(tbl14) ~= nil
		if flag5 ~= flag6 then
			fn47(flag6)
			return
		end
	end

	return fn49
end



function spilled.fn52_10(F,L,N)F.Velocity=Vector3.new(L.X,N or F.Velocity.Y,L.Z);end
spilled4.v51 = (function(callback3, arg) return function()local F,e= callback3 ();if not e then return false;end;local L,Q=ipairs,{"Giant","IsGiant","GiantPotion","GiantPotioned","GiantPotionActive","UsingGiantPotion"};for s,G in L(Q)do s={ arg ,F};for N,Q in ipairs(s)do N=Q:GetAttribute(G);if N==true then return true;elseif N==1 then return true;end;end;end;if F:GetScale()>=2.3 then return true;end;L={"BodyHeightScale","BodyDepthScale","BodyWidthScale","HeadScale"};for N,N in ipairs(L)do F=e:FindFirstChild(N);if F then if F:IsA("NumberValue")then if F.Value>=2.3 then return true;end;end;end;end;return false;end end)(spilled4.fn14, spilled6.localPlayer)
spilled4.tbl15 = { on = false, giant = false, speed = 29.4, giantSpeed = 34.5, lastTrip = -99 }
spilled7.v58 = (function(arg, callback3, callback4, callback5, player, callback6, arg2, arg3, arg4, callback7, callback8, arg5) return function(Q)local s,G,T,O,D,K=Vector3.new(1,0,1),19,32.5,{"flyingcarpet","witchsbroom","santassleigh","heartballoon","cupidswings","waverider","surfboard"},{"invisibilitycloak","invisible","cloak","ghost","shadow"},{}; (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (K,0,Enum.KeyCode.W,Enum.KeyCode.A,Enum.KeyCode.S,Enum.KeyCode.D,Enum.KeyCode.Up,Enum.KeyCode.Left,Enum.KeyCode.Down,Enum.KeyCode.Right);local k={BodyVelocity=true,BodyPosition=true,BodyGyro=true,BodyForce=true,AlignPosition=true,AlignOrientation=true,LinearVelocity=true,AngularVelocity=true,VectorForce=true};local w=RaycastParams.new();w.FilterType=Enum.RaycastFilterType.Exclude;local n,c;local function R()local f,g=ipairs,n or{};for o,o in f(g)do o:Destroy();end;f=c and c:FindFirstChildOfClass("Humanoid");if f then f:SetStateEnabled( arg .FallingDown,true);end;n,c=nil,nil;end;Q(R);local function f(g,o,num3,E)if(if n then c~=g else not n)or not n[1].Parent then R();local u,V,a= callback3 ("Attachment",{Name="FunHub_Move"},o), callback3 ("Attachment",{Name="FunHub_Move"},o),{};local z={Name="FunHub_Move",Attachment0=u,Attachment1=V,VelocityConstraintMode=Enum.VelocityConstraintMode.Plane,PrimaryTangentAxis=Vector3.new(1,0,0),SecondaryTangentAxis=Vector3.new(0,0,1),RelativeTo=Enum.ActuatorRelativeTo.World,MaxForce=1000000,PlaneVelocity=Vector2.new()}; (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (a,0, callback3 ("LinearVelocity",z,o),u,V);n,c=a,g;g:FindFirstChildOfClass("Humanoid"):SetStateEnabled( arg .FallingDown,false);end;n[1].PlaneVelocity=Vector2.new(num3,E);end;local F;local n=-9;local c=-9;local g=Vector3.zero;local function o(arg6)if os.clock()-n>0.5 then local E= callback4 ();local u=E and(E:FindFirstChild("DeliveryHitbox",true));local E,V,a=u and  callback5 (u),os;a,F=V.clock(),E;n=a;end;local n=F and F.Parent and((arg6.Position-F.Position)*s).Magnitude or 1/0;return n;end;local function F(n,num3,E)return o(n)<=(T+(E or 0))*math.clamp(num3/30,0.6,3);end;local function T()local n=tostring( player :GetAttribute("StealingPlayer")or"");local flag6= callback6 ()and n~=""and n~= player .Name and n~= player .DisplayName and n~=tostring( player .UserId);return flag6;end;local n;local function fn53()if  callback6 ()then n={start=os.clock(),spots={}};elseif n then local E;E,n=os.clock(),nil; arg2 .lastTrip=E;end;end;Q( player :GetAttributeChangedSignal("Stealing"):Connect(fn53));fn53();local function fn54(E,u,V)local a,z=os.clock(), arg3 .techAt or-99;if n then if z<=( arg2 .lastTrip or-99)then return false;elseif z>n.start+0.5 then return false;elseif n.start-z>10 then return false;end;else return false;end;if o(u)==1/0 then return true;end;if not(n.run)then z=n.spots;z[#z+1]={a,u.Position*s};while#z>2 and a-z[1][1]>0.3 do table.remove(z,1);end;local o=a-z[1][1];local _,x=o>0.05 and(u.Position*s-z[1][2]).Magnitude/o or 0,E:GetState();o=E.PlatformStand or x== arg .Physics or x== arg .Ragdoll or x== arg .FallingDown or math.max( player :GetAttribute("RagdollEndTime")or 0,E.Parent:GetAttribute("RagdollEndTime")or 0)>workspace:GetServerTimeNow();if o or _<V*0.4 then if a-n.start<=2.5 then return true;end;end;n.run=a;end;if n.free==nil then if F(u,V,35)then E=n;E.free=a-n.run<=3;end;end;if n.free~=nil then V=n;return V.free;end;z=a-n.run;return z<=3;end;local N,n,o,E=1,false,0,0;local function u()N,n,o,E=1,false,0,0;end;local function V(a,z)local _=workspace.CurrentCamera;local x=_ and _.CFrame.LookVector*s;_=x and x.Magnitude>0.01 and Vector3.new(-x.Unit.Z,0,x.Unit.X)or Vector3.new(1,0,0);x=_*N*0.85;if z then return a+(x-a.Unit*x:Dot(a.Unit));end;z,_=a+x,math.max(a.Magnitude,0.01);return z.Magnitude>_ and z.Unit*_ or z;end;local function a(z,_)local x=os.clock();if n then if x<o then return V(z,_);end;end;n=false;if x>=E then local b,B,I;b,B,I,n=x+0.035,x+0.025,-N,true;o,E,N=b,B,I;return V(z,_);end;return z;end;local function N(n,o,E)if E.Magnitude<0.05 then return E;end;w.FilterDescendantsInstances={n};local V,z=E.Unit*2.2,{0,1.2};for _,_ in ipairs(z)do n=workspace:Raycast(o.Position+Vector3.new(0,_,0),V,w);_=n and n.Instance.CanCollide and math.abs(n.Normal.Y)<0.5 and n.Normal*s;E=if _ then if _.Magnitude>0.01 then E-_.Unit*math.min(E:Dot(_.Unit),0)else E else E;end;return E;end;local function w(n,o)for E,V in ipairs(n:GetChildren())do E=V.Name:lower():gsub("['`%-%s]","");for n,n in ipairs(o)do if E:find(n,1,true)then return V;end;end;end;end;Q( arg4 .RenderStepped:Connect(function()local e,Q,n= callback7 ();if not n then return;end;local o,E= arg2 .giant and  callback8 ()and  arg2 .giantSpeed or  arg2 .on and  arg2 .speed,e:FindFirstChildOfClass("Tool");if E then if E.Name=="Flash Teleport"or E.Name=="Flash"then c=os.clock();elseif E.Name=="Flash Item"then c=os.clock();end;end;if(if o then  arg3 .semi else not o)or  arg3 .carpetOn or  arg3 .flying or  arg3 .resetting then R();return;elseif os.clock()-c<0.35 then R();return;end;E=Q:GetState();if Q.PlatformStand or E== arg .Physics then g=Vector3.new(0.0,0.0,0.0);R();return;elseif E== arg .Ragdoll then g=Vector3.new(0.0,0.0,0.0);R();return;end;if n.CFrame.UpVector.Y<0.5 or E== arg .FallingDown or E== arg .GettingUp then R();return;end;if w(e,O)then R();return;end;if w(e,D)then R();if Q.WalkSpeed<16 then Q.WalkSpeed=16;end;for O,O in ipairs(n:GetChildren())do if k[O.ClassName]then O:Destroy();end;end;return;end;local O,D=Q.MoveDirection,T();if D and not(D and(fn54(Q,n,o)))then E=F(n,o);if O.Magnitude>0.05 then if F(n,o,35)then O=a(O,not E);else u();end;else u();end;o=if E then G else o;else u();end;if O.Magnitude>0 then g=O;else E,Q=ipairs,false;for F,F in E(K)do Q=Q or( arg5 :IsKeyDown(F));end;O=Q and not  arg5 :GetFocusedTextBox()and g or Vector3.new(0.0,0.0,0.0);end;O=N(e,n,O*s);f(e,n,O.X*o,O.Z*o);end));end end)(spilled4.humanoidStateType, spilled6.fn, spilled4.fn17, spilled4.fn15, spilled6.localPlayer, fn43, spilled4.tbl15, spilled6.tbl5, spilled4.RunService, spilled4.fn14, spilled4.v51, spilled4.UserInputService)
local fn53 = spilled4.fn11(bit32.bxor(spilled7.n79__2, 237908522), spilled7.v58)

spilled4.fn49 = function(arg)
	local function fn54(arg3)
		local on = spilled4.tbl15.on or spilled4.tbl15.giant
		spilled4.tbl15[arg] = arg3
		local on2 = spilled4.tbl15.on
		if on2 and on == on2 or not on2 and on == spilled4.tbl15.giant then
			return
		end
		fn53(not on)
	end

	return fn54
end

spilled7.n84 = spilled4.n4 * spilled7.n78__2
spilled6.tbl5.jumpHeld = (function(arg, arg2) return function()local F= arg :GetFocusedTextBox();local e=if F then not F else  arg :IsKeyDown(Enum.KeyCode.Space)or  arg2 .touchJump==true;return e;end end)(spilled4.UserInputService, spilled6.tbl5)

if spilled4.UserInputService.TouchEnabled then
	task.spawn(spilled4.callback, function(arg)
		spilled6.tbl.conns[#spilled6.tbl.conns + 1] = arg
		return arg
	end, spilled6.localPlayer.PlayerGui, function(instance2)
		if instance2.Name ~= "JumpButton" then
			return
		end

		if instance2:IsA("GuiObject") then
			spilled6.tbl.connect(instance2.InputBegan, function(input)
				if input.UserInputType ~= spilled4.touch then
					return
				end
				spilled6.tbl5.touchJump = true
			end)

			spilled6.tbl.connect(instance2.InputEnded, function(input)
				if input.UserInputType ~= spilled4.touch then
					return
				end
				spilled6.tbl5.touchJump = false
			end)

			return
		end
	end)
end

spilled4.n80 = 50

function spilled.fn54_11(instance2)
	local humanoid = instance2:WaitForChild("Humanoid", 10)
	local humanoidRootPart = instance2:WaitForChild("HumanoidRootPart", 10)
	if not humanoidRootPart then
		return
	end

	spilled6.tbl.connect(humanoid.StateChanged, function(_, arg2)
		if arg2 == spilled4.humanoidStateType.Jumping then
			if spilled4.n80 == 50 then
				return
			end

			if not spilled6.tbl5.resetting then
				spilled6.tbl5.jumpUntil = os.clock() + 0.5
				humanoidRootPart.Velocity = Vector3.new(humanoidRootPart.Velocity.X, spilled4.n80, humanoidRootPart.Velocity.Z)
				return
			end
		end
	end)
end

spilled6.tbl.connect(spilled6.localPlayer.CharacterAdded, spilled.fn54_11)

if spilled6.localPlayer.Character then
	task.spawn(spilled.fn54_11, spilled6.localPlayer.Character)
end

spilled4.n81 = 175
spilled4.fn50 = nil
local list5 = { spilled4.humanoidStateType.FallingDown, spilled4.humanoidStateType.Ragdoll, spilled4.humanoidStateType.Physics }

function spilled.fn55_12(num3, arg)
	local _upv450 = spilled4.fn14
	local _upv451 = spilled6.tbl5
	local _upv452 = fn40
	local _upv453 = spilled6.localPlayer
	local _upv454 = spilled6.localPlayer
	local _upv455 = spilled4.RunService
	local _upv456 = spilled6.tbl5
	local _upv457 = spilled6.tbl5
	local _upv458 = spilled6.tbl5
	local _upv459 = v49
	local _upv460 = spilled6.localPlayer
	local _upv461 = spilled6.tbl5
	local _upv462 = spilled4.UserInputService
	local _upv463 = spilled6.tbl5
	local _upv464 = spilled4.UserInputService
	local _upv465 = spilled4.UserInputService
	local _upv466 = spilled6.tbl3
	local function fn56(e)local Q;local s,G,T=0,0;local O=16;local D,D= _upv450 ();local K;if D and D.WalkSpeed>1 then O=D.WalkSpeed;K=O;else K=O;end;local function O(D,k)if T==D then if k then return;end;end;if T and T.Parent then local w=ipairs;for n,n in w( list5 )do T:SetStateEnabled(n,true);end;end;T=k and D or nil;if k then local T=ipairs;for k,k in T( list5 )do D:SetStateEnabled(k,false);end;end;end;e(function() _upv451.flying =false;local T,T,D= _upv450 ();if T then O(T,false);T.PlatformStand=false;if T.WalkSpeed<1 then T.WalkSpeed=K;end;end;if D then D.Velocity=Vector3.new(0,D.Velocity.Y,0);end;T= arg and  _upv452 ( _upv453.Character );if T then T.Parent= _upv454.Backpack ;end;end);e( _upv455.Heartbeat :Connect(function()local N,e,T= _upv450 ();if T then if  _upv456.semi then return;elseif  _upv457.resetting then return;elseif not  arg then if  _upv458.carpetOn then return;end;end;else return;end;local L= _upv452 (N);if not L then if  arg then if not( _upv459 ())then local D=N:FindFirstChildOfClass("Tool");if D then if Q then if not(D.Name:lower():find("potion"))then  spilled4.fn50 (false);return;end;end;end;D= _upv452 ( _upv460.Backpack );if D then if os.clock()>G then G=os.clock()+0.2;e:EquipTool(D);end;end;end;end;end; _upv461.flying =L~=nil;O(e,L~=nil);if not L then if e.WalkSpeed>1 then K=e.WalkSpeed;end;return;end;e.PlatformStand=false;if e.WalkSpeed<1 then e.WalkSpeed=K;end;if Q~=L then N=nil;N,Q=os.clock()+0.45,L;s=N;L:Activate();end;L={"FlightHold","FlightPower","FlightSpin"};for Q,G in ipairs(L)do Q=T:FindFirstChild(G);if Q then Q:Destroy();end;end;for Q,Q in ipairs(e.Animator:GetPlayingAnimationTracks())do if Q.Name:lower():find("sit")then Q:Stop(0);end;end;if os.clock()<s then return;end;L,N=e.MoveDirection,0;if  _upv462:GetFocusedTextBox ()then else N=if  _upv463.jumpHeld ()then 60 else N;N=if  _upv464:IsKeyDown (Enum.KeyCode.LeftControl)then N-60 else if  _upv465:IsKeyDown (Enum.KeyCode.Q)then N-60 else N;end;e=workspace.CurrentCamera.CFrame.LookVector;N=if  _upv466.mobile then if N==0 then if L.Magnitude>0 then if math.abs(e.Y)>0.3 then math.sign(e.Y)*(math.abs(e.Y)-0.3)/0.7*90 else N else N else N else N;if T.CFrame.UpVector.Y<0.98 then local Q=Vector3.new(e.X,0,e.Z);T.CFrame=CFrame.lookAt(T.Position,T.Position+(Q.Magnitude>0.01 and Q.Unit or Vector3.new(0,0,-1)));end;e=Vector3.new(L.X,0,L.Z); spilled.fn52_10 (T,e.Magnitude>0 and e.Unit* spilled4.n81 or Vector3.new(0.0,0.0,0.0),N~=0 and N or nil);end));end
	return spilled4.fn11(bit32.bxor(num3, 322904552), fn56)
end

spilled4.n82 = bit32.band(spilled7.n78__2, spilled7.n79__2)
local fn56 = spilled.fn55_12(302157420, true)
spilled3.v52 = spilled.fn55_12(302157420, false)

spilled3.fn51 = function(carpetOn)
	spilled6.tbl5.carpetOn = carpetOn
	fn56(carpetOn)
end

spilled6.tbl5.pickMount = function(mount)
	spilled6.tbl5.mount = mount
	spilled6.tbl2.set("funhub:mount", mount)
	local v59, humanoid = spilled4.fn14()

	if humanoid then
		local instance2 = fn40(v59)

		if instance2 and instance2.Name ~= mount then
			local v60 = spilled6.localPlayer.Backpack:FindFirstChild(mount)
			if v60 and not spilled6.tbl5.resetting then
				humanoid:EquipTool(v60)
				return
			end
		end
	end
end

if type(getrawmetatable) == "function" and type(setreadonly) == "function" and type(newcclosure) == "function" and type(checkcaller) == "function" then
	pcall(function()
		local v59 = getrawmetatable(game)
		if type(v59) ~= "table" then
			return
		end
		setreadonly(v59, false)
		local index = rawget(v59, "__index")
		local index2

		if type(index) ~= "function" then
			index2 = function(_, arg2)
				return index[arg2]
			end
		else
			index2 = index
		end

		local _upv442 = index2
		local _upv443 = spilled6.tbl5
		local _upv444 = spilled6.tbl5
		local function fn57(F,e)if e~="Velocity"and e~="AssemblyLinearVelocity"then return  _upv442 (F,e);elseif F~= _upv443.spoofRoot then return  _upv442 (F,e);elseif  _upv444.spoofOn then if checkcaller()then return  _upv442 (F,e);end;else return  _upv442 (F,e);end;local L= _upv442 (F,e);if typeof(L)~="Vector3"then return L;end;e=Vector3.new(L.X,0,L.Z);if e.Magnitude<=16 then return L;end;F=e.Unit*16;return Vector3.new(F.X,L.Y,F.Z);end
		local index3 = newcclosure(fn57)
		setreadonly(v59, true)
		spilled6.tbl5.spoofInstalled = true

		spilled6.tbl5.spoofHook = function(arg)
			setreadonly(v59, false)

			if arg then
				v59.__index = index3
			elseif rawget(v59, "__index") == index3 then
				v59.__index = index
			end

			setreadonly(v59, true)
		end

		local _upv445 = spilled6.tbl5
		local _upv446 = spilled6.tbl5
		local _upv447 = spilled6.tbl5
		local _upv448 = spilled6.tbl5
		local _upv449 = spilled6.tbl5
		spilled6.tbl5.spoofSync = function()local F= _upv445.spoofOn ==true and not  _upv446.spoofPaused ;if F~=( _upv447.spoofIn or false)then  _upv448.spoofIn =F;pcall( _upv449.spoofHook ,F);end;end

		spilled6.tbl.cleanups[#spilled6.tbl.cleanups + 1] = function()
			spilled6.tbl5.spoofOn = false
			spilled6.tbl5.spoofSync()
		end
	end)
end

spilled7.v59 = (function(arg, arg2, callback3, callback4) return function(N)local e,Q,s=-60,150,250;local G=Vector3.zero;N(function() arg .spoofOn=false;if  arg .spoofSync then  arg .spoofSync();end;end);N( arg2 .Heartbeat:Connect(function()local L,L,L= callback3 (); arg .spoofRoot=L; arg .spoofOn=L~=nil and  callback4 ()and not  arg .resetting;if  arg .spoofSync then  arg .spoofSync();end;if L then if  callback4 ()then if  arg .resetting then G=Vector3.new(0.0,0.0,0.0);return;end;else G=Vector3.new(0.0,0.0,0.0);return;end;else G=Vector3.new(0.0,0.0,0.0);return;end;local N=L.Velocity;local T=Vector3.new(N.X,0,N.Z);local O=T.Magnitude>s and not  arg .flying;if O or N.Y<e or N.Y>Q then T=if O then G else T; spilled.fn52_10 (L,T,(N.Y<e or N.Y>Q)and 0 or N.Y);else end;G=T;end));end end)(spilled6.tbl5, spilled4.RunService, spilled4.fn14, fn43)
spilled6.tbl5.antiDrop = spilled4.fn11(spilled7.n84 + 20819844, spilled7.v59)
spilled7.v60 = (function(callback3, arg, arg2, arg3, arg4) return function(e)local Q=RaycastParams.new();local function s(G,T)return G.MoveDirection.Magnitude<0.1 and Vector3.new(0.0,0.0,0.0)or T;end;local function G()local T,O,D= callback3 ();if D then if O.SeatPart then return;elseif O.PlatformStand then return;elseif  arg .flying then return;elseif  arg .resetting then return;end;else return;end;return T,O,D;end;local function T(O,D,K)local k=s(O,D.Velocity); arg .jumpUntil=os.clock()+0.5;D.Velocity=Vector3.new(k.X,K,k.Z);end;e( arg2 .JumpRequest:Connect(function()local L,L,s=G();if s then T(L,s,50);end;end));e( arg3 .Heartbeat:Connect(function(L)if not( arg .jumpHeld())then return;end;local N,N,e=G();if not e then return;end;local s,G={},ipairs;for O,O in G( arg4 :GetPlayers())do s[#s+1]=O.Character;end;Q.FilterDescendantsInstances=s;Q.RespectCanCollide=true;local F,s,G=workspace,e.Position,Vector3.new(0,3.2,0);if F:Raycast(s,G,Q)then T(N,e,workspace.Gravity*L);elseif e.Velocity.Y<45 then T(N,e,45);end;end));end end)(spilled4.fn14, spilled6.tbl5, spilled4.UserInputService, spilled4.RunService, spilled4.Players)
spilled3.v53 = spilled4.fn11(bit32.bxor(spilled4.n82, 20819844), spilled7.v60)
local fn57 = (function(callback3, callback4, arg, callback5, callback6, player) return function()local F= callback3 ("Giant Potion","Giant","Grow Potion","Super Grow","Potion");if F then if  callback4 ()then return;elseif  arg .potionBusy then return;end;else return;end; arg .potionBusy=true; callback5 (2);if  callback6 (F)then task.wait();F:Activate();task.wait(0.2);if F.Parent== player .Character then F.Parent= player .Backpack;end;end; arg .potionBusy=false;end end)(fn39, spilled4.v51, spilled6.tbl5, fn41, fn42, spilled6.localPlayer)

function spilled.ragdollSelf_13()
	local tbl17 = spilled6.tbl5
	tbl17.techTry = os.clock()
	if spilled.fn38_7(spilled6.localPlayer, "ragdoll") then
		spilled6.tbl5.techAt = spilled6.tbl5.techTry
		return
	end
end

spilled6.tbl5.ragdollSelf = spilled.ragdollSelf_13
spilled4.flag5 = false
spilled7.techs = {}


spilled7.techs[1] = "Ragdoll Tech"
spilled7.techs[2] = "Speed Tech"
spilled7.techs[3] = "Speed Rgdl Tech"
spilled6.tbl5.techs = spilled7.techs
spilled6.tbl5.techMode = spilled6.tbl2.get("funhub:tech", "Ragdoll Tech")

if not table.find(spilled6.tbl5.techs, spilled6.tbl5.techMode) then
	spilled6.tbl5.techMode = "Ragdoll Tech"
end

spilled6.tbl5.pickTech = function(techMode)
	spilled6.tbl5.techMode = techMode
	spilled6.tbl2.set("funhub:tech", techMode)
	if spilled6.tbl5.nameTech then
		spilled6.tbl5.nameTech()
		return
	end
end

local fn59 = (function(callback3, arg, callback4, arg2) return function()if  callback3 ()then return;end;local F= arg .techMode;if  spilled4.flag5 then  callback4 ( arg2 ,"tiny");elseif F~="Ragdoll Tech"then  callback4 ( arg2 ,"tiny");end;if F=="Speed Tech"then  arg .techTry=os.clock(); arg .techAt= arg .techTry;else  arg .ragdollSelf();end;end end)(fn43, spilled6.tbl5, spilled.fn38_7, spilled6.localPlayer)
spilled6.tbl5.runTech = (function(callback3, arg, callback4, callback5, player, callback6, callback7, arg2) return function()local Q,s= callback3 ();if  arg .techBusy then return;elseif  callback4 ()then return;elseif  arg .resetting then return;elseif not s then return;elseif s.Health<=0 then return;end; arg .techBusy=true;pcall(function()if  spilled4.flag5 then  callback5 ( player ,"tiny");elseif  arg .techMode~="Ragdoll Tech"then  callback5 ( player ,"tiny");end;if  callback6 ("Giant Potion","Giant","Grow Potion","Super Grow","Potion")and not  callback7 ()then  fn57 ();local L=os.clock()+0.6;while true do local e= callback7 ();local G=if e then not e else  player .Character==Q;if not(G and os.clock()<L)then break;end; arg2 .Heartbeat:Wait();end;end;if  player .Character==Q then if s.Health>0 then  fn59 ();end;end;end); arg .techBusy=false;end end)(spilled4.fn14, spilled6.tbl5, fn43, spilled.fn38_7, spilled6.localPlayer, fn39, spilled4.v51, spilled4.RunService)

local spilled5 = {}; function spilled5.fn60_0(callback3, num3, callback4)
	local n = 0

	callback3(ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt, player)
		if player ~= spilled6.localPlayer then
			return
		end

		if prompt.ActionText ~= "Steal" then
			return
		end

		if fn43() then
			return
		end
		n += 1
		local n85 = n

		task.delay(math.max(prompt.HoldDuration - num3, 0), function()
			if n == n85 and fn45() then
				callback4()
				return
			end
		end)
	end))

	callback3(ProximityPromptService.PromptButtonHoldEnded:Connect(function(_, arg2)
		if arg2 ~= spilled6.localPlayer then
			return
		end
		n += 1
	end))
end

local tbl17 = {}

spilled3.v54 = spilled4.fn11(bit32.bxor(spilled7.n79__2, 237908522), function(callback3)
	tbl17.potion = true

	callback3(function()
		tbl17.potion = false
	end)

	spilled5.fn60_0(callback3, 0.06, fn57)
end)

spilled3.v55 = spilled4.fn11(spilled7.n84 + 20819844, function(callback3)
	tbl17.ragdoll = true

	callback3(function()
		tbl17.ragdoll = false
	end)

	spilled5.fn60_0(callback3, 0.3, fn57)
	spilled5.fn60_0(callback3, 0.1, fn59)
end)

spilled7.n85 = spilled7.n84 * spilled7.n79__2
local tbl18 = setmetatable({}, { __mode = "k" })
spilled4.v61 = (function(callback3, value_2, callback4, value_3) return function()local L,T,O,D,K= callback3 (),{},{},ipairs, table.pack (workspace.Plots:GetChildren());for N,k in D( (function(L)return  unpack (L,1,L.n);end) (K))do if k~=L then N= value_2 [k];if if N then not N.Parent else not N then N=k:FindFirstChild("StealHitbox",true); value_2 [k]=N;else end;if N then T[#T+1]={plot=k,box=N};end;end;end;L,K=workspace:FindFirstChild("Debris"),ipairs;D=L and L:GetChildren()or{};for F,N in K(D)do L,F=N.Name=="FastOverheadTemplate"and N:FindFirstChild("AnimalOverhead"),ipairs;local e,D=L and T or{};for T,T in F(e)do if  callback4 (T.box,N.Position)then D=T;break;end;end;if D then local Q= tbl18 [N];if not Q or Q.info~=L or not Q.DisplayName then Q={info=L};e={"DisplayName","Generation","Rarity","Mutation"};for T,T in ipairs(e)do Q[T]=L:FindFirstChild(T,true);end; tbl18 [N]=Q;else end;local function e(s)local T=Q[s];return T and T.Visible and T.Text or"";end;Q.icons=Q.icons or L:FindFirstChild("Traits",true);F={};for L,L in ipairs(Q.icons and Q.icons:GetChildren()or{})do if L:IsA("ImageLabel")then if L.Visible then if L.Image~=""then F[#F+1]=L.Image;end;end;end;end;local L=e("Generation");local Q,s=L:match("([%d%.]+)%s*(%a*)");local T,K=#O+1,{holder=N,plot=D.plot,name=e("DisplayName"),mutation=e("Mutation"),rarity=e("Rarity"):lower(),money=L,traits=F};K.value,O[T]=(tonumber(Q)or 0)*( value_3 [(s or""):upper()]or 1),K;end;end;table.sort(O,function(F,L)return F.value>L.value;end);return O;end end)(spilled4.fn17, setmetatable({}, { __mode = "k" }), spilled.fn44_8, { K = 1000, M = 1000000, B = 1e9, T = 1e12, QA = 1e15, QI = 1e18 })
spilled4.fn58 = function(F,L)return((F-L)*Vector3.new(1,0,1)).Magnitude+math.abs(F.Y-L.Y)*0.1;end
spilled6.tbl5.petModel = (function(callback3) return function(L,e)local Q,s,G,T=ipairs, table.pack (L:GetChildren()),5;for O,D in Q( (function(L)return  unpack (L,1,L.n);end) (s))do L=D:IsA("Model")and D:FindFirstChild("RootPart");O=L and  callback3 (L.Position,e)or 1/0;if O<G then G,T=O,D;else end;end;return T;end end)(spilled4.fn58)
spilled4.v56 = (function(callback3) return function()local F,N= callback3 (),{};for L,e in ipairs(workspace.Plots:GetChildren())do L=e~=F and e:FindFirstChild("AnimalPodiums");for F,Q in ipairs(L and L:GetChildren()or{})do F=Q:FindFirstChild("Base")and Q.Base:FindFirstChild("Spawn");local L=F and(F:FindFirstChild("PromptAttachment"));for s,s in ipairs(L and L:GetChildren()or{})do if s:IsA("ProximityPrompt")then if s.ActionText=="Steal"then N[#N+1]={plot=e,prompt=s,name=s.ObjectText,sig=e.Name.."::"..Q.Name.."::"..s.ObjectText,at=F.Position};end;end;end;end;end;return N;end end)(spilled4.fn17)
spilled4.tbl16 = {}
spilled7.n86 = bit32.bxor(spilled7.n79__2, 373696485)
spilled7.grabMode = spilled6.tbl2.get("funhub:grabMode", "nearest")
spilled7.n87__2 = spilled7.n85 + spilled7.n86
spilled4.tbl16.mode = spilled7.grabMode
spilled4.tbl16.sig = spilled6.tbl2.get("funhub:prioritySig", "")
spilled4.tbl16.name = spilled6.tbl2.get("funhub:priorityName", "")

spilled4.tbl16.pick = function(sig, name)
	local tbl19 = spilled4.tbl16
	spilled4.tbl16.sig = sig
	tbl19.name = name
	spilled6.tbl2.set("funhub:prioritySig", sig)
	spilled6.tbl2.set("funhub:priorityName", name)
end

spilled4.tbl16.info = {}

if spilled6.tbl2.get("funhub:petPrices") ~= nil then
	spilled6.tbl2.set("funhub:petPrices", nil)
end

spilled4.tbl16.learn = (function(arg, callback3, callback4) return function(F) arg .at=os.clock();local Q,s,G= callback3 (),{},ipairs;for N,N in G(F)do local F,G=ipairs,5;for T,O in F(Q)do T=O.plot==N.plot and  callback4 (O.holder.Position,N.at)or 1/0;if O.money~=""then if T<G then s[N.sig]=O;G=T;else end;else end;end;end;s[ arg .sig]=s[ arg .sig]or  arg .info[ arg .sig]; arg .info=s;end end)(spilled4.tbl16, spilled4.v61, spilled4.fn58)
spilled4.tbl16.find = (function(arg) return function(F)if  arg .name==""then return;end;if  arg .lost or not  arg .info[ arg .sig]then if os.clock()-( arg .at or-9)>0.3 then  arg .learn(F);end;end;local N,e,Q,s= arg .info[ arg .sig],ipairs,-1;for G,T in e(F)do if T.sig== arg .sig then  arg .lost=nil;return T;end;if T.name== arg .name then G= arg .info[T.sig];local F=if N then if G then(G.mutation==N.mutation and 2 or 0)+(G.value==N.value and 1 or 0)else 0 else 0;if F>Q then Q,s=F,T;else end;else end;end; arg .lost= arg .lost or os.clock();e=s and((if N then Q>=3 else not N)or os.clock()- arg .lost>20);if e then  arg .lost=nil; arg .pick(s.sig,s.name);return s;end;end end)(spilled4.tbl16)
spilled7.v62__2 = (function(arg, callback3, callback4, callback5, arg2, player, arg3, callback6, arg4, callback7, callback8, arg5, callback9, callback10, callback11, callback12) return function(D)local K,k,w,n=1.3,2.6,4.25,{};local c,R,f= arg .grabUI,{}; callback3 (D,0.3,function()n= callback4 ();end);D(function()c(nil); arg .grabTarget=nil;end);local function e(g)local o,o,o= callback5 ();return o and g.Parent and g.Parent.WorldPosition-o.Position or Vector3.new(9999,0,0);end;local function g(o)return e(o).Magnitude;end;local function o(arg6)local E=n;for u,u in ipairs(E)do if u.sig==arg6 then return u;end;end;end;local function fn61()if  arg2 .mode=="priority"then local E,u= arg2 .find,n;return E(u);end;local E,u=1/0,n;local n;for V,a in ipairs(u)do V=g(a.prompt);if V<E then E,n=V,a;else end;end;return n;end;local function n(E,u)local V=R[E]and R[E][1]or E.MaxActivationDistance;return math.max(10,V>0 and V<=40 and V-u or 0)+w;end;local function w(E)local u=e(E);return u.Y>=4 and(u*Vector3.new(1,0,1)).Magnitude<=6 and 20 or n(E,1);end;local function E(u)local V=R[u];R[u]=nil;if V then if u.Parent then u.MaxActivationDistance,u.RequiresLineOfSight=V[1],V[2];end;end;end;D(function()for u in pairs(table.clone(R))do E(u);end;end);local u= arg .theirs;local function V(a)for z,z in ipairs(a)do task.spawn(z);end;end;local a=-1;local function z()local _=os.clock()-( arg .techTry or-99);return _<2.5;end;local function _()local x,b,B= player .Character,math.max, player :GetAttribute("RagdollEndTime")or 0;return b(B,x and x:GetAttribute("RagdollEndTime")or 0);end;local function x()local b,B=_(),workspace:GetServerTimeNow();if b>B then if b~=a then if os.clock()-( arg .techTry or-99)<2 then local I;I,a= arg .techTry,b; arg .techAt=I;end;end;end;local I=math.abs(b-a)<0.05 and 0 or math.max(0,b-B);return I;end;local a={};local function b(B)for I in pairs(a)do if B then if I:IsDescendantOf(B)then I.CanCollide=true;a[I]=nil;end;else I.CanCollide=true;a[I]=nil;end;end;end;D(b);D( arg3 .Stepped:Connect(function()local B,I,I= callback5 ();local p=I and f and f.prompt.Parent and not  callback6 ()and e(f.prompt);if if p then p.Magnitude>25 else not p then if next(a)then b();end;return;end;local y=p.Y>=3 and(p*Vector3.new(1,0,1)).Magnitude<=12;if not y then b(B);end;p,B=ipairs, table.pack ( arg4 :GetPlayers());for b,b in p( (function(L)return  unpack (L,1,L.n);end) (B))do local F,B=ipairs,(b~= player or y)and  callback7 (b.Character)or{};for p,p in F(B)do if p.CanCollide then if b~= player then p.CanCollide=false;a[p]=true;elseif p~=I then if p.Position.Y>I.Position.Y+0.5 then p.CanCollide=false;a[p]=true;end;end;end;end;end;end));local F=D( callback8 (nil, arg5 .white, arg5 .white,1));D( arg3 .RenderStepped:Connect(function()local T=f and f.model and f.model.Parent and not  callback6 ()and f.model;local O=T and math.clamp((g(f.prompt)-8)/32,0,1)or 0;F.Adornee,F.Enabled=T or nil,O>0.01;if O<=0.01 then return;end;T= callback9 (150,90,255):Lerp( callback9 (80,170,255),(math.sin(os.clock()*2.4)+1)*0.5);F.FillColor,F.OutlineColor=T,T:Lerp( callback9 (255,255,255),0.45);F.FillTransparency,F.OutlineTransparency=1-0.3*O,1-O;end));local function F(T)local O,a=T.prompt, arg2 .mode;while true do local b=fn61();if O.Parent then if  arg2 .mode~=a then return false;elseif b then if b.sig~=T.sig then return false;elseif  callback6 ()then return false;elseif  arg .resetting then return false;elseif  arg .semiHold then return false;end;else return false;end;else return false;end;b=x();if b>0 then c("Ragdoll recovery",0,a,b);else c(T.name,0,a);end;if b<=K then if not(O.Enabled)then return false;end;if g(O)<=w(O)then break;end;end; arg3 .Heartbeat:Wait();end;local w,b,B=u(O.PromptButtonHoldBegan),u(O.Triggered),u(O.PromptButtonHoldEnded);if#w==0 then if#b==0 then if fireproximityprompt then fireproximityprompt(O);end;return false;end;end; callback10 (K+3);R[O]=R[O]or{O.MaxActivationDistance,O.RequiresLineOfSight};O.MaxActivationDistance=9000000000;O.RequiresLineOfSight=false;V(w);local R,u,I,p=os.clock(),_(),1/0,false;while true do w=O.Parent and  arg2 .mode==a and not( arg .resetting or  arg .semiHold);if not w then break;end;local w,y,h=os.clock()-R,g(O),n(O,0.5);if a=="priority"and  arg2 .sig~=T.sig then break;elseif not(o(T.sig))then break;end;if not(z())then if x()>0 then if _()>u+0.05 then break;end;end;end;if w>k then break;end;if w<K then c(T.name,w/K,a);else c("Stealing Now!",1,a,k-w);local T=y<=h and(x()<=0 or z());local K,k=T and( callback11 ()),math.abs(e(O).Y)>=4;K=K and(if y>h-(k and 3 or 4)then if y<I-(k and 0.03 or 0.02)then false else K else K);if K then if  tbl17 .potion or  tbl17 .ragdoll then if not( callback12 ())then task.spawn( fn57 );task.wait(0.15);end;end;if  tbl17 .ragdoll then if not(z())then  fn59 ();task.wait(0.08);end;end;if O.Parent then if  arg .semiHold then else if g(O)<=h then if x()<=0 then V(b);p=true;else if z()then V(b);p=true;else end;end;else end;end;else end;I=y;break;end;I=y;end; arg3 .RenderStepped:Wait();end;if not p then V(B);end;E(O);return p;end;while true do D= callback6 ();local L=(if D then not D else not( arg .resetting or  arg .semiHold))and fn61()or nil;local e=L and(not f or f.sig~=L.sig or not f.model);if e then L.model= arg .petModel(L.plot,L.at);elseif L then L.model=f.model;end;f=L; arg .grabTarget=L and L.model or nil;if L then if F(L)then  arg3 .Heartbeat:Wait();else task.wait(0.05);end;else if not( arg .semiHold)then c("Searching...",0, arg2 .mode);end;task.wait(0.05);end;end;end end)(spilled6.tbl5, spilled4.v, spilled4.v56, spilled4.fn14, spilled4.tbl16, spilled6.localPlayer, spilled4.RunService, fn43, spilled4.Players, spilled3.fn13, spilled4.v4, spilled6.theme, spilled4.color, fn41, fn45, spilled4.v51)
spilled6.tbl5.autograb = spilled4.fn11(bit32.bxor(spilled4.n82, 20819844), spilled7.v62__2)
spilled7.clamp = math.clamp
spilled7.num3 = tonumber(spilled6.tbl2.get("funhub:semiSlot", 1))


if spilled7.num3 then
	spilled4.n88 = spilled7.clamp(spilled7.num3, 1, 5)
else
	spilled4.n88 = spilled7.clamp(1, 1, 5)
end

spilled6.tbl5.tp = { slot = spilled4.n88, active = false }
local tp = spilled6.tbl5.tp
spilled4.n82 = bit32.bxor(bit32.bxor(spilled4.n82, spilled7.n86), spilled7.n87__2)
spilled7.n84 = bit32.band(spilled7.n87__2, spilled7.n86)

local tbl19 = {
	GameNetPVHeaderRotationalVelocityZeroCutoffExponent = -5000,
	LargeReplicatorWrite5 = true,
	LargeReplicatorEnabled9 = true,
	AngularVelocityLimit = 360,
	TimestepArbiterVelocityCriteriaThresholdTwoDt = 2147483646,
	S2PhysicsSenderRate = 15000,
	DisableDPIScale = true,
	MaxDataPacketPerSend = 2147483647,
	PhysicsSenderMaxBandwidthBps = 20000,
	TimestepArbiterHumanoidLinearVelThreshold = 21,
	MaxMissedWorldStepsRemembered = -2147483648,
	PlayerHumanoidPropertyUpdateRestrict = true,
	SimDefaultHumanoidTimestepMultiplier = 0,
	StreamJobNOUVolumeLengthCap = 2147483647,
	DebugSendDistInSteps = -2147483648,
	GameNetDontSendRedundantNumTimes = 1,
	CheckPVLinearVelocityIntegrateVsDeltaPositionThresholdPercent = 1,
	CheckPVDifferencesForInterpolationMinVelThresholdStudsPerSecHundredth = 1,
	LargeReplicatorSerializeRead3 = true,
	ReplicationFocusNouExtentsSizeCutoffForPauseStuds = 2147483647,
	CheckPVCachedVelThresholdPercent = 10,
	CheckPVDifferencesForInterpolationMinRotVelThresholdRadsPerSecHundredth = 1,
	GameNetDontSendRedundantDeltaPositionMillionth = 1,
	InterpolationFrameVelocityThresholdMillionth = 5,
	StreamJobNOUVolumeCap = 2147483647,
	InterpolationFrameRotVelocityThresholdMillionth = 5,
	CheckPVCachedRotVelThresholdPercent = 10,
	WorldStepMax = 30,
	InterpolationFramePositionThresholdMillionth = 5,
	TimestepArbiterHumanoidTurningVelThreshold = 1,
	SimOwnedNOUCountThresholdMillionth = 2147483647,
	GameNetPVHeaderLinearVelocityZeroCutoffExponent = -5000,
	NextGenReplicatorEnabledWrite4 = true,
	TimestepArbiterOmegaThou = 1073741823,
	MaxAcceptableUpdateDelay = 1,
	LargeReplicatorSerializeWrite4 = true,
}

local flag6 = false
local flag7 = false
local flag8 = false

function spilled5.fn61_1(status, arg)
	tp.status = status
	if tp.paint then
		tp.paint(status, arg)
		return
	end
end

spilled7.n79__2 = bit32.bxor(spilled7.n86, spilled7.n84)

local fn62 = (function(value) return function(F)local e,Q=workspace:FindFirstChild("Plots"),ipairs;local s,G,T=e and e:GetChildren()or{},1/0;for O,D in Q(s)do O,e=D:FindFirstChild("AnimalPodiums"),ipairs;D=O and  value [ tp .slot][1]or{};for s,K in e(D)do s=O:FindFirstChild(K);local O,D=s and(s:FindFirstChild("Claim")),s and(s:FindFirstChild("Base"));K,s=O and(O:FindFirstChild("Main")),D and(D:FindFirstChild("Spawn"));O=s and(s:FindFirstChild("PromptAttachment"));D=O and(O:FindFirstChildWhichIsA("ProximityPrompt"));if K then if D then if D.ActionText=="Steal"then O=(F.Position-K.Position).Magnitude;if O<G then s={prompt=D,at=K.Position};G,T=O,s;else end;else end;else end;else end;end;end;if not T then return;end;e=1/0;for F=2,3,1 do Q=( value [ tp .slot][F][1]-T.at).Magnitude;if Q<e then T.stand,T.grab= value [ tp .slot][F][1], value [ tp .slot][F][2];e=Q;else end;end;return T;end end)({
	{
		{ "1", "10" },
		{ Vector3.new(-337, -5, 103), Vector3.new(-348, -7, 82) },
		{ Vector3.new(-337, -5, 18), Vector3.new(-349.43, -6.78, 37.47) },
	},
	{
		{ "2", "9" },
		{ Vector3.new(-330, -5, 102), Vector3.new(-349, -7, 86) },
		{ Vector3.new(-329, -5, 18), Vector3.new(-347, -7, 32) },
	},
	{
		{ "3", "8" },
		{ Vector3.new(-323, -5, 102), Vector3.new(-345, -7, 92) },
		{ Vector3.new(-323, -4, 18), Vector3.new(-344, -7, 29) },
	},
	{
		{ "4", "7" },
		{ Vector3.new(-316, -5, 102), Vector3.new(-338.45, -6.4, 93.6) },
		{ Vector3.new(-315, -5, 18), Vector3.new(-337.5, -6.4, 26.28) },
	},
	{
		{ "5", "6" },
		{ Vector3.new(-308, -5, 102), Vector3.new(-330.14978, -6.2, 95.804214) },
		{ Vector3.new(-308, -5, 18), Vector3.new(-331.06, -6.1, 24.62) },
	},
})

local theirs = spilled6.tbl5.theirs

function spilled5.fn63_2(list6)
	for _, v63 in ipairs(list6) do
		task.spawn(v63, spilled6.localPlayer)
	end
end

function spilled5.fn64_3(part)
	part.AssemblyLinearVelocity = Vector3.zero
end

function spilled5.fn65_4()
	return tostring(spilled6.localPlayer:GetAttribute("StealingIndex")) .. "|" .. tostring(spilled6.localPlayer:GetAttribute("Stealing"))
end

function spilled5.fn66_5()
	local attribute = spilled6.localPlayer:GetAttribute("StealingIndex")

	if attribute ~= nil then
		local flag9 = tostring(attribute) ~= ""
		if flag9 then
			return flag9
		end
	end

	return spilled6.localPlayer:GetAttribute("Stealing") == true
end

function spilled5.fn67_6(F,L)local N={"FlightHold","FlightPower","FlightSpin"};for e,Q in ipairs(N)do e=L:FindFirstChild(Q);if e then e:Destroy();end;end;N=F:FindFirstChildOfClass("Animator");for F,F in ipairs(N and N:GetPlayingAnimationTracks()or{})do if F.Name:lower():find("sit")then F:Stop(0);end;end;end
local fn68 = (function(callback3, player) return function(F,Q,s)if  callback3 (F)then return true;end;local G= callback3 ( player .Backpack);if not G then return false;end;Q:EquipTool(G);task.wait(0.35);if G.Parent~=F then return false;end; spilled5.fn67_6 (Q,s);G:Activate();task.wait(0.1);return true;end end)(fn40, spilled6.localPlayer)
local callback3 = (function(callback3, callback4, callback5, player) return function(F,s)local G= callback3 ();local L=if G then not G else  callback4 ("Giant Potion","Giant","Grow Potion","Super Grow","Potion");if not L then return;end;if L.Parent~=F then s:EquipTool(L);end;L:Activate();task.wait(0.08);G= callback5 ( player .Backpack);if G then if  player .Character==F then s:EquipTool(G);end;end;end end)(spilled4.v51, fn39, fn40, spilled6.localPlayer)
local callback4 = (function(callback4, arg, player, arg2, callback5, arg3, value, value_2) return function()local s,G,T= callback4 ();if not T or G.Health<=0 then return  spilled5.fn61_1 ("No character",true);end;if  spilled5.fn66_5 ()then return  spilled5.fn61_1 ("Already carrying",true);end;local L;local function O()local D= arg .alive and  player .Character==s and T.Parent~=nil and G.Health>0 and not  arg2 .resetting;return D;end;local function D() callback5 (3); arg2 .grabUI("Slot ".. tp .slot.."  \194\183  ".. tp .status,L and math.clamp((os.clock()-L)/ 1.3 ,0,0.99)or 0); arg3 .Heartbeat:Wait();if O()then  spilled5.fn67_6 (G,T);end;end;local function K(k)while O()and os.clock()<k do  spilled5.fn64_3 (T);D();end;return O();end;local function k(w)local n=os.clock();while O()and os.clock()-n<25 do if(w-T.Position).Magnitude<2 then T.CFrame=CFrame.new(w); spilled5.fn64_3 (T);return true;end;local n=os.clock();D();local c=w-T.Position;if O()then if c.Magnitude>0.01 then T.AssemblyLinearVelocity=c.Unit*math.min( 150 ,c.Magnitude/math.max(os.clock()-n,0.001));end;end;end;return false;end;local function w()L=nil;local n= fn62 (T);if not n then local c= tp .slot;return"No pet on slot "..c;end;local c=n.prompt;local R,f= theirs (c.PromptButtonHoldBegan), theirs (c.Triggered);if#f==0 then R,f={function()c:InputHoldBegin();end},{function()if fireproximityprompt then fireproximityprompt(c);else c:InputHoldEnd();end;end};else end;local g,o,E2=n.stand.Z>=60 and{ value , value_2 ,n.stand}or{ value_2 , value ,n.stand},1/0,1;for E,u in ipairs(g)do local V=(T.Position-u).Magnitude;if V<o then o,E2=V,E;else end;end;local o=#g;for E=E2,o,1 do  spilled5.fn61_1 ("Moving "..E-E2+1 .."/"..#g-E2+1);if not(k(g[E]))then return"Stopped";end;end;if not(K(os.clock()+ 0.1 ))then return"Stopped";end;if not(c.Parent)then return"Pet is gone";end;local k=c.MaxActivationDistance;local requiresLineOfSight=c.RequiresLineOfSight;local E= spilled5.fn65_4 ();c.MaxActivationDistance=9000000000;c.RequiresLineOfSight=false; tp .undo=function()if c.Parent then c.MaxActivationDistance=k;c.RequiresLineOfSight=requiresLineOfSight;end;end; spilled5.fn61_1 ("Holding");L=os.clock(); spilled5.fn63_2 (R);o=L+ 1.3 ;if  flag8 then task.delay( 1.3 -0.6,function()if O()then( flag7 and  arg2 .runTech or  fn59 )();end;end);end;if not(K(o- 0.01 ))then return"Stopped";end;T.CFrame=CFrame.new(n.grab);K(o);o=os.clock()+0.6;while true do g=O()and  flag8 and  arg2 .techBusy;if not(g and os.clock()<o)then break;end;D();end;if not(O())then return"Stopped";end;if not(c.Parent)then return"Pet is gone";end;if  flag7 then task.spawn( callback3 ,s,G);end; spilled5.fn61_1 ("Grabbing"); spilled5.fn63_2 (f);local function L(K)local k=os.clock();while O()and os.clock()-k<K do if  spilled5.fn66_5 ()then if  spilled5.fn65_4 ()~=E then return true;end;end;D();end;return false;end;if L(0.5)then return;end;if O()then if c.Parent then if fireproximityprompt then task.spawn(pcall,fireproximityprompt,c);if L(0.6)then return;end;end;end;end;pcall(function()c:InputHoldEnd();end);return"Missed";end;if not( fn68 (s,G,T))then return  spilled5.fn61_1 ("No carpet found",true);end;local F=w();if F then  spilled5.fn61_1 (F,true);else  spilled5.fn61_1 ("Grabbed!");end;end end)(spilled4.fn14, spilled6.tbl, spilled6.localPlayer, spilled6.tbl5, fn41, spilled4.RunService, Vector3.new(-353, -5, 7), Vector3.new(-355, -5, 114))

tp.steal = function()
	if flag6 then
		return
	end

	if tp.active then
		if spilled6.tbl5.resetting then
			return
		end
		local tbl20 = spilled6.tbl5
		local tbl21 = spilled6.tbl5
		flag6 = true
		tbl20.semi = true
		tbl21.semiHold = true
		fn41(12)

		task.spawn(function()
			local ok3 = pcall(callback4)

			if tp.undo then
				pcall(tp.undo)
				tp.undo = nil
			end

			local tbl22 = spilled6.tbl5
			spilled6.tbl5.semi = false
			tbl22.semiHold = false
			fn41(0)
			flag6 = false

			if not ok3 then
				spilled5.fn61_1("Something went wrong", true)
			end

			task.wait(1.5)
			if flag6 then
				return
			end

			if spilled6.tbl.alive then
				spilled5.fn61_1("Ready")
				if spilled6.tbl2.get("on:Autograb", false) then
					return
				end
				spilled6.tbl5.grabUI(nil)
				return
			end
		end)

		return
	end

	spilled5.fn61_1("Press Activate first!", true)
	spilled6.tbl3.toast("Semi TP", false, "Press Activate first")
end

tp.activate = function()
	if tp.active then
		return
	end

	if spilled6.tbl5.resetting then
		return
	end

	if type(setfflag) ~= "function" then
		spilled5.fn61_1("Your executor can't do this", true)
		return
	end
	local tbl20 = {}

	for k, v63 in pairs(tbl19) do
		pcall(function()
			tbl20[k] = getfflag(k)
		end)

		pcall(setfflag, k, tostring(v63))
	end

	tp.flags = function(arg)
		local tbl21

		if arg then
			tbl21 = tbl19 or tbl20
		else
			tbl21 = tbl20
		end

		for k, v63 in pairs(tbl21) do
			pcall(setfflag, k, tostring(v63))
		end
	end

	spilled6.tbl.cleanups[#spilled6.tbl.cleanups + 1] = function()
		tp.flags(false)
	end

	tp.active = true
	spilled5.fn61_1("Activated")
	task.spawn(callback2)
end

tp.giant = function(arg)
	flag7 = arg
end

tp.ragdoll = function(arg)
	flag8 = arg
end

spilled7.v63__2 = (function(callback5, callback6) return function(N) callback5 (N,0.5,function()local L,L= callback6 ();if  tp .active then elseif L then if L.Health>0 then if type(setfflag)=="function"then  tp .activate();end;end;end;end);end end)(spilled4.v, spilled4.fn14)
tp.auto = spilled4.fn11(bit32.bxor(spilled7.n79__2, 20819844), spilled7.v63__2)

spilled6.tbl5.antiCrash = spilled4.fn11(bit32.bxor(spilled7.n84, 409474511), function(callback3)
	local list6 = {
		"discord.com/api/webhooks",
		"discordapp.com/api/webhooks",
		"guilded.gg/api/v1/webhooks",
		"hooks.hyra.io",
		"/api/webhooks/",
		"webhook.lewisakura.moe",
		"grabify",
		"iplogger",
		"blasthook",
	}

	local list7 = {}
	local tbl17 = {}
	local flag6 = false
	local fn59

	if type(newcclosure) ~= "function" then
		fn59 = function(arg)
			return arg
		end
	else
		fn59 = newcclosure or function(arg)
			return arg
		end
	end

	local function fn60(arg)
		if arg.on then
			return
		end
		arg.old = hookfunction(arg.target, arg.new)
		arg.on = true
	end

	local function fn61(arg)
		if arg.on then
			arg.on = false
			if type(restorefunction) ~= "function" then
				hookfunction(arg.target, arg.old)
				return
			end
			restorefunction(arg.target)
			return
		end
	end

	local function fn62(arg, callback4, callback5)
		local ok3, result2 = pcall(callback4)

		if ok3 then
			if type(result2) ~= "function" then
				return 499243102
			end

			if tbl17[result2] then
				return 499243102
			end

			if type(hookfunction) ~= "function" then
				return 499243102
			end
			local tbl18 = { target = result2 }

			local function fn63(...)
				return tbl18.old(...)
			end

			tbl18.new = fn59(callback5(329191163, fn63))
			tbl17[result2] = true
			if pcall(fn60, tbl18) then
				list7[#list7 + 1] = tbl18
				return 499243102
			end
			return 499243102
		end

		return 499243102
	end

	local function fn63(callback4)
		for i = #list7, 1, -1 do
			pcall(callback4, list7[i])
		end
	end

	local function fn64(arg)
		local str2 = tostring(arg or ""):lower()

		for _, v62 in ipairs(list6) do
			if str2:find(v62, 1, true) then
				return true
			end
		end

		return false
	end

	if not spilled4.genv.NeptuneBackgroundAntiCrasherLoaded then
		local function fn65(arg, callback4)
			local function fn66(tableValue, ...)
				local v62

				if type(tableValue) ~= "table" then
					v62 = tableValue
				else
					v62 = tableValue.Url or tableValue.url or tableValue
				end

				if fn64(v62) then
					return { Success = false, StatusCode = 403, StatusMessage = "Blocked", Headers = {}, Body = "" }
				end
				local v63 = table.pack(callback4(tableValue, ...))
				return table.unpack(v63, 1, v63.n)
			end

			return fn66
		end

		local function fn66(arg, callback4)
			local function fn67(arg2, arg3, ...)
				if fn64(arg3) then
					return ""
				end
				local v62 = table.pack(...)
				v62.n = 3 + v62.n - 1
				table.move(v62, 1, v62.n, 3, v62)
				v62[1] = arg2
				v62[2] = arg3
				local v63 = table.pack(callback4(table.unpack(v62, 1, v62.n)))
				return table.unpack(v63, 1, v63.n)
			end

			return fn67
		end

		local function fn67(arg, callback4)
			local function fn68(arg2, ...)
				if fn64(arg2) then
					local onMessage = { Connect = function()
						return { Disconnect = function()
						end }
					end }

					local function close()
					end

					local tbl18 = { Send = close }
					tbl18.Close = close
					tbl18.OnMessage = onMessage
					tbl18.OnClose = onMessage
					return tbl18
				end

				return callback4(arg2, ...)
			end

			return fn68
		end

		if fn62(bit32.bxor(fn62(bit32.bxor(fn62(249679226, function()
			return request
		end, fn65), 320869668), function()
			return http_request
		end, fn65), 320869668), function()
			return syn.request
		end, fn65) ~= 458351339 then
		end

		fn62(249679226, function()
			return fluxus.request
		end, fn65)

		fn62(249679226, function()
			return game.HttpGet
		end, fn66)

		fn62(249679226, function()
			return game.HttpPost
		end, fn66)

		fn62(249679226, function()
			return WebSocket.connect
		end, fn67)

		fn62(249679226, function()
			return syn.websocket.connect
		end, fn67)

		fn62(249679226, function()
			return spilled6.localPlayer.Kick
		end, function(_, callback4)
			local function fn68(arg2, text, ...)
				if arg2 ~= spilled6.localPlayer then
					return callback4(arg2, text, ...)
				end

				if spilled6.tbl.leaving then
					return callback4(arg2, text, ...)
				end

				if type(text) == "string" and text:upper():find("BAN", 1, true) then
					return callback4(arg2, text, ...)
				end
			end

			return fn68
		end)

		fn62(249679226, function()
			return game:GetService("TeleportService").Teleport
		end, function(num3)
			local function fn68()
			end

			if num3 ~= 329191163 then
				return fn68
			end
			return fn68
		end)
	end

	local flag7 = true

	local function fn65(arg)
		spilled6.tbl5.spoofPaused = not arg

		if spilled6.tbl5.spoofSync then
			spilled6.tbl5.spoofSync()
		end

		if spilled6.tbl5.tp.flags then
			pcall(spilled6.tbl5.tp.flags, arg)
			return
		end
	end

	local function fn66()
		if flag6 then
			return
		end
		flag6 = true
		fn63(fn61)
		fn65(false)
	end

	local function fn67()
		if flag6 then
			if spilled6.tbl.alive then
				flag6 = false
				fn63(fn60)
				fn65(true)
				return
			end

			return
		end
	end

	callback3(function()
		flag7 = false
		fn63(fn61)
		if flag6 and spilled6.tbl.alive then
			fn65(true)
			return
		end
	end)

	local GuiService = game:GetService("GuiService")

	pcall(function()
		callback3(GuiService.MenuOpened:Connect(fn66))

		callback3(GuiService.MenuClosed:Connect(function()
			task.delay(0.1, function()
				if flag7 and not GuiService.MenuIsOpen then
					fn67()
					return
				end
			end)
		end))
	end)

	pcall(function()
		callback3(GuiService.ErrorMessageChanged:Connect(function(text)
			if type(text) ~= "string" then
				return
			end

			if text ~= "" then
				spilled6.tbl.stop()
				return
			end
		end))
	end)

	pcall(function()
		callback3(spilled6.localPlayer.OnTeleport:Connect(function(arg)
			if arg ~= Enum.TeleportState.Failed then
				spilled6.tbl.stop()
				return
			end
		end))
	end)

	callback3(spilled4.Players.PlayerRemoving:Connect(function(player)
		if player ~= spilled6.localPlayer then
			return
		end
		spilled6.tbl.stop()
	end))
end)

spilled7.v62 = (function(callback3, arg, callback4, callback5, callback6, arg2, callback7, callback8, callback9) return function(e)game:GetService("Players");local Q=game:GetService("RunService");pcall(function()Q:UnbindFromRenderStep("FunHubSeeThrough");end);local Q=workspace.CurrentCamera;local s=Q and(Q:FindFirstChild("FunHubSeeThrough"));if s then s:Destroy();end;local function G(T)if not T then return false;end;local O,D,K={"Stealing","steal","stolen","isStealing","IsStealing","IsSteal","issteal","Steal"},ipairs,{T,T.Character};for T,T in D(K)do if T then for D,K in ipairs(O)do D=T:GetAttribute(K);if D~=nil then if D~=false then if D~=0 then if D~=""then return true;end;end;end;end;end;end;end;return false;end;local T,O={enabled=true},{hasTarget=false,targetInst=nil}; callback3 (e,0.25,function()local N= arg .grabTarget;if  callback4 ()then N=nil;else if N and N.Parent then else local D,D,D= callback5 ();local K=D and  callback6 ()or{};local k= arg2 .mode=="priority"and  arg2 .find(K)or nil;if k then else if D then local w,n,c=ipairs,1/0,k;for R,f in w(K)do R= callback7 (f.at,D.Position);if R<n then n,c=R,f;else end;end;k=c;else end;end;N=k and  arg .petModel(k.plot,k.at)or nil;end;end;O.targetInst=N;O.hasTarget=N~=nil;end);do s,Q=game:GetService("Players"),game:GetService("RunService");local N,D,K=s.LocalPlayer,40,8;local s=Color3.fromRGB(150,90,255);local k=Color3.fromRGB(80,170,255);local w;pcall(function()w=gethui and gethui();end);w=w or game:GetService("CoreGui");local n=w:FindFirstChild("FunHubTargetGlow");if n then n:Destroy();end;local n=Instance.new("Highlight");n.Name="FunHubTargetGlow";n.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop;n.Enabled=false;n.Parent=w;e(Q.RenderStepped:Connect(function()local Q,w=O and O.hasTarget and O.targetInst or nil,N.Character and N.Character:FindFirstChild("HumanoidRootPart");if  arg .hidden or  arg .grabTarget or not(Q and Q.Parent and w)or N:GetAttribute("Stealing")==true then if n.Enabled then n.Enabled=false;n.Adornee=nil;end;return;end;local N,c=pcall(Q.GetPivot,Q);if not N then return;end;N=math.clamp(((c.Position-w.Position).Magnitude-K)/(D-K),0,1);if N<=0.01 then if n.Enabled then n.Enabled=false;end;return;end;if n.Adornee~=Q then n.Adornee=Q;end;w=s:Lerp(k,(math.sin(os.clock()*2.4)+1)*0.5);n.FillColor=w;n.OutlineColor=w:Lerp(Color3.new(1,1,1),0.45);n.FillTransparency=1-0.3*N;n.OutlineTransparency=1-N;if not(n.Enabled)then n.Enabled=true;end;end));e(function()pcall(function()n:Destroy();end);end);end;do local N=game:GetService("Players");local Q=game:GetService("RunService");local s,D,K,k,w=N.LocalPlayer,300,8,0.3,0.2;local n=Instance.new("Folder");n.Name="FunHubSeeThrough";local c,R={Script=true,LocalScript=true,ModuleScript=true,Sound=true,ParticleEmitter=true,Beam=true,Trail=true,Fire=true,Smoke=true,Sparkles=true,BillboardGui=true,SurfaceGui=true,ProximityPrompt=true,ClickDetector=true,Animator=true,AnimationController=true,Highlight=true,SelectionBox=true,PointLight=true,SpotLight=true,SurfaceLight=true,ForceField=true},{};local function f(g)local o,archivable={},ipairs;for E,E in archivable( callback8 (g))do if not(E.Archivable)then o[#o+1]=E;E.Archivable=true;end;end;archivable=g.Archivable;g.Archivable=true;local E,u=pcall(g.Clone,g);g.Archivable=archivable;for g,g in ipairs(o)do pcall(function()g.Archivable=false;end);end;return E and u or nil;end;local g,o=setmetatable,{__mode="k"};local tbl17=g({},o);local function g(o)if tbl17[o]==nil then tbl17[o]=# callback8 (o)>400;end;return tbl17[o];end;local function o(instance2)local E=instance2:FindFirstChild("HumanoidRootPart");if not E then return{},0;end;local u,V=pcall(E.GetConnectedParts,E,true);if u then if type(V)~="table"then return{},0;end;else return{},0;end;local u,a,z={},{},0;for _,x in ipairs(V)do if x:IsDescendantOf(instance2)then else if x:IsDescendantOf(n)then else E=x:FindFirstAncestorWhichIsA("Model")or x;E=if E==workspace then x else if E:FindFirstChild("AnimalPodiums")then x else if E:FindFirstChild("PlotSign")then x else if g(E)then x else E;if N:GetPlayerFromCharacter(E)then else if E:FindFirstChildOfClass("Humanoid")then else _=z+1;if not(a[E])then if#u<3 then a[E]=true;u[#u+1]=E;end;end;z=_;end;end;end;end;end;return u,z;end;local function g(num3)local E={};local function u(V)if V:IsA("Model")then if N:GetPlayerFromCharacter(V)then return;end;else return;end;local a,z=pcall(V.GetPivot,V);if not a then return;end;a=z.Position;if(a-num3).Magnitude>12 then return;end;local ok3,z=pcall(V.GetExtentsSize,V);if ok3 then if z.Magnitude>45 then return;elseif z.Magnitude<0.5 then return;end;else return;end;E[V]=a;end;for i,V in ipairs(workspace:GetChildren())do if V~=n and not V:IsA("Terrain")and not V:IsA("Camera")then if V:IsA("Model")then u(V);end;if V:IsA("Folder")or V:IsA("Model")then i=V.Name=="Plots";if i or(V:IsA("Folder"))then for a,a in ipairs(V:GetChildren())do if a:IsA("Model")then if i then for i2,child in ipairs(a:GetChildren())do if child:IsA("Model")then u(child);end;end;else u(a);end;end;end;end;end;end;end;return E;end;local function fn59(E,u,V)local a,z=N:GetPlayerFromCharacter(u),u:FindFirstChild("HumanoidRootPart");if a then if z then if not(G(a))then E.cand=nil;E.candHrp=nil;return nil;end;else E.cand=nil;E.candHrp=nil;return nil;end;else E.cand=nil;E.candHrp=nil;return nil;end;a=E.carry;if a then local G,_=pcall(a.GetPivot,a);if a.Parent then if G then if not((_.Position-z.Position).Magnitude>16)then return a;end;end;end;end;local G,_,x=g(z.Position),E.cand,E.candHrp;if _ and x then a=(z.Position-x).Magnitude;if a>1.5 then local g,x;for b,B in pairs(G)do V=_[b];if V then if b:IsDescendantOf(u)then else local u=(B-V).Magnitude;if u>1 then if math.abs(u-a)<2.5 then local u=(B-z.Position).Magnitude;if g then if u<g then g,x=u,b;else end;else g,x=u,b;end;else end;else end;end;else end;end;E.cand,E.candHrp=G,z.Position;return x;end;for g,u in pairs(G)do if not(_[g])then _[g]=u;end;end;return nil;end;E.cand,E.candHrp=G,z.Position;return nil;end;local function G(g,E)local u,V={},ipairs;for a,a in V( callback8 (g))do if not(a.Archivable)then u[#u+1]=a;a.Archivable=true;end;end;V=g.Archivable;g.Archivable=true;local a,z=pcall(g.Clone,g);g.Archivable=V;for _,_ in ipairs(u)do pcall(function()_.Archivable=false;end);end;if a then if not z then return nil;end;else return nil;end;local _,x={},{};local function b(B,I)local p,y=B:GetChildren(),I:GetChildren();if#p~=#y then return;end;for h=1,#p,1 do B,I=p[h],y[h];if B.ClassName==I.ClassName then if B:IsA("BasePart")then _[#_+1]={B,I};elseif B:IsA("Bone")then x[#x+1]={B,I};end;b(B,I);end;end;end;b(g,z);V=0;if N:GetPlayerFromCharacter(g)then a,u=o(g);for B,I in ipairs(a)do B=f(I);if B then if I:IsA("BasePart")then _[#_+1]={I,B};end;b(I,B);B.Parent=z;end;end;V=u;else end;if E then if E.Parent then if not(E:IsDescendantOf(g))then a=f(E);if a then b(E,a);a.Parent=z;end;end;end;end;if#_==0 then z:Destroy();return nil;end;E=ipairs;for f,f in E( callback8 (z))do if c[f.ClassName]then f:Destroy();elseif f:IsA("JointInstance")then f:Destroy();elseif f:IsA("Constraint")then f:Destroy();elseif f:IsA("NoCollisionConstraint")then f:Destroy();elseif f:IsA("WeldConstraint")then f:Destroy();elseif f:IsA("Humanoid")then f.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None;f.HealthDisplayType=Enum.HumanoidHealthDisplayType.AlwaysOff;f.EvaluateStateMachine=false;end;end;E=g:FindFirstChild("HumanoidRootPart")or g.PrimaryPart;E=if E then if E:IsA("BasePart")then E else _[1][1]else _[1][1];a=nil;for c,c in ipairs(_)do a=if c[1]==E then c[2]else a;end;if a and a.Parent then else E,a=_[1][1],_[1][2];end;a={};for c,f in ipairs(_)do c=f[2];if c.Parent then c.CanCollide=false;c.CanQuery=false;c.CanTouch=false;c.CastShadow=false;c.AssemblyLinearVelocity=Vector3.new(0.0,0.0,0.0);c.Anchored=true;a[#a+1]=f;end;end;u={};for c,c in ipairs(x)do if c[2].Parent then u[#u+1]=c;end;end;local c,f={},{"Head","UpperTorso","Torso","HumanoidRootPart","RootPart","LeftFoot","RightFoot","Left Leg","Right Leg"};for _,x in ipairs(f)do _=g:FindFirstChild(x);if _ then if _:IsA("BasePart")then c[#c+1]=_;end;end;end;if#c==0 then c[1]=E;end;local _=1;pcall(function()_=z:GetScale();end);local x,b={},{};for B,I in ipairs(a)do x[B]=I[2];b[B]=I[2].CFrame;end;local B=3;pcall(function()B=g:GetExtentsSize().Magnitude*0.5;end);f={ext=V,tp=a,copy=z,root=E,anch=a,ap=x,ac=b,links={},bones=u,samples=c,base=_,s=1,rad=B};return f;end;local c={Script=true,LocalScript=true,ModuleScript=true,Sound=true,ParticleEmitter=true,Beam=true,Trail=true,Fire=true,Smoke=true,Sparkles=true,BillboardGui=true,SurfaceGui=true,ProximityPrompt=true,ClickDetector=true,Highlight=true,SelectionBox=true,PointLight=true,SpotLight=true,SurfaceLight=true};local function f(g)local E,u={},ipairs;for V,V in u( callback8 (g))do if not(V.Archivable)then E[#E+1]=V;V.Archivable=true;end;end;u=g.Archivable;g.Archivable=true;local V,a=pcall(g.Clone,g);g.Archivable=u;for z,z in ipairs(E)do pcall(function()z.Archivable=false;end);end;if V then if not a then return nil;end;else return nil;end;local z,_={},{};local function x(b,B)local I,p=b:GetChildren(),B:GetChildren();if#I~=#p then return;end;for y=1,#I,1 do B,b=I[y],p[y];if B.ClassName==b.ClassName then if B:IsA("Animator")then z[#z+1]={B,b,{}};elseif B:IsA("BasePart")then _[#_+1]={B,b};end;x(B,b);end;end;end;x(g,a);u=ipairs;for x,x in u( callback8 (a))do if c[x.ClassName]then x:Destroy();elseif x:IsA("BasePart")then x.CanCollide=false;x.CanQuery=false;x.CanTouch=false;x.CastShadow=false;elseif x:IsA("Humanoid")then x.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None;x.HealthDisplayType=Enum.HumanoidHealthDisplayType.AlwaysOff;end;end;V=g.PrimaryPart or g:FindFirstChildWhichIsA("BasePart",true);if not V then a:Destroy();return nil;end;E=a.PrimaryPart or a:FindFirstChildWhichIsA("BasePart",true);if E then E.Anchored=true;E.AssemblyLinearVelocity=Vector3.new(0.0,0.0,0.0);E.AssemblyAngularVelocity=Vector3.new(0.0,0.0,0.0);end;local c=1;pcall(function()c=a:GetScale();end);local x=3;pcall(function()x=g:GetExtentsSize().Magnitude*0.5;end);local b,B,I,p={V},ipairs,-1/0;for y,y in B( callback8 (g))do if y:IsA("BasePart")then if y.Transparency<1 then if y.Position.Y>I then u=y.Position.Y;I,p=u,y;else end;else end;else end;end;if p then b[2]=p;end;E={rig=true,tp=_,copy=a,root=V,anims=z,samples=b,base=c,s=1,rad=x};return E;end;local function c(g)for E,u in ipairs(g.anims)do E={};if u[1].Parent and u[2].Parent then for g,V in ipairs(u[1]:GetPlayingAnimationTracks())do g=V.Animation;local a=g and g.AnimationId;if a then E[a]=true;local z=u[3][a];if z then else local _,x=pcall(u[2].LoadAnimation,u[2],g);if _ then if x then u[3][a]=x;x:Play(0,V.WeightTarget,V.Speed);z=x;else end;else end;end;if z then if not(z.IsPlaying)then z:Play(0,V.WeightTarget,V.Speed);end;if z.Speed~=V.Speed then z:AdjustSpeed(V.Speed);end;if math.abs(z.WeightTarget-V.WeightTarget)>0.01 then z:AdjustWeight(V.WeightTarget,0);end;if math.abs(z.TimePosition-V.TimePosition)>0.05 then z.TimePosition=V.TimePosition;end;end;end;end;end;for g,V in pairs(u[3])do if not(E[g])then if V.IsPlaying then V:Stop(0);end;end;end;end;end;local function g(E)local u=R[E];if not u then return;end;R[E]=nil;for E,E in ipairs(u.conns)do E:Disconnect();end;if u.data then pcall(function()u.data.copy:Destroy();end);end;end;local function E(u)if R[u]then return;end;local V={src=u,data=nil,dirty=true,dirtyAt=0,shown=false,occ=false,t=0,conns={}};local function a()V.dirty=true;V.dirtyAt=os.clock();end;V.conns[1]=u.DescendantAdded:Connect(function(z)if z:IsA("BasePart")or z:IsA("Accessory")then a();elseif z:IsA("Clothing")then a();elseif z:IsA("Decal")then a();elseif z:IsA("WrapLayer")then a();elseif z:IsA("SpecialMesh")then a();elseif z:IsA("SurfaceAppearance")then a();elseif z:IsA("Bone")then a();end;end);V.conns[2]=u.DescendantRemoving:Connect(function(z)if z:IsA("BasePart")then a();elseif z:IsA("Accessory")then a();elseif z:IsA("Clothing")then a();elseif z:IsA("Bone")then a();end;end);R[u]=V;end;local u=RaycastParams.new();u.FilterType=Enum.RaycastFilterType.Exclude;u.IgnoreWater=true;local function V(a)return a.Transparency>=0.95;end;local a,z,_,x,b={},24,{},{},{};local function B(I,p,y)return((I+4096)*8192+(p+4096))*8192+(y+4096);end;local function I(p)if p:IsA("BasePart")then if p.CanQuery then return false;elseif p.Transparency>=0.95 then return false;end;else return false;end;if p.Size.X+p.Size.Y+p.Size.Z<3 then return false;end;local y=workspace.CurrentCamera;if y then if p:IsDescendantOf(y)then return false;end;end;return true;end;local function p(y)local h,A=y.CFrame,y.Size;local Z,U,d,C=math.abs(h.RightVector.X)*A.X*0.5+math.abs(h.UpVector.X)*A.Y*0.5+math.abs(h.LookVector.X)*A.Z*0.5,math.abs(h.RightVector.Y)*A.X*0.5+math.abs(h.UpVector.Y)*A.Y*0.5+math.abs(h.LookVector.Y)*A.Z*0.5,math.abs(h.RightVector.Z)*A.X*0.5+math.abs(h.UpVector.Z)*A.Y*0.5+math.abs(h.LookVector.Z)*A.Z*0.5,h.Position;local i,H,W,M,J,q=math.floor((C.X-Z)/z),math.floor((C.X+Z)/z),math.floor((C.Y-U)/z),math.floor((C.Y+U)/z),math.floor((C.Z-d)/z),math.floor((C.Z+d)/z);if(H-i+1)*(M-W+1)*(q-J+1)>64 then A=x;A[#A+1]=y;return;end;for A=i,H,1 do for Z=W,M,1 do for d=J,q,1 do h=B(A,Z,d);U=_[h];if U then else U={};_[h]=U;end;U[#U+1]=y;end;end;end;end;local function y()local h={};for A in pairs(b)do if A.Parent then if I(A)then h[#h+1]=A;else b[A]=nil;end;else b[A]=nil;end;end;_,x={},{};for A,A in ipairs(h)do p(A);end;end;local h=false; callback9 (e,workspace,function(L)if L:IsA("BasePart")then if I(L)then if not(b[L])then b[L]=true;if h then p(L);end;end;end;end;end,function()y();h=true;end);local L,b,I,p=os.clock(),0,setmetatable,{__mode="k"};local A=I({},p);local function I(p,Z,U)local d=p.CFrame;local C,i,H=d:PointToObjectSpace(Z),d:VectorToObjectSpace(U),p.Size*0.5;local p,U,d,W,M=C.X,i.X,H.X,0,1;for J=1,3,1 do if J==2 then p,U,d=C.Y,i.Y,H.Y;else if J==3 then p,U,d=C.Z,i.Z,H.Z;else end;end;if math.abs(U)<1.0E-9 then if p<-d then return nil;elseif p>d then return nil;end;else Z,J=(-d-p)/U,(d-p)/U;if Z>J then Z,J=J,Z;else end;W,M=if Z>W then Z else W,if J<M then J else M;if W>M then return nil;end;end;end;if W<=0 then return nil;end;return W;end;local function p(Z,U,d,C)if not h then return nil;end;b+=1;local i=U-Z;U=i.Magnitude;if U>=0.05 then if not(U<1500)then return nil;end;else return nil;end;local H;local function W(M)if A[M]==b then return;end;A[M]=b;if M.Parent then if M.CanQuery then return;elseif M.Transparency>=0.95 then return;end;else return;end;if d and(M:IsDescendantOf(d))then return;elseif C then if M:IsDescendantOf(C)then return;end;end;local b=I(M,Z,i);if b then if b<0.995 then if H then if b<H then H=b;end;else H=b;end;end;end;end;local b=math.max(1,math.ceil(U/(z*0.5)));for I=0,b,1 do local A,d=Z+i*(I/b),_;U=d[B(math.floor(A.X/z),math.floor(A.Y/z),math.floor(A.Z/z))];if U then for z=1,#U,1 do W(U[z]);end;end;end;b=#x;for z=1,b,1 do W(x[z]);end;W=H and Z+i*H or nil;return W;end;local function z(_,x,b)local B=table.clone(a);B[#B+1]=b[1];B[#B+1]=n;for I=1,12,1 do b=x-_;if b.Magnitude<0.05 then break;end;u.FilterDescendantsInstances=B;I=workspace:Raycast(_,b,u);if not I then break;end;if not(V(I.Instance))then return I.Position;end;B[#B+1]=I.Instance;end;return nil;end;local function u(V,_)local x,b,B,I={V.src,s.Character},pcall(V.src.GetBoundingBox,V.src);if b then if not((B.Position-_).Magnitude<1500)then return nil;end;else return nil;end;b,V=I.X*0.35,I.Y*0.4;local A,Z,U={B.Position,B*Vector3.new(0,V,0),B*Vector3.new(0,-V,0),B*Vector3.new(b,0,0),B*Vector3.new(-b,0,0)};for b=1,#A,1 do I,B=z(_,A[b],x),p(_,A[b],x[1],x[2]);I=if B then if I then if(B-_).Magnitude<(I-_).Magnitude then B else I else B else I;if I then V=(I-_).Magnitude;if Z then if V<Z then Z,U=V,I;else end;else Z,U=V,I;end;else end;end;return U;end;local V,z,_={},0;local function x(b)for B in pairs(V)do V[B]=nil;end;table.clear(a);for B,B in ipairs(N:GetPlayers())do if B.Character then a[#a+1]=B.Character;end;end;if T and T.enabled then local T={};for a,B in ipairs(N:GetPlayers())do a=B~=s and B.Character;B=a and(a:FindFirstChild("HumanoidRootPart"));if B then local s=(B.Position-b).Magnitude;if s<=D then T[#T+1]={a,s};end;end;end;table.sort(T,function(s,D)return s[2]<D[2];end);for s=1,math.min(K,#T),1 do V[T[s][1]]=true;end;end;b=O and O.hasTarget and O.targetInst;if b then if b.Parent then if b:IsA("Model")then V[b]=true;end;end;end;b=os.clock();for s in pairs(V)do E(s);local T=R[s];T.seen=b;if T.data then if T.data.ext then if not(T.dirty)then if N:GetPlayerFromCharacter(s)then local D,D=o(s);if D~=T.data.ext then T.dirty=true;T.dirtyAt=b-1;end;end;end;end;end;if N:GetPlayerFromCharacter(s)then local D=fn59(T,s,b);if D~=T.carry then T.carry=D;T.dirty=true;T.dirtyAt=b-1;end;end;end;for s,T in pairs(R)do if s.Parent then if not(V[s])then if b-(T.seen or 0)>2 then g(s);end;end;else g(s);end;end;end;local function s(T)if T.shown then T.shown=false;T.data.copy.Parent=nil;end;end;Q:BindToRenderStep("FunHubSeeThrough",Enum.RenderPriority.Last.Value+1,function()local T=workspace.CurrentCamera;if not T then return;end;if  arg .hidden or  arg .resetting then for F,F in pairs(R)do if F.data then s(F);end;end;return;end;if n.Parent~=T then n.Parent=T;end;local F,D,K=T.CFrame.Position,os.clock(),O and O.hasTarget and O.targetInst or nil;if K~=_ then if _ then if R[_]then T=_;if not(N:GetPlayerFromCharacter(T))then g(_);end;end;end;_,z=K,0;end;if D-z>0.25 then z=D;x(F);end;if h then if D-L>5 then L=D;y();end;end;for L,O in pairs(R)do if O.dirty then if D-O.dirtyAt>0.3 then O.dirty=false;if O.data then pcall(function()O.data.copy:Destroy();end);end;O.data=(N:GetPlayerFromCharacter(L)or not L:FindFirstChildWhichIsA("Animator",true))and G(L,O.carry)or f(L);O.shown=false;O.t=0;end;end;local N=O.data;if N then T=L==_;if N.tp and D-(O.tv or 0)>0.2 then O.tv=D;K=N.tp;for f=1,#K,1 do local o,v62=K[f][1],K[f][2];f=o.Parent and o.Transparency or 1;if v62.Transparency~=f then v62.Transparency=f;end;end;end;if D-O.t>(T and 0.03 or(O.occ and 0.12 or 0.2))then O.t=T and D or D+math.random()*0.04;local T=u(O,F);if T then O.wall=T;O.occ=true;O.clearAt=nil;else O.clearAt=O.clearAt or D;if D-O.clearAt>0.25 then O.occ=false;O.wall=nil;end;end;end;local T=N.root;local D=T.Parent and(T.Position-F).Magnitude or 0;D=if D<1500 then D else 0;local K,f=O.occ and(O.wall-F).Magnitude-k or 0,O.occ;if(if f then K<w else not f)or D<=0 then s(O);else local s=N.s;T=s*(D+N.rad);if s==1 or T>K or T<K*0.5 then s=math.clamp(K*0.85/(D+N.rad),0.01,1);if N.s~=1 and#(N.bones or{})>0 then local T=G(L,O.carry);if T then pcall(function()N.copy:Destroy();end);N=T;O.data=T;O.shown=false;else end;else end;pcall(function()N.copy:ScaleTo(N.base*s);end);N.s=s;else end;if N.rig then local G=L:GetPivot();N.copy:PivotTo(CFrame.new(F+(G.Position-F)*s)*G.Rotation);if not(O.shown)then O.shown=true;N.copy.Parent=n;end;c(N);else local L,G,T=N.anch,N.ap,N.ac;for D=1,#L,1 do local K=L[D][1].CFrame;T[D]=CFrame.new(F+(K.Position-F)*s)*K.Rotation;end;workspace:BulkMoveTo(G,T,Enum.BulkMoveMode.FireCFrameChanged);T=N.bones;for F=1,#T,1 do G=T[F];L=G[1].Transform;G[2].Transform=CFrame.new(L.Position*s)*L.Rotation;end;end;if not(O.shown)then O.shown=true;N.copy.Parent=n;end;end;else end;end;end);e(function()pcall(function()Q:UnbindFromRenderStep("FunHubSeeThrough");end);for F in pairs(R)do g(F);end;pcall(function()n:Destroy();end);end);end;end end)(spilled4.v, spilled6.tbl5, fn43, spilled4.fn14, spilled4.v56, spilled4.tbl16, spilled4.fn58, spilled4.fn12, spilled4.callback)
spilled4.n83 = bit32.bxor(spilled7.n84, 3665472453)
spilled6.tbl5.seeThrough = spilled4.fn11(bit32.bxor(spilled4.n82, 20819844), spilled7.v62)
spilled3.options = { "OG", "Secret", "Godly", "Mythic", "Legendary", "Epic", "Rare", "Uncommon", "Common" }
spilled4.rarities = spilled6.tbl2.get("funhub:rarities", {})
spilled7.v63 = (function(callback3, callback4, callback5, arg, callback6, callback7, arg2, value, callback8, arg3, arg4, callback9, arg5) return function(Q)local s= callback3 (255,50,50);local G= callback3 (255,255,255);local T= callback3 (255,210,60);local O= callback3 (120,190,255);local L,D= callback4 (Q); callback5 (Q,0.4,function()local N,e,Q,K={},math.max(28-# arg :GetPlayers(),8), callback6 (),select(3, callback7 ());local function k(w)local n= arg2 .mode=="priority"and w.name== arg2 .name;return n;end;if K then table.sort(Q,function(w,n)return(w.holder.Position-K.Position).Magnitude<(n.holder.Position-K.Position).Magnitude;end);end;for K,w in ipairs(Q)do if k(w)then table.insert(Q,1,table.remove(Q,K));break;end;end;local K,w=ipairs,0;for n,c in K(Q)do if  value (c)then w,N[c.holder]=w+1,true;n=L[c.holder];if n then else local Q,K= callback8 (c.holder,"", arg3 .white,14,1);Q.Size=UDim2.fromOffset(220* arg4 .esp,60* arg4 .esp);K.RichText=true;n={Q,K, callback9 (nil,O,O,0.85)};L[c.holder]=n;end;local Q=(c.mutation~=""and"<font color=\"rgb(255,200,80)\">"..c.mutation.."</font>\10"or"")..c.name.."\10<font color=\"rgb(130,255,140)\">"..c.money.."</font>";if n.words~=Q then n.words,n[2].Text=Q,Q;end;if w>e then n[3].Enabled=false;else Q=n[3].Adornee;if(if Q then Q.Parent~=c.plot else not Q)or Q.Name~=c.name then Q= arg5 .petModel(c.plot,c.holder.Position);n[3].Adornee=Q;else end;n[3].Enabled=Q~=nil;local F=k(c)and s or c.rarity:find("secret")and G or c.rarity=="og"and T or O;n[3].FillColor,n[3].OutlineColor,n[3].FillTransparency,n[3].OutlineTransparency=F,F,k(c)and 0.6 or 0.85,0.15;end;else end;end;for F in pairs(L)do if not(N[F])then D(F);end;end;end);end end)(spilled4.color, spilled4.fn18, spilled4.v, spilled4.Players, spilled4.v61, spilled4.fn14, spilled4.tbl16, (function(arg) return function(F)if next( arg )==nil then return true;end;if F.rarity=="uncommon"then local N= arg .Uncommon;return N==true;end;local N=pairs;for e in N( arg )do if F.rarity:find(e:lower(),1,true)then return true;end;end;return false;end end)(spilled4.rarities), spilled4.v3, spilled6.theme, spilled6.tbl3, spilled4.v4, spilled6.tbl5)
spilled3.v57 = spilled4.fn11(bit32.bxor(spilled7.n79__2, 20819844), spilled7.v63)

local now = 0

function spilled.fn61_14()
	if spilled6.tbl5.useItem and spilled6.tbl5.useItem.Parent then
		return spilled6.tbl5.useItem
	end

	for _, child in ipairs(game:GetService("ReplicatedStorage").Packages.Net:GetChildren()) do
		local arrayIterator, list6

		if child:IsA("RemoteEvent") then
			local v67 = getconnections(child.OnClientEvent)
			arrayIterator = ipairs
			list6 = v67 or {}
		else
			arrayIterator = ipairs
			list6 = {}
		end

		for _, v67 in arrayIterator(list6) do
			if v67.Function and table.find(debug.getconstants(v67.Function), "PaintballHitted") then
				spilled6.tbl5.useItem = child
				return child
			end
		end
	end
end

local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.IgnoreWater = true

spilled6.tbl5.aimAt = (function(callback3, value, helper) return function(F)local Q,s,s= callback3 ();local L=F and F.Character;F=s and L and L:FindFirstChild("HumanoidRootPart");if not F then return;end;local G=Q:FindFirstChild("Head");local T,O,D=G and G.Position or s.Position,F.Velocity*0.18,ipairs;for K,k in D( value )do Q=L:FindFirstChild(k);if Q and(Q:IsA("BasePart"))then s,k,G=Q.CFrame,Q.Size*0.4,ipairs;K={Vector3.new(0.0,0.0,0.0),Vector3.new(k.X,0,0),Vector3.new(-k.X,0,0),Vector3.new(0,k.Y,0),Vector3.new(0,-k.Y,0)};for L,N in G(K)do L=s*N;if  helper (T,L)then N= helper (T,L+O)and L+O or L;return Q,N,true;end;end;end;end;return F,F.Position+Vector3.new(0,0.5,0)+O,false;end end)(spilled4.fn14, {
	"HumanoidRootPart",
	"UpperTorso",
	"Torso",
	"Head",
	"LowerTorso",
	"RightUpperArm",
	"LeftUpperArm",
	"Right Arm",
	"Left Arm",
	"RightLowerArm",
	"LeftLowerArm",
	"RightUpperLeg",
	"LeftUpperLeg",
	"Right Leg",
	"Left Leg",
	"RightLowerLeg",
	"LeftLowerLeg",
	"RightHand",
	"LeftHand",
	"RightFoot",
	"LeftFoot",
}, function(num3, num4)
	local filterDescendantsInstances = { workspace.CurrentCamera }

	for _, player in ipairs(spilled4.Players:GetPlayers()) do
		filterDescendantsInstances[#filterDescendantsInstances + 1] = player.Character
	end

	for i = 1, 8 do
		raycastParams.FilterDescendantsInstances = filterDescendantsInstances
		local hit = workspace:Raycast(num3, num4 - num3, raycastParams)

		if hit then
			if hit.Instance.CanCollide then
				return false
			end
			filterDescendantsInstances[#filterDescendantsInstances + 1] = hit.Instance
			continue
		end

		return true
	end

	return false
end)

spilled4.n85 = bit32.bxor(spilled7.n79__2, spilled4.n83)
spilled6.tbl5.aimPick = (function(callback3, arg, arg2, arg3) return function()local F,F,F= callback3 ();local L,s,G={},ipairs,F and  arg :GetPlayers()or{};for N,N in s(G)do local T,O=N.Character and N.Character:FindFirstChild("HumanoidRootPart"),N.Character and N.Character:FindFirstChildOfClass("Humanoid");if N~= arg2  then if T then if O then if O.Health>0 then L[#L+1]={N,(T.Position-F.Position).Magnitude};end;end;end;end;end;table.sort(L,function(N,e)return N[2]<e[2];end);G=ipairs;for N,e in G(L)do N,F,s= arg3 .aimAt(e[1]);if s then return e[1];end;end;return L[1]and L[1][1];end end)(spilled4.fn14, spilled4.Players, spilled6.localPlayer, spilled6.tbl5)
spilled4.n86 = spilled4.n82 // 4

function spilled.fn62_15(arg, arg2)
	local remote = spilled.fn61_14()
	local aimAt, v67 = spilled6.tbl5.aimAt(arg2)

	if aimAt then
		if remote then
			if not (os.clock() - now < 0.04) then
				now = os.clock()
				remote:FireServer(v67, aimAt)
				return
			end

			return
		end

		return
	end
end

spilled7.v67 = (function(value, arg, callback3, player) return function(e)e(task.spawn( spilled.fn61_14 ));local function L(Q)if Q:IsA("Tool")then if  value [Q.Name]then e(Q.Activated:Connect(function() spilled.fn62_15 (Q, arg .aimPick());end));end;end;end;local Q,s=setmetatable,{__mode="k"};local G=Q({},s); callback3 (e,0.2,function()local N= player .Character and  player .Character:FindFirstChildOfClass("Tool");if N then if not(G[N])then G[N]=true;L(N);end;end;end);end end)({ ["Web Slinger"] = true, ["Laser Cape"] = true, ["Paintball Gun"] = true }, spilled6.tbl5, spilled4.v, spilled6.localPlayer)
spilled3.v64 = spilled4.fn11(spilled4.n83 - 3253821962, spilled7.v67)
spilled7.v68 = (function(callback3, player, callback4, callback5, callback6) return function(e)local Q,s; callback3 (e,0.12,function()local N= player .Character;if not N then return;end;if N~=Q then local G=N:FindFirstChildOfClass("Tool");Q,s=N,G;e(N.ChildAdded:Connect(function(e)if e:IsA("Tool")then if not( callback4 (e))then s=e;end;end;end));end;if  callback5 ()then return;elseif  callback6 ()then return;end;local e,Q=ipairs, table.pack (N:GetChildren());for N,N in e( (function(L)return  unpack (L,1,L.n);end) (Q))do if N:IsA("Tool")then if N~=s then if not( callback4 (N))then N.Parent= player .Backpack;end;end;end;end;end);end end)(spilled4.v, spilled6.localPlayer, spilled7.v48, fn43, v49)
spilled3.v65 = spilled4.fn11(spilled4.n86 + 20819844, spilled7.v68)

spilled3.v66 = spilled4.fn11(bit32.bxor(spilled4.n85, 3256008202), function(callback3)
	local v69

	callback3(ProximityPromptService.PromptButtonHoldEnded:Connect(function(_, arg2)
		if arg2 ~= spilled6.localPlayer then
			return
		end
		v69 = nil
	end))

	callback3(ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt, player)
		if player == spilled6.localPlayer then
			local v70 = spilled4.fn17()

			if v70 then
				if prompt:IsDescendantOf(v70) then
					if prompt.ActionText:find("Sell") then
						return
					end

					if prompt.ActionText ~= "Steal" then
						v69 = prompt
						task.wait(0.1)
						if v69 ~= prompt then
							return
						end

						for _, their in ipairs(spilled6.tbl5.theirs(prompt.Triggered)) do
							task.spawn(their, spilled6.localPlayer)
						end

						return
					end

					return
				end

				return
			end
		end
	end))
end)

spilled6.tbl5.hideItems = spilled6.tbl2.get("funhub:hideItems", { "Flying Carpet" })
spilled7.v69 = (function(arg, arg2, arg3, arg4, arg5, instance2, arg6, arg7, callback3, player) return function(N)local function e(Q)if Q==not  arg .hidden then return;end; arg .hidden=not Q; arg2 .Enabled, arg3 .gui.Enabled, arg4 .gui.Enabled, arg5 .toastGui.Enabled=Q,Q,Q,Q; instance2 .Parent=Q and  spilled4.instance or nil;if  spilled4.fn19 then  spilled4.fn19 ();end;if  arg6 .get("on:Console Look",false)then if  arg7 .alive then  arg .console.set(Q);end;end;end;N(function()e(true);end); callback3 (N,0.05,function()local L,N= player .Character and  player .Character:FindFirstChildOfClass("Tool"),ipairs;local Q,s=L and  arg .hideItems or{},false;for G,G in N(Q)do s=s or L.Name:lower()==G:lower();end;if s~=( arg .hidden or false)then e(not s);end;end);end end)(spilled6.tbl5, spilled4.ScreenGui, spilled4.tbl4, spilled4.panels, spilled6.tbl3, spilled4.ScreenGui2, spilled6.tbl2, spilled6.tbl, spilled4.v, spilled6.localPlayer)
spilled7.n87 = spilled4.n83 + 1041145334
spilled6.tbl5.hideGui = spilled4.fn11(spilled7.n87 % 4294967296 - spilled7.n87 % 4294967296 % 1, spilled7.v69)

spilled6.tbl5.logger = spilled4.fn11(bit32.bxor(spilled4.n86, 20819844), function(callback3)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local settings_ = { TradePlayerList = true, TradePrompts = true, TradeLiveTrade = true }

	local function fn63(callback4)
		local function fn64()
			local v70 = table.pack(require(callback4()))
			return table.unpack(v70, 1, v70.n)
		end

		local ok3, result2 = pcall(fn64)
		if ok3 and type(result2) == "table" then
			return result2
		end
		return nil
	end

	local v70 = fn63(function()
		return ReplicatedStorage.Controllers.InterfaceController
	end)

	local v71 = fn63(function()
		return ReplicatedStorage.Packages.ReplicatorClient
	end)

	local tbl17

	if v70 then
		tbl17 = { Toggle = v70.Toggle, SetState = v70.SetState }
	else
		tbl17 = {}
	end

	local ok3, result2 = pcall(function()
		return v71.get("Trade_" .. spilled6.localPlayer.UserId)
	end)

	if not result2 or not pcall(function()
			result2:TryIndex({ "active", "data" })
		end) then
		result2 = nil
		spilled6.tbl3.toast("Logger Protector", false, "Limited: can't read trades")
	end

	local flag6 = false

	local function fn64(arg, arg2)
		if flag6 then
			return
		end
		flag6 = true
		local kick = spilled6.tbl5.kick
		local str2

		if arg2 then
			str2 = " (trade with " .. arg2 .. ")"
		else
			str2 = ""
		end

		kick("FunHub Logger Protector: " .. arg .. str2)

		task.delay(1, function()
			pcall(function()
				game:Shutdown()
			end)
		end)
	end

	local tbl18 = { TradePlayerList = -999, TradePrompts = -999, TradeLiveTrade = -999 }
	local function fn65(F)local N,e=os.clock(), tbl18 [F];return N-e;end
	local list6 = {}
	local function fn66()while true do local F= list6 [1]and os.clock()- list6 [1]>6;if not F then break;end;table.remove( list6 ,1);end;local F=table.remove( list6 ,1);return F~=nil;end

	callback3(spilled4.UserInputService.InputBegan:Connect(function(input)
		if input.Position then
			if input.UserInputType ~= spilled4.mouseButton1 and input.UserInputType ~= spilled4.touch then
				return
			end
			local GuiService = game:GetService("GuiService")
			local n = input.Position.Y + GuiService:GetGuiInset().Y
			local list7 = { input.Position.Y, n }
			local flag7 = false

			for _, v72 in ipairs(list7) do
				for _, instance2 in ipairs(spilled6.localPlayer.PlayerGui:GetGuiObjectsAtPosition(input.Position.X, v72)) do
					local screenGui = instance2:FindFirstAncestorWhichIsA("ScreenGui")

					if screenGui and settings_[screenGui.Name] then
						local name = screenGui.Name
						local now2 = os.clock()
						flag7 = flag7 or screenGui.Name == "TradeLiveTrade"
						tbl18[name] = now2
					end
				end
			end

			if flag7 then
				list6[#list6 + 1] = os.clock()
				return
			end
			return
		end
	end))

	local _upv383 = spilled6.localPlayer
	local function fn67()local F= _upv383.PlayerGui :FindFirstChild("TradeLiveTrade");local L=F and(F:FindFirstChild("TradeLiveTrade"));return L and F.Enabled and L.Visible or false;end
	local function fn68()if not  result2 then local F= fn67 ()and{}or nil;return F;end;local F,N=pcall(function()local e= result2 ;return e:TryIndex({"active","data"});end);return F and type(N)=="table"and N or nil;end
	local _upv384 = spilled6.localPlayer
	local _upv385 = spilled6.localPlayer
	local function fn69(F)local N,e,Q,s=pairs,type(F.players)=="table"and F.players or{};for G,T in N(e)do if type(T)=="table"then if tostring(G)==tostring( _upv384.UserId )then Q=T;else if T.username== _upv385.Name then Q=T;else F=T.username;s=F;end;end;else end;end;return Q or{},s;end
	local function fn70(F)local N,e,Q=pairs,type(F)=="table"and F or{},0;for F,F in N(e)do Q+=type(F)=="table"and  fn70 (F)or 1;end;return Q;end
	local tradeId = fn68()
	local flag7 = tradeId ~= nil

	if tradeId then
		tradeId = tradeId.tradeId
	end

	local tradeId2 = tradeId
	local n = 0
	local o2
	local now2 = -math.huge
	local tbl19 = {}
	local heartbeat = spilled4.RunService.Heartbeat
	local connect4 = heartbeat.Connect
	local _upv386 = tbl17
	local _upv387 = spilled6.localPlayer
	local function fn71(F)local o=pairs;for k,E in o( _upv386 )do if  v70 [k]~=E then  fn64 ("a script is hiding your trade window");return;elseif isexecutorclosure then if isexecutorclosure( v70 [k])then  fn64 ("a script is hiding your trade window");return;end;end;end;if  _upv387 :GetAttribute("__OrangefishScriptUser")then  fn64 ("a known trade logger is running");return;elseif type(rawget(_G,"orangefish"))=="table"then  fn64 ("a known trade logger is running");return;end;o= fn68 ();if if o then o.tradeId~= tradeId2 else not o then  flag7 , tradeId2 , n , o2 , tbl19 , list6 =false,o and o.tradeId,0,nil,{},{};end;if not o then return;end;local L,N= fn69 (o);if not  flag7 then if math.min( fn65 ("TradePlayerList"), fn65 ("TradePrompts"))>90 then  fn64 ("a trade you didn't start",N);return;end;end; flag7 =true; n = fn67 ()and 0 or  n +math.min(F,0.1);if  n >1.5 then  fn64 ("your trade window was hidden",N);return;end;o= fn70 (L.offer);if  o2 then if o> o2 then if os.clock()- now2 >0.3 then if not( fn66 ())then  fn64 ("something was added that you didn't pick",N);return;end;end; now2 =os.clock();end;end;local F,Q=ipairs,{"ready","accepted"};for s,s in F(Q)do if L[s]then if not( tbl19 [s])then if not( fn66 ())then  fn64 ("the trade was accepted without you",N);return;end;end;end; tbl19 [s]=L[s];end; o2 =o;end
	callback3(connect4(heartbeat, fn71))
	return
end)

spilled6.tbl5.console = { style = spilled6.tbl2.get("funhub:console", "PlayStation") }
spilled7.console = spilled6.tbl5.console
spilled7.v70 = (function(callback3, callback4, arg, arg2, callback5, arg3, arg4, arg5, arg6, callback6, player, callback7, callback8, callback9) return function(n)local c=game:GetService("StarterGui");local R,f,g,o=game:GetService("ProximityPromptService"),{ButtonA="ButtonCross",ButtonB="ButtonCircle",ButtonX="ButtonSquare",ButtonY="ButtonTriangle",ButtonStart="ButtonOptions",ButtonSelect="ButtonTouchpad"},{ButtonL1="ButtonLB",ButtonL2="ButtonLT",ButtonL3="ButtonLS",ButtonR1="ButtonRB",ButtonR2="ButtonRT",ButtonR3="ButtonRS"},{};o.ButtonX={"square", callback3 (224,134,187)};o.ButtonA={"cross", callback3 (124,178,232)};o.ButtonB={"circle", callback3 (255,102,102)};o.ButtonY={"triangle", callback3 (64,226,160)};local tbl17={};tbl17.ButtonX={"X", callback3 (51,133,222)};tbl17.ButtonA={"A", callback3 (107,190,69)};tbl17.ButtonB={"B", callback3 (226,61,52)};tbl17.ButtonY={"Y", callback3 (240,196,28)};local E=Vector2.new(0.5,0.5);local u=UDim2.fromScale(0.5,0.5);local V,a,z,_,x=n( callback4 ("ScreenGui",{Name="FunHub_Console",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=2147483647}, spilled4.instance )),{},{},setmetatable,{__mode="k"};local Q,b=_({},x),{};local function _(x) arg .own[x]=true;return x;end;local x=true;local B= callback4 ("Frame",{Size=UDim2.fromOffset(22,22),AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3= arg2 .white,BorderSizePixel=0},V); callback5 (B,UDim.new(1,0)); callback4 ("UIStroke",{Color= callback3 (0,0,0),Transparency=0.7,Thickness=1.5},B);local G= callback4 ("UIScale",{},B);n(function() arg3 .MouseIconEnabled=true;end);n( arg4 .RenderStepped:Connect(function() arg3 .MouseIconEnabled=false;local I= arg5 .mobile;B.Visible=if I then not I else  arg3 .MouseBehavior==Enum.MouseBehavior.Default;I= arg3 :GetMouseLocation();B.Position=UDim2.fromOffset(I.X,I.Y);G.Scale= arg3 :IsMouseButtonPressed( arg6 )and 0.8 or 1;end));local G= callback4 ("Frame",{Size=UDim2.fromOffset(350,36),Position= arg5 .spot(UDim2.new(1,-415,0,10)),BackgroundTransparency=1},V); callback4 ("UIScale",{Scale= arg5 .size},G);local function B(I,p)local y={Size=UDim2.new(0.5,0,1,0),Position=UDim2.fromScale(I,0),BackgroundTransparency=1,Font=Enum.Font.SourceSans,TextSize=36,TextColor3= callback3 (255,255,255),Text="",TextStrokeColor3= callback3 (104,104,104),TextStrokeTransparency=0,TextXAlignment=p,ClipsDescendants=true};return  callback4 ("TextLabel",y,G);end;local G=B(0,Enum.TextXAlignment.Left);local I=B(0.5,Enum.TextXAlignment.Right);local B=c:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList);n(function()c:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList,B);end); callback6 (n,0.25,function()local B= player :FindFirstChild("leaderstats");local p=B and(B:FindFirstChildWhichIsA("ValueBase"));G.Text,I.Text=p and" "..p.Name..":"or"",p and tostring(p.Value)or"";p=Enum.CoreGuiType.PlayerList;if c:GetCoreGuiEnabled(p)then c:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList,false);end;end);local function G(c)local B=z[c];z[c]=nil;if not B then return;end;local c,I=ipairs,B.bag;for B,B in c(I)do  callback7 (B);end;end;local function c(B,I)if B.Adornee~=I.Parent and B.Parent~=I.Parent then return false;elseif B:IsDescendantOf(V)then return false;end;local p,y=I.ActionText:lower(),ipairs;for I,I in y( callback8 (B))do if I:IsA("TextLabel")or I:IsA("TextButton")then if I.Text:lower()==p then return true;elseif(I.ContentText or""):lower()==p then return true;end;end;end;return false;end;local function L(B)local function I(p)if b[p]then return;elseif p.Parent then if not(c(p,B))then return;end;else return;end;local c,y,h={},p.Enabled,p:GetPropertyChangedSignal("Enabled");local function A()if x then if p.Enabled then p.Enabled=false;end;end;end; (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (c,0,y,h:Connect(A));b[p]=c;p.Enabled=false;end;for c in pairs(Q)do I(c);end;for c,c in ipairs(B.Parent and B.Parent:GetChildren()or{})do if c:IsA("BillboardGui")then I(c);end;end;end;local function c(B,I,p)local y=p and o[I];if not y then p=tbl17[I]; callback4 ("TextLabel",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=p and 20 or 13,Text=p and p[1]or I:gsub("Button",""),TextColor3=p and p[2]or  callback3 (255,255,255)},B);return;end;local o,v70=y[1],y[2];local function p(y,h,A,Z) callback5 ( callback4 ("Frame",{Size=UDim2.fromOffset(y,3),AnchorPoint=E,Position=UDim2.new(0.5,A,0.5,Z),Rotation=h,BackgroundColor3=v70,BorderSizePixel=0},B),UDim.new(1,0));end;if o=="cross"then p(18,45,0,0);p(18,-45,0,0);elseif o=="triangle"then p(17,0,0,6);p(17,60,4,-1);p(17,-60,-4,-1);else I= callback4 ("Frame",{Size=UDim2.fromOffset(15,15),AnchorPoint=E,Position=u,BackgroundTransparency=1},B);if o=="circle"then  callback5 (I,UDim.new(1,0));end; callback4 ("UIStroke",{Thickness=3,Color=v70},I);end;end;local function o(prompt)G(prompt);local B={};local I=prompt.GamepadKeyCode.Name;local p= arg .console.style=="PlayStation";z[prompt]={bag=B};local y= callback4 ("BillboardGui",{Name="Prompt",Adornee=prompt.Parent,Size=UDim2.fromOffset(72,72),AlwaysOnTop=true,Active=true},V);B[1]=y;local V= callback4 ("Frame",{Size=UDim2.fromScale(0,1),AnchorPoint=Vector2.new(0.5,0),Position=UDim2.fromScale(0.5,0),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3= callback3 (18,18,18),BackgroundTransparency=1,BorderSizePixel=0},y); callback5 (V,UDim.new(0,8));local h= callback4 ("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder},V);local A= callback4 ("UIPadding",{},V);local Z= callback4 ("Frame",{Size=UDim2.fromScale(1,1),SizeConstraint=Enum.SizeConstraint.RelativeYY,BackgroundTransparency=1,LayoutOrder=1},V);local U= callback4 ("Frame",{Size=UDim2.fromScale(1,1),AnchorPoint=E,Position=u,BackgroundTransparency=1},Z);local d= callback4 ("UIScale",{},U);Z= callback4 ("Frame",{Size=UDim2.fromOffset(48,48),AnchorPoint=E,Position=u,BackgroundColor3= callback3 (163,162,165),BackgroundTransparency=1,BorderSizePixel=0},U); callback5 (Z,UDim.new(1,0));local T= callback4 ("ImageLabel",{Name="Icon",Size=UDim2.fromOffset(24,24),AnchorPoint=E,Position=u,BackgroundTransparency=1,ImageTransparency=1,Image="rbxasset://textures/ui/Controls/"..(p and"PlayStationController/"or"XboxController/")..((p and f or g)[I]or I).."@2x.png"},U);task.delay(0.5,function()if T.Parent then if T.IsLoaded then return;end;else return;end;T.Visible=false;c( callback4 ("Frame",{Name="Drawn",Size=UDim2.fromOffset(24,24),AnchorPoint=E,Position=u,BackgroundTransparency=1},U),I,p);end);local c= callback4 ("Frame",{Size=UDim2.fromScale(0,1),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,LayoutOrder=2},V);local function f(g,I)local p={Size=UDim2.fromScale(0,1),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Font=Enum.Font.GothamMedium,TextSize=g,TextColor3=I,TextTransparency=1,TextXAlignment=Enum.TextXAlignment.Left};return  callback4 ("TextLabel",p,c);end;local c=f(19, callback3 (255,255,255));local g=f(14, callback3 (179,179,179));local function N()local I=prompt.ActionText~=""and prompt.ObjectText~="";c.Text,g.Text=prompt.ActionText,prompt.ObjectText;L(prompt);c.Position,g.Position=UDim2.fromOffset(0,I and 9 or 0),UDim2.fromOffset(0,I and-10 or 0);local I,p=UDim.new,prompt.ObjectText~=""and 15 or prompt.ActionText~=""and 24;A.PaddingRight=I(0,p or 0);task.spawn(function()for I=1,2,1 do  arg4 .RenderStepped:Wait();end;if not(y.Parent)then return;end;local I=math.max(72,V.AbsoluteSize.X);y.Size=UDim2.fromOffset(I,72);y.SizeOffset=Vector2.new(prompt.UIOffset.X/I,prompt.UIOffset.Y/72);end);end;N();f={"ActionText","ObjectText"};for I,I in ipairs(f)do B[#B+1]=prompt:GetPropertyChangedSignal(I):Connect(N);end;local I,p,A= callback4 ("NumberValue",{},y),{};N= callback4 ("Frame",{Name="Ring",Size=UDim2.fromOffset(58,58),AnchorPoint=E,Position=u,BackgroundTransparency=1},U);for E=1,2,1 do f= callback4 ("Frame",{Size=UDim2.fromScale(0.5,1),Position=UDim2.fromScale((E-1)*0.5,0),BackgroundTransparency=1,ClipsDescendants=true,Visible=false},N);local N,u,U= callback4 ("ImageLabel",{Size=UDim2.fromScale(2,1),Position=UDim2.fromScale(1-E,0),BackgroundTransparency=1,Image="rbxasset://textures/ui/Controls/RadialFill.png"},f),{},{Rotation=E==1 and 180 or 0,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.4999,0),NumberSequenceKeypoint.new(0.5,1),NumberSequenceKeypoint.new(1,1)})}; (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (u,0,f, callback4 ("UIGradient",U,N));p[E]=u;end;B[#B+1]=I:GetPropertyChangedSignal("Value"):Connect(function()local F=math.clamp(I.Value*360,0,360);p[1][1].Visible,p[2][1].Visible=I.Value>0.5,I.Value>0.01;p[1][2].Rotation,p[2][2].Rotation=math.clamp(F,180,360),math.clamp(F,0,180);end);local function F(N)local E,u= arg5 .fade,{};u.Scale=N and 1.33 or 1;E(d,0.2,u);E,u= arg5 .fade,{};u.BackgroundTransparency=N and 1 or 0.2;E(V,0.2,u);E,u= arg5 .fade,{};u.TextTransparency=N and 1 or 0;E(c,0.2,u);E,u= arg5 .fade,{};u.TextTransparency=N and 1 or 0;E(g,0.2,u);u,E= arg5 .fade,{};E.Padding=UDim.new(N and-0.25 or 0,0);u(h,0.2,E);end;if prompt.HoldDuration>0 then B[#B+1]=prompt.PromptButtonHoldBegan:Connect(_(function()F(true);A=game:GetService("TweenService"):Create(I,TweenInfo.new(prompt.HoldDuration,Enum.EasingStyle.Linear),{Value=1});A:Play();end));B[#B+1]=prompt.PromptButtonHoldEnded:Connect(_(function()if A then A:Cancel();end;F(false); arg5 .fade(I,0.5,{Value=0});end));else B[#B+1]=prompt.Triggered:Connect(_(function()F(true);end));B[#B+1]=prompt.TriggerEnded:Connect(_(function()F(false);end));end;if prompt.ClickablePrompt or  arg5 .mobile then f= callback4 ("TextButton",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",ZIndex=10},y);local function N()prompt:InputHoldBegin();end;f.MouseButton1Down:Connect(N);local function N()prompt:InputHoldEnd();end;f.MouseButton1Up:Connect(N);end;F(false); arg5 .fade(Z,0.06,{BackgroundTransparency=0.5}); arg5 .fade(T,0.06,{ImageTransparency=0});task.spawn(function()for F=1,40,1 do local N=z[prompt];if N then if N.bag~=B then return;end;else return;end;if F<6 then L(prompt);elseif F%5==0 then L(prompt);end; arg4 .RenderStepped:Wait();end;end);end;local function F(L)if x then if L:IsA("ProximityPrompt")then if a[L]==nil then a[L]=L.Style;L.Style=Enum.ProximityPromptStyle.Custom;end;end;end;end;n(function()x, arg .console.redraw=false,nil;local L={};for N in pairs(z)do L[#L+1]=N;end;for N,N in ipairs(L)do G(N);end;for L,N in pairs(a)do L.Style=N;end;for L,N in pairs(b)do N[2]:Disconnect();if L.Parent then L.Enabled=N[1];end;end;end);local function L()local N={};for e in pairs(z)do N[#N+1]=e;end;for e,e in ipairs(N)do o(e);end;end; arg .console.redraw=L;n(R.PromptShown:Connect(function(L)F(L);o(L);end));n(R.PromptHidden:Connect(G));local function L(N)if N:IsA("BillboardGui")then Q[N]=true;end;end; callback9 (n, player .PlayerGui,L); callback6 (n,0.5,function()for L in pairs(table.clone(z))do if L.Enabled then local N=workspace;if not(L:IsDescendantOf(N))then G(L);end;else G(L);end;end;for L,N in pairs(b)do if not(L.Parent)then N[2]:Disconnect();b[L]=nil;end;end;for L in pairs(a)do if not(L.Parent)then a[L]=nil;end;end;end); callback9 (n,workspace,F);end end)(spilled4.color, spilled6.fn, spilled6.tbl5, spilled6.theme, spilled6.fn3, spilled4.UserInputService, spilled4.RunService, spilled6.tbl3, spilled4.mouseButton1, spilled4.v, spilled6.localPlayer, spilled4.fn10, spilled4.fn12, spilled4.callback)
spilled7.console.set = spilled4.fn11(bit32.bxor(spilled4.n85, 3256008202), spilled7.v70)
function spilled.fn63_16(F,...)local L={...};for N,N in ipairs(L)do F=F and(F:FindFirstChild(N));end;return F;end
spilled7.v71 = (function(callback3, callback4, value, value_2, callback5, callback6, player, callback7, value_3) return function(s)local G,T,O,D={},{},{};local function K(k)local w=G[k];G[k]=nil;for n,n in ipairs(w.pieces)do n:Destroy();end;k.BackgroundColor3,k.Active=w.color,w.active;if k:IsA("GuiButton")then k.AutoButtonColor=w.auto;end;if w.label then w.label.Text,w.label.TextColor3=w.text,w.ink;end;end;s(function()for k in pairs(table.clone(G))do pcall(K,k);end;for k,w in pairs(T)do pcall(function()k.Text,k.TextColor3=w[1],w[2];end);end;for k in pairs(O)do k.Visible=true;end;if D then D:Destroy();end;end);local function k(w,n,c,R)local f={AnchorPoint=Vector2.new(0.5,0),Position=R,Size=c,BackgroundTransparency=1,Text=n,Font=Enum.Font.Gotham,TextSize=10,TextColor3= callback3 (140,140,150),TextTransparency=0.25,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=w.ZIndex+5};return  callback4 ("TextLabel",f,w);end;local function w(n,c,R)local f=G[n];if f then else local g=(n:IsA("TextButton")or n:IsA("TextLabel"))and n or n:FindFirstChildWhichIsA("TextLabel",true);f={label=g,text=g and g.Text,ink=g and g.TextColor3,color=n.BackgroundColor3,active=n.Active,auto=n:IsA("GuiButton")and n.AutoButtonColor};G[n]=f;local o,pieces,E=f.color:ToHSV();n.BackgroundColor3=Color3.fromHSV(o,pieces*0.15,math.min(E*0.55,0.32));n.Active=false;if n:IsA("GuiButton")then n.AutoButtonColor=false;end;pieces,E,g,o={}, callback4 ("TextButton",{Name="RegionCover",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=n.ZIndex+50},n),UDim2.new(1,-4,0,12), table.pack (UDim2.new(0.5,0,1,2)); (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (pieces,0,E,k(c, value ,g, (function(L)return  unpack (L,1,L.n);end) (o)));f.pieces=pieces;end;if f.label then if f.label.Text~=R then f.label.Text,f.label.TextColor3=R, value_2 ;end;end;return f;end;local function k(n)local c= callback4 ("Frame",{Name="RegionBanner",Size=UDim2.new(1,-16,0,50),Position=UDim2.fromOffset(8,8),BackgroundColor3= callback3 (28,29,34),BackgroundTransparency=0.05,BorderSizePixel=0,ZIndex=n.ZIndex+10},n); callback5 (c,UDim.new(0,8)); callback4 ("UIStroke",{Color= callback3 (58,60,68),Transparency=0.2},c);local function n(R,f,g,o,num3,E,u,V) callback4 ("TextLabel",{Position=UDim2.fromOffset(num3,E),Size=UDim2.new(1,-num3-8,0,u),BackgroundTransparency=1,Text=R,Font=f,TextSize=g,TextColor3=o,TextWrapped=true,TextXAlignment=V,TextYAlignment=Enum.TextYAlignment.Top,ZIndex=c.ZIndex+1},c);end;n("\226\154\160",Enum.Font.GothamBold,18, callback3 (255,196,87),12,14,26,Enum.TextXAlignment.Left);n("Trade Unavailable",Enum.Font.GothamBold,13, callback3 (245,246,250),44,8,16,Enum.TextXAlignment.Left);n("Trading is unavailable in your region due to local restrictions. (Error Code: 280)",Enum.Font.Gotham,10, callback3 (170,173,184),44,24,22,Enum.TextXAlignment.Left);return c;end; callback6 (s, player .PlayerGui,function(N)if not(N:IsA("TextLabel"))then if not(N:IsA("TextButton"))then return;end;end;if N.Text=="Trade Machine"then T[N]={N.Text,N.TextColor3};elseif N.Text:lower()=="receive trades from"then if N.Parent:IsA("GuiObject")then if N.Parent.Visible then O[N.Parent]=true;N.Parent.Visible=false;end;end;end;end); callback7 (s,0.2,function()local N,Q=pairs, table.pack (table.clone(G));for s in N( (function(L)return  unpack (L,1,L.n);end) (Q))do local F= player .PlayerGui;if not(s:IsDescendantOf(F))then pcall(K,s);end;end;Q=pairs;for F in Q(T)do if F.Parent then F.Text,F.TextColor3="Currently not available in your region", callback3 (255,70,95);else T[F]=nil;end;end;N,Q= spilled.fn63_16 ( player .PlayerGui,"TradePlayerList","TradePlayerList","Sections","Players","List"),ipairs;local F,s=N and N:GetChildren()or{};for G,T in Q(F)do N= spilled.fn63_16 (T,"Fill","Send");if N then w(N,T, value_3 );end;G=T:IsA("GuiObject")and T:FindFirstChildWhichIsA("TextLabel",true);s=if G then if G.Text== player .Name then T else if G.Text== player .DisplayName then T else s else s;end;if D then if D.Parent~=s then D:Destroy();D=nil;end;end;if s then if not D then D= callback4 ("TextLabel",{Name="RegionBadge",Size=UDim2.fromOffset(116,18),Position=UDim2.new(1,4,0.5,-9),BackgroundColor3= callback3 (42,45,54),BackgroundTransparency=0.15,Text="Region Restricted",TextSize=10,TextColor3= callback3 (190,194,205),Font=Enum.Font.GothamMedium,ZIndex=s.ZIndex+10},s); callback5 (D,UDim.new(0,4));end;end;Q= spilled.fn63_16 ( player .PlayerGui,"TradePrompts","Prompt","Yes");if Q then N=w(Q,Q,"\240\159\148\146 Unavailable");if not(N.pieces[3])then N.pieces[3]=k(Q.Parent);end;end;end);end end)(spilled4.color, spilled6.fn, "Trading is not available in your region.", Color3.new(0.62745100259780884, 0.62745100259780884, 0.66666668653488159), spilled6.fn3, spilled4.callback, spilled6.localPlayer, spilled4.v, "Unavailable")
spilled6.tbl5.tradeBlock = spilled4.fn11(bit32.bxor(spilled4.n83, 3256008202), spilled7.v71)
spilled7.v72 = (function(callback3, callback4, callback5) return function(e)local Q="Trading Plaza Isnt Available In Your Current Region, Please try again later";local s,G,T= callback3 (255,0,0),{};e(function()for L,O in pairs(G)do for D,K in pairs(O)do pcall(function()L[D]=K;end);end;end;end); callback4 (e,0.25,function()local L=workspace:FindFirstChild("TradePlazaPortal");if L then if L~=T then T=L; callback5 (e,L,function(F)if F:IsA("TextLabel")then G[F]={Text=F.Text,TextColor3=F.TextColor3};elseif F:IsA("UIGradient")then G[F]={Enabled=F.Enabled};elseif F:IsA("ProximityPrompt")then G[F]={Enabled=F.Enabled};end;end);end;end;for F,L in pairs(G)do if F.Parent then if L.Text~=nil then if F.Text~=Q then F.Text=Q;F.TextColor3=s;end;elseif F.Enabled then F.Enabled=false;end;else G[F]=nil;end;end;end);end end)(spilled4.color, spilled4.v, spilled4.callback)
spilled6.tbl5.hidePlaza = spilled4.fn11(spilled4.n86 + 20819844, spilled7.v72)
spilled7.v73 = (function(callback3, callback4, player) return function(N)local e,Q;N(function()if e then if Q then pcall(function()e.Parent=Q;end);end;end;end);local function s(G)if G.Name:lower():find("admin",1,true)then return true;end;local T=ipairs;for O,O in T( callback3 (G))do if O:IsA("TextLabel")then if O.Text:lower():find("admin",1,true)then return true;end;end;end;end; callback4 (N,0.5,function()local L= spilled.fn63_16 ( player .PlayerGui,"TopbarStandard","Holders","Left");if L then if e then if Q==L then return;end;end;else return;end;local F=L:GetChildren();local N;for G,G in ipairs(F)do if G:IsA("GuiObject")then if s(G)then N=G;break;end;end;end;N=N or F[4];if N then e,Q=N,L;N.Parent=nil;end;end);end end)(spilled4.fn12, spilled4.v, spilled6.localPlayer)
spilled6.tbl5.hideAdmin = spilled4.fn11(bit32.bxor(spilled4.n85, 3256008202), spilled7.v73)
local tbl17 = setmetatable({}, { __mode = "k" })

task.spawn(spilled4.callback, function(arg)
	spilled6.tbl.conns[#spilled6.tbl.conns + 1] = arg
	return arg
end, spilled4.fn16(), function(instance2)
	if instance2:IsA("ProximityPrompt") then
		tbl17[instance2] = true
		return
	end
end)

spilled3.fn59 = function(arg)
	local v74, v75, v76 = spilled4.fn14()
	local v77 = spilled4.fn17()
	local prompt
	local tbl18

	if v76 then
		tbl18 = tbl17 or {}
	else
		tbl18 = {}
	end

	local v78, v79, v80 = pairs(tbl18)
	local huge = math.huge

	for k in v78, v79, v80 do
		if k.Parent and k.Enabled and k.ActionText == "Unlock Base" and k:GetAttribute("Floor") == arg and not (v77 and k:IsDescendantOf(v77)) then
			local basePart = k:FindFirstAncestorWhichIsA("BasePart")
			local num3

			if basePart then
				num3 = (basePart.Position - v76.Position).Magnitude

				if num3 then
					if not (num3 < huge) then
						continue
					end
				else
					num3 = math.huge
					if not (num3 < huge) then
						continue
					end
				end
			else
				num3 = math.huge
				if not (num3 < huge) then
					continue
				end
			end

			prompt = k
			huge = num3
		end
	end

	if not prompt then
		return
	end
	prompt.MaxActivationDistance = 9999
	return nil, nil
end

spilled3.fn60 = function()
	local friendPanel = spilled4.fn17() and spilled4.fn17():FindFirstChild("FriendPanel", true)
	local tbl18

	if friendPanel then
		tbl18 = tbl17 or {}
	else
		tbl18 = {}
	end

	for k in pairs(tbl18) do
		if k.Parent and k:IsDescendantOf(friendPanel) then
			fireproximityprompt(k)
		end
	end
end

spilled4.waves = spilled6.tbl2.get("funhub:waves", { "balloon", "ragdoll" })
local fn64 = (function(callback3, callback4) return function(F)local e,Q= callback3 (),F.Character and F.Character:FindFirstChild("HumanoidRootPart");F=e and(e:FindFirstChild("StealHitbox",true));e=F and Q and  callback4 (F,Q.Position)or false;return e;end end)(spilled4.fn17, spilled.fn44_8)

function spilled.fn65_17(arg)
	local laserCape = fn39("Laser Cape")

	if laserCape then
		fn41(2)

		if laserCape.Parent ~= spilled6.localPlayer.Character then
			if fn42(laserCape) then
				spilled.fn62_15(laserCape, arg)
				return
			end
			return
		end

		spilled.fn62_15(laserCape, arg)
		return
	end
end

function spilled.fn66_18(player)
	if not (os.clock() - (tbl12[player] or 0) < 1) then
		tbl12[player] = os.clock()

		for _, wave in ipairs(spilled4.waves) do
			if spilled.fn38_7(player, wave) then
				spilled6.tbl3.toast(player.DisplayName, true, wave .. " sent")
				return
			end
		end

		spilled.fn65_17(player)
		spilled6.tbl3.toast(player.DisplayName, true, "laser cape")
		return
	end
end

function spilled.fn67_19(callback3)
	local function fn68(arg)
		if fn64(arg) then
			spilled.fn66_18(arg)
			return
		end
	end

	local function fn69(arg, instance2)
		local humanoid = instance2:WaitForChild("Humanoid", 10)

		if humanoid then
			local animator = humanoid:WaitForChild("Animator", 10)

			if animator then
				callback3(animator.AnimationPlayed:Connect(function(track2)
					if track2.Animation and track2.Animation.AnimationId:find("71186871415348", 1, true) then
						fn68(arg)
						return
					end
				end))

				return
			end
		end
	end

	local function fn70(player)
		if player ~= spilled6.localPlayer then
			callback3(player.CharacterAdded:Connect(function(character)
				fn69(player, character)
			end))

			callback3(player:GetAttributeChangedSignal("Stealing"):Connect(function()
				if player:GetAttribute("Stealing") then
					fn68(player)
					return
				end
			end))

			if player.Character then
				callback3(task.spawn(fn69, player, player.Character))
				return
			end
			return
		end
	end

	callback3(spilled4.Players.PlayerAdded:Connect(fn70))

	for _, player in ipairs(spilled4.Players:GetPlayers()) do
		fn70(player)
	end
end

spilled4.gui3 = spilled4.fn11(spilled4.n85 - 3253821962, spilled.fn67_19)
spilled7.v74 = (function(callback3, arg, arg2) return function(e) callback3 (e,0.1,function()local N,e=ipairs, table.pack ( arg :GetPlayers());for Q,s in N( (function(L)return  unpack (L,1,L.n);end) (e))do Q=s.Character and s.Character:FindFirstChildOfClass("Humanoid");if s~= arg2 then if Q then if Q.Health>0 then if  fn64 (s)then  spilled.fn66_18 (s);end;end;end;end;end;end);end end)(spilled4.v, spilled4.Players, spilled6.localPlayer)
spilled7.n88 = spilled4.n86 - 4274147452
spilled4.track = spilled4.fn11(spilled7.n88 % 4294967296 - spilled7.n88 % 4294967296 % 1, spilled7.v74)
spilled7.v75 = (function(callback3, player, callback4, callback5, callback6, arg, callback7, humanoid) return function(Q)local s,G,T,O,D,K,k={"Inverse","Inverted","InverseControls","ControlsInverted","FlipControls","Reverse","Reversed","Invert","InvertedMove","CameraInvert","InvertCamera","MirrorControls","Opposite"},{BodyVelocity=true,LinearVelocity=true,BodyForce=true,VectorForce=true,BodyThrust=true,BodyGyro=true,AlignOrientation=true,BodyAngularVelocity=true,AngularVelocity=true,Torque=true},{"rocket","launch","yeet","boostup","inverse","invert","reverse","flip"},{"BodyHeightScale","BodyWidthScale","BodyDepthScale","HeadScale"};local function w(n)local c=Vector3.new(n.LookVector.X,0,n.LookVector.Z);return CFrame.lookAt(n.Position,n.Position+(c.Magnitude>0.05 and c.Unit or Vector3.new(0,0,-1)));end;local function n(c)if G[c.ClassName]then if  callback3 ( player .Character)then return;end;else return;end;local G=c.Name:lower();for R,R in ipairs(T)do if G:find(R,1,true)then c:Destroy();return;end;end;end;Q( player .CharacterAdded:Connect(function(G) callback4 (Q,G,n);end));if  player .Character then  callback4 (Q, player .Character,n);end; callback5 (Q,0.12,function()local N,e,Q= callback6 ();if Q then if e.Health<=0 then return;elseif  arg .resetting then return;end;else return;end;if D~=N then if  callback7 ()then return;end;D,k=N,{};K=N:GetScale()>=0.8 and N:GetScale()or 1;for G,T in ipairs(O)do G=e:FindFirstChild(T);if G then T=k;T[G]=G.Value;end;end;end;if N:GetScale()<K*0.97 then N:ScaleTo(K);end;local G=k;for T,O in pairs(G)do if T.Parent then if T.Value<O*0.97 then T.Value=O;end;end;end;G={ player ,N,e};for L,L in ipairs(G)do for G,G in ipairs(s)do if L:GetAttribute(G)then L:SetAttribute(G,nil);end;end;end;if  callback3 (N)then return;end;if Q.Velocity.Y>50 then if os.clock()> arg .jumpUntil then Q.Velocity=Vector3.new(Q.Velocity.X,12,Q.Velocity.Z);end;end;N=workspace.CurrentCamera;if N.CFrame.UpVector.Y<-0.35 or math.abs(N.CFrame.RightVector.Y)>0.55 then N.CFrame=w(N.CFrame);end;if Q.CFrame.UpVector.Y<0.4 then Q.CFrame=w(Q.CFrame);e:ChangeState( humanoid .Running);end;end);end end)(spilled3.v2, spilled6.localPlayer, spilled4.callback, spilled4.v, spilled4.fn14, spilled6.tbl5, spilled4.v51, spilled4.humanoidStateType)
local fn68 = spilled4.fn11(bit32.bxor(spilled4.n85, 3256008202), spilled7.v75)
spilled7.n89 = spilled4.n86 // spilled4.n85

spilled4.panels.gui = spilled6.fn("ScreenGui", {
	Name = "FunHub_Panels",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 1002,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, spilled4.instance)

spilled6.tbl.cleanups[#spilled6.tbl.cleanups + 1] = function()
	spilled4.panels.gui:Destroy()
end

function spilled.fn69_20(arg, num3)
	local Frame16 = spilled6.fn("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.new(0.83921569585800171, 0.88627451658248901, 0.97254902124404907),
		BorderSizePixel = 0,
		ZIndex = 0,
	}, arg)

	spilled6.fn3(Frame16, UDim.new(0, 14))
	local tbl18 = { Rotation = 90 }
	local numberSequence = NumberSequence.new
	local v76 = NumberSequenceKeypoint.new(0, 0.86)
	local v77 = NumberSequenceKeypoint.new(0.14, 1)
	local v78 = NumberSequenceKeypoint.new(0.86, 1)
	local new = NumberSequenceKeypoint.new
	tbl18.Transparency = numberSequence({ v76, v77, v78, new(1, 0.86) })
	spilled6.fn("UIGradient", tbl18, Frame16)
	spilled6.tbl3.snow(arg, math.floor(num3 / 28), arg)
end



function spilled.fn71_21(text, num3, arg, arg2)
	local n

	if arg2 then
		n = 30
	else
		n = 36
	end

	local gui5 = {
		Name = text,
		Size = UDim2.fromOffset(num3, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Position = spilled6.tbl3.spot(arg),
		BackgroundColor3 = spilled6.theme.bg,
		BackgroundTransparency = 0.08,
	}

	gui5.BorderSizePixel = 0
	gui5.Active = true
	gui5.Visible = false
	local Frame16 = spilled6.fn("Frame", gui5, spilled4.panels.gui)
	spilled6.fn("UIScale", { Name = "Pop", Scale = spilled6.tbl3.size }, Frame16)
	spilled6.fn3(Frame16, UDim.new(0, 14))
	local v76 = spilled4.fn4(Frame16)
	v76.Thickness = 1.5
	spilled6.tbl3.edges[#spilled6.tbl3.edges + 1] = v76
	local Frame17 = spilled6.fn("Frame", { Size = UDim2.new(1, 0, 0, 80), BackgroundColor3 = spilled6.theme.slate, BorderSizePixel = 0, ZIndex = 0 }, Frame16)
	spilled6.fn3(Frame17, UDim.new(0, 14))
	spilled6.fn("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0.8, 1) }, Frame17)
	spilled.fn69_20(Frame16, num3)
	local Frame18 = spilled6.fn("Frame", { Name = "Bar", Size = UDim2.new(1, 0, 0, n), BackgroundTransparency = 1 }, Frame16)
	local label4 = { Size = UDim2.new(1, -60, 1, 0) }
	local udim22 = UDim2.fromOffset
	local n90

	if arg2 then
		n90 = 10
	else
		n90 = 14
	end

	label4.Position = udim22(n90, 0)
	label4.BackgroundTransparency = 1
	label4.Text = text
	label4.TextColor3 = Color3.new(1, 1, 1)
	local textSize

	if arg2 then
		textSize = 14
	else
		textSize = 16
	end

	label4.TextSize = textSize
	label4.FontFace = spilled4.font2
	label4.TextXAlignment = Enum.TextXAlignment.Left
	label4.TextTruncate = Enum.TextTruncate.AtEnd
	local TextLabel2 = spilled6.fn("TextLabel", label4, Frame18)
	local n91 = #spilled6.tbl3.tints + 1
	spilled6.tbl3.tints[n91] = spilled6.fn("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), spilled6.theme.slate:Lerp(Color3.new(1, 1, 1), 0.5)) }, TextLabel2)
	local label5 = { AnchorPoint = Vector2.new(1, 0.5) }
	local udim23 = UDim2.fromOffset
	local tap = spilled6.tbl3.tap
	local n92

	if arg2 then
		n92 = 18
	else
		n92 = 22
	end

	local num4 = tap(n92)
	local tap2 = spilled6.tbl3.tap
	local n93

	if arg2 then
		n93 = 18
	else
		n93 = 22
	end

	label5.Size = udim23(num4, tap2(n93))
	local udim24 = UDim2.new
	local n94

	if arg2 then
		n94 = -6
	else
		n94 = -8
	end

	local udim = 1
	local n95 = 0.5
	label5.Position = udim24(udim, n94, n95, 0)
	label5.BackgroundColor3 = spilled6.theme.btn
	label5.BorderSizePixel = 0
	label5.Text = "×"
	label5.TextColor3 = spilled6.theme.text
	label5.TextSize = 17
	label5.FontFace = spilled4.font
	label5.AutoButtonColor = false
	local TextButton5 = spilled6.fn("TextButton", label5, Frame18)
	spilled6.fn3(TextButton5, UDim.new(1, 0))
	spilled4.fn4(TextButton5)
	local mouseEnter = TextButton5.MouseEnter
	local connect4 = mouseEnter.Connect

	local function fn72()
		spilled6.tbl3.fade(TextButton5, 0.15, { BackgroundColor3 = Color3.new(0.88627451658248901, 0.28235295414924622, 0.32156863808631897) })
	end

	connect4(mouseEnter, fn72)
	local mouseLeave = TextButton5.MouseLeave
	local connect5 = mouseLeave.Connect

	local function fn73()
		local fade = spilled6.tbl3.fade
		fade(TextButton5, 0.2, { BackgroundColor3 = spilled6.theme.btn })
	end

	connect5(mouseLeave, fn73)
	local gui6 = { Name = "List" }
	local udim25 = UDim2.new
	local n96

	if arg2 then
		n96 = -16
	else
		n96 = -20
	end

	gui6.Size = udim25(1, n96, 0, 0)
	gui6.AutomaticSize = Enum.AutomaticSize.Y
	local fn74 = UDim2.fromOffset
	local n97

	if arg2 then
		n97 = 8
	else
		n97 = 10
	end

	local n98 = n + 2
	gui6.Position = fn74(n97, n98)
	gui6.BackgroundTransparency = 1
	local udim3

	if not (n98 < n94) then
		fn74 = spilled6.fn("Frame", gui6, Frame16)
		n95 = {}
		udim = UDim.new

		if arg2 then
			udim3 = udim(0, 3)
		else
			udim3 = udim(0, 5)
		end
	else
		udim3 = udim(0, 3)
	end

	n95.Padding = udim3
	n95.SortOrder = Enum.SortOrder.LayoutOrder
	spilled6.fn("UIListLayout", n95, fn74)
	local udim4 = UDim.new
	local udim5

	if arg2 then
		udim5 = udim4(0, 6)
	else
		udim5 = udim4(0, 10)
	end

	spilled6.fn("UIPadding", { PaddingBottom = udim5 }, fn74)
	return Frame16, fn74, TextButton5, Frame18
end

spilled4.fn70 = function(arg, arg2)
	return spilled6.fn("Frame", {
		Size = UDim2.new(1, 0, 0, arg2 or 34),
		LayoutOrder = spilled4.fn5(),
		BackgroundColor3 = spilled6.theme.row,
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
	}, arg)
end

function spilled.fn72_22(arg, arg2, arg3)
	return spilled6.fn("TextLabel", {
		Size = UDim2.new(1, -24, 1, 0),
		Position = UDim2.new(0, 12, 0, 0),
		BackgroundTransparency = 1,
		Text = arg2,
		TextColor3 = spilled6.theme.text,
		TextSize = arg3 or 15,
		FontFace = spilled4.font3,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, arg)
end

function spilled.fn73_23(gui5, arg)
	local gui6 = arg or gui5
	local tbl18 = spilled6.tbl3
	if tbl18.mobile then
		return
	end

	gui5.MouseEnter:Connect(function()
		spilled6.tbl3.fade(gui6, 0.15, { BackgroundTransparency = 0 })
	end)

	gui5.MouseLeave:Connect(function()
		spilled6.tbl3.fade(gui6, 0.2, { BackgroundTransparency = 0.35 })
	end)
end

function spilled.fn74_24(arg, arg2)
	spilled4.fn2(arg, "BackgroundColor3", arg2, spilled6.theme.row)
end

local util = {
	button = function(arg, panel, callback3, arg2)
		local v76 = spilled4.fn70(arg, arg2)
		spilled6.fn3(v76, UDim.new(0, 10))

		local TextButton5 = spilled6.fn("TextButton", {
			Name = "Row",
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = panel,
			TextColor3 = spilled6.theme.text,
			TextSize = 15,
			FontFace = spilled4.font,
			AutoButtonColor = false,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, v76)

		spilled.fn73_23(TextButton5, v76)

		TextButton5.MouseButton1Click:Connect(function()
			callback3(TextButton5, v76)
		end)

		if arg2 then
			return TextButton5, v76
		end

		spilled4.fn8(TextButton5, TextButton5, panel, function()
			spilled6.tbl3.toast(spilled6.tbl3.names["panel:" .. panel] or panel, true, "Activated")
			callback3(TextButton5, v76)
		end, "panel:" .. panel)

		return TextButton5, v76
	end,
	info = function(arg, arg2)
		local v76 = spilled4.fn70(arg, 30)
		spilled6.fn3(v76, UDim.new(0, 10))
		return spilled.fn72_22(v76, arg2, 14)
	end,
	toggle = function(arg, panel, on, callback3, arg2)
		local str2 = "on:" .. on
		local v76 = spilled4.fn70(arg, arg2)
		spilled6.fn3(v76, UDim.new(0, 10))
		local v77 = spilled.fn72_22(v76, panel)
		v77.Size = UDim2.new(1, -74, 1, 0)
		local switch = spilled6.tbl3.switch(v76)

		local TextButton5 = spilled6.fn("TextButton", {
			Name = "Row",
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 4,
		}, v76)

		spilled.fn73_23(TextButton5, v76)

		local tbl18 = {
			paint = (function(get) return function() switch ( get ( str2 ,false),true);end end)(spilled6.tbl2.get),
		}

		spilled6.tbl3.rows[#spilled6.tbl3.rows + 1] = tbl18
		tbl18.paint()

		local function fn75(arg3)
			if spilled6.tbl2.get(str2, false) ~= arg3 then
				spilled6.tbl2.set(str2, arg3)
				switch(arg3)
				task.spawn(callback3, arg3)
				return
			end
		end

		TextButton5.MouseButton1Click:Connect(function()
			fn75(not spilled6.tbl2.get(str2, false))
		end)

		if not arg2 then
			spilled4.fn8(TextButton5, v77, panel, function()
				local flag6 = not spilled6.tbl2.get(str2, false)
				fn75(flag6)
				spilled6.tbl3.toast(panel, flag6)
			end, "panel:" .. panel)
		end

		if spilled6.tbl2.get(str2, false) then
			task.spawn(callback3, true)
			return fn75, v76
		end
		return fn75, v76
	end,
	slider = function(arg, arg2, value, arg3, arg4, arg5, callback3)
		local str2 = "value:" .. value

		spilled3.fn9(arg, arg2, arg3, arg4, function()
			return spilled6.tbl2.get(str2, arg5)
		end, function(arg6)
			spilled6.tbl2.set(str2, arg6)
			task.spawn(callback3, arg6)
		end)

		table.remove(spilled6.tbl3.found)
		task.spawn(callback3, spilled6.tbl2.get(str2, arg5))
	end,
	box = function(arg, arg2, value, num3, num4, arg3, callback3, arg4)
		local str2 = "value:" .. value
		local v76 = spilled4.fn70(arg, arg4)
		spilled6.fn3(v76, UDim.new(0, 10))
		spilled.fn72_22(v76, arg2)

		local TextBox = spilled6.fn("TextBox", {
			Name = "Box",
			Size = UDim2.new(0, 58, 0, 22),
			Position = UDim2.new(1, -66, 0.5, -11),
			BackgroundColor3 = Color3.new(0.035294119268655777, 0.039215687662363052, 0.050980392843484879),
			BorderSizePixel = 0,
			TextColor3 = spilled6.theme.text,
			TextSize = 15,
			FontFace = spilled4.font,
			ClearTextOnFocus = false,
		}, v76)

		spilled6.fn3(TextBox, UDim.new(0, 6))
		local n = spilled6.tbl2.get(str2, arg3)
		TextBox.Text = tostring(n)
		task.spawn(callback3, n)
		local focusLost = TextBox.FocusLost
		local connect4 = focusLost.Connect

		connect4(focusLost, function()
			local num5 = tonumber(TextBox.Text)

			if num5 and num5 == num5 then
				n = math.clamp(num5, num3, num4)
				spilled6.tbl2.set(str2, n)
				task.spawn(callback3, n)
			end

			TextBox.Text = tostring(n)
		end)
	end,
}

local list6 = {}

util.dots = function(arg, arg2, callback3, arg3)
	local label4 = { Name = "Dots", AnchorPoint = Vector2.new(0.5, 0.5) }
	local udim22 = UDim2.fromOffset
	local n

	if spilled6.tbl3.mobile then
		n = 38
	else
		n = 22
	end

	local n90

	if spilled6.tbl3.mobile then
		n90 = 34
	else
		n90 = 24
	end

	label4.Size = udim22(n, n90)
	label4.Position = (arg3 or UDim2.new(1, -82, 0.5, -12)) + UDim2.new(0, 11, 0, 12)
	label4.BackgroundTransparency = 1
	label4.Text = ""
	label4.AutoButtonColor = false
	label4.ZIndex = 8
	local TextButton5 = spilled6.fn("TextButton", label4, arg)

	for i = -1, 1 do
		spilled6.fn3(spilled6.fn("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.new(0, 3, 0, 3),
			Position = UDim2.new(0.5, 0, 0.5, i * 5),
			BackgroundColor3 = spilled6.theme.white,
			BorderSizePixel = 0,
			ZIndex = 9,
		}, TextButton5), UDim.new(1, 0))
	end

	spilled6.tbl3.bounce(TextButton5, 1.25)
	local gui5, v76, gui6 = spilled.fn71_21(arg2, 192, UDim2.new(), true)
	gui5.ZIndex = 20
	list6[#list6 + 1] = gui5
	local mouseButton1Click = gui6.MouseButton1Click
	local connect4 = mouseButton1Click.Connect

	connect4(mouseButton1Click, function()
		spilled6.tbl3.pop(gui5, false)
	end)

	spilled4.fn6(gui5.Bar, gui5)
	local util2

	util2 = {
		Toggle = function(arg4, arg5, arg6)
			util.toggle(v76, arg5, arg4, arg6, 28)
		end,
		Slider = function(arg4, arg5, arg6, arg7, arg8, arg9)
			util.slider(v76, arg5, arg4, arg6, arg7, arg8, arg9)
		end,
		Box = function(arg4, arg5, arg6, arg7, arg8, arg9)
			util.box(v76, arg5, arg4, arg6, arg7, arg8, arg9, 28)
		end,
		Button = function(arg4, arg5, arg6)
			return (util.button(v76, arg4, arg5, arg6 or 28))
		end,
		Info = function(arg4)
			return util.info(v76, arg4)
		end,
		Pick = function(arg4, list7, callback4, callback5)
			util2.Button(arg4 .. ": " .. callback4(), function(label5)
				callback5(list7[(table.find(list7, callback4()) or 0) % #list7 + 1])
				label5.Text = arg4 .. ": " .. callback4()
			end)
		end,
	}

	util2.Custom = function(arg4)
		return spilled4.fn70(v76, arg4)
	end

	if n90 ~= -1 then
		util2.Live = function(seconds, callback4)
			local spawn = task.spawn
			local _upv381 = spilled6.tbl
			local _upv382 = gui5
			local function fn75()while  _upv381.alive do if  _upv382.Visible then  callback4 ();end;task.wait( seconds );end;end
			spawn(fn75)

			gui5:GetPropertyChangedSignal("Visible"):Connect(function()
				if gui5.Visible then
					callback4()
					return
				end
			end)
		end

		callback3(util2)

		n90 = function()
			local visible = gui5.Visible

			for _, gui7 in ipairs(list6) do
				if gui7.Visible then
					spilled6.tbl3.pop(gui7, false)
				end
			end

			if visible then
				return
			end
			local viewportSize = workspace.CurrentCamera.ViewportSize
			local n91 = TextButton5.AbsolutePosition - spilled4.panels.gui.AbsolutePosition
			gui5.Position = UDim2.fromOffset(math.clamp(n91.X + 30, 0, math.max(viewportSize.X - 230 * spilled6.tbl3.size, 0)), math.clamp(n91.Y - 30, 0, math.max(viewportSize.Y - 300 * spilled6.tbl3.size, 0)))
			spilled6.tbl3.pop(gui5, true)
		end
	end

	TextButton5.MouseButton1Click:Connect(n90)
	return TextButton5, n90
end

local setOpen = spilled6.tbl3.setOpen

spilled6.tbl3.setOpen = function(arg)
	if not arg then
		for _, gui5 in ipairs(list6) do
			gui5.Visible = false
		end
	end

	setOpen(arg)
end

spilled4.panels.frames = {}
spilled4.panels.isOpen = (function(arg) return function(F)local N= arg .get("open:"..F,false);return N==true;end end)(spilled6.tbl2)

spilled4.panels.setOpen = function(open, arg)
	spilled6.tbl3.pop(spilled4.panels.frames[open], arg)
	spilled6.tbl2.set("open:" .. open, arg)
	spilled6.tbl3.refresh()
end

function spilled.fn75_25(open, arg, arg2, arg3)
	local gui5, v76, gui6 = spilled.fn71_21(open, arg2, arg3)
	spilled4.panels.frames[open] = gui5
	gui5.Visible = spilled6.tbl2.get("open:" .. open, false)
	local mouseButton1Click = gui6.MouseButton1Click
	local connect4 = mouseButton1Click.Connect

	local function fn76()
		spilled4.panels.setOpen(open, false)
	end

	connect4(mouseButton1Click, fn76)
	spilled4.fn6(gui5.Bar, gui5, "funhub:pos:" .. open)
	return gui5, 526170027, v76
end

function spilled.fn76_26(arg, callback3, arg2, callback4)
	local tbl18 = {}

	local function fn77()
		local list7 = {}

		for k in pairs(tbl18) do
			list7[#list7 + 1] = k
		end

		table.sort(list7, function(instance2, instance3)
			return instance2.Name:lower() < instance3.Name:lower()
		end)

		for i, key in ipairs(list7) do
			tbl18[key].LayoutOrder = 1000 + i
		end

		local n = #list7
		callback4(n)
	end

	local function fn78(arg3)
		if arg3 ~= spilled6.localPlayer then
			if tbl18[arg3] then
				return
			end
			tbl18[arg3] = callback3(arg3, arg)
			fn77()
			return
		end
	end

	spilled6.tbl.connect(spilled4.Players.PlayerAdded, fn78)

	spilled6.tbl.connect(spilled4.Players.PlayerRemoving, function(arg3)
		if tbl18[arg3] then
			tbl18[arg3]:Destroy()
			tbl18[arg3] = nil
			fn77()
			return
		end
	end)

	for _, player in ipairs(spilled4.Players:GetPlayers()) do
		fn78(player)
	end

	fn77()
end

local Actions, v76, str2 = spilled.fn75_25("Actions", 218545207, 190, UDim2.new(0.5, 300, 0.5, -200))

util.button(str2, "Rejoin", function()
	spilled6.tbl5.kick("Kicked by FunHub")
end)

spilled7.button = util.button

function spilled.fn77_27()
	local kick = spilled6.tbl5.kick
	kick("Kicked by FunHub")
end

spilled7.button(str2, "Kick Self", spilled.fn77_27)
spilled7.n90 = bit32.band(spilled4.n85, 4294967295)
spilled7.n91 = bit32.band(spilled7.n90, 65535)
spilled7.n92 = bit32.band(spilled7.n91 * 35780 + bit32.lshift(bit32.band(spilled7.n91 * 0 + bit32.rshift(spilled7.n90, 16) * 35780, 65535), 16), 4294967295)
spilled7.n93 = spilled7.n92 % 4294967296 - spilled7.n92 % 4294967296 % 1
util.button(str2, "Ragdoll Self", spilled6.tbl5.ragdollSelf)
local button2 = util.button


while true do
	

	button2(str2, "Instant Reset", function()
		task.spawn(callback2)
	end)

	local button3 = util.button(str2, "Ragdoll Tech", function()
		task.spawn(spilled6.tbl5.runTech)
	end)

	spilled6.tbl5.nameTech = function()
		spilled6.tbl3.names["panel:Ragdoll Tech"] = spilled6.tbl5.techMode
		spilled4.fn7(button3, spilled6.tbl5.techMode, "panel:Ragdoll Tech")
	end

	spilled7.n96 = spilled7.n89 * 13
	spilled6.tbl5.nameTech()
	local Booster, v77, v78 = spilled.fn75_25("Booster", 218545207, 220, UDim2.new(0.5, 300, 0.5, 60))
	spilled7.toggle2__2 = util.toggle
	spilled7.n97 = bit32.bxor(spilled7.n93, 3907036341)
	spilled7.on = spilled4.fn49("on", spilled7.n97)
	spilled7.toggle2__2(v78, "Booster", "Booster", spilled7.on)
	spilled7.box = util.box

	spilled4.fn78 = function(speed)
		spilled4.tbl15.speed = speed
	end

	spilled7.box(v78, "Walk Speed", "Walk Speed", 16, 200, 29.4, spilled4.fn78)
	spilled7.box2 = util.box

	spilled4.fn78 = function(arg)
		spilled4.n80 = arg
	end

	spilled7.box2(v78, "Jump Power", "Jump Power", 20, 150, 50, spilled4.fn78)
	spilled4.fn78 = "morph"
	local tbl18 = { "balloon", "ragdoll", "rocket", "inverse", "tiny", "jail", "jumpscare", spilled4.fn78 }
	local Defense, v79, v80 = spilled.fn75_25("Defense", 218545207, 220, UDim2.new(0.5, -480, 0.5, 170))
	spilled7.toggle3__2 = util.toggle
	spilled4.fn78 = spilled4.gui3
	local autoDefense, v81 = spilled7.toggle3__2(v80, "Auto Defense", "Auto Defense", spilled4.fn78)
	v81.TextLabel.Size = UDim2.new(1, -100, 1, 0)

	util.dots(v81, "Defense Commands", function(arg)
		for i, v82 in ipairs({ "First", "Second" }) do
			arg.Pick(v82, tbl18, function()
				return spilled4.waves[i]
			end, function(arg2)
				spilled4.waves[i] = arg2
				spilled6.tbl2.set("funhub:waves", spilled4.waves)
			end)
		end

		arg.Info("Third: Laser Cape")
	end)

	util.toggle(v80, "Anti Intruder", "Anti Intruder", spilled4.track)
	spilled4.fn78 = "inverse"

	spilled4.toggle = {
		"rocket",
		"ragdoll",
		"balloon",
		spilled4.fn78,
		"nightvision",
		"jail",
		"control",
		"tiny",
		"jumpscare",
		"morph",
	}

	spilled4.fn78 = "morph"
	spilled4.list7 = { "balloon", "tiny", "rocket", "inverse", "ragdoll", "jail", spilled4.fn78, "jumpscare" }
	spilled7.get = spilled6.tbl2.get
	spilled3.n95 = bit32.bxor(spilled7.n96, 3994542045)
	spilled4.gui3 = spilled7.get

	spilled4.gui3 = spilled4.gui3("funhub:semiFull", {
		Semi = { balloon = true, tiny = true, rocket = true, inverse = true },
		Full = {
			balloon = true,
			tiny = true,
			rocket = true,
			inverse = true,
			ragdoll = true,
			jail = true,
			morph = true,
			jumpscare = true,
		},
	})

	local gui5 = spilled4.gui3
	local tbl19 = {}

	local function fn79(player)
		local v82 = tbl19[player]
		local str3

		if v82 then
			if v82.set ~= "Semi" or v82.char ~= player.Character or not (os.clock() - v82.at < 30) then
				str3 = "Semi"
			else
				str3 = "Full"
			end
		else
			str3 = "Semi"
		end

		tbl19[player] = { set = str3, at = os.clock(), char = player.Character }
		local n = 0
		local n98 = 0

		for _, key in ipairs(spilled4.list7) do
			if gui5[str3][key] then
				if spilled6.tbl5.adminReady(key) and spilled.fn38_7(player, key) then
					n += 1
				else
					n98 += 1
				end
			end
		end

		local toast = spilled6.tbl3.toast
		local str4 = str3 .. "  ·  " .. player.DisplayName
		local flag6 = n > 0
		local str5

		if n ~= 0 then
			local str6

			if not (n98 > 0) then
				str6 = ""
			else
				str6 = ", " .. n98 .. " on cooldown"
			end

			str5 = "Sent " .. n .. str6
		else
			str5 = "All on cooldown"
		end

		toast(str4, flag6, str5)
		return str3
	end

	local color3 = Color3.new(0.090196080505847931, 0.10196078568696976, 0.14117647707462311)

	local function fn80(arg, open, arg2, num3, num4, arg3)
		local Frame16 = spilled6.fn("Frame", {
			Name = open,
			Size = UDim2.fromOffset(num3, num4),
			Position = spilled6.tbl3.spot(arg3),
			BackgroundColor3 = Color3.new(0.098039217293262482, 0.098039217293262482, 0.098039217293262482),
			BackgroundTransparency = 0.1,
			BorderSizePixel = 0,
			Active = true,
			ClipsDescendants = true,
			Visible = spilled6.tbl2.get("open:" .. open, false),
		}, spilled4.panels.gui)

		spilled6.fn("UIScale", { Name = "Pop", Scale = spilled6.tbl3.size }, Frame16)
		spilled6.fn3(Frame16, UDim.new(0, 14))
		spilled4.fn4(Frame16)
		spilled.fn69_20(Frame16, num3)

		local Frame17 = spilled6.fn("Frame", {
			Name = "Bar",
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundColor3 = Color3.new(0.027450980618596077, 0.031372550874948502, 0.043137256056070328),
			BorderSizePixel = 0,
		}, Frame16)

		spilled6.fn3(Frame17, UDim.new(0, 14))

		spilled6.fn("TextLabel", {
			Size = UDim2.new(1, -90, 1, 0),
			Position = UDim2.new(0, 10, 0, 0),
			BackgroundTransparency = 1,
			Text = arg2,
			TextColor3 = Color3.new(1, 1, 1),
			TextSize = 15,
			FontFace = spilled4.font,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, Frame17)

		local Frame18 = spilled6.fn("Frame", {
			Name = "Content",
			Size = UDim2.new(1, -12, 1, -36),
			Position = UDim2.new(0, 6, 0, 36),
			BackgroundTransparency = 1,
		}, Frame16)

		local function fn81(text, arg4, num5)
			local label4 = { AnchorPoint = Vector2.new(0.5, 0.5) }
			local udim22 = UDim2.fromOffset
			local n

			if spilled6.tbl3.mobile then
				n = 26
			else
				n = 22
			end

			local udim23

			if spilled6.tbl3.mobile then
				udim23 = udim22(n, 26)
			else
				udim23 = udim22(n, 22)
			end

			label4.Size = udim23
			local udim24 = UDim2.new
			local n98

			if spilled6.tbl3.mobile then
				n98 = num5 * 1.2 + 14
			else
				n98 = num5 + 11
			end

			label4.Position = udim24(1, n98, 0.5, 0)
			label4.BackgroundColor3 = Color3.new(0.043137256056070328, 0.050980392843484879, 0.070588238537311554)
			label4.BorderSizePixel = 0
			label4.Text = text
			label4.TextColor3 = Color3.new(1, 1, 1)
			label4.TextSize = 18
			label4.FontFace = spilled4.font
			label4.AutoButtonColor = false
			local TextButton5 = spilled6.fn("TextButton", label4, Frame17)
			spilled6.fn3(TextButton5, UDim.new(1, 0))
			return TextButton5
		end

		spilled4.panels.frames[open] = Frame16
		local mouseButton1Click = fn81("×", 291776782, -26).MouseButton1Click
		local connect4 = mouseButton1Click.Connect

		local function fn82()
			spilled4.panels.setOpen(open, false)
		end

		connect4(mouseButton1Click, fn82)
		local flag6 = false
		local n = 0

		local function fn83(arg4)
			num4 = arg4 or num4
			local fade = spilled6.tbl3.fade
			local udim22 = UDim2.fromOffset
			local n98

			if flag6 then
				n98 = 30
			else
				n98 = num4
			end

			fade(Frame16, 0.2, { Size = udim22(num3, n98) })
		end

		local label4 = fn81("–", 291776782, -52)
		local mouseButton1Click2 = label4.MouseButton1Click
		local connect5 = mouseButton1Click2.Connect

		local function fn84()
			local n98 = n + 1
			flag6 = not flag6
			n = n98
			local text

			if flag6 then
				text = "+"
			else
				text = "–"
			end

			label4.Text = text

			if not flag6 then
				Frame18.Visible = true
			end

			fn83()
			local n99 = n

			task.delay(0.2, function()
				if n ~= n99 then
					return
				end
				Frame18.Visible = not flag6
			end)
		end

		connect5(mouseButton1Click2, fn84)
		spilled4.fn6(Frame17, Frame16, "funhub:pos:" .. open)
		return Frame16, Frame18, fn83
	end

	local function fn81(arg, num3, arg2, num4)
		local ScrollingFrame = spilled6.fn("ScrollingFrame", {
			Name = "List",
			Size = arg2,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = spilled6.theme.slate,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
		}, arg)

		spilled6.fn("UIListLayout", { Padding = UDim.new(0, num4), SortOrder = Enum.SortOrder.LayoutOrder }, ScrollingFrame)
		return ScrollingFrame, (bit32.bxor(num3, 353988120))
	end

	spilled4.gui3 = spilled7.n93
	spilled4.gui3 //= 2
	spilled7.gui6 = spilled4.gui3
	spilled4.gui3 = 211321781
	spilled4.fn78 = UDim2.new(0.5, 190, 0.5, -200)
	local adminSpammer, v82 = fn80(211321781, "Admin Spammer", "Fun Admin Spammer", 300, 320, spilled4.fn78)
	spilled7.dots = util.dots
	spilled7.bar = adminSpammer.Bar

	local function fn82(arg)
		local gui7 = arg.Custom(18)
		gui7.BackgroundTransparency = 1
		spilled.fn72_22(gui7, "Command", 12).TextColor3 = spilled6.theme.mute

		for i, v83 in ipairs({ "Semi", "Full" }) do
			local label4 = { Size = UDim2.new(0, 44, 0, 18) }
			local udim22 = UDim2.new
			local n

			if i == 1 then
				n = -92
			else
				n = -46
			end

			label4.Position = udim22(1, n, 0, 0)
			label4.BackgroundTransparency = 1
			label4.Text = v83
			local color4

			if i == 1 then
				color4 = Color3.new(1, 0.75294119119644165, 0.26274511218070984)
			else
				color4 = Color3.new(0.78431373834609985, 0.37254902720451355, 0.37254902720451355)
			end

			label4.TextColor3 = color4
			label4.TextSize = 12
			label4.FontFace = spilled4.font
			spilled6.fn("TextLabel", label4, gui7)
		end

		for _, key in ipairs(spilled4.list7) do
			local gui8 = arg.Custom(22)
			gui8.BackgroundTransparency = 1
			spilled.fn72_22(gui8, key, 14)

			for i, key2 in ipairs({ "Semi", "Full" }) do
				local label4 = { Name = key2, Size = UDim2.new(0, 18, 0, 18) }
				local udim22 = UDim2.new
				local n

				if i == 1 then
					n = -79
				else
					n = -33
				end

				label4.Position = udim22(1, n, 0.5, -9)
				label4.BorderSizePixel = 0
				label4.TextColor3 = Color3.new(1, 1, 1)
				label4.TextSize = 12
				label4.FontFace = spilled4.font
				label4.AutoButtonColor = false
				local TextButton5 = spilled6.fn("TextButton", label4, gui8)
				spilled6.fn3(TextButton5, UDim.new(0, 5))

				local function fn83()
					local text, color4

					if gui5[key2][key] then
						text = "✓"
						color4 = Color3.new(0.15686275064945221, 0.62745100259780884, 0.15686275064945221)
					else
						text = "X"
						color4 = Color3.new(0.62745100259780884, 0.15686275064945221, 0.15686275064945221)
					end

					TextButton5.Text = text
					TextButton5.BackgroundColor3 = color4
				end

				local mouseButton1Click = TextButton5.MouseButton1Click
				local connect4 = mouseButton1Click.Connect

				connect4(mouseButton1Click, function()
					gui5[key2][key] = not gui5[key2][key]
					spilled6.tbl2.set("funhub:semiFull", gui5)
					fn83()
				end)

				fn83()
			end
		end
	end

	spilled4.fn78 = UDim2.new(1, -78, 0.5, -12)
	spilled7.dots(spilled7.bar, "Spammer Sets", fn82, spilled4.fn78)
	local v83 = fn81(v82, 16613976, UDim2.new(1, 0, 1, -42), 4)

	local TextLabel2 = spilled6.fn("TextLabel", {
		Size = UDim2.new(1, 0, 0, 30),
		BackgroundTransparency = 1,
		Text = "No targets found",
		TextColor3 = Color3.new(0.70588237047195435, 0.70588237047195435, 0.70588237047195435),
		TextSize = 15,
		FontFace = spilled4.font3,
	}, v83)

	
	local color4 = Color3.new(0.15686275064945221, 0.62745100259780884, 0.27450981736183167)
	local color5 = Color3.new(0.078431375324726105, 0.078431375324726105, 0.078431375324726105)
	spilled4.fn78 = 251044176

	spilled.fn76_26(v83, function(player)
		local TextButton5 = spilled6.fn("TextButton", {
			Name = "Row",
			Size = UDim2.new(1, -6, 0, 44),
			BackgroundColor3 = Color3.new(0.078431375324726105, 0.078431375324726105, 0.078431375324726105),
			BackgroundTransparency = 0.1,
			BorderSizePixel = 0,
			Text = "",
			AutoButtonColor = false,
		}, v83)

		spilled6.fn3(TextButton5, UDim.new(0, 8))

		local UIStroke3 = spilled6.fn("UIStroke", {
			Color = spilled6.theme.slate,
			Thickness = 1.5,
			Transparency = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, TextButton5)

		spilled6.fn("ImageLabel", {
			Size = UDim2.new(0, 32, 0, 32),
			Position = UDim2.new(0, 6, 0.5, -16),
			BackgroundTransparency = 1,
			Image = "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=100&h=100",
		}, TextButton5)

		spilled6.fn("TextLabel", {
			Size = UDim2.new(1, -50, 0, 20),
			Position = UDim2.new(0, 44, 0, 4),
			BackgroundTransparency = 1,
			Text = player.DisplayName,
			TextColor3 = Color3.new(1, 1, 1),
			TextSize = 16,
			FontFace = spilled4.font,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, TextButton5)

		spilled6.fn("TextLabel", {
			Size = UDim2.new(1, -50, 0, 16),
			Position = UDim2.new(0, 44, 0, 22),
			BackgroundTransparency = 1,
			Text = "(@" .. player.Name .. ")",
			TextColor3 = Color3.new(0.62745100259780884, 0.62745100259780884, 0.62745100259780884),
			TextSize = 14,
			FontFace = spilled4.font3,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, TextButton5)

		local mouseEnter = TextButton5.MouseEnter
		local connect4 = mouseEnter.Connect

		connect4(mouseEnter, function()
			if spilled4.v84 ~= UIStroke3 then
				if spilled6.tbl3.mobile then
					return
				end
				UIStroke3.Transparency = 0.5
				return
			end
		end)

		local mouseLeave = TextButton5.MouseLeave
		local connect5 = mouseLeave.Connect

		connect5(mouseLeave, function()
			if spilled4.v84 ~= UIStroke3 then
				UIStroke3.Transparency = 1
				return
			end
		end)

		local mouseButton1Click = TextButton5.MouseButton1Click
		local connect6 = mouseButton1Click.Connect

		connect6(mouseButton1Click, function()
			if spilled4.v84 then
				spilled4.v84.Transparency = 1
			end

			spilled4.v84 = UIStroke3
			UIStroke3.Transparency = 0
			local fade = spilled6.tbl3.fade
			local gui7 = {}
			local color6

			if fn79(player) ~= "Semi" then
				color6 = Color3.new(0.86274510622024536, 0.31372550129890442, 0.31372550129890442)
			else
				color6 = Color3.new(0.15686275064945221, 0.62745100259780884, 0.27450981736183167)

				if not color4 then
					color6 = Color3.new(0.86274510622024536, 0.31372550129890442, 0.31372550129890442)
					gui7.BackgroundColor3 = color6
					fade(TextButton5, 0.1, gui7)

					task.delay(0.18, function()
						spilled6.tbl3.fade(TextButton5, 0.15, { BackgroundColor3 = color5 })
					end)

					return
				end
			end

			gui7.BackgroundColor3 = color6
			fade(TextButton5, 0.1, gui7)

			task.delay(0.18, function()
				spilled6.tbl3.fade(TextButton5, 0.15, { BackgroundColor3 = color5 })
			end)
		end)

		return TextButton5
	end, spilled4.fn78, function(num3)
		TextLabel2.Visible = num3 == 0
	end)

	spilled4.n94 = bit32.bxor(spilled3.n95, 4294967295)

	spilled4.gui4 = {
		Name = "Spam",
		Size = UDim2.new(1, 0, 0, 33),
		Position = UDim2.new(0, 0, 1, -38),
		BackgroundColor3 = color3,
		BorderSizePixel = 0,
		Text = "Spam Closest",
		TextColor3 = Color3.new(0.82352942228317261, 0.88235294818878174, 1),
		TextSize = 18,
		FontFace = spilled4.font,
	}

	
	
	spilled4.gui4.AutoButtonColor = false
	spilled4.fn78 = v82
	local TextButton5 = spilled6.fn("TextButton", spilled4.gui4, spilled4.fn78)
	spilled6.fn3(TextButton5, UDim.new(0, 10))
	spilled7.mouseEnter = TextButton5.MouseEnter
	spilled7.mouseEnter2 = spilled7.mouseEnter
	spilled4.gui3 = spilled7.mouseEnter.Connect

	local function fn83()
		local fade = spilled6.tbl3.fade
		fade(TextButton5, 0.15, { BackgroundColor3 = spilled6.theme.btn })
	end

	spilled4.gui3(spilled7.mouseEnter2, fn83)
	spilled7.mouseLeave = TextButton5.MouseLeave
	spilled4.gui3 = spilled7.mouseLeave.Connect

	spilled4.gui3(spilled7.mouseLeave, function()
		spilled6.tbl3.fade(TextButton5, 0.2, { BackgroundColor3 = color3 })
	end)

	local function fn84()
		local v86 = fn46()

		if v86 then
			local fade = spilled6.tbl3.fade
			local gui8 = {}
			local color6

			if fn79(v86) ~= "Semi" then
				color6 = Color3.new(0.86274510622024536, 0.31372550129890442, 0.31372550129890442)
			else
				color6 = Color3.new(0.15686275064945221, 0.62745100259780884, 0.27450981736183167)

				if not color4 then
					color6 = Color3.new(0.86274510622024536, 0.31372550129890442, 0.31372550129890442)
					gui8.BackgroundColor3 = color6
					fade(TextButton5, 0.08, gui8)

					task.delay(0.15, function()
						spilled6.tbl3.fade(TextButton5, 0.15, { BackgroundColor3 = color3 })
					end)

					return
				end
			end

			gui8.BackgroundColor3 = color6
			fade(TextButton5, 0.08, gui8)

			task.delay(0.15, function()
				spilled6.tbl3.fade(TextButton5, 0.15, { BackgroundColor3 = color3 })
			end)

			return
		end

		spilled6.tbl3.toast("Spam Closest", false, "Nobody near you")
	end

	spilled7.mouseButton1Click = TextButton5.MouseButton1Click
	spilled4.gui3 = spilled7.mouseButton1Click.Connect
	spilled4.gui3(spilled7.mouseButton1Click, fn84)
	spilled4.fn78 = TextButton5
	spilled4.fn8(TextButton5, spilled4.fn78, "Spam Closest", fn84, "panel:Spam Closest")
	spilled4.fn78 = { "tiny", "🤏" }

	local list8 = {
		spilled4.fn78,
		{ "jail", "🔒" },
		{ "rocket", "🚀" },
		{ "ragdoll", "🤸‍♂️" },
		{ "balloon", "🎈" },
	}

	spilled4.gui3 = 211321781
	spilled4.fn78 = fn80
	
	spilled4.fn78, spilled3.v86, spilled3.fn85 = spilled4.fn78(211321781, "Quick Admin", "Admin Panel", 420, 81, UDim2.new(0.5, -180, 0.5, 210))
	spilled4.gui3 = spilled7.gui6
	spilled4.gui3 //= 64
	spilled3.gui7 = spilled4.gui3

	local function fn86(player, arg)
		local Frame16 = spilled6.fn("Frame", { Size = UDim2.new(1, -4, 0, 32), BackgroundTransparency = 1 }, arg)

		spilled6.fn3(spilled6.fn("ImageLabel", {
			Name = "Face",
			Size = UDim2.new(0, 28, 0, 28),
			Position = UDim2.new(0, 2, 0.5, -14),
			BackgroundColor3 = color3,
			BorderSizePixel = 0,
			Image = "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=100&h=100",
		}, Frame16), UDim.new(1, 0))

		spilled6.fn("TextLabel", {
			Size = UDim2.new(1, -224, 1, 0),
			Position = UDim2.new(0, 38, 0, 0),
			BackgroundTransparency = 1,
			Text = player.DisplayName .. " (@" .. player.Name .. ")",
			TextColor3 = Color3.new(0.86274510622024536, 0.86274510622024536, 0.86274510622024536),
			TextSize = 15,
			FontFace = spilled4.font3,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, Frame16)

		for i, v87 in ipairs(list8) do
			local TextButton6 = spilled6.fn("TextButton", {
				Name = "Command",
				Size = UDim2.new(0, 30, 0, 30),
				Position = UDim2.new(1, (i - 6) * 36 + 4, 0.5, -15),
				BackgroundColor3 = color3,
				BorderSizePixel = 0,
				Text = v87[2],
				TextSize = 16,
				AutoButtonColor = false,
			}, Frame16)

			spilled6.fn3(TextButton6, UDim.new(0, 6))
			spilled6.fn("UIStroke", { Color = spilled6.theme.slate, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0.3 }, TextButton6)
			local mouseButton1Click2 = TextButton6.MouseButton1Click
			local connect4 = mouseButton1Click2.Connect

			connect4(mouseButton1Click2, function()
				spilled.fn38_7(player, v87[1])
			end)
		end

		return Frame16
	end

	spilled7.n99 = bit32.bxor(spilled4.n85, 3224474728)

	spilled.fn76_26(fn81(spilled3.v86, 16613976, UDim2.new(1, 0, 1, -6), 5), fn86, 251044176, function(num3)
		spilled3.fn85(44 + math.clamp(num3, 1, 6) * 37)
	end)

	
	spilled4.gui3 = 211321781
	spilled4.fn78 = UDim2.new(0.5, -700, 0.5, -200)
	
	spilled3.commandCooldowns, spilled4.v87 = fn80(211321781, "Command Cooldowns", "Command Cooldowns", 220, 278, spilled4.fn78)
	spilled4.gui3 = Enum.SortOrder
	spilled4.gui3 = spilled4.gui3.LayoutOrder
	spilled6.fn("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = spilled4.gui3 }, spilled4.v87)
	spilled4.tbl20 = {}
	
	spilled4.gui3, spilled3.v88, spilled3.v89 = ipairs(spilled4.toggle)

	for k, v90 in spilled4.gui3, spilled3.v88, spilled3.v89 do
		local Frame16 = spilled6.fn("Frame", {
			Size = UDim2.new(1, 0, 0, 20),
			LayoutOrder = k,
			BackgroundTransparency = 1,
		}, spilled4.v87)

		local function fn87(arg, arg2, arg3, arg4, arg5, textXAlignment)
			local label4 = {
				Size = arg,
				Position = arg2,
				BackgroundTransparency = 1,
				Text = arg4,
				TextColor3 = arg5,
				TextSize = 17,
			}

			label4.FontFace = spilled4.font
			label4.TextXAlignment = textXAlignment
			return spilled6.fn("TextLabel", label4, Frame16)
		end

		spilled7.left2 = Enum.TextXAlignment.Left
		spilled4.fn78 = fn87
		spilled4.fn78(UDim2.new(1, -80, 1, 0), UDim2.new(0, 12, 0, 0), 251526583, v90, Color3.new(0.98039215803146362, 0.98039215803146362, 0.98039215803146362), spilled7.left2)
		spilled7.right = Enum.TextXAlignment.Right
		spilled4.fn78 = fn87
		spilled4.fn78 = spilled4.fn78(UDim2.new(0, 70, 1, 0), UDim2.new(1, -80, 0, 0), 251526583, "READY", Color3.new(0, 0.78431373834609985, 0), spilled7.right)
		spilled4.tbl20[v90] = spilled4.fn78
	end

	spilled7.spawn = task.spawn
	spilled7.callback3 = (function(arg, gui8, callback3, arg2, callback4) return function()while  arg .alive do local F,L= gui8 .Visible and  callback3 (),pairs;local N=F and  arg2  or{};for e,Q in L(N)do local L=F.Content.ScrollingFrame:FindFirstChild(e);e=L and(L:FindFirstChild("Timer"));L=e and e.Visible;local F,N=(L and e.Text or""):match("(%d+):(%d+)");Q.Text=(if L then not L else"READY")or F and F*60+N.."s"or e.Text;Q.TextColor3=L and  callback4 (255,90,90)or  callback4 (0,200,0);end;task.wait(0.25);end;end end)(spilled6.tbl, spilled3.commandCooldowns, fn37, spilled4.tbl20, spilled4.color)
	spilled7.spawn(spilled7.callback3)
	local n100 = 376669233

	local function fn87(num3)
		local n101 = bit32.band(1167990891, num3)

		local tbl21 = {
			["Headless Horseman"] = 1,
			["Strawberry Elephant"] = 2,
			Meowl = 3,
			["Skibidi Toilet"] = 4,
			["John Pork"] = 5,
		}

		local n102 = num3 + 1053744979
		local n103 = n102 % 4294967296 - n102 % 4294967296 % 1
		local n104 = n101
		local function fn88(F,L)return string.format("<font color=\"rgb(%d,%d,%d)\">%s</font>",L.R*255,L.G*255,L.B*255,F);end

		local fn89 = (function(value, callback4) return function(L)local s=L:lower();if s:find("rainbow")then local G= table.pack (Color3.fromHSV(os.clock()*0.4%1,0.7,1));return  fn88 (L, (function(L)return  unpack (L,1,L.n);end) (G));end;local G=ipairs;for T,O in G( value )do if s:find(O[1])then local e,G=O[2],O[3];T= table.pack ( callback4 (e,G,O[4]));return  fn88 (L, (function(L)return  unpack (L,1,L.n);end) (T));end;end;s= table.pack ( callback4 (255,200,80));return  fn88 (L, (function(L)return  unpack (L,1,L.n);end) (s));end end)({
			{ "eclipse", 255, 212, 40 },
			{ "gold", 255, 215, 0 },
			{ "diamond", 100, 185, 255 },
			{ "cyber", 0, 220, 200 },
			{ "phantom", 210, 210, 230 },
			{ "cursed", 230, 60, 60 },
			{ "divine", 255, 240, 100 },
			{ "heaven", 180, 220, 255 },
			{ "galaxy", 170, 80, 255 },
			{ "bloodrot", 210, 50, 50 },
			{ "crystal", 255, 160, 200 },
			{ "lava", 255, 90, 20 },
			{ "candy", 255, 150, 200 },
			{ "ying", 240, 240, 240 },
			{ "pink", 255, 140, 180 },
		}, spilled4.color)

		local n105 = n101 - 4144972787
		local stealPriority, num4, v90 = spilled.fn75_25("Steal Priority", n105 % 4294967296 - n105 % 4294967296 % 1, 226, UDim2.new(0.5, -400, 0.5, -150))
		local F2 = "All"
		local tbl22 = {}
		local n106 = n103 + 3758096384
		local n107 = n106 % 4294967296 - n106 % 4294967296 % 1
		local list9 = {}

		local gui8 = {
			Name = "Tabs",
			Size = UDim2.new(1, 0, 0, 22),
			LayoutOrder = 1,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 0,
			CanvasSize = UDim2.new(),
		}

		gui8.AutomaticCanvasSize = Enum.AutomaticSize.X
		gui8.ScrollingDirection = Enum.ScrollingDirection.X
		local ScrollingFrame = spilled6.fn("ScrollingFrame", gui8, v90)

		spilled6.fn("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 4),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, ScrollingFrame)

		local gui9 = spilled4.fn70(v90, 26)
		local TextBox, gui10

		while true do
			gui9.LayoutOrder = 2
			spilled6.fn3(gui9, UDim.new(0, 10))
			local label4 = {}

			if spilled6.fn then
				label4.Name = "Search"
				label4.Size = UDim2.new(1, -20, 1, 0)
				label4.Position = UDim2.new(0, 10, 0, 0)
				label4.BackgroundTransparency = 1
				label4.Text = ""
				label4.PlaceholderText = "Search pets"
				label4.PlaceholderColor3 = spilled6.theme.mute
				label4.TextColor3 = spilled6.theme.text
				label4.TextSize = 13
				label4.FontFace = spilled4.font3
				label4.TextXAlignment = Enum.TextXAlignment.Left
				n104 = bit32.bxor(n104, num4)
			end

			label4.ClearTextOnFocus = false
			TextBox = spilled6.fn("TextBox", label4, gui9)
			gui10 = {}
			break
		end

		gui10.Name = "Holder"
		gui10.Size = UDim2.new(1, 0, 0, 180)
		gui10.LayoutOrder = 3
		gui10.BackgroundTransparency = 1
		local Frame16 = spilled6.fn("Frame", gui10, v90)
		local n108 = n107 + num4
		local n109 = n108 % 4294967296 - n108 % 4294967296 % 1
		local gui11, num5 = fn81(Frame16, bit32.bxor(num4, 530658803), UDim2.new(1, 0, 1, 0), 4)
		gui11.Name = "Pets"
		local n110 = n109 + num5
		local n111 = n110 % 4294967296 - n110 % 4294967296 % 1

		local TextLabel3 = spilled6.fn("TextLabel", {
			Size = UDim2.new(1, 0, 0, 42),
			BackgroundTransparency = 1,
			Text = "Nothing to steal right now",
			TextColor3 = spilled6.theme.mute,
			TextSize = 13,
			FontFace = spilled4.font3,
			LayoutOrder = -99999,
		}, gui11)

		local _upv331 = TextBox
		local function fn90()local F,s,G= _upv331 .Text:lower(),pairs,false;for L,T in s( tbl22 )do L=(F==""or T.pet.name:lower():find(F,1,true)~=nil)and( F2 =="All"or T.pet.plot.Name== F2 );G,T.tile.Visible=G or L,L;end; TextLabel3 .Visible=not G;end
		TextBox:GetPropertyChangedSignal("Text"):Connect(fn90)
		local _upv332 = spilled4.fn2
		local _upv333 = spilled6.theme
		local _upv334 = spilled4.color
		local _upv335 = spilled6.theme
		local function fn91(F) F2 =F;local L=pairs;for T,O in L( list9 )do  _upv332 (O,"BackgroundColor3",T==F, _upv333.row );O.TextColor3=T==F and  _upv334 (255,255,255)or  _upv335.mute ;end; fn90 ();end
		local _upv336 = spilled6.fn
		local _upv337 = spilled4.font
		local _upv338 = spilled6.fn3
		local function fn92(G,T,O)if not( list9 [G])then local D= _upv336 ("TextButton",{Name="Tab",Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,TextSize=12,FontFace= _upv337 ,AutoButtonColor=false}, ScrollingFrame ); _upv338 (D,UDim.new(1,0)); _upv336 ("UIPadding",{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10)},D);D.MouseButton1Click:Connect(function() fn91 ( F2 ==G and"All"or G);end); list9 [G]=D;end; list9 [G].Text, list9 [G].LayoutOrder=T,O;end
		local _upv339 = spilled4.fn17
		local function fn93()local F,G,T= _upv339 (),{},{All=true};for L,O in ipairs(workspace.Plots:GetChildren())do L=O~=F and O:FindFirstChild("PlotSign");local D=L and(L:FindFirstChild("SurfaceGui"));L=D and(D:FindFirstChildWhichIsA("TextLabel",true));if L then if L.Text~=""then if L.Text~="Empty Base"then G[#G+1]={O.Name,(L.Text:gsub("'s [Bb]ase$",""))};end;end;end;end;table.sort(G,function(L,O)return L[2]<O[2];end); fn92 ("All","All",0);F=ipairs;for L,O in F(G)do T[O[1]]=true; fn92 (O[1],O[2],L);end;F=pairs;for L,N in F( list9 )do if not(T[L])then N:Destroy(); list9 [L]=nil;end;end; fn91 (T[ F2 ]and  F2 or"All");end
		local _upv340 = spilled6.tbl5
		local _upv341 = spilled4.fn12
		local _upv342 = spilled6.fn
		local function fn94(F)local Q,s=F.pet,game:GetService("ReplicatedStorage"):FindFirstChild("Models");local G=s and(s:FindFirstChild("Animals"));s= _upv340.petModel (Q.plot,Q.at)or G and G:FindFirstChild(Q.name);G=s and(s:Clone());if not G then return;end;Q=ipairs;for L,L in Q( _upv341 (G))do if L:IsA("BasePart")then L.Anchored=true;elseif L:IsA("LuaSourceContainer")then L:Destroy();elseif L:IsA("ParticleEmitter")then L:Destroy();elseif L:IsA("Trail")then L:Destroy();elseif L:IsA("Beam")then L:Destroy();elseif L:IsA("AnimationController")then L:Destroy();elseif L:IsA("Humanoid")then L:Destroy();end;end;G:PivotTo(CFrame.new());Q= _upv342 ("Camera",{FieldOfView=40},F.view);G.Parent,F.view.CurrentCamera=F.view,Q;F,s=G:GetBoundingBox();G=math.max(s.Magnitude/2,1)/0.36397023426620234*1.1;Q.CFrame=CFrame.lookAt(F.Position+Vector3.new(G*0.35,s.Y*0.25,G*0.94),F.Position);end
		local _upv343 = spilled4.tbl16
		local _upv344 = spilled6.tbl3
		local _upv345 = spilled6.theme
		local _upv346 = spilled6.theme
		local function fn95(F)local Q=F.pet.sig== _upv343.sig ;if F.on==Q then return;end;F.on=Q;F.mark.Visible=Q;F.name.Size=UDim2.new(1,Q and-76 or-54,0,16); _upv344.fade (F.tile,0.15,{BackgroundColor3=Q and  _upv345.hover or  _upv346.row ,BackgroundTransparency=Q and 0 or 0.35});end
		local _upv347 = spilled4.fn70
		local _upv348 = spilled6.fn3
		local _upv349 = spilled6.fn
		local _upv350 = spilled6.theme
		local _upv351 = spilled4.color
		local _upv352 = spilled6.theme
		local _upv353 = spilled4.font
		local _upv354 = spilled4.fn2
		local _upv355 = spilled6.theme
		local _upv356 = spilled6.tbl3
		local _upv357 = spilled6.tbl3
		local _upv358 = spilled6.tbl3
		local _upv359 = spilled4.tbl16
		local _upv360 = spilled4.tbl16
		local _upv361 = spilled4.tbl16
		local function fn96(k)local w={pet=k};w.tile= _upv347 ( gui11 , 42 );w.tile.Name,w.tile.Size="Pet",UDim2.new(1,-6,0, 42 ); _upv348 (w.tile,UDim.new(0,10));w.view= _upv349 ("ViewportFrame",{Size=UDim2.fromOffset(34,34),Position=UDim2.fromOffset(5,4),BackgroundColor3= _upv350.bg ,BackgroundTransparency=0.4,BorderSizePixel=0,Ambient= _upv351 (255,255,255),LightColor= _upv351 (255,255,255)},w.tile); _upv348 (w.view,UDim.new(0,8));local function L(N,e)local n,c={Size=UDim2.new(1,-54,0,16),Position=UDim2.fromOffset(46,N),BackgroundTransparency=1,Text="",RichText=true,TextColor3= _upv352.text ,TextSize=e,FontFace= _upv353 ,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd},w.tile;return  _upv349 ("TextLabel",n,c);end;w.name,w.info=L(5,13),L(21,11);w.icons= _upv349 ("Frame",{Name="Icons",AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-8,0,23),Size=UDim2.fromOffset(0,12),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1},w.tile); _upv349 ("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,2)},w.icons);w.mark= _upv349 ("TextLabel",{Name="Mark",AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-8,0,5),Size=UDim2.fromOffset(15,15),BorderSizePixel=0,Text="\226\156\147",TextColor3= _upv351 (255,255,255),TextSize=11,FontFace= _upv353 ,Visible=false},w.tile); _upv348 (w.mark,UDim.new(1,0)); _upv354 (w.mark,"BackgroundColor3",true, _upv355.row );L= _upv349 ("TextButton",{Name="Row",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=4},w.tile);local function N()if not _upv356.mobile then  _upv357.fade (w.tile,0.15,{BackgroundTransparency=0});end;end;L.MouseEnter:Connect(N);local function N()local e,Q,s= _upv358.fade ,w.tile,{};s.BackgroundTransparency=w.on and 0 or 0.35;e(Q,0.2,s);end;L.MouseLeave:Connect(N);local function N()if w.pet.sig== _upv359.sig then  _upv360.pick ("","");else  _upv361.pick (w.pet.sig,w.pet.name);end;local e=pairs;for Q,Q in e( tbl22 )do  fn95 (Q);end;end;L.MouseButton1Click:Connect(N); tbl22 [k.sig]=w;return w;end

		local TextButton6 = spilled6.fn("TextButton", {
			Name = "Jump",
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, -3),
			Size = UDim2.new(1, -20, 0, 20),
			BorderSizePixel = 0,
			Text = "",
			TextColor3 = Color3.new(1, 1, 1),
			TextSize = 12,
			FontFace = spilled4.font,
			AutoButtonColor = false,
			Visible = false,
			ZIndex = 5,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, Frame16)

		spilled6.fn3(TextButton6, UDim.new(1, 0))
		spilled4.fn2(TextButton6, "BackgroundColor3", true, spilled6.theme.row)
		local mouseButton1Click2 = TextButton6.MouseButton1Click
		local connect4 = mouseButton1Click2.Connect
		local _upv362 = spilled4.tbl16
		local _upv363 = spilled6.tbl3
		local function fn97()local F= tbl22 [ _upv362.sig ];if F then local L,N= _upv363.fade ,{};N.CanvasPosition=Vector2.new(0,math.max(0,F.tile.AbsolutePosition.Y- gui11 .AbsolutePosition.Y+ gui11 .CanvasPosition.Y-8));L( gui11 ,0.28,N);end;end
		connect4(mouseButton1Click2, fn97)
		local _upv364 = spilled4.v56
		local _upv365 = spilled4.tbl16
		local _upv366 = spilled4.tbl16
		local _upv367 = spilled4.tbl16
		local _upv368 = spilled4.tbl16
		local _upv369 = spilled4.tbl16
		local _upv370 = spilled6.tbl5
		local _upv371 = spilled4.color
		local _upv372 = spilled6.theme
		local _upv373 = spilled6.theme
		local _upv374 = spilled6.theme
		local _upv375 = spilled6.fn
		local function fn98()local F,c= _upv364 (),{}; _upv365.learn (F); _upv366.find (F);table.sort(F,function(L,R)local f,g= _upv367.info [L.sig], _upv368.info [R.sig];return(f and f.value or 0)>(g and g.value or 0);end);local L=ipairs;for R,f in L(F)do local L,g= tbl22 [f.sig]or  fn96 (f), _upv369.info [f.sig];local N,Q,o=g and g.rarity or"",g and g.mutation or"",if g then not g else  _upv370.petModel (f.plot,f.at);Q=if o then tostring(o:GetAttribute("Mutation")or"")else Q;Q=if Q=="None"then""else if Q=="Default"then""else Q;local s,flag6=N=="og",N:find("secret")~=nil;c[f.sig]=true;L.pet=f;local N,E,u,V=L.name,L.name,f.name,s and( _upv371 (255,216,48))or flag6 and( _upv371 (255,255,255));o=V or  _upv372.text ;N.Text=u;E.TextColor3=o;L.info.Text=(g and  fn88 (g.money, _upv371 (130,255,140))or  fn88 ("...", _upv373.mute ))..(Q~=""and  fn88 ("  \194\183  ", _upv374.mute ).. fn89 (Q)or"");u=g and g.traits or{};o=table.concat(u,"|");if o~=L.shown then L.shown=o;for N,N in ipairs(L.icons:GetChildren())do if N:IsA("ImageLabel")then N:Destroy();end;end;E=ipairs;for N,Q in E(u)do if N<=5 then  _upv375 ("ImageLabel",{Size=UDim2.fromOffset(12,12),BackgroundTransparency=1,Image=Q,ScaleType=Enum.ScaleType.Fit},L.icons);end;end;L.info.Size=UDim2.new(1,-54-math.min(#u,5)*14,0,16);end;L.tile.LayoutOrder= tbl21 [f.name]and  tbl21 [f.name]-10000 or(s and 0 or flag6 and 1 or 2)*10000+R; fn95 (L);end;F=pairs;for L,N in F( tbl22 )do if not(c[L])then N.tile:Destroy(); tbl22 [L]=nil;end;end; fn90 ();end
		local _upv376 = spilled6.tbl3
		local _upv377 = spilled4.tbl16
		local _upv378 = spilled6.tbl3
		local _upv379 = spilled4.tbl16
		local function fn99()local F= gui11 .AbsolutePosition.Y;local O,D,K,k=F+ gui11 .AbsoluteSize.Y,pairs,0;for L,w in D( tbl22 )do local N=w.tile.AbsolutePosition.Y;local D=w.tile.Visible and N+ 42 * _upv376.size >F and N<O;w.view.Visible=D;if D then if w.drawn then else if K<5 then local n=K+1;w.drawn=true;pcall( fn94 ,w);K=n;else end;end;else end;if L== _upv377.sig then if w.tile.Visible then D=N+ 42 * _upv378.size <F+4 and"\226\150\178"or N>O-4 and"\226\150\188";k=D or nil;else end;else end;end; TextButton6 .Visible, TextButton6 .Text=k~=nil,(k or"").."  ".. _upv379.name ;end
		local function fn100() fn93 (); fn98 (); fn99 ();end
		local signal2 = stealPriority:GetPropertyChangedSignal("Visible")
		local connect5 = signal2.Connect
		local function fn101()if  stealPriority .Visible then if workspace:FindFirstChild("Plots")then  fn100 ();end;end;end
		connect5(signal2, fn101)
		local spawn2 = task.spawn
		local _upv380 = spilled6.tbl
		local function fn102()local F=0;while  _upv380.alive do if  stealPriority .Visible then if workspace:FindFirstChild("Plots")then if F%80==0 then  fn93 ();end;if F%6==0 then  fn98 ();end; fn99 ();F+=1;else end;else end;task.wait(0.06);end;end
		spawn2(fn102)
		n100 = bit32.bxor(n111, 1324651484)
	end

	fn87(74880174)
	spilled4.n98 = bit32.bxor(spilled7.n99, n100)
	spilled4.tp = spilled6.tbl5.tp
	spilled4.gui3 = spilled.fn75_25
	
	spilled4.gui3, spilled3.v90, spilled4.v85 = spilled4.gui3("Semi TP", 218545207, 200, UDim2.new(0.5, -480, 0.5, -60))
	
	spilled4.warnColor = Color3.new(1, 0.43137255311012268, 0.43137255311012268)
	spilled4.v91 = spilled4.fn70(spilled4.v85, 38)
	spilled6.fn3(spilled4.v91, UDim.new(0, 10))
	spilled4.label4 = spilled.fn72_22(spilled4.v91, "", 17)
	spilled7.center2 = Enum.TextXAlignment.Center
	spilled4.label4.Name = "Slot"
	spilled4.label4.Position = UDim2.new(0, 44, 0, 0)
	spilled4.label4.Size = UDim2.new(1, -88, 1, 0)
	spilled4.label4.TextXAlignment = spilled7.center2
	spilled4.label4.FontFace = spilled4.font2

	local function fn88()
		spilled4.label4.Text = "Slot " .. spilled4.tp.slot
	end

	for i, v92 in ipairs({ "−", "+" }) do
		
		spilled4.label5 = {}
		

		if i == 1 then
			spilled4.name = "Previous"
		else
			spilled4.name = "Next"
		end

		spilled4.label5.Name = spilled4.name
		spilled4.label5.AnchorPoint = Vector2.new(0.5, 0.5)
		spilled7.udim22__2 = UDim2.fromOffset
		spilled3.n = bit32.bxor(spilled4.n98, spilled4.n94)
		

		if spilled6.tbl3.mobile then
			spilled4.n101 = 38
		else
			spilled4.n101 = 32
		end

		spilled4.label5.Size = spilled7.udim22__2(spilled4.n101, 28)
		

		if i == 1 then
			spilled4.udim23 = UDim2.new(0, 22, 0.5, 0)
		else
			spilled4.udim23 = UDim2.new(1, -22, 0.5, 0)
		end

		spilled4.label5.Position = spilled4.udim23
		spilled4.label5.BackgroundColor3 = spilled6.theme.btn
		spilled4.label5.BorderSizePixel = 0
		spilled4.label5.Text = v92
		spilled4.label5.TextColor3 = spilled6.theme.white
		spilled4.label5.TextSize = 19
		spilled4.label5.FontFace = spilled4.font
		spilled4.label5.AutoButtonColor = false
		spilled4.label5.ZIndex = 4
		local TextButton6 = spilled6.fn("TextButton", spilled4.label5, spilled4.v91)
		spilled6.fn3(TextButton6, UDim.new(0, 8))
		spilled4.fn4(TextButton6).Transparency = 0.4

		TextButton6.MouseEnter:Connect(function()
			if spilled6.tbl3.mobile then
				return
			end
			spilled4.fn2(TextButton6, "BackgroundColor3", true)
		end)

		TextButton6.MouseLeave:Connect(function()
			TextButton6.BackgroundColor3 = spilled6.theme.btn
		end)

		TextButton6.MouseButton1Click:Connect(function()
			local tp2 = spilled4.tp
			local n102 = spilled4.tp.slot - 1
			local n103

			if i ~= 1 then
				n103 = 1
			else
				n103 = -1
			end

			tp2.slot = (n102 + n103) % 5 + 1
			spilled6.tbl2.set("funhub:semiSlot", spilled4.tp.slot)
			fn88()
		end)

		spilled4.n98 = bit32.bxor(spilled3.n, 300425250)
	end

	fn88()
	spilled4.button4 = util.button(spilled4.v85, "Steal Now", spilled4.tp.steal)
	spilled3.button5 = util.button(spilled4.v85, "Activate", spilled4.tp.activate)
	
	
	local n = 0

	spilled4.tp.paint = function(text, arg)
		if arg then
			n += 1
			local n101 = n
			local button6 = spilled4.button4
			local textColor3 = spilled4.warnColor
			spilled4.button4.Text = text
			button6.TextColor3 = textColor3

			task.delay(1.5, function()
				if n ~= n101 then
					return
				end
				spilled4.fn7(spilled4.button4, "Steal Now", "panel:Steal Now")
				spilled4.button4.TextColor3 = spilled6.theme.text
			end)
		end

		if spilled4.tp.active then
			if spilled6.tbl3.names["panel:Activate"] ~= "Activated" then
				spilled6.tbl3.names["panel:Activate"] = "Activated"
				spilled4.fn7(spilled3.button5, "Activated", "panel:Activate")
				return
			end

			return
		end
	end

	local function fn91(arg)
		arg.Toggle("Semi TP Auto Activate", "Auto activate", spilled4.tp.auto)
		arg.Toggle("Semi TP Giant Potion", "Giant Potion", spilled4.tp.giant)
		arg.Toggle("Semi TP Ragdoll Tech", "Auto Ragdoll Tech", spilled4.tp.ragdoll)
	end

	spilled7.n93 = bit32.bxor(spilled3.gui7, spilled4.n98)
	util.dots(spilled4.gui3.Bar, "Semi TP Options", fn91, UDim2.new(1, -60, 0.5, -12))
	spilled4.gui3 = spilled6.tbl2.get
	spilled4.gui3 = spilled4.gui3("funhub:kickAt", false)
	local tbl21 = { "Off", "0s", "1s", "2s", "3s", "5s", "10s", "15s", "30s" }
	
	spilled4.myBaseTime, spilled3.v92, spilled3.v93 = spilled.fn75_25("My Base Time", 218545207, 220, UDim2.new(0.5, -110, 0.5, -436))
	spilled3.info = util.info(spilled3.v93, "Base: -")

	util.dots(spilled4.myBaseTime.Bar, "Auto-kick", function(arg)
		arg.Pick("Auto-kick at", tbl21, function()
			if spilled4.gui3 then
				return spilled4.gui3 .. "s"
			end
			return "Off"
		end, function(text)
			spilled4.gui3 = tonumber(text:match("%d+")) or false
			spilled6.tbl2.set("funhub:kickAt", spilled4.gui3)
		end)
	end, UDim2.new(1, -60, 0.5, -12))

	spilled7.spawn2 = task.spawn
	spilled7.callback4 = (function(arg, callback4, gui8, label5, arg2) return function()local F,T;while  arg .alive do local L= callback4 ();local N=L and( gui8 .Visible or  spilled4.gui3 );if N then F=if if F then not F:IsDescendantOf(L)else not F then L:FindFirstChild("RemainingTime",true)else F;local L=F and F.Text:gsub("<[^>]*>","")or"";local F,N=L:match("(%d+):(%d+)");local e=F and F*60+N or tonumber(L:match("%d+")); label5 .Text="Base: "..(L~=""and L or"-");if  spilled4.gui3 then if e then if T then if T> spilled4.gui3 then if e<= spilled4.gui3 then  arg2 .kick("FunHub: your base timer reached ".. spilled4.gui3 .."s");end;end;end;end;end;T=e;else T=nil;end;task.wait(0.1);end;end end)(spilled6.tbl, spilled4.fn17, spilled4.myBaseTime, spilled3.info, spilled6.tbl5)
	spilled7.spawn2(spilled7.callback4)

	spilled.fn76_26 = function(_, open, gui8)
		spilled4.panels.frames[open] = gui8
		gui8.Name = open
		local visible = spilled6.tbl2.get("open:" .. open, false)
		gui8.Visible = visible
		local position
		local v94
		local flag6
		local v95
		local v96
		spilled6.tbl3.kept[#spilled6.tbl3.kept + 1] = gui8

		local function fn92(arg2)
			local inputBegan = arg2.InputBegan
			local connect4 = inputBegan.Connect

			local function fn93(input)
				if input.UserInputType ~= spilled4.mouseButton1 and input.UserInputType ~= spilled4.touch then
					return
				end
				local position2 = gui8.Position
				local absolutePosition2 = gui8.AbsolutePosition
				position = input.Position
				v94 = position2
				flag6 = false
				v95 = absolutePosition2
				v96 = input
			end

			connect4(inputBegan, fn93)
			return
		end

		fn92(gui8)

		for _, child in ipairs(gui8:GetChildren()) do
			if child:IsA("GuiButton") then
				fn92(child)
			end
		end

		local connect4 = spilled6.tbl.connect
		local inputChanged2 = spilled4.UserInputService.InputChanged
		local _upv327 = spilled4.mouseMovement
		local _upv328 = spilled6.tbl3
		local _upv329 = spilled6.tbl3
		local _upv330 = spilled6.tbl3
		local function fn93(F)if  position then if F.UserInputType~= _upv327  then if F~= v96 then return;end;end;else return;end;local N=F.Position- position ;if not  flag6 then if math.abs(N.X)+math.abs(N.Y)<6 then return;end;end; flag6 , _upv328.draggedAt =true,os.clock(); _upv329.nudge ( gui8 , v94 , _upv330.inside ( v95 , gui8 .AbsoluteSize,N.X,N.Y));end
		connect4(inputChanged2, fn93)

		spilled6.tbl.connect(spilled4.UserInputService.InputEnded, function(input)
			if position then
				if input.UserInputType ~= spilled4.mouseButton1 and input ~= v96 then
					return
				end
				position = nil

				if flag6 then
					local position2 = gui8.Position
					spilled6.tbl2.set("funhub:pos:" .. open, { position2.X.Scale, position2.X.Offset, position2.Y.Scale, position2.Y.Offset })
					return
				end

				return
			end
		end)

		local tbl22 = spilled6.tbl2.get("funhub:pos:" .. open, nil)
		if tbl22 then
			gui8.Position = UDim2.new(tbl22[1], tbl22[2], tbl22[3], tbl22[4])
			return
		end
	end

	spilled7.n101 = spilled7.n93 - 4131375304
	spilled4.fn78 = spilled7.n101 % 4294967296 - spilled7.n101 % 4294967296 % 1

	spilled4.fn89 = function()
		return os.clock() - (spilled6.tbl3.draggedAt or 0) < 0.2
	end

	spilled4.fn90 = function(_, arg2, arg3)
		local Frame16 = spilled6.fn("Frame", {
			Size = arg2,
			Position = spilled6.tbl3.spot(arg3),
			BackgroundColor3 = spilled6.theme.bg,
			BackgroundTransparency = 0.08,
			BorderSizePixel = 0,
			Active = true,
		}, spilled4.panels.gui)

		spilled6.fn("UIScale", { Name = "Pop", Scale = spilled6.tbl3.size }, Frame16)
		spilled6.fn3(Frame16, UDim.new(0, 16))
		local v94 = spilled4.fn4(Frame16)
		v94.Thickness = 1.5
		spilled6.tbl3.edges[#spilled6.tbl3.edges + 1] = v94
		return Frame16
	end

	spilled7.n102 = bit32.bxor(spilled7.n93, 517558355)
	spilled4.fn78 = bit32.bxor(spilled4.fn78, spilled7.n102)
	

	spilled4.fn92 = function(arg, _, arg3, arg4, callback5, panel)
		local TextButton6 = spilled6.fn("TextButton", {
			Size = arg4,
			BackgroundColor3 = spilled6.theme.row,
			BorderSizePixel = 0,
			Text = arg3,
			TextColor3 = spilled6.theme.text,
			TextSize = 20,
			FontFace = spilled4.font2,
			AutoButtonColor = false,
		}, arg)

		spilled6.fn3(TextButton6, UDim.new(0, 12))
		spilled4.fn4(TextButton6).Transparency = 0.4
		local mouseEnter3 = TextButton6.MouseEnter
		local connect4 = mouseEnter3.Connect

		connect4(mouseEnter3, function()
			if spilled6.tbl3.mobile then
				return
			end
			spilled4.fn2(TextButton6, "BackgroundColor3", true)
		end)

		local mouseLeave2 = TextButton6.MouseLeave
		local connect5 = mouseLeave2.Connect

		connect5(mouseLeave2, function()
			TextButton6.BackgroundColor3 = spilled6.theme.row
		end)

		local mouseButton1Click2 = TextButton6.MouseButton1Click
		local connect6 = mouseButton1Click2.Connect

		connect6(mouseButton1Click2, function()
			if spilled4.fn89() then
				return
			end
			callback5(TextButton6)
		end)

		if panel then
			TextButton6.TextScaled = true
			TextButton6.TextWrapped = true
			spilled6.fn("UITextSizeConstraint", { MaxTextSize = 20, MinTextSize = 8 }, TextButton6)
			spilled6.fn("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }, TextButton6)

			spilled4.fn8(TextButton6, TextButton6, arg3, function()
				callback5(TextButton6)
			end, "panel:" .. panel)

			return TextButton6
		end

		return TextButton6
	end

	local v94 = spilled4.fn90(38100684, UDim2.new(0, 220, 0, 64), UDim2.new(0.5, -110, 0.5, -330))

	spilled6.fn("UIPadding", {
		PaddingLeft = UDim.new(0, 9),
		PaddingRight = UDim.new(0, 9),
		PaddingTop = UDim.new(0, 9),
		PaddingBottom = UDim.new(0, 9),
	}, v94)

	spilled3.n103 = bit32.bxor(spilled4.n94, 3268686595)

	local UIListLayout2 = spilled6.fn("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, v94)

	for i = 1, 3 do
		local function fn93()
			spilled3.fn59(i)
			spilled6.tbl3.toast("Unlock Floor " .. i, true)
		end

		spilled4.fn92(v94, 535197889, tostring(i), UDim2.new(0, 46, 0, 46), fn93, "Unlock Floor " .. i).LayoutOrder = i
	end

	local label5 = spilled4.fn92(v94, 535197889, "↕", UDim2.new(0, 30, 0, 46), function()
	end)

	label5.LayoutOrder = 4
	label5.TextSize = 16

	local function fn93()
		local unlockTall = spilled6.tbl2.get("funhub:unlockTall", false)
		local fillDirection

		if unlockTall then
			fillDirection = Enum.FillDirection.Vertical or Enum.FillDirection.Horizontal
		else
			fillDirection = Enum.FillDirection.Horizontal
		end

		UIListLayout2.FillDirection = fillDirection
		local udim22

		if unlockTall then
			udim22 = UDim2.new(0, 64, 0, 216)
		else
			udim22 = UDim2.new(0, 220, 0, 64)
		end

		v94.Size = udim22
		local udim23

		if unlockTall then
			udim23 = UDim2.new(0, 46, 0, 30)
		else
			udim23 = UDim2.new(0, 30, 0, 46)
		end

		label5.Size = udim23
		local text

		if unlockTall then
			text = "↔"
		else
			text = "↕"
		end

		label5.Text = text
	end

	label5.MouseButton1Click:Connect(function()
		if spilled4.fn89() then
			return
		end
		spilled6.tbl2.set("funhub:unlockTall", not spilled6.tbl2.get("funhub:unlockTall", false))
		fn93()
	end)

	fn93()
	spilled.fn76_26(252246641, "Unlock Base", v94)
	spilled7.v95 = spilled4.fn90(38100684, UDim2.new(0, 160, 0, 44), UDim2.new(1, -172, 0, 8))

	spilled6.fn("UIPadding", {
		PaddingLeft = UDim.new(0, 5),
		PaddingRight = UDim.new(0, 5),
		PaddingTop = UDim.new(0, 5),
		PaddingBottom = UDim.new(0, 5),
	}, spilled7.v95)

	local function fn94()
		spilled3.fn60()
		spilled6.tbl3.toast("Allow Friends", true)
	end

	spilled4.n85 = bit32.bxor(spilled4.n98, spilled7.n93)
	spilled4.fn92(spilled7.v95, 535197889, "Allow Friends", UDim2.new(1, 0, 1, 0), fn94, "Allow Friends").TextSize = 15
	spilled.fn76_26(252246641, "Allow Friends", spilled7.v95)

	spilled6.tbl3.dots = function(instance2, arg, arg2, arg3)
		local textLabel = instance2:FindFirstChildOfClass("TextLabel")
		textLabel.Size = textLabel.Size + UDim2.new(0, -26, 0, 0)
		return util.dots(instance2.Parent, arg, arg2, arg3)
	end

	spilled6.tbl3.choice = function(arg, arg2, keys, callback5, callback6)
		local Frame16 = spilled6.fn("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, LayoutOrder = spilled4.fn5() }, arg)
		spilled6.fn("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }, Frame16)
		local Frame17 = spilled6.fn("Frame", { Size = UDim2.new(1, -8, 1, 0), BackgroundTransparency = 1 }, Frame16)
		local Frame18 = spilled6.fn("Frame", { Name = "Plate", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 }, Frame17)
		local wash = spilled6.tbl3.wash(Frame18)
		spilled6.tbl3.found[#spilled6.tbl3.found + 1] = { title = arg2, list = arg, row = Frame16, wash = wash }

		local TextLabel3 = spilled6.fn("TextLabel", {
			Size = UDim2.new(1, -20, 1, 0),
			Position = UDim2.new(0, 14, 0, 0),
			BackgroundTransparency = 1,
			Text = callback5(),
			TextColor3 = spilled6.theme.white,
			TextSize = 17,
			FontFace = spilled4.font3,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, Frame18)

		local TextButton6 = spilled6.fn("TextButton", {
			Size = UDim2.new(1, 0, 1, 16),
			Position = UDim2.new(0, 0, 0, -8),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 5,
		}, Frame17)

		TextButton6.MouseEnter:Connect(function()
			if spilled6.tbl3.mobile then
				return
			end
			spilled6.tbl3.fade(wash, 0.15, { BackgroundTransparency = 0.7 })
		end)

		TextButton6.MouseLeave:Connect(function()
			spilled6.tbl3.fade(wash, 0.25, { BackgroundTransparency = 1 })
		end)

		local fn95
		local dots2

		dots2, fn95 = spilled6.tbl3.dots(Frame18, arg2, function(arg3)
			local tbl22 = {}

			local function fn96()
				for k, instance2 in pairs(tbl22) do
					spilled.fn74_24(instance2.Parent, k == callback5())
				end
			end

			for _, key in ipairs(keys) do
				tbl22[key] = arg3.Button(key, function()
					callback6(key)
					TextLabel3.Text = key
					fn96()
					spilled6.tbl3.toast(key, true, "Selected")
					fn95()
				end, 28)
			end

			fn96()
		end, UDim2.new(1, -36, 0.5, -12))

		TextButton6.MouseButton1Click:Connect(fn95)
	end

	local function fn95(arg)
		arg.Slider("Carpet Speed Amount", "Speed", 100, 210, 175, function(arg2)
			spilled4.n81 = arg2
		end)
	end

	spilled7.n89 = bit32.band(spilled3.n103, spilled4.n85)

	spilled4.gui4 = {
		ragdollTech = function(arg)
			arg.Toggle("Ragdoll Tech Uses Tiny", "Also Use Tiny", function(arg2)
				spilled4.flag5 = arg2
			end)
		end,
		brainrotESP = function(arg)
			for _, key in ipairs(spilled3.options) do
				spilled.fn74_24(arg.Button(key, function(instance2)
					local rarities2 = spilled4.rarities
					local v96 = spilled4.rarities[key]
					local flag6 = not v96

					if v96 then
						flag6 = nil
					end

					rarities2[key] = flag6
					spilled6.tbl2.set("funhub:rarities", spilled4.rarities)
					spilled.fn74_24(instance2.Parent, spilled4.rarities[key])
				end, 28).Parent, spilled4.rarities[key])
			end
		end,
		xray = function(arg)
			arg.Slider("X-Ray Amount", "Amount", 0, 100, 50, function(num3)
				spilled3.n5 = num3 / 100
				if spilled4.fn19 then
					spilled4.fn19()
					return
				end
			end)
		end,
		carpet = fn95,
		giant = function(arg)
			arg.Box("Giant Speed Amount", "Speed", 10, 200, 34.5, function(giantSpeed)
				spilled4.tbl15.giantSpeed = giantSpeed
			end)
		end,
	}

	spilled7.color6 = Color3.new(0.17647059261798859, 0.7450980544090271, 0.37254902720451355)
	spilled7.udim22 = UDim2.new
	

	if spilled6.tbl3.mobile then
		spilled4.n104 = 110 / spilled6.tbl3.size
	else
		spilled7.n93 = bit32.bxor(spilled4.n85, 359465430)
		spilled4.n104 = 72
	end

	button2 = spilled4.fn90(38100684, UDim2.new(0, 200, 0, 40), spilled7.udim22(0.5, -100, 0, spilled4.n104))
	
	button2.UICorner.CornerRadius = UDim.new(0, 14)
	spilled.fn69_20(button2, 200)

	local function fn96(arg, arg2, arg3, arg4, arg5)
		return spilled6.fn("TextLabel", {
			Size = arg,
			Position = arg2,
			BackgroundTransparency = 1,
			Text = "",
			TextColor3 = spilled6.theme.white,
			TextSize = arg4,
			FontFace = spilled4.font,
			TextXAlignment = arg5,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 3,
		}, button2)
	end

	spilled3.v96 = fn96(UDim2.new(1, -72, 0, 16), UDim2.new(0, 12, 0, 7), 94226413, 14, Enum.TextXAlignment.Left)
	spilled3.v97 = fn96(UDim2.new(0, 44, 0, 16), UDim2.new(1, -56, 0, 7), 94226413, 13, Enum.TextXAlignment.Right)
	spilled4.track = spilled6.theme.track
	str2 = "Frame"

	spilled7.v98 = spilled6.fn(str2, {
		Size = UDim2.new(1, -24, 0, 6),
		Position = UDim2.new(0, 12, 1, -13),
		BackgroundColor3 = spilled4.track,
		BorderSizePixel = 0,
		ZIndex = 2,
	}, button2)

	spilled6.fn3(spilled7.v98, UDim.new(1, 0))

	

	local Frame16 = spilled6.fn("Frame", {
		Name = "Fill",
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundColor3 = spilled6.theme.slate,
		BorderSizePixel = 0,
		ZIndex = 3,
	}, spilled7.v98)

	spilled6.fn3(Frame16, UDim.new(1, 0))
	spilled6.tbl3.shade(Frame16, Color3.new(0.66666668653488159, 0.7137255072593689, 0.86274510622024536))

	spilled6.fn("TextButton", {
		Name = "Grab",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 5,
	}, button2)

	spilled.fn76_26(252246641, "Autograb Progress", button2)
	button2.Visible = false
	spilled6.tbl5.grabUI = (function(gui8, arg, arg2, label6, label7, callback5) return function(F,O,D,D) gui8 .Visible=F~=nil;if not F then return;end;local L=O>=1;local K=L and  arg  or O>0 and  arg2 .white; label6 .Text, label6 .TextColor3=F,K or  arg2 .mute;F=D and string.format("%.1fs",D)or O>0 and math.floor(O*100).."%"; label7 .Text=F or""; label7 .TextColor3=L and  arg  or  arg2 .mute; Frame16 .Size=UDim2.fromScale(O,1);if  Frame16 :GetAttribute("Taking")~=L then  Frame16 :SetAttribute("Taking",L); callback5 ( Frame16 ,"BackgroundColor3",not L, arg );end;end end)(button2, spilled7.color6, spilled6.theme, spilled3.v96, spilled3.v97, spilled4.fn2)

	spilled4.gui4.autograb = function(arg)
		local list9 = {}

		for _, v99 in ipairs({ "nearest", "priority" }) do
			local v100 = arg.Custom(28)
			spilled6.fn3(v100, UDim.new(0, 10))
			local v101 = spilled.fn72_22(v100, "", 15)
			v101.Size = UDim2.new(1, -74, 1, 0)
			local switch = spilled6.tbl3.switch(v100)
			local v102

			local TextButton6 = spilled6.fn("TextButton", {
				Name = "Row",
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 4,
			}, v100)

			spilled.fn73_23(TextButton6, v100)
			local n107 = #list9 + 1

			list9[n107] = function()
				local flag6 = spilled6.tbl2.get("on:Autograb", false) and spilled4.tbl16.mode == v99

				if flag6 ~= v102 then
					switch(flag6, v102 == nil)
					v102 = flag6
					return
				end
			end

			local function fn97()
				spilled4.tbl16.fire(v99)

				for _, v103 in ipairs(list9) do
					v103()
				end
			end

			TextButton6.MouseButton1Click:Connect(fn97)
			local str3

			if v99 == "nearest" then
				str3 = "Nearest"
			else
				str3 = "Priority"
			end

			spilled4.fn8(TextButton6, v101, str3, fn97)
		end

		if not spilled6.tbl3.mobile then
			arg.Info("Right click to set a key").TextSize = 12
		end

		for _, v99 in ipairs(list9) do
			v99()
		end

		arg.Live(0.3, function()
			for _, v99 in ipairs(list9) do
				v99()
			end
		end)
	end

	spilled4.tbl16.fire = function(mode)
		local flag6 = spilled6.tbl2.get("on:Autograb", false) and spilled4.tbl16.mode == mode
		local flag7 = not flag6
		spilled4.tbl16.mode = mode
		spilled6.tbl2.set("funhub:grabMode", mode)
		spilled4.tbl16.set(flag7)
		local setOpen2 = spilled4.panels.setOpen
		local flag8

		if flag6 then
			flag8 = flag7
		else
			flag8 = mode == "priority"
		end

		setOpen2("Steal Priority", flag8)
		local toast = spilled6.tbl3.toast
		local str3

		if mode ~= "nearest" then
			str3 = "Priority"
		else
			str3 = "Nearest"
		end

		toast(str3, flag7)
	end

	local function hideGui(arg)
		local instance2 = arg.Custom(30)
		spilled6.fn3(instance2, UDim.new(0, 10))

		local TextBox = spilled6.fn("TextBox", {
			Name = "Item",
			Size = UDim2.new(1, -20, 1, 0),
			Position = UDim2.new(0, 10, 0, 0),
			BackgroundTransparency = 1,
			Text = "",
			PlaceholderText = "Type an item...",
			PlaceholderColor3 = spilled6.theme.mute,
			TextColor3 = spilled6.theme.text,
			TextSize = 14,
			FontFace = spilled4.font3,
			TextXAlignment = Enum.TextXAlignment.Left,
			ClearTextOnFocus = false,
		}, instance2)

		local label6 = arg.Info("Press Enter to add")
		label6.TextSize = 12
		local list9 = {}
		local list10 = {}

		local function fn97()
			local tbl22 = {}
			list9 = {}
			local list11 = { game:GetService("ReplicatedStorage"):FindFirstChild("Items") or false, spilled6.localPlayer:FindFirstChild("Backpack") or false, spilled6.localPlayer.Character or false }

			for _, instance3 in ipairs(list11) do
				local children

				if instance3 then
					children = instance3:GetChildren() or {}
				else
					children = {}
				end

				for _, child in ipairs(children) do
					if child:IsA("Tool") and not tbl22[child.Name] then
						tbl22[child.Name] = true
						list9[#list9 + 1] = child.Name
					end
				end
			end
		end

		local function fn98()
			for _, instance3 in ipairs(list10) do
				instance3:Destroy()
			end

			list10 = {}

			for i, hideItem in ipairs(spilled6.tbl5.hideItems) do
				local button6, v99 = util.button(instance2.Parent, hideItem .. "  ×", function()
					table.remove(spilled6.tbl5.hideItems, i)
					spilled6.tbl2.set("funhub:hideItems", spilled6.tbl5.hideItems)
					fn98()
				end, 26)

				list10[i] = v99
			end
		end

		TextBox.Focused:Connect(fn97)

		TextBox:GetPropertyChangedSignal("Text"):Connect(function()
			local guess = spilled6.tbl3.guess(TextBox.Text, list9)
			local text

			if TextBox.Text ~= "" then
				text = "Enter = " .. (guess or TextBox.Text)
			else
				text = "Press Enter to add"
			end

			label6.Text = text
		end)

		local focusLost = TextBox.FocusLost
		local connect4 = focusLost.Connect

		connect4(focusLost, function(arg2)
			local str3 = TextBox.Text:gsub("^%s+", ""):gsub("%s+$", "")

			if arg2 then
				if str3 ~= "" then
					local guess = spilled6.tbl3.guess(str3, list9) or str3

					if not table.find(spilled6.tbl5.hideItems, guess) then
						spilled6.tbl5.hideItems[#spilled6.tbl5.hideItems + 1] = guess
						spilled6.tbl2.set("funhub:hideItems", spilled6.tbl5.hideItems)
					end

					TextBox.Text = ""
					fn98()
					return
				end

				return
			end
		end)

		fn98()
	end

	spilled3.n105 = spilled7.n89 // spilled7.n93
	spilled4.gui4.hideGui = hideGui

	spilled4.gui4.console = function(arg)
		arg.Pick("Style", { "PlayStation", "Xbox" }, function()
			return spilled6.tbl5.console.style
		end, function(style)
			spilled6.tbl5.console.style = style
			spilled6.tbl2.set("funhub:console", style)
			if spilled6.tbl5.console.redraw then
				spilled6.tbl5.console.redraw()
				return
			end
		end)
	end

	spilled7.v99 = (function(callback5, arg, arg2) return function(N)local e,Q=game:GetService("CoreGui"),{};local function s(G,T)local O=Q[G];local D=O.group;if if D then O.group.Parent~=T else not D then O.group= callback5 ("CanvasGroup",{Name="FunHubFade",Size=UDim2.fromScale(1,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,GroupTransparency=0.5,ZIndex=2},T);end;for K,K in ipairs(T:GetChildren())do if K.ClassName=="Frame"then K.Parent=O.group;end;end;D=G:FindFirstChild("Backdrop",true);if D then if D.Visible then D.Visible=false;O.cover=D;end;end;G.DisplayOrder=900;O.open=true;local D=G:FindFirstChild("ShadowHost",true)or T;if O.host==D then return;end;O.host=D;if D.Position.Y.Offset<16 then return;end;local function G()if D.Position.Y.Offset~=0 then D.Position=UDim2.fromScale(0.5,0.5);end;if D:IsA("CanvasGroup")then if D.GroupTransparency~=0 then D.GroupTransparency=0;end;end;end;G();N(D:GetPropertyChangedSignal("Position"):Connect(G));if D:IsA("CanvasGroup")then N(D:GetPropertyChangedSignal("GroupTransparency"):Connect(G));end;end;local function G(T)local O=Q[T];if not(O.open)then return;end;local D=O.group;if D.Parent then for K,K in ipairs(D:GetChildren())do K.Parent=D.Parent;end;end;D:Destroy();if O.cover then if O.cover.Parent then O.cover.Visible=true;end;end;T.DisplayOrder=O.order;Q[T]={order=O.order};end;local function T(O)if O.Name=="FoundationOverlay"then if O:IsA("ScreenGui")then Q[O]={order=O.DisplayOrder};end;end;end;N(function() arg .Active=false;for O in pairs(Q)do pcall(G,O);end;end);N(e.ChildAdded:Connect(T));for O,O in ipairs(e:GetChildren())do T(O);end;N( arg2 .RenderStepped:Connect(function()local L=false;for N in pairs(Q)do local e=N:FindFirstChild("SheetContainer",true);if N.Parent then if e and(e:FindFirstChild("BuyButton",true)or e:FindFirstChild("ProductDetailsContainer",true))then s(N,e);L=true;else G(N);end;else Q[N]=nil;end;end;if  arg .Active~=L then  arg .Active=L;end;end));end end)(spilled6.fn, spilled4.Frame, spilled4.RunService)
	spilled7.n107 = spilled7.n93 + 3970796737
	spilled6.tbl5.buyPrompt = spilled4.fn11(spilled7.n107 % 4294967296 - spilled7.n107 % 4294967296 % 1, spilled7.v99)
	spilled6.tbl3.panels = spilled4.panels
	spilled4.n106 = bit32.bxor(spilled4.n85, 315081468)
	spilled7.Main = spilled4.funHub.Section("Main", "Stealing")
	spilled4.tbl16.set = spilled7.Main.Toggle("Autograb", spilled6.tbl5.autograb, spilled4.gui4.autograb)
	spilled7.Main.Toggle("Auto Big Potion", spilled3.v54)
	spilled7.Main.Toggle("Auto Ragdoll Tech", spilled3.v55, spilled4.gui4.ragdollTech)
	spilled7.Main.Panel("Semi TP", "Semi TP")
	spilled7.Main.Toggle("Auto Kick On Steal", spilled7.v47)
	spilled7.Main2 = spilled4.funHub.Section("Main", "Base")
	spilled7.Main2.Panel("Defense", "Defense")
	spilled7.Main2.Toggle("Base Alarm", spilled7.v45)
	spilled7.Main2.Toggle("Quick Pickup", spilled3.v66)
	spilled7.Main2.Panel("Unlock Base", "Unlock Base")
	spilled7.Main2.Panel("Allow Friends", "Allow Friends")
	spilled7.Main2.Panel("My Base Time", "My Base Time")
	spilled7.Visual = spilled4.funHub.Section("Visual", "ESP")
	spilled7.Visual.Toggle("Player ESP", spilled3.v5)
	spilled7.Visual.Toggle("See Through", spilled6.tbl5.seeThrough)
	spilled7.Visual.Toggle("Brainrot ESP", spilled3.v57, spilled4.gui4.brainrotESP)
	spilled7.Visual.Toggle("Timer ESP", spilled4.giant)
	spilled7.Visual.Toggle("Friend Panel ESP", spilled3.v6)
	spilled7.Visual.Toggle("Delivery ESP", spilled4.giant2)
	spilled7.Visual.Toggle("Clone ESP", spilled3.v7)
	spilled7.Visual.Toggle("Mine ESP", spilled3.v8)
	spilled7.Visual.Toggle("Turrets ESP", spilled3.v9)
	spilled7.Visual2 = spilled4.funHub.Section("Visual", "World")
	spilled7.Visual2.Toggle("X-Ray", spilled3.v11, spilled4.gui4.xray)
	spilled7.Visual2.Toggle("Console Look", spilled6.tbl5.console.set, spilled4.gui4.console)
	spilled7.Visual3 = spilled4.funHub.Section("Visual", "Camera")

	local function fn97(fov)
		spilled6.tbl5.fov = fov
		if spilled6.tbl5.stretched then
			return
		end
		;workspace.CurrentCamera.FieldOfView = fov
	end

	spilled4.n94 = bit32.bor(spilled3.n105, spilled4.n106)
	spilled7.Visual3.Slider("Camera FOV", 30, 120, 70, fn97)
	spilled7.Visual3.Toggle("FreeCam", spilled7.v43)
	spilled7.Player__2 = spilled4.funHub.Section("Player", "Movement")
	spilled4.n85 = bit32.bxor(spilled4.n106, 63769720)
	spilled4.fn50 = spilled7.Player__2.Toggle("Carpet Speed", spilled3.fn51, spilled4.gui4.carpet)
	spilled7.Player__2.Toggle("Instant Carpet Speed", spilled3.v52)
	spilled7.Player__2.Toggle("Infinite Jump", spilled3.v53)
	spilled7.Player__2.Panel("Booster", "Booster")
	spilled4.toggle = spilled7.Player__2.Toggle
	spilled4.giant = spilled4.fn49("giant", 376516109)
	spilled4.giant2 = spilled4.gui4.giant
	break
end

spilled4.toggle("Giant Potion Speed", spilled4.giant, spilled4.giant2)
spilled7.Player = spilled4.funHub.Section("Player", "Combat")
spilled7.Player.Toggle("Aimbot", spilled3.v64)
spilled7.Player.Toggle("Backpack Lock", spilled3.v65)
spilled7.Player2 = spilled4.funHub.Section("Player", "Protection")

spilled7.Player2.Toggle("Anti Ragdoll", function(arg)
	fn35(arg)
	fn68(arg)
end)

spilled7.n = spilled4.n94 * 6
spilled7.Player2.Toggle("Anti Admin Panel", spilled7.v37)
spilled7.Player2.Toggle("Anti Turret", spilled3.v10)
spilled7.Player2.Toggle("Anti Websling", spilled7.v41)
spilled7.Player2.Toggle("Anti Bee", spilled3.v14)
spilled7.Player2.Toggle("Anti Gummy Bear", spilled7.v39)
spilled7.toggle2 = spilled7.Player2.Toggle
spilled7.v77 = spilled.fn48_9(spilled7.n - 1894140736, "jump higher")
spilled7.toggle2("Auto Reset On Balloon", spilled7.v77)
spilled7.toggle3 = spilled7.Player2.Toggle
spilled7.v78 = spilled.fn48_9(bit32.bxor(spilled4.n85, 311225767), "trapped for 10 seconds")
spilled7.toggle3("Auto Reset On Jail", spilled7.v78)
spilled7.Utils = spilled4.funHub.Section("Utils", "Admin")
spilled7.Utils.Panel("Admin Spammer", "Admin Spammer")
spilled7.Utils.Panel("Quick Admin", "Quick Admin")
spilled7.Utils.Panel("Command Cooldowns", "Command Cooldowns")
spilled4.funHub.Section("Utils", "Actions").Panel("Actions", "Actions")
spilled7.Utils2 = spilled4.funHub.Section("Utils", "Tech and Carpet")

spilled7.Utils2.Choice("Tech", spilled6.tbl5.techs, function()
	return spilled6.tbl5.techMode
end, spilled6.tbl5.pickTech)

spilled7.Utils2.Choice("Carpet Type", spilled6.tbl5.mounts, function()
	return spilled6.tbl5.mount
end, spilled6.tbl5.pickMount)

spilled7.Utils3 = spilled4.funHub.Section("Utils", "Hide")
spilled7.Utils3.Toggle("Trade Region Block", spilled6.tbl5.tradeBlock)
spilled7.Utils3.Toggle("Hide Trade Plaza", spilled6.tbl5.hidePlaza)
spilled7.Utils3.Toggle("Hide Admin Panel", spilled6.tbl5.hideAdmin)
spilled7.Utils4 = spilled4.funHub.Section("Utils", "Other")

if spilled6.tbl2.get("on:Anti Crash") == nil then
	spilled6.tbl2.set("on:Anti Crash", true)
end

spilled7.Utils4.Toggle("Anti Crash", spilled6.tbl5.antiCrash)
spilled7.Utils4.Toggle("FPS Boost", spilled3.v12)
spilled7.Utils4.Toggle("Game Stretcher", spilled3.v13)
spilled7.Utils4.Toggle("Logger Protector", spilled6.tbl5.logger)
spilled7.Utils4.Toggle("Hide GUI", spilled6.tbl5.hideGui, spilled4.gui4.hideGui)
spilled7.fn36(true)
spilled6.tbl5.antiDrop(true)
spilled6.tbl5.buyPrompt(true)
return spilled4.funHub