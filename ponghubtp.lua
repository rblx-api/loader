_G.KXM_VERSION="v45 (25-12)" task.spawn(function()for _=1,20 do if pcall(function()game:GetService("StarterGui"):SetCore("SendNotification",{Title="KXM",Text=_G.KXM_VERSION,Duration=4})end)then break end task.wait(0.5)end end)
_G.__ElsScriptT0=os.clock()

do

	local function mark(msg)
		local f = _G.SXE_Mark
		if f then pcall(f, msg) end
	end
	local function flightSpeed()
		local pg = 0.1
		pcall(function() pg = game:GetService('Players').LocalPlayer:GetNetworkPing() end)
		if pg > (tonumber(_G.SXE_TPHighPing) or 0.17) then return tonumber(_G.SXE_TPSpeedHighPing) or 500 end
		return tonumber(_G.SXE_TPSpeedGood) or 580
	end

	_G.AE_STAIRS = {
		{name = 'LargeStaircase_03', pos = Vector3.new(-469.8, -10, -47.1), look = Vector3.new(-1, 0, 0), width = 16, length = 66, height = 33, steps = 33},
		{name = 'LargeStaircase_05', pos = Vector3.new(-469.8, -10, 59.6), look = Vector3.new(-1, 0, 0), width = 16, length = 66, height = 33, steps = 33},
		{name = 'LargeStaircase_04', pos = Vector3.new(-351.3, -10, -47.1), look = Vector3.new(1, 0, 0), width = 16, length = 66, height = 33, steps = 33},
		{name = 'LargeStaircase_06', pos = Vector3.new(-351.3, -10, 59.6), look = Vector3.new(1, 0, 0), width = 16, length = 66, height = 33, steps = 33},
		{name = 'SmallStaircase_01', pos = Vector3.new(-442.3, -10, -108.6), look = Vector3.new(0, 0, -1), width = 16, length = 33, height = 33, steps = 33},
		{name = 'SmallStaircase_02', pos = Vector3.new(-378.6, -10, -108.6), look = Vector3.new(0, 0, -1), width = 16, length = 33, height = 33, steps = 33},
	}
	local PAD = 10 
	local CLEAR = 14 
	local BASE_PAD = 7 
	local BACK = 40 

	local function toLocal(s, p)
		local rel = p - s.pos
		return rel:Dot(s.look), math.abs(rel.X * s.look.Z - rel.Z * s.look.X)
	end

	local function overY(s, d)
		local rise = math.clamp((d + 2) / s.length, 0, 1) * s.height + s.height / s.steps
		return s.pos.Y + rise + CLEAR
	end
	local function flatDist(s, p)
		local d, w = toLocal(s, p)
		local dx = math.max(-d, 0, d - s.length)
		local dz = math.max(w - s.width / 2, 0)
		return math.sqrt(dx * dx + dz * dz)
	end
	local function inside(s, p, pad)
		local d, w = toLocal(s, p)
		return d > -pad and d < s.length + pad and w < s.width / 2 + pad, d
	end
	local function padFor(s, a, b)
		return math.clamp(math.min(flatDist(s, a), flatDist(s, b)) - 0.5, 0, PAD)
	end

	local function crossing(s, a, b, pad)
		local n = math.max(1, math.ceil((b - a).Magnitude))
		local hit, t0, t1, top = false, nil, nil, -math.huge
		for i = 0, n do
			local t = i / n
			local p = a:Lerp(b, t)
			local isIn, d = inside(s, p, pad)
			if isIn then
				t0 = t0 or t
				t1 = t
				local y = overY(s, d)
				top = math.max(top, y)
				if p.Y < y then hit = true end
			end
		end
		return hit, t0 and math.max(0, t0 - 1 / n), t1 and math.min(1, t1 + 1 / n), top
	end
	local function blocked(a, b)
		for _, s in ipairs(_G.AE_STAIRS) do
			if crossing(s, a, b, padFor(s, a, b)) then return true end
		end
		return false
	end

	_G.AE_StairCross = function(a, b)
		for _, s in ipairs(_G.AE_STAIRS) do
			if crossing(s, a, b, math.min(padFor(s, a, b), 3)) then return true end
		end
		return false
	end
	local function rectHit(r, ax, az, bx, bz)
		local t0, t1 = 0, 1
		local dx, dz = bx - ax, bz - az
		local function clip(p, q)
			if math.abs(p) < 1e-9 then return q > 0 end
			local t = q / p
			if p < 0 then t0 = math.max(t0, t) else t1 = math.min(t1, t) end
			return t0 < t1
		end
		return clip(-dx, ax - r[1]) and clip(dx, r[2] - ax) and clip(-dz, az - r[3]) and clip(dz, r[4] - az)
	end

	local function around(a, b, boxes, front)
		local rects = {}
		for _, s in ipairs(_G.AE_STAIRS) do
			local pad = padFor(s, a, b)
			if pad <= 0 then return nil end
			local side = Vector3.new(s.look.Z, 0, -s.look.X) * (s.width / 2 + pad)
			local far = math.max(pad, front or 0)
			for _, e in ipairs({a, b}) do
				local d, w = toLocal(s, e)
				if d < 0 and w < s.width / 2 + pad + 0.5 then far = math.max(pad, math.min(far, -d - 0.5)) end
			end
			local p, q = s.pos - s.look * far - side, s.pos + s.look * (s.length + BACK) + side
			rects[#rects + 1] = {math.min(p.X, q.X), math.max(p.X, q.X), math.min(p.Z, q.Z), math.max(p.Z, q.Z)}
		end
		for k = 1, 8 do
			local r = boxes and boxes[k]
			if r then
				local pad = BASE_PAD
				for _, e in ipairs({a, b}) do
					local dx = math.max(r.minX - e.X, 0, e.X - r.maxX)
					local dz = math.max(r.minZ - e.Z, 0, e.Z - r.maxZ)
					pad = math.min(pad, math.sqrt(dx * dx + dz * dz) - 1)
				end

				if pad > 0 then rects[#rects + 1] = {r.minX - pad, r.maxX + pad, r.minZ - pad, r.maxZ + pad} end
			end
		end
		local xs, zs = {a.X, b.X}, {a.Z, b.Z}
		for _, r in ipairs(rects) do
			for _, x in ipairs({r[1] - 0.2, r[2] + 0.2}) do
				for _, z in ipairs({r[3] - 0.2, r[4] + 0.2}) do
					local free = true
					for _, o in ipairs(rects) do
						if x > o[1] and x < o[2] and z > o[3] and z < o[4] then free = false break end
					end
					if free then xs[#xs + 1] = x zs[#zs + 1] = z end
				end
			end
		end
		local n = #xs
		local cost, prev, used = table.create(n, math.huge), {}, {}
		cost[1] = 0
		while true do
			local u
			for i = 1, n do
				if not used[i] and cost[i] < math.huge and (not u or cost[i] < cost[u]) then u = i end
			end
			if not u then return nil end
			if u == 2 then break end
			used[u] = true
			for v = 1, n do
				if not used[v] then
					local c = cost[u] + math.sqrt((xs[v] - xs[u]) ^ 2 + (zs[v] - zs[u]) ^ 2)
					if c < cost[v] then
						local free = true
						for _, r in ipairs(rects) do
							if rectHit(r, xs[u], zs[u], xs[v], zs[v]) then free = false break end
						end
						if free then cost[v] = c prev[v] = u end
					end
				end
			end
		end
		local chain, c = {}, 2
		while c ~= 1 do table.insert(chain, 1, c) c = prev[c] end
		local out = {}
		for _, i in ipairs(chain) do
			local y = a.Y + (b.Y - a.Y) * (cost[i] / math.max(cost[2], 0.01))
			out[#out + 1] = Vector3.new(xs[i], y, zs[i])
		end
		out[#out] = b
		return out
	end

	local function over(a, b)
		local first, last, top = 1, 0, -math.huge
		for _, s in ipairs(_G.AE_STAIRS) do
			local hit, t0, t1, y = crossing(s, a, b, padFor(s, a, b))
			if hit then first = math.min(first, t0) last = math.max(last, t1) top = math.max(top, y + 0.3) end
		end
		top = math.max(top, a.Y, b.Y)
		local p, q = a:Lerp(b, first), a:Lerp(b, last)
		return {Vector3.new(p.X, top, p.Z), Vector3.new(q.X, top, q.Z), b}
	end

	local function costOf(a, pts, climbMul)
		local sum = 0
		for _, p in ipairs(pts) do
			sum += (p - a).Magnitude + math.max(p.Y - a.Y, 0) * (climbMul - 1)
			a = p
		end
		return sum
	end
	local function pathBlocked(a, pts)
		for _, p in ipairs(pts) do
			if blocked(a, p) then return true end
			a = p
		end
		return false
	end

	local function stepAway(p)
		for _, s in ipairs(_G.AE_STAIRS) do
			local isIn, d = inside(s, p, PAD - 0.5)
			if isIn and p.Y < overY(s, d) then
				local side = Vector3.new(s.look.Z, 0, -s.look.X)
				local w = (p - s.pos):Dot(side)
				local toFront = d + PAD
				local toSide = s.width / 2 + PAD - math.abs(w)
				if math.min(toFront, toSide) <= PAD + 4 then
					if toFront < toSide then return p - s.look * toFront end
					return p + side * (w < 0 and -toSide or toSide)
				end
			end
		end
	end

	function _G.AE_StairBlocked(from, pts)
		return _G.AE_StairAvoid ~= false and pathBlocked(from, pts)
	end

	local function lineHits(p, q, boxes)
		for _, s in ipairs(_G.AE_STAIRS) do
			local a, b = p - s.pos, q - s.pos
			local d0, d1 = a:Dot(s.look), b:Dot(s.look)
			local w0, w1 = a.X * s.look.Z - a.Z * s.look.X, b.X * s.look.Z - b.Z * s.look.X
			local half, far = s.width / 2 + 2, s.length + 2
			if math.max(d0, d1) > -2 and math.min(d0, d1) < far and math.max(w0, w1) > -half and math.min(w0, w1) < half then
				local t0, t1 = 0, 1
				local dd, dw = d1 - d0, w1 - w0
				if math.abs(dd) > 1e-6 then
					local a1, a2 = (-2 - d0) / dd, (far - d0) / dd
					t0, t1 = math.max(t0, math.min(a1, a2)), math.min(t1, math.max(a1, a2))
				end
				if math.abs(dw) > 1e-6 then
					local a1, a2 = (-half - w0) / dw, (half - w0) / dw
					t0, t1 = math.max(t0, math.min(a1, a2)), math.min(t1, math.max(a1, a2))
				end
				if t0 < t1 and (p.Y + (q.Y - p.Y) * t0 < overY(s, d0 + dd * t0) - 4 or p.Y + (q.Y - p.Y) * t1 < overY(s, d0 + dd * t1) - 4) then return 1 end
			end
		end
		for k = 1, 8 do
			local r = boxes and boxes[k]

			if r and math.max(p.X, q.X) > r.minX + 1 and math.min(p.X, q.X) < r.maxX - 1 and math.max(p.Z, q.Z) > r.minZ + 1 and math.min(p.Z, q.Z) < r.maxZ - 1
				and rectHit({r.minX + 1, r.maxX - 1, r.minZ + 1, r.maxZ - 1}, p.X, p.Z, q.X, q.Z) then return 0.3 end
		end
		return 0
	end

	function _G.AE_LineShare(from, pts, boxes, v)
		local all, len = {from}, {0}
		for _, p in ipairs(pts) do
			local m = (p - all[#all]).Magnitude
			if m > 0.25 then all[#all + 1] = p len[#len + 1] = len[#len] + m end
		end
		local n = #all
		local fly = math.max(len[n] - 10, 1) 
		local function at(d)
			if d >= fly then return all[n] end
			for i = 2, n do
				if d <= len[i] then return all[i - 1]:Lerp(all[i], (d - len[i - 1]) / (len[i] - len[i - 1])) end
			end
			return all[n]
		end
		local sum = 0
		for _, gap in ipairs({0.1, 0.13, 0.16}) do
			for ph = 0, 7 do
				local prev, d, worst = from, (ph + 0.5) / 8 * gap * v, 0
				while true do
					local p = at(d)
					worst = math.max(worst, lineHits(prev, p, boxes))
					if d >= fly or worst >= 1 then break end
					prev = p
					d += gap * v
				end
				sum += worst
			end
		end
		return sum / 24
	end

	local function planWay(from, waypoints, boxes, climbMul, front)
		local out, cur, how = {}, from, nil
		for i, wp in ipairs(waypoints) do
			local skip = false
			if i < #waypoints then

				for _, s in ipairs(_G.AE_STAIRS) do
					local isIn, d = inside(s, wp, 6)
					if isIn and wp.Y < overY(s, d) then skip = true end
				end
			end
			if skip then
				how = how or 'around'
				continue
			end
			if blocked(cur, wp) then
				local away = #out == 0 and stepAway(cur)
				if away then
					out[1] = away
					cur = away
				end
				local up, side = over(cur, wp), around(cur, wp, boxes, front)
				if side and pathBlocked(cur, side) then side = nil end
				local pick = up
				if side and costOf(cur, side, climbMul) <= costOf(cur, up, climbMul) then pick = side end
				how = pick == up and 'over' or 'around'
				for _, p in ipairs(pick) do out[#out + 1] = p end
			else
				out[#out + 1] = wp
			end
			cur = wp
		end
		return how and out or nil, how
	end

	local function lowWay(from, waypoints, boxes, climbMul, front)
		local last = waypoints[#waypoints]
		local rise = last.Y - from.Y
		if rise < 6 then return nil end
		local pts, prev = {}, from
		for i = 1, #waypoints - 1 do
			local p, n = waypoints[i], waypoints[i + 1]
			local a, b = Vector3.new(p.X - prev.X, 0, p.Z - prev.Z), Vector3.new(n.X - p.X, 0, n.Z - p.Z)
			if a.Magnitude > 0.5 and (b.Magnitude < 0.5 or a.Unit:Dot(b.Unit) < 0.999) then
				pts[#pts + 1] = Vector3.new(p.X, from.Y, p.Z)
				prev = p
			end
		end
		pts[#pts + 1] = Vector3.new(last.X, from.Y, last.Z)
		local flat, how = planWay(from, pts, boxes, climbMul, front)
		if not flat or how ~= 'around' then return nil end
		local total = 0
		prev = from
		for _, p in ipairs(flat) do
			if math.abs(p.Y - from.Y) > 0.5 then return nil end
			total += (p - prev).Magnitude
			prev = p
		end
		local start = math.max(total - rise * 7.5, 0)
		local out, done = {}, 0
		prev = from
		for _, p in ipairs(flat) do
			local m = (p - prev).Magnitude
			if done < start and done + m > start then
				out[#out + 1] = prev:Lerp(p, (start - done) / m)
			end
			done += m
			out[#out + 1] = p + Vector3.new(0, rise * math.clamp((done - start) / math.max(total - start, 0.01), 0, 1), 0)
			prev = p
		end
		out[#out] = last
		if pathBlocked(from, out) then return nil end
		return out, how
	end

	function _G.AE_StairPath(from, waypoints, boxes, climbMul)
		if _G.AE_StairAvoid == false then return nil end
		local best, how = planWay(from, waypoints, boxes, climbMul)
		if not best then return nil end
		local wide = nil
		if climbMul >= 4 and _G.AE_WideTurns ~= false then

			local v = tonumber(_G.AE_PlanSpeed) or tonumber(_G.SXE_TPSpeed) or flightSpeed()
			local function price(pts)
				local share = _G.AE_LineShare(from, pts, boxes, v)
				return costOf(from, pts, climbMul) / v + share * (tonumber(_G.AE_PullCost) or 1), share
			end
			local cost, share = price(best)
			local function try(plan, front)
				local pts, h = plan(from, waypoints, boxes, climbMul, front)
				if pts then
					local c, s = price(pts)
					if c < cost - 0.002 then best, how, cost, share, wide = pts, h, c, s, front end
				end
			end
			try(lowWay)

			local gap = from.X < -472 or from.X > -347
			for _, front in ipairs((gap or _G.AE_WideTurns == true) and {18, 26, 34} or {}) do
				if share <= 0.02 then break end
				try(planWay, front)
				try(lowWay, front)
			end
		end
		mark('path finder: going ' .. how .. ' the stairs' .. (wide and (' (wide turn, ' .. wide .. ' studs in front of them)') or ''))
		return best
	end
end

task.spawn(function()

do
    local _P = game:GetService("Players")
    while not _P.LocalPlayer do _P:GetPropertyChangedSignal("LocalPlayer"):Wait() end
end

local __espOk, __espErr = pcall(function()
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LP = Players.LocalPlayer

local CONFIG = {
    FolderName          = "StairsChamsESP",
    FillColor           = Color3.fromRGB(135, 206, 250),
    OutlineColor        = Color3.fromRGB(200, 230, 255),
    FillTransparency    = 0.5,
    OutlineTransparency = 0,
    DepthMode           = Enum.HighlightDepthMode.AlwaysOnTop,
    Collidable          = true,
}

for _, where in ipairs({CoreGui, LP:FindFirstChild("PlayerGui"), workspace}) do
    if where then
        for _, nm in ipairs({CONFIG.FolderName, CONFIG.FolderName.."_Anchors"}) do
            local old = where:FindFirstChild(nm)
            if old then old:Destroy() end
        end
    end
end

local parentGui
local ok, hui = pcall(function() return gethui and gethui() end)
parentGui = (ok and hui) or CoreGui

local root = Instance.new("Folder")
root.Name = CONFIG.FolderName
root.Parent = parentGui

local wsFolder = Instance.new("Folder")
wsFolder.Name = CONFIG.FolderName .. "_Anchors"
wsFolder.Parent = workspace

local stairs = {}

stairs[1] = {
    {cf=CFrame.new(-378.752,3,-133.5935),size=Vector3.new(16,26,1)},{cf=CFrame.new(-378.752,4.5,-136.5935),size=Vector3.new(16,29,1)},{cf=CFrame.new(-378.752,0,-127.5935),size=Vector3.new(16,20,1)},{cf=CFrame.new(-378.752,-2,-123.5935),size=Vector3.new(16,16,1)},{cf=CFrame.new(-378.752,5.5,-138.5935),size=Vector3.new(16,31,1)},{cf=CFrame.new(-378.752,5,-137.5935),size=Vector3.new(16,30,1)},{cf=CFrame.new(-378.752,3.5,-134.5935),size=Vector3.new(16,27,1)},{cf=CFrame.new(-378.752,4.5,-140.5935),size=Vector3.new(16,29,1)},{cf=CFrame.new(-378.752,-3,-121.5935),size=Vector3.new(16,14,1)},{cf=CFrame.new(-378.752,4,-135.5935),size=Vector3.new(16,28,1)},{cf=CFrame.new(-378.752,-8,-111.5935),size=Vector3.new(16,4,1)},{cf=CFrame.new(-378.752,-4,-119.5935),size=Vector3.new(16,12,1)},{cf=CFrame.new(-378.752,-8.5,-110.5935),size=Vector3.new(16,3,1)},{cf=CFrame.new(-378.752,-5,-117.5935),size=Vector3.new(16,10,1)},{cf=CFrame.new(-378.752,-6.5,-114.5935),size=Vector3.new(16,7,1)},{cf=CFrame.new(-378.752,-7.5,-112.5935),size=Vector3.new(16,5,1)},{cf=CFrame.new(-378.752,-3.5,-120.5935),size=Vector3.new(16,13,1)},{cf=CFrame.new(-378.752,-0.5,-126.5935),size=Vector3.new(16,19,1)},{cf=CFrame.new(-378.752,2.5,-132.5935),size=Vector3.new(16,25,1)},{cf=CFrame.new(-378.752,-9.5,-108.5935),size=Vector3.new(16,1,1)},{cf=CFrame.new(-378.752,-2.5,-122.5935),size=Vector3.new(16,15,1)},{cf=CFrame.new(-378.752,0.5,-128.5935),size=Vector3.new(16,21,1)},{cf=CFrame.new(-378.752,-4.5,-118.5935),size=Vector3.new(16,11,1)},{cf=CFrame.new(-378.752,-1.5,-124.5935),size=Vector3.new(16,17,1)},{cf=CFrame.new(-378.752,6,-139.5935),size=Vector3.new(16,32,1)},{cf=CFrame.new(-378.752,-5.5,-116.5935),size=Vector3.new(16,9,1)},{cf=CFrame.new(-378.752,1,-129.5935),size=Vector3.new(16,22,1)},{cf=CFrame.new(-378.752,1.5,-130.5935),size=Vector3.new(16,23,1)},{cf=CFrame.new(-378.752,-7,-113.5935),size=Vector3.new(16,6,1)},{cf=CFrame.new(-378.752,-6,-115.5935),size=Vector3.new(16,8,1)},{cf=CFrame.new(-378.752,-9,-109.5935),size=Vector3.new(16,2,1)},{cf=CFrame.new(-378.752,-1,-125.5935),size=Vector3.new(16,18,1)},{cf=CFrame.new(-378.752,2,-131.5935),size=Vector3.new(16,24,1)},{cf=CFrame.new(-371.252,2,-116.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-386.252,10,-124.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-371.252,10,-124.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-371.252,18,-132.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-386.252,-6,-108.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-371.252,-6,-108.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-386.252,11.5,-124.5935,0.000067,-0.000044,1,0.707179,0.70706,-0.000074,-0.70706,0.707141,0.000038),size=Vector3.new(45.2548,1,0.5)},{cf=CFrame.new(-386.252,18,-132.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-386.252,9.5,-124.5935,0.000061,-0.000047,1,0.707131,0.70706,-0.000051,-0.70706,0.707126,0.000091),size=Vector3.new(45.2548,1,0.5)},{cf=CFrame.new(-371.252,11.5,-124.5935,0.000038,-0.000097,1,0.707138,0.70706,-0.000021,-0.70706,0.707178,0.000007),size=Vector3.new(45.2548,1,0.5)},{cf=CFrame.new(-386.252,2,-116.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-371.252,9.5,-124.5935,0.000016,-0.000057,1,0.707154,0.70706,-0.000019,-0.70706,0.707199,0.000018),size=Vector3.new(45.2548,1,0.5)},
}

stairs[2] = {
    {cf=CFrame.new(-470.752,-6,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-526.752,22,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-503.502,9.5,-39.5935,-0.898505,0.438932,0,0.438981,0.898506,0,0,0,-1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-486.752,2,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-494.752,6,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-503.502,11.5,-39.5935,-0.898511,0.438995,0,0.438907,0.898589,0,0,0,-1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-518.752,18,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-502.752,10,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-518.752,18,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-478.752,-2,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-526.752,22,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-503.502,9.5,-54.5935,-0.898517,0.438923,0,0.438981,0.898595,0,0,0,-1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-503.502,11.5,-54.5935,-0.898567,0.438923,0,0.438968,0.898542,0,0,0,-1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-510.752,14,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-510.752,14,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-470.752,-6,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-478.752,-2,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-502.752,10,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-486.752,2,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-494.752,6,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-478.752,-7.5,-47.0935),size=Vector3.new(2,5,16)},{cf=CFrame.new(-470.752,-9.5,-47.0935),size=Vector3.new(2,1,16)},{cf=CFrame.new(-490.752,-4.5,-47.0935),size=Vector3.new(2,11,16)},{cf=CFrame.new(-504.752,-1,-47.0935),size=Vector3.new(2,18,16)},{cf=CFrame.new(-500.752,-2,-47.0935),size=Vector3.new(2,16,16)},{cf=CFrame.new(-486.752,-5.5,-47.0935),size=Vector3.new(2,9,16)},{cf=CFrame.new(-536.252,4.5,-47.0935),size=Vector3.new(1,29,16)},{cf=CFrame.new(-520.752,3,-47.0935),size=Vector3.new(2,26,16)},{cf=CFrame.new(-506.752,-0.5,-47.0935),size=Vector3.new(2,19,16)},{cf=CFrame.new(-528.752,5,-47.0935),size=Vector3.new(2,30,16)},{cf=CFrame.new(-472.752,-9,-47.0935),size=Vector3.new(2,2,16)},{cf=CFrame.new(-502.752,-1.5,-47.0935),size=Vector3.new(2,17,16)},{cf=CFrame.new(-476.752,-8,-47.0935),size=Vector3.new(2,4,16)},{cf=CFrame.new(-526.752,4.5,-47.0935),size=Vector3.new(2,29,16)},{cf=CFrame.new(-484.752,-6,-47.0935),size=Vector3.new(2,8,16)},{cf=CFrame.new(-474.752,-8.5,-47.0935),size=Vector3.new(2,3,16)},{cf=CFrame.new(-498.752,-2.5,-47.0935),size=Vector3.new(2,15,16)},{cf=CFrame.new(-534.752,6.5,-47.0935),size=Vector3.new(2,33,16)},{cf=CFrame.new(-488.752,-5,-47.0935),size=Vector3.new(2,10,16)},{cf=CFrame.new(-482.752,-6.5,-47.0935),size=Vector3.new(2,7,16)},{cf=CFrame.new(-522.752,3.5,-47.0935),size=Vector3.new(2,27,16)},{cf=CFrame.new(-530.752,5.5,-47.0935),size=Vector3.new(2,31,16)},{cf=CFrame.new(-512.752,1,-47.0935),size=Vector3.new(2,22,16)},{cf=CFrame.new(-510.752,0.5,-47.0935),size=Vector3.new(2,21,16)},{cf=CFrame.new(-492.752,-4,-47.0935),size=Vector3.new(2,12,16)},{cf=CFrame.new(-480.752,-7,-47.0935),size=Vector3.new(2,6,16)},{cf=CFrame.new(-494.752,-3.5,-47.0935),size=Vector3.new(2,13,16)},{cf=CFrame.new(-524.752,4,-47.0935),size=Vector3.new(2,28,16)},{cf=CFrame.new(-508.752,0,-47.0935),size=Vector3.new(2,20,16)},{cf=CFrame.new(-514.752,1.5,-47.0935),size=Vector3.new(2,23,16)},{cf=CFrame.new(-516.752,2,-47.0935),size=Vector3.new(2,24,16)},{cf=CFrame.new(-532.752,6,-47.0935),size=Vector3.new(2,32,16)},{cf=CFrame.new(-518.752,2.5,-47.0935),size=Vector3.new(2,25,16)},{cf=CFrame.new(-496.752,-3,-47.0935),size=Vector3.new(2,14,16)},
}

stairs[3] = {
    {cf=CFrame.new(-350.752,-6,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-350.752,-6,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-318.002,11.5,-54.5935,0.898536,-0.438984,0,0.438996,0.898573,0,0,0,1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-294.752,22,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-334.752,2,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-334.752,2,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-342.752,-2,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-326.752,6,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-318.002,11.5,-39.5935,0.898547,-0.438959,0,0.438942,0.898501,0,0,0,1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-318.002,9.5,-54.5935,0.898599,-0.438977,0,0.438997,0.898539,0,0,0,1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-302.752,18,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-318.752,10,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-326.752,6,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-294.752,22,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-342.752,-2,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-318.752,10,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-310.752,14,-39.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-310.752,14,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-302.752,18,-54.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-318.002,9.5,-39.5935,0.898552,-0.438945,0,0.438989,0.898566,0,0,0,1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-304.752,2,-47.0935),size=Vector3.new(2,24,16)},{cf=CFrame.new(-302.752,2.5,-47.0935),size=Vector3.new(2,25,16)},{cf=CFrame.new(-290.752,5.5,-47.0935),size=Vector3.new(2,31,16)},{cf=CFrame.new(-306.752,1.5,-47.0935),size=Vector3.new(2,23,16)},{cf=CFrame.new(-300.752,3,-47.0935),size=Vector3.new(2,26,16)},{cf=CFrame.new(-296.752,4,-47.0935),size=Vector3.new(2,28,16)},{cf=CFrame.new(-308.752,1,-47.0935),size=Vector3.new(2,22,16)},{cf=CFrame.new(-285.252,4.5,-47.0935),size=Vector3.new(1,29,16)},{cf=CFrame.new(-342.752,-7.5,-47.0935),size=Vector3.new(2,5,16)},{cf=CFrame.new(-326.752,-3.5,-47.0935),size=Vector3.new(2,13,16)},{cf=CFrame.new(-336.752,-6,-47.0935),size=Vector3.new(2,8,16)},{cf=CFrame.new(-298.752,3.5,-47.0935),size=Vector3.new(2,27,16)},{cf=CFrame.new(-286.752,6.5,-47.0935),size=Vector3.new(2,33,16)},{cf=CFrame.new(-316.752,-1,-47.0935),size=Vector3.new(2,18,16)},{cf=CFrame.new(-344.752,-8,-47.0935),size=Vector3.new(2,4,16)},{cf=CFrame.new(-330.752,-4.5,-47.0935),size=Vector3.new(2,11,16)},{cf=CFrame.new(-288.752,6,-47.0935),size=Vector3.new(2,32,16)},{cf=CFrame.new(-292.752,5,-47.0935),size=Vector3.new(2,30,16)},{cf=CFrame.new(-348.752,-9,-47.0935),size=Vector3.new(2,2,16)},{cf=CFrame.new(-294.752,4.5,-47.0935),size=Vector3.new(2,29,16)},{cf=CFrame.new(-334.752,-5.5,-47.0935),size=Vector3.new(2,9,16)},{cf=CFrame.new(-328.752,-4,-47.0935),size=Vector3.new(2,12,16)},{cf=CFrame.new(-350.752,-9.5,-47.0935),size=Vector3.new(2,1,16)},{cf=CFrame.new(-324.752,-3,-47.0935),size=Vector3.new(2,14,16)},{cf=CFrame.new(-314.752,-0.5,-47.0935),size=Vector3.new(2,19,16)},{cf=CFrame.new(-312.752,0,-47.0935),size=Vector3.new(2,20,16)},{cf=CFrame.new(-320.752,-2,-47.0935),size=Vector3.new(2,16,16)},{cf=CFrame.new(-332.752,-5,-47.0935),size=Vector3.new(2,10,16)},{cf=CFrame.new(-340.752,-7,-47.0935),size=Vector3.new(2,6,16)},{cf=CFrame.new(-338.752,-6.5,-47.0935),size=Vector3.new(2,7,16)},{cf=CFrame.new(-318.752,-1.5,-47.0935),size=Vector3.new(2,17,16)},{cf=CFrame.new(-346.752,-8.5,-47.0935),size=Vector3.new(2,3,16)},{cf=CFrame.new(-322.752,-2.5,-47.0935),size=Vector3.new(2,15,16)},{cf=CFrame.new(-310.752,0.5,-47.0935),size=Vector3.new(2,21,16)},
}

stairs[4] = {
    {cf=CFrame.new(-470.752,-6,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-502.752,10,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-518.752,18,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-518.752,18,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-486.752,2,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-494.752,6,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-503.502,9.5,67.4065,-0.898538,0.438942,0,0.438998,0.898563,0,0,0,-1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-478.752,-2,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-494.752,6,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-503.502,11.5,67.4065,-0.898563,0.438951,0,0.438991,0.898507,0,0,0,-1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-526.752,22,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-478.752,-2,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-510.752,14,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-470.752,-6,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-502.752,10,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-503.502,9.5,52.4065,-0.898597,0.438903,0,0.438914,0.898531,0,0,0,-1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-503.502,11.5,52.4065,-0.898567,0.438997,0,0.438989,0.898524,0,0,0,-1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-486.752,2,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-526.752,22,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-510.752,14,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-506.752,-0.5,59.9065),size=Vector3.new(2,19,16)},{cf=CFrame.new(-496.752,-3,59.9065),size=Vector3.new(2,14,16)},{cf=CFrame.new(-480.752,-7,59.9065),size=Vector3.new(2,6,16)},{cf=CFrame.new(-504.752,-1,59.9065),size=Vector3.new(2,18,16)},{cf=CFrame.new(-512.752,1,59.9065),size=Vector3.new(2,22,16)},{cf=CFrame.new(-490.752,-4.5,59.9065),size=Vector3.new(2,11,16)},{cf=CFrame.new(-528.752,5,59.9065),size=Vector3.new(2,30,16)},{cf=CFrame.new(-532.752,6,59.9065),size=Vector3.new(2,32,16)},{cf=CFrame.new(-484.752,-6,59.9065),size=Vector3.new(2,8,16)},{cf=CFrame.new(-524.752,4,59.9065),size=Vector3.new(2,28,16)},{cf=CFrame.new(-498.752,-2.5,59.9065),size=Vector3.new(2,15,16)},{cf=CFrame.new(-536.252,4.5,59.9065),size=Vector3.new(1,29,16)},{cf=CFrame.new(-510.752,0.5,59.9065),size=Vector3.new(2,21,16)},{cf=CFrame.new(-500.752,-2,59.9065),size=Vector3.new(2,16,16)},{cf=CFrame.new(-502.752,-1.5,59.9065),size=Vector3.new(2,17,16)},{cf=CFrame.new(-492.752,-4,59.9065),size=Vector3.new(2,12,16)},{cf=CFrame.new(-482.752,-6.5,59.9065),size=Vector3.new(2,7,16)},{cf=CFrame.new(-534.752,6.5,59.9065),size=Vector3.new(2,33,16)},{cf=CFrame.new(-478.752,-7.5,59.9065),size=Vector3.new(2,5,16)},{cf=CFrame.new(-474.752,-8.5,59.9065),size=Vector3.new(2,3,16)},{cf=CFrame.new(-476.752,-8,59.9065),size=Vector3.new(2,4,16)},{cf=CFrame.new(-508.752,0,59.9065),size=Vector3.new(2,20,16)},{cf=CFrame.new(-530.752,5.5,59.9065),size=Vector3.new(2,31,16)},{cf=CFrame.new(-514.752,1.5,59.9065),size=Vector3.new(2,23,16)},{cf=CFrame.new(-516.752,2,59.9065),size=Vector3.new(2,24,16)},{cf=CFrame.new(-526.752,4.5,59.9065),size=Vector3.new(2,29,16)},{cf=CFrame.new(-520.752,3,59.9065),size=Vector3.new(2,26,16)},{cf=CFrame.new(-518.752,2.5,59.9065),size=Vector3.new(2,25,16)},{cf=CFrame.new(-522.752,3.5,59.9065),size=Vector3.new(2,27,16)},{cf=CFrame.new(-494.752,-3.5,59.9065),size=Vector3.new(2,13,16)},{cf=CFrame.new(-488.752,-5,59.9065),size=Vector3.new(2,10,16)},{cf=CFrame.new(-470.752,-9.5,59.9065),size=Vector3.new(2,1,16)},{cf=CFrame.new(-486.752,-5.5,59.9065),size=Vector3.new(2,9,16)},{cf=CFrame.new(-472.752,-9,59.9065),size=Vector3.new(2,2,16)},
}

stairs[5] = {
    {cf=CFrame.new(-450.252,11.5,-124.5935,0.000044,-0.000075,1,0.707174,0.70706,-0.000015,-0.70706,0.707117,0.000059),size=Vector3.new(45.2548,1,0.5)},{cf=CFrame.new(-435.252,10,-124.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-435.252,18,-132.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-435.252,9.5,-124.5935,0.000004,-0.000099,1,0.707117,0.70706,-0.000004,-0.70706,0.707124,0.000012),size=Vector3.new(45.2548,1,0.5)},{cf=CFrame.new(-435.252,2,-116.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-435.252,-6,-108.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-435.252,11.5,-124.5935,0.000056,-0.000081,1,0.707166,0.70706,-0.000065,-0.70706,0.707112,0.000072),size=Vector3.new(45.2548,1,0.5)},{cf=CFrame.new(-450.252,2,-116.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-450.252,18,-132.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-450.252,-6,-108.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-450.252,10,-124.5935),size=Vector3.new(1,6,1)},{cf=CFrame.new(-450.252,9.5,-124.5935,0.000086,-0.000017,1,0.707114,0.70706,-0.000054,-0.70706,0.707159,0.000053),size=Vector3.new(45.2548,1,0.5)},{cf=CFrame.new(-442.752,-2,-123.5935),size=Vector3.new(16,16,1)},{cf=CFrame.new(-442.752,-3.5,-120.5935),size=Vector3.new(16,13,1)},{cf=CFrame.new(-442.752,-6.5,-114.5935),size=Vector3.new(16,7,1)},{cf=CFrame.new(-442.752,-9,-109.5935),size=Vector3.new(16,2,1)},{cf=CFrame.new(-442.752,-6,-115.5935),size=Vector3.new(16,8,1)},{cf=CFrame.new(-442.752,-9.5,-108.5935),size=Vector3.new(16,1,1)},{cf=CFrame.new(-442.752,-7,-113.5935),size=Vector3.new(16,6,1)},{cf=CFrame.new(-442.752,-8,-111.5935),size=Vector3.new(16,4,1)},{cf=CFrame.new(-442.752,-5,-117.5935),size=Vector3.new(16,10,1)},{cf=CFrame.new(-442.752,-3,-121.5935),size=Vector3.new(16,14,1)},{cf=CFrame.new(-442.752,-8.5,-110.5935),size=Vector3.new(16,3,1)},{cf=CFrame.new(-442.752,-4,-119.5935),size=Vector3.new(16,12,1)},{cf=CFrame.new(-442.752,-1.5,-124.5935),size=Vector3.new(16,17,1)},{cf=CFrame.new(-442.752,2,-131.5935),size=Vector3.new(16,24,1)},{cf=CFrame.new(-442.752,1.5,-130.5935),size=Vector3.new(16,23,1)},{cf=CFrame.new(-442.752,4,-135.5935),size=Vector3.new(16,28,1)},{cf=CFrame.new(-442.752,-1,-125.5935),size=Vector3.new(16,18,1)},{cf=CFrame.new(-442.752,5,-137.5935),size=Vector3.new(16,30,1)},{cf=CFrame.new(-442.752,3.5,-134.5935),size=Vector3.new(16,27,1)},{cf=CFrame.new(-442.752,1,-129.5935),size=Vector3.new(16,22,1)},{cf=CFrame.new(-442.752,0,-127.5935),size=Vector3.new(16,20,1)},{cf=CFrame.new(-442.752,2.5,-132.5935),size=Vector3.new(16,25,1)},{cf=CFrame.new(-442.752,5.5,-138.5935),size=Vector3.new(16,31,1)},{cf=CFrame.new(-442.752,-0.5,-126.5935),size=Vector3.new(16,19,1)},{cf=CFrame.new(-442.752,4.5,-136.5935),size=Vector3.new(16,29,1)},{cf=CFrame.new(-442.752,3,-133.5935),size=Vector3.new(16,26,1)},{cf=CFrame.new(-442.752,6,-139.5935),size=Vector3.new(16,32,1)},{cf=CFrame.new(-442.752,0.5,-128.5935),size=Vector3.new(16,21,1)},{cf=CFrame.new(-442.752,-2.5,-122.5935),size=Vector3.new(16,15,1)},{cf=CFrame.new(-442.752,-7.5,-112.5935),size=Vector3.new(16,5,1)},{cf=CFrame.new(-442.752,-4.5,-118.5935),size=Vector3.new(16,11,1)},{cf=CFrame.new(-442.752,-5.5,-116.5935),size=Vector3.new(16,9,1)},{cf=CFrame.new(-442.752,4.5,-140.5935),size=Vector3.new(16,29,1)},
}

stairs[6] = {
    {cf=CFrame.new(-312.752,0,59.9065),size=Vector3.new(2,20,16)},{cf=CFrame.new(-348.752,-9,59.9065),size=Vector3.new(2,2,16)},{cf=CFrame.new(-336.752,-6,59.9065),size=Vector3.new(2,8,16)},{cf=CFrame.new(-318.752,-1.5,59.9065),size=Vector3.new(2,17,16)},{cf=CFrame.new(-328.752,-4,59.9065),size=Vector3.new(2,12,16)},{cf=CFrame.new(-320.752,-2,59.9065),size=Vector3.new(2,16,16)},{cf=CFrame.new(-308.752,1,59.9065),size=Vector3.new(2,22,16)},{cf=CFrame.new(-292.752,5,59.9065),size=Vector3.new(2,30,16)},{cf=CFrame.new(-316.752,-1,59.9065),size=Vector3.new(2,18,16)},{cf=CFrame.new(-298.752,3.5,59.9065),size=Vector3.new(2,27,16)},{cf=CFrame.new(-332.752,-5,59.9065),size=Vector3.new(2,10,16)},{cf=CFrame.new(-300.752,3,59.9065),size=Vector3.new(2,26,16)},{cf=CFrame.new(-344.752,-8,59.9065),size=Vector3.new(2,4,16)},{cf=CFrame.new(-338.752,-6.5,59.9065),size=Vector3.new(2,7,16)},{cf=CFrame.new(-314.752,-0.5,59.9065),size=Vector3.new(2,19,16)},{cf=CFrame.new(-288.752,6,59.9065),size=Vector3.new(2,32,16)},{cf=CFrame.new(-285.252,4.5,59.9065),size=Vector3.new(1,29,16)},{cf=CFrame.new(-334.752,-5.5,59.9065),size=Vector3.new(2,9,16)},{cf=CFrame.new(-290.752,5.5,59.9065),size=Vector3.new(2,31,16)},{cf=CFrame.new(-286.752,6.5,59.9065),size=Vector3.new(2,33,16)},{cf=CFrame.new(-306.752,1.5,59.9065),size=Vector3.new(2,23,16)},{cf=CFrame.new(-330.752,-4.5,59.9065),size=Vector3.new(2,11,16)},{cf=CFrame.new(-302.752,2.5,59.9065),size=Vector3.new(2,25,16)},{cf=CFrame.new(-326.752,-3.5,59.9065),size=Vector3.new(2,13,16)},{cf=CFrame.new(-322.752,-2.5,59.9065),size=Vector3.new(2,15,16)},{cf=CFrame.new(-340.752,-7,59.9065),size=Vector3.new(2,6,16)},{cf=CFrame.new(-310.752,0.5,59.9065),size=Vector3.new(2,21,16)},{cf=CFrame.new(-342.752,-7.5,59.9065),size=Vector3.new(2,5,16)},{cf=CFrame.new(-296.752,4,59.9065),size=Vector3.new(2,28,16)},{cf=CFrame.new(-304.752,2,59.9065),size=Vector3.new(2,24,16)},{cf=CFrame.new(-324.752,-3,59.9065),size=Vector3.new(2,14,16)},{cf=CFrame.new(-346.752,-8.5,59.9065),size=Vector3.new(2,3,16)},{cf=CFrame.new(-350.752,-9.5,59.9065),size=Vector3.new(2,1,16)},{cf=CFrame.new(-294.752,4.5,59.9065),size=Vector3.new(2,29,16)},{cf=CFrame.new(-342.752,-2,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-326.752,6,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-310.752,14,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-342.752,-2,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-302.752,18,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-294.752,22,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-334.752,2,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-318.752,10,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-334.752,2,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-318.002,11.5,52.4065,0.898582,-0.438974,0,0.438986,0.898547,0,0,0,1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-310.752,14,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-302.752,18,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-294.752,22,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-350.752,-6,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-350.752,-6,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-326.752,6,52.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-318.002,9.5,67.4065,0.898559,-0.438978,0,0.438971,0.898516,0,0,0,1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-318.752,10,67.4065),size=Vector3.new(1,6,1)},{cf=CFrame.new(-318.002,9.5,52.4065,0.898587,-0.438941,0,0.438998,0.898599,0,0,0,1),size=Vector3.new(72.8989,1,0.5)},{cf=CFrame.new(-318.002,11.5,67.4065,0.898587,-0.438988,0,0.438933,0.898563,0,0,0,1),size=Vector3.new(72.8989,1,0.5)},
}

local function buildStair(index, parts)
    local model = Instance.new("Model")
    model.Name = "Stair_" .. index
    local firstPart
    for i, data in ipairs(parts) do
        local p = Instance.new("Part")
        p.Name          = "P" .. i
        p.Anchored      = true
        p.CanCollide    = CONFIG.Collidable
        p.CanQuery      = CONFIG.Collidable
        p.CanTouch      = CONFIG.Collidable
        p.CastShadow    = false
        p.Massless      = true
        p.Transparency  = 0
        p.Color         = CONFIG.FillColor
        p.Material      = Enum.Material.SmoothPlastic
        p.Size          = data.size
        p.CFrame        = data.cf
        p.TopSurface    = Enum.SurfaceType.Smooth
        p.BottomSurface = Enum.SurfaceType.Smooth
        p.Parent        = model
        if not firstPart then firstPart = p end
    end
    model.PrimaryPart = firstPart
    model.Parent = wsFolder
    local hl = Instance.new("Highlight")
    hl.Name                = "Chams"
    hl.Adornee             = model
    hl.FillColor           = CONFIG.FillColor
    hl.OutlineColor        = CONFIG.OutlineColor
    hl.FillTransparency    = CONFIG.FillTransparency
    hl.OutlineTransparency = CONFIG.OutlineTransparency
    hl.DepthMode           = CONFIG.DepthMode
    hl.Enabled             = true
    hl.Parent              = model
    local ref = Instance.new("ObjectValue")
    ref.Name  = "Stair_" .. index
    ref.Value = model
    ref.Parent = root
end

for i, parts in ipairs(stairs) do
    buildStair(i, parts)
end

root.Destroying:Connect(function()
    if wsFolder then wsFolder:Destroy() end
end)

print(("[StairsChamsESP v7] 6 escaleras con colisión real + Highlight azul clarito."):format())
end) 
local __espMsg
if not __espOk then
    __espMsg = "[NYX StairsChamsESP] CRASH durante build: "..tostring(__espErr)
else
    __espMsg = "[NYX StairsChamsESP] build OK. workspace.StairsChamsESP_Anchors existe = "..tostring(workspace:FindFirstChild("StairsChamsESP_Anchors")~=nil)
end
pcall(function() if setclipboard then setclipboard(__espMsg) end end)
end)

task.spawn(function()
  local LP=game:GetService("Players").LocalPlayer
  while not LP do task.wait() LP=game:GetService("Players").LocalPlayer end
  local function log(m) task.delay(3,function() if _G.KXM_Log then pcall(_G.KXM_Log,"[SOUND]",m) end end) end
  local function snd()
    local id=_G.SXE_GrabSoundId
    if not id or _G.SXE_GrabFx==false then return end
    local ok,e=pcall(function()
      local vol=math.clamp(tonumber(_G.SXE_GrabSoundVol)or 1.5,0,10)
      for _=1,math.clamp(tonumber(_G.SXE_GrabSoundStack)or 1,1,20) do
        local s=Instance.new("Sound")
        s.Name="KXM_GrabSound" s.SoundId=id s.Volume=vol
        local eq=Instance.new("EqualizerSoundEffect")
        eq.LowGain=10 eq.MidGain=10 eq.HighGain=10 eq.Parent=s
        s.Parent=game:GetService("SoundService")
        s:Play()
        task.delay(8,function() s:Destroy() end)
      end
    end)
    if not ok then log("error al reproducir: "..tostring(e)) end
  end
  _G.SXE_GrabFxTest=snd
  if _G.__SXE_GrabFxConn then pcall(function() _G.__SXE_GrabFxConn:Disconnect() end) end
  _G.__SXE_GrabFxConn=LP:GetAttributeChangedSignal("Stealing"):Connect(function() if LP:GetAttribute("Stealing")==true then task.spawn(snd) end end)
  if _G.SXE_GrabSoundId or _G.SXE_PickupSound==false then return end
  local ok,e=pcall(function()
    local ga=getcustomasset or getsynasset
    if not(writefile and isfile and ga) then log("el executor no tiene getcustomasset, sin sonido") return end
    local fn="SXE_huss.mp3"
    if not isfile(fn) then
      local okH,b=pcall(function() return game:HttpGet(_G.SXE_PickupSoundUrl or "https://www.myinstants.com/fr/instant/love-meeeeee-65474/?utm_source=copy&utm_medium=share") end)
      if not okH or type(b)~="string" or #b<1000 then log("no se pudo descargar el sonido") return end
      writefile(fn,b)
    end
    _G.SXE_GrabSoundId=ga(fn)
    log("cargado")
  end)
  if not ok then log("error: "..tostring(e)) end
end)

_G.__SXE_T0=_G.__SXE_T0 or os.clock()
_G.__SXE_StealGen=(tonumber(_G.__SXE_StealGen)or 0)+1
_G.isCloning=false
for _,key in ipairs({"__SXE_FlyPreConn","__SXE_FlyHbConn","__SXE_LoadDescConn","__KXM_GrabConn"})do
    local old=_G[key] if old then pcall(function()old:Disconnect()end)end _G[key]=nil
end
_G.__SXE_FlyPre=nil _G.__SXE_FlyHb=nil
pcall(function()if makefolder then makefolder'NET_SOLVER'end end)_G.KXM_Log=function(a,b)pcall(function()local c=os.date'[%H:%M:%S] '..tostring(a or'')..' '..tostring(b or'')..'\n'if appendfile then appendfile('NET_SOLVER/log.txt',c)elseif writefile and isfile and readfile then local d=isfile'NET_SOLVER/log.txt'and readfile'NET_SOLVER/log.txt'or''writefile('NET_SOLVER/log.txt',d..c)elseif writefile then writefile('NET_SOLVER/log.txt',c)end end)end do local function isErr(o)local n=string.lower(o.Name)return n:find("error",1,true)~=nil or n:find("popup",1,true)~=nil end local function hide(o)if not isErr(o)then return end pcall(function()if o:IsA("GuiObject")then o.Visible=false elseif o:IsA("LayerCollector")then o.Enabled=false end end)end local function watch(root)if not root then return end for _,d in ipairs(root:GetDescendants())do hide(d)end root.DescendantAdded:Connect(function(d)task.defer(hide,d)end)end task.spawn(function()pcall(function()local LP=game:GetService("Players").LocalPlayer or game:GetService("Players").PlayerAdded:Wait()watch(LP:FindFirstChildOfClass("PlayerGui")or LP:WaitForChild("PlayerGui",10))end)end)task.spawn(function()pcall(function()watch(game:GetService("CoreGui"):WaitForChild("RobloxPromptGui",30))end)end)end local __sxeLoaderOk=(function()local a={cache={}}do do local function b()return function(a)local b=game:FindFirstChildOfClass(a)while not b do task.wait()b=game:FindFirstChildOfClass(a)end return b end end function a.a()local c=a.cache.a if not c then c={c=b()}a.cache.a=c end return c.c end end do local function b()local a={AMPVerifiedTelemetryHundredthsPercentage='0',AdIntegrationEventsThrottlePointsHundredthsPercent='0',AdIntegrationImpressionEventThrottleEventIngestHundredthsPercent='0',AdIntegrationViewableTimeEventThrottleEventIngestHundredthsPercent='0',AdditionalPrePauseStatsHundredthsPercentage='0',AnalyticsCDNProbeInfluxPermyriad='0',AnalyticsForXBoxCrash_JoinInfluxHundredthsPercentage='0',AnalyticsNS1CDNProbeChancePercent='0',AppConfigurationTelemetryNewEventsThrottleHundredthsPercent='0',AppConfigurationTelemetryThrottleHundredthsPercent='0',AssetRequestPointsHundredthsPercent='0',AssetRequestStatsHundredthsPercent='0',AssetResolutionWorkflowStatsHundredthsPercent='0',AssetResolutionWorkflowTelemetryFailureEventThrottleHundredthsPercent='0',AssetServiceComposeDecalAsyncLoggingHundredthsPercentage='0',AssetWorkflowTelemetryEventThrottleDeferredAssetsPerMillionth='0',AssetWorkflowTelemetryEventThrottlePerMillionth='0',AtlasOverflowReportHundredthsPercent2='0',AvatarChatSubsessionStatsEventThrottleHundrethsPercentV2='0',AvatarFacechatLODCameraDisableTelemetryThrottleHundrethsPercent='0',AvatarFacechatPipelinePerformanceTelemetryThrottleHundrethsPercent='0',AvatarFacechatReplicationOverRCCTelemetryThrottleHundrethsPercent='0',BadgesApiUsageTelemetryHundredthsPercent='0',BatchAssetAPIWorkflowStatsHundredthsPercent='0',BatchLogMessageIngestHundredthsPercent='0',BgUpdateRedirectsHttpErrInfluxHundredthsPercentage='0',BrandProjectDecisionTelemetryThrottleHundredths='0',BrowserTrackerIdTelemetryThrottleHundredthsPercent='0',CEVLowMemoryWarningIgnoredTelemetryThrottleHundredthsPercent='0',CEVLowMemoryWarningTelemetryThrottleHundredthsPercent='0',CLI179323ReportHundredthsPercent='0',CLI193954AddCsgDictionaryServiceTelemetrySessionEventHundredths='0',CLI202494ReportThrottleHundredthsPercent='0',CLI46794SendInputTelemetryHundredthsPercentage='0',CLI52064InfluxHundredthsPercentage='0',CLI61964InfluxThresholdHundredths='0',CaaTelemetryThrottleHundredthsPercent='0',CafTelemetryIntegrationAppLaunchTelemetryThrottleHundredthsPercent='0',CanvasGroupRenderPath_ReportHundredthsPercent='0',CapabilityErrorDetailedEventIngestHundredthsPercentage='0',CapabilityErrorDetailedPointsHundredthsPercentage='0',CapabilityRegularUseEventIngestHundredthsPercentage='0',CapabilityRegularUsePointsHundredthsPercentage='0',CapabilityTelemetryThrottleHundredthsPercent='0',CapabilityUnassignedUseEventIngestHundredthsPercentage='0',CapabilityUnassignedUsePointsHundredthsPercentage='0',CharacterLoadingEventConnectionTelemetryThrottleHundredthsPercent='0',ClientConnectionAttemptResultPointsThrottleHundredthsPercent='0',ClientLightingTechnologyChangedTelemetryHundredthsPercent='0',ClientNetworkInfluxHundredthsPercentage='0',ClientReplicatorStatsEventsThrottleHP='0',ClientReportInitExpJobStatsHundredthPercent='0',ClientReportLuaConnectionSignalsInfluxHundrethsPercentage='0',ClientSideUserHashingTelemetryThrottleHundredthsPercent='0',ClientStatsWithFacsBWPerHundPercent='0',CollectAnalyticsForSystemMenu='false',CollectSessionBatteryTelemetry='false',CollectionServicePerformanceTelemetryThrottleHP='0',CollectionsQueryUsageTelemetryEnabled='false',ComponentManagerTelemetryThrottleHundrethsPercent='0',ComponentMapLiveStatsThrottleHundredthsPercent='0',ConfigModuleRequireAttemptReportHundredthsPercentage='0',ConnectionClosedPointsThrottleHundredthsPercent='0',ContentProviderPreloadHangTelemetryHundredthsPercentage='0',CookieProtocolAnalyticsHundredthsPercentage='0',CookieProtocolAnalyticsPriorityHundredthsPercentage='0',CoreGuiRenderOverflowKicksReportHundredthsPercent='0',CoreScriptTelemetryDownSamplingThousandthsPercent='0',CoreScriptsAnalyticsHundredthsPercentage='0',CrashUploadForceFullPercentagePlaceId='0',CrashUploadToBacktracePercentage='0',CrashUploadToSentryWindowsPercentage='0',CsgOperationMetricsHundredthsPercentage='0',DPJProgressHaltReportThrottleHP='0',DataModelPatcherErrorInfluxHundredthsPercentage='0',DataModelPatcherFunnelInfluxHundredthsPercentage='0',DataPingTracerFpsInfoThrottleHundredthsPercent='0',DataStoreInfluxReportNonParsableDataPerMyriad='0',DataStoreInfluxReportNonParsableDataPerMyriadWithKey='0',DestroyedModuleRequireReportHundredthsPercentage='0',DetailedBandwidthStatsInfluxHundrethsPercentage='0',DisconnectReasonDiagThrottlePercent='0',DownloadBandwidthNetworkIdFailInfluxHundredthsPercentage='0',DragDetectorDragAnalyticsThrottleHundredthsPercent='0',DynamicReloaderFailureInfluxHundrethsPercentage='0',DynamicReloaderFileFailureInfluxHundrethsPercentage='0',DynamicTextureManagerReportingHundredthsPercent='0',EditableImageEventStreamReportPercent='0',EditableImageInitLoggingHundredthsPercentage='0',EditableMemoryTelemetryHundredthsPercentage='0',EditableMeshAPIUsageLoggingHundredthsPercentage='0',EditableMeshInitLoggingHundredthsPercentage='0',EditableMeshRuntimeErrorLoggingHundredthsPercentage='0',EditableMeshSessionLoggingHundredthsPercentage='0',EditableMeshUnpublishLoggingHundredthsPercentage='0',EditableSessionTelemetryHundredthsPercentage='0',EmitFSSizeTelemetry='false',EmitFSUploadTelemetry='false',EmitOpTypeInRCCTelemetry='false',EmitSSSnapSizeTelemetry='false',EnableAdRewardNotificationTelemetry='false',EnableAnimatorApiTelemetryToGrafana='false',EnableAudioPlayerTelemetry2='false',EnableAvatarChangeTelemetryJoinDelay='false',EnableAvatarFacechatReplOverRCCTelemetry='false',EnableCCLAbilityUsageTelemetry='false',EnableCCLCustomAbilityPointsSampling='false',EnableCCLLibraryLoadTelemetry='false',EnableCanvasGroupRenderPathTelemetry2='false',EnableCppSoundTelemetry7='false',EnableCrossExperienceVoiceIgnoreLowMemoryWarningTelemetry='false',EnableDLICAdoptionTelemetry='false',EnableDeprecatedPerformPurchaseTelemetry='false',EnableDesktopWebViewTelemetry='false',EnableDesktopWebViewTelemetryUrlField='false',EnableForceOTAAnalytics='false',EnableInExperienceAvatarChangeTelemetry='false',EnableLogCullingTelemetryForControl='false',EnableModifiedAudioTelemetry='false',EnablePartyVoiceMemoryPhaseTelemetry='false',EnablePaymentsProtocolPerformSubscriptionPurchaseTelemetry='false',EnablePerfDataGatherTelemetry2='false',EnablePerfStatsAPI='false',EnablePlayersGetFriendsAsyncTelemetry='false',EnablePreloadingTelemetry='false',EnableRobloxSubscriptionPurchaseEngineTelemetry='false',EnableUploadTelemetry='false',EnableWebGameJoinBtidTelemetry='false',EnableWebLoginTokenTelemetry='false',EngineStabilityRandomDeferReportingPercentage='0',EngineStabilityReportThrottleHundredthsPercent='0',EphemeralStatsInfluxReportingPriorityHundredthsPercent='0',EphemeralStatsInfluxReportingThrottleHundredthsPercent='0',EventIngestInstrumentThrottleHundrethsPercent='0',ExtractPackageDefinition_DehydrationGameRccPointsHundredthsPercent='0',ExtractPackageDefinition_DehydrationTelemetryHundredthsPercent='0',ExtractPackageDefinition_HydrationGameRccPointsHundredthsPercent='0',ExtractPackageDefinition_HydrationTelemetryHundredthsPercent='0',FrustumPerfTelemetryThrottleHP='0',GamePassPurchaseAnalyticsThrottleHundredthsPercent='0',GamePhysicsMetricsReportingHundredthsPercentage='0',GetDiskUsageSamplingPercent='0',GpuHDRSupportReportThrottleHundredthsPercent='0',GraphicsVulkanAnalyticsHundredthPercent='0',GroupsApiUsageTelemetryHundredthsPercent='0',GuiClassUsageAnalytics_ReportHundredthsPercent='0',GuiServiceChromeSignalAPIAnalytics_ReportHundredthsPercent='0',GuiServiceMenuConnectionTelemetry_ReportHundredthsPercent='0',GuiServiceSetMenuOpenTelemetry_ReportHundredthsPercent='0',HSRMismatchTelemetryHundredthsPercentage='0',Http2StatsHundredthsPercent='0',HttpBatchApiShutdownInfluxHundrethsPercentage='0',HttpCacheCleanupMetricsHundredthsPercent='0',HttpConnTrackPointsHundredthsPercent='0',HttpConnXferPointsHundredthsPercent='0',HttpDownloadBandwidthInfluxHundredthsPercentage='0',HttpDownloadBandwidthInfluxHundredthsPercentageV2='0',HttpGAFailureReportPercent='0',HttpInfluxHundredthsPercentage='0',HttpInfluxReportsPerMillion='0',HttpReportCLI111800HundredthsPercent='0',HttpServiceAggregateBandwidthReportThrottleHundredthsPercentage='0',HttpServiceBandwidthReportThrottleHundredthsPercentage='0',HttpServiceEventReportThrottleHundredthPercent='0',HttpServiceOpenCloudReportUrlHundredthsPercentage='0',HttpServicePluginRequestReportThrottleHundredthPercent='0',HttpServiceRequestTimeReportThrottleHundredthsPercentage='0',HttpServiceTlsProbeInfluxHundrethsPercentage='0',HttpServiceTransportFailureInfluxHundrethsPercentage='0',HttpStatsDnsErrorInfluxReportsPerMillion='0',HttpStatsErrorInfluxReportsPerMillion='0',HttpWrapperTelemetryHundredthsPercent='0',HumanoidAssetSwapperOnApplyNewMakeupAssetsLoggingHundredthsPercentage='0',HumanoidSimWorldReportPercentageHundredths='0',HumanoidStateChangeEventIngestThrottleHundrethsPercent='0',IASReportPlaceStatUsageHundrethsPercent='0',ISRInputPingStatsTelemetryThrottleHundredthsPercent='0',IdempotentDevProductPurchaseAnalyticsThrottleHundredthsPercent='0',IkControlTelemetryEventsThrottleHundrethsPercent='0',ImmersiveAdImpressionEventPointsThrottleHundrethsPercent='0',ImmersiveAdLoadPointsThrottleHundredthsPercent='0',ImmersiveAdPerfDataPointsThrottleHundredthsPercent='0',ImmersiveAdProgressPointsThrottleHundredthsPercent='0',ImmersiveAdTeleportEventPointsThrottleHundrethsPercent='0',ImmersiveAdUnloadPointsThrottleHundredthsPercent='0',ImmersiveAdVideoCompletionEventPointsThrottleHundrethsPercent='0',ImmersiveAdViewableImpressionPointsThrottleHundredthsPercent='0',InferredCrashReportToBacktraceThrottleHundredthsPercentage='0',InfluxReportRCCStatsHundredthsPercentage='0',InfluxReportingPackageAnalyticsHundrethsPercent='0',IntegrityCheckedProcessorReportHttpFailureMessageHundredthsPercentage='0',IntegrityCheckedProcessorReportPlayerIntegrityAnalyticsHundredthsPercent='0',InvalidNumPropertyAssignReportHundredthsPercentage='0',InvalidStringAtomReportHundredthsPercentage='0',InvalidTelemetryInputEventThrottleHundredthsPercentage='0',JoinAllInfluxHundredthsPercentage='0',JoinGameFailureInfluxHundredthsPercentage='0',JoinInfluxHundredthsPercentage='0',JoinInfoLengthReportHundredthsPercentage='0',KeyboardLayoutUsage_ReportHundredthsPercent='0',LDLPGSStatsRatePercent='0',LargePropertiesAnalyticsHundredthsPercentage='0',LcDeformerPropertySetEventHundredthsPercentageSentEventIngest='0',LegacyStyleUsed_ReportPercentHundredths='0',LegacyTelemetryStatsActionThrottleHundredthsPercent='0',LibMpTelemetrySamplePermyriad='0',LinkingProtocolInfluxEventIngestsHundredthsPercentage='0',LinkingProtocolInfluxHundredthsPercentage='0',LinkingProtocolInfluxPointsHundredthsPercentage='0',LinkingProtocolInfluxPriorityHundredthsPercentage='0',LmsDisableReportingHundredthPercent='0',LmsInfluxDbHundredthsPercentage='0',LoadAssetAsyncTelemetryThrottleHundredthsPercent='0',LoadAssetTelemetryThrottleHundredthsPercent='0',LoadAssetVersionTelemetryThrottleHundredthsPercent='0',LoadStreamAnimationFailureTelemetryHundredthsPercentage='0',LocServicePerformanceAnalyticsHundredthsPercentage='0',LocalizationAnalyticsSamplesPerMillion='0',LocalizationTableAnalyticsSenderClientToServerSampleRateHundrethsPercent='0',LocalizationTableAnalyticsSenderServerToHttpSampleRateHundrethsPercent='0',LogLineReportingHundredthsPercent='0',LogReportingStatsHundredthsPercent='0',LongAvatarAssetTelemetryThrottleHundredthsPercent='0',LuaGcStatsCycleEphemeralHundrethsPercentage='0',LuaGcStatsEphemeralHundrethsPercentage='0',LuaGcStatsInfluxHundrethsPercentage='0',LuaGcStatsNonDefaultInfluxHundrethsPercentage='0',LuauCodegenAggregateStatsEventHundredthsPercent='0',LuauCodegenStatsEventHundredthsPercent='0',LuauHeapProfilerTelemetryHundredthsPercentage='0',LuauRefinementTelemetryInfluxPriorityHundredthsPercentage='0',LuobuDevPublishAnalyticsHundredthsPercentage='0',MarketplaceApiUsageTelemetryHundredthsPercent='0',MemoryPageFaultsTelemetryEnabledHundredthPercent='0',MeshCompressionSampleRateHundredthsPercent='0',MeshSimplificationLoggingHundredthPercentage='0',MissingDataPingReportThrottleHundredthsPercent='0',NavigationServiceInfluxDbPercentStatsReported='0',NetPermEventReportPerMyriadEventIngest='0',NetworkDataSenderHaltReportThrottleHP='0',NetworkEmulationConfigPointsThrottleHundredthsPercent='0',NetworkFilterReportSizingRemovalCharacterHundrethsPercentage='0',NetworkObjectsStatsHundredthsPercentage='0',NetworkPhysicsSenderHaltReportThrottleHP='0',NetworkReportJDIProcessingKibanaPerHunPercent='0',NewCSGAPISessionStatsHundredthsPercentage='0',NewSettingsEndpointExceptionInfluxPermyriad='0',OpenTelemetrySampleRateHundredthPercent='0',PPJProgressHaltReportThrottleHP='0',PackageAnalyticsHundredthsPercentage='0',PacketErrorInfluxHundredthsPercentage='0',ParallelLuaStatsEventHundredthsPercent='0',ParallelLuaStatsInfluxHundrethsPercentage='0',PathfindingHFBHighMemoryThrottleHundrethsPercentPoints='0',PathfindingHighComputeImplTimeReportThrottleHundrethsPercentPoints='0',PathfindingLargeTileThrottleHundrethsPercentPoints='0',PathfindingPartPositionExceedTileCapacityThrottleHundrethsPercentPoints='0',PathfindingRaycastLoopCapThrottleHundrethsPercentPoints='0',PathfindingStatsPerRequestThrottleHundrethsPercentEIPerRequest='0',PathfindingStatsPerRequestThrottleHundrethsPercentEIPerSession='0',PathfindingStatsPerRequestThrottleHundrethsPercentPoints='0',PerPauseStatsInfluxHundredthsPercentage='0',PercentApiRequestsRecordGoogleAnalytics='0',PercentReportingLeaveGameAnalytics='0',PercentileTelemetryHundredPercent='0',PerfDataAdaptiveTelemetryV2ThrottleHundredthsPercent='0',PerfDataOnTelemetryV2ThrottleHundredthsPercent='0',PerformanceControlComputeTelemetryHundredthPercentageSentEventIngest='0',PerformanceControlComputeTelemetryHundredthPercentageSentPoint='0',PerformanceControlEventIngestHundredthPercentageSent='0',PerformanceControlPointsHundredthPercentageSent='0',PerformanceControlTelemetryHundredthPercentageSentEventIngest='0',PerformanceControlTelemetryHundredthPercentageSentPoint='0',PerformanceTelemetryGlobalThrottleHundredthsPercent='0',PhysicsMemoryTelemetryHundredthsPercentage='0',PlayerApiUsageTelemetryHundredthsPercent='0',PlayerHumanoidTypeAnalyticsReportPercent='0',PlayersApiUsageTelemetryHundredthsPercent='0',PostJoinSetsStatsHundredths='0',PredictedSpawnPrewarmStatsThrottleHP='0',ProductInfoCacheInvalidatedTelemetryHundredthsPercent='0',PurchasePayloadOutcomeTelemetryThrottleHundredthsPercent='0',RCCPhysicsSimulationLoadStatsReportingThresholdPercentHundredths='0',RCCSimulatingInterpolationCorrectionDistanceReportingThresholdPercentHundredths='0',RCCThumbnailReportHundredthsPercent='0',RM3T0CadenceExperimentTelemetryHundredthsPercent='0',RUCalculation_ReportHundredthsPercent='0',RUDryRunTelemetryHundredthsPercent='0',RakNetDecryptionFailureReportHundredthsPercent='0',RakNetMissingPingPongReportThrottleHundredthsPercent='0',RakNetPingTracePointsEventThrottlePerMillion='0',RakNetStoppedProductionReportHundredthsPercentage='0',RaknetBandwidthInfluxHundredthsPercentageV2='0',RaknetDownloadBandwidthInfluxHundredthsPercentage='0',RbxStorageCategoryStatsThrottleHP='0',RbxStorageRollingStatsHundredthsPercent='0',RbxTelemetryForTelemetryBindingsEventThrottleHundredthsPercentage='0',RbxTransportDummyClientPingStatsThrottleHP='0',RbxmFileManagerOperationalEventLoggingThrottleHundredthsPercent='0',RccTemporaryAutosaveLoggingPercentage='0',RealtimeMediaRtcStatsThrottleHundredthsPercent='0',ReceiptHandlingTelemetryEventHundredthsPercent='0',RenderReportShadowMapUpdateTimeHundredthPercent='0',RenderShaderLoadAnalyticsHundredthPercent='0',ReplicatorDataPingReportHundredthPercentage='0',ReplicatorJdiReportThrottlePercent='0',ReplicatorJoinDataItemStatsInfluxHundrethsPercentage='0',ReplicatorJoinDataItemV2StatsInfluxHundrethsPercentage='0',ReplicatorJoinSnapInfluxHundrethsPercentage='0',ReplicatorVariantSpeedReportPerHundredthPercentage='0',ReportAUMPAnalyticsPercentageHundredths='0',ReportAnimationReplicationTelemetry='false',ReportBadGlyphProviderIdHundredthsPercent='0',ReportBaseNetworkMetricsStatsHundredths='0',ReportBasePlayerGuiClassUsageTelemetryHundredthsPercent='0',ReportBatchedRaycastTelemetry='false',ReportCharHashDescriptionLCEventsThrottleHundrethsPercent='0',ReportClientJoinRxStatsHundrethsPercentage='0',ReportClientProcessPacketMetricsStatsHundredths='0',ReportContextActionServiceBindEventsHundrethsPercent2='0',ReportControllerManagerPercent='0',ReportDeadKickCodeUsageDetailedHundredthsPercentage='0',ReportDeadKickCodeUsageHundredthsPercentage='0',ReportDebugCallstackThrottleHundredthPercent='0',ReportDropPktStatsToInflux_HundredthsPercentage='0',ReportGamepadUsageEventThrottleHundrethsPercent='0',ReportHangStatusThrottleHundredthPercent='0',ReportHumanoidRigPercentageHundredths='0',ReportInteractivitySelectionModeSummaryEventThrottleHundrethsPercent='0',ReportJoinDataItemCacheEfficiencyHundrethsPercentage2='0',ReportJoinDataItemV2CacheEfficiencyHundrethsPercentage2='0',ReportJoinInstaceStatsToEventIngestHundredthsPercent='0',ReportLatencyStatsHundredthsPercentage='0',ReportLightTypeTelemetry='false',ReportLodDataStatsHundredthsPercentage='0',ReportManifestParseLoadingErrorHundrethsPercentage='0',ReportMeshLodTelemetry='false',ReportMeshManagerUsedUnusedTelemetry='false',ReportMeshManagerVersionTelemetry='false',ReportMeshStreamingTelemetry3='false',ReportNetworkSyncMemoryUsage2HundredthsPercentage='0',ReportOutputDeviceInfoEventRateHundredthsPercentage='0',ReportOutputDeviceInfoRateHundredthsPercentage='0',ReportParameterContentHundredthsPercent='0',ReportPath2DAnalyticsEnabled_Perf='false',ReportPath2DInstanceAPICallsHundrethsPercent='0',ReportPath2DRecomputeTimeHundrethsPercent='0',ReportPhysicsFPSStatsForInfluxHundredthsPercentage='0',ReportRTLSupportValueThrottleHundrethsPercent='0',ReportRaknetDeferredTimeMsHundredthsPercentage='0',ReportRbxTransportTimeDifferenceTelemetry='false',ReportRbxTransportTimeInitializationTelemetry='false',ReportRecordingDeviceInfoEventRateHundredthsPercentage='0',ReportRecordingDeviceInfoRateHundredthsPercentage='0',ReportReplicateDestroySettingInfluxHundredthsPercentage='0',ReportReplicatorSessionSummaryStatsToInfluxHundredthsPercent='0',ReportReplicatorStatsToInfluxHundredthsPercent='0',ReportRigDescriptionCountTelemetry='false',ReportSimulationToFBLatencyInfluxHundredthsPercentage='0',ReportTextScraperHttpFailureMessageHundredthsPercentage='0',ReportTextureStreamingTelemetry7='false',ReportTimeBetweenTTClientHundredthsPercentage='0',ReportTimeBetweenTTServerHundredthsPercentage='0',ReportTopReplicationContainerAndAvatarStatsHundredths='0',ReportUserInputServiceGestureEventsHundrethsPercent='0',ReportVREnabledEventThrottleHundrethsPercent3='0',ReportVRRefreshRateChangeBelowLowerBoundThrottleHundrethsPercent='0',ReportVirtualCursorEventThrottleHundrethsPercent3='0',ReportollectionServiceEventThrottleHundrethsPercent='0',RestrictedReadStatsHundredthsPercent='0',RobloxTelemetryAvatarEditorServiceItemDetailsBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryAvatarMetricsTrackSingularAssetRequestThrottleHundredthsPercent='0',RobloxTelemetryClientDisconnectEventsThrottleHundredthsPercent='0',RobloxTelemetryClientDisconnectPointsThrottleHundredthsPercent='0',RobloxTelemetryDeveloperSubscriptionProductInfoAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryGamePassOwnershipBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryGamePassesProductInfoBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryGetBundleDetailsBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryLoadTestEndThrottleHundredthsPercent='0',RobloxTelemetryLoadTestEndV2ThrottleHundredthsPercent='0',RobloxTelemetryLoadTestStartThrottleHundredthsPercent='0',RobloxTelemetryLogDeleteFailureEventThrottleHundredthsPercent='0',RobloxTelemetryMarketplaceDeprecatedSubscriptionFuncUseThrottleHundredthsPercent='0',RobloxTelemetryPacketMissFrameWindowMetricsThrottleHundredthsPercent='0',RobloxTelemetryProductInfoBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryProductInfoBatchingValidationAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryRankProductsBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryRccDisconnectEventsThrottleHundredthsPercent='0',RobloxTelemetryRccDisconnectPointsThrottleHundredthsPercent='0',RobloxTelemetryRealtimeConnectionEventsThrottleHundredthsPercent='0',RobloxTelemetryRealtimeEventsThrottleHundredthsPercent='0',RobloxTelemetrySharedStringReplicationPointsThrottleHundredthsPercent='0',RobloxTelemetryStatThresholdHundredthsPercent='0',RobloxTelemetryTopRecommendedProductsBatchingAnalyticsThrottleHundredthsPercent='0',RuntimeContentTelemetryHundredthsPercentage='0',RuntimeInjectorTelemetryThrottleHundredthsPercent='0',RuppDeserializationErrorReportHundredthsPercent='0',ScreenGuiSafeAreaPropertiesAnalyticsEventIngest_ReportHundredthsPercent='0',ScreenGuiTopbarSafeInsetsAnalyticsEventIngest_ReportHundredthsPercent='0',ScreenTimeStatReporterToInfluxHundredthsPercentage='0',ScriptContextTelemetryThrottleHundredthsPercent='0',SendJoinTimeDeltasToDiagLuobu_HundredthsPercentage='0',SendJoinTimeDeltasToDiag_HundredthsPercentage='0',SendLegacyChatTelemetry='false',SendLowMemoryTelemetry2='false',SendRenderFidelityTelemetry2='false',SendScreenOrientationToEventIngestHundredthsPercentage='0',ServerReportRakNetBandwidthTelemetryHundredthsPercentage='0',ServerStatsReportingPerHundPercent='0',SessionPauseStatsInfluxHundredthsPercentage='0',SessionReportAppSuccessEventIngestThrottleHundredthsPercent='0',SessionReportAppSuccessPointsThrottleHundredthsPercent='0',SessionReportCrashErrorEventIngestThrottleHundredthsPercent='0',SessionReportCrashErrorPointsThrottleHundredthsPercent='0',SessionReportSuccessEventIngestThrottleHundredthsPercent='0',SessionReportSuccessPointsThrottleHundredthsPercent='0',SessionStreamTotalStatsThrottleHP='0',SimAeroDedupCollisionTelemetryHundredthsPercentage='0',SimFluidSaveOrPublishStatsHundredthsPercentage='0',SimFluidSessionStatsHundredthsPercentage='0',SimPhysicsSteppingMethodStatsHundredthsPercentage='0',SimReportAveWorldstepTimeEventIngestPercent='0',SimReportAveWorldstepTimePercent='0',SlimControllerACRRequestEventEventIngestThrottleHundredthsPercent='0',SlimControllerACRRequestEventPointsThrottleHundredthsPercent='0',StrictStringConvertReportHundredthsPercentage='0',StyleQueryUsageAnalytics_ReportHundredthsPercent='0',StylingAnalyticsHundredthsPercentage='0',StylingAnalyticsPostGameSessionEventHundredthsPercentage='0',SurfaceControllerErrorTelemetryThrottleHundredthsPercent='0',TaskLibExclusiveReportHundredthsPercentage='0',TaskLibReportBadDesynchronizeCallHundrethsPercentage='0',TaskLibReportBadSynchronizeCallHundrethsPercentage='0',TcClientReplicatorStatsEventsThrottleHP='0',TcServerReplicatorStatsEventsThrottleHP='0',TeamCreateSaveCompressionFailureTelemetryThrottleHundredthsPercent='0',TelemetryContextInfoMismatchThrottleHundredthPercent='0',TelemetryProfilerHundredthsPercentage='0',TelemetryStressTestPerMyriad='0',TelemetryStressTestPerMyriad2='0',TeleportClientNetworkErrorInfluxHundredthsPercentage='0',TeleportErrorDebugInfluxHundredthsPercentage='0',TeleportExceptionInfluxHundredthsPercentage='0',TeleportV2InvocationsAnalyticsInfluxHundredthsPercentage='0',TeleportV2InvocationsInfluxHundredthsPercentage='0',TeleportV2TeleportSuccessInfluxHundredthsPercentage='0',TeleportValidationErrorInfluxHundredthsPercentage='0',TextChatServiceRoundtripLatencySampleRateHundrethsPercent='0',TextChatTelemetrySendAsyncFailureThrottlePermyriad='0',TextSafetyAnalyticsSenderClientToServerSampleRateHundrethsPercent='0',TextScraperReportMatchedExpiredSourceHundredthsPercent='0',TextUsageData_ReportHundredthsPercent='0',TouchQueueMetricsInfluxHundredthsPercentage2='0',TraceRouteTelemetryRealThrottleHundredthsPercent='0',TraceRouteTelemetryThrottleHundredthsPercent='0',TrackingGcStatsHundredths='0',UICornerStats_ReportHundredthsPercent='0',UIDragDetectorDragAnalyticsThrottleHundredthsPercent='0',UIListLayoutStats_ReportHundredthsPercent2='0',UIPerfSplitCoreDev_ReportHundredthsPercent2='0',UISYS1483_ReportRatePercentHundredths='0',UIScrollingTime_ReportHundredthsPercent2='0',UIShadowStats_ReportHundredthsPercent='0',UIStylingUpdateTime_ReportHundredthsPercent='0',UITimeOnGameLoaded_ReportHundredthsPercent='0',Vector3CurveTelemetryEventsThrottleHundrethsPercent='0',VideoFrameErrorMetricsReportHundredthsPercent='0',VideoMetricsABRReportPlaySessionHundredthsPercent='0',VideoMetricsClientHundredthsPercent='0',VideoMetricsClientHundredthsPercentMomentsOverride='0',VideoMetricsServiceHundredthsPercent='0',VideoOldEncryptedVideoFormatMetricsReportHundredthsPercent='0',VideoRCCMetricsReportHundredthsPercent='0',VideoSamplerCreatedHundredthsPercent='0',VideoSamplerGetSamplesAtTimesAsyncHundredthsPercent='0',VideoServiceMetricsEventstreamReportHundredthsPercent='0',VideoStatsInfluxReportHundredthsPercent='0',VideoStatsInfluxReportHundredthsPercentMomentsOverride='0',VideoTTFFMetricsReportHundredthsPercent='0',VideoTTFFMetricsReportHundredthsPercentMomentsOverride='0',VideoThumbnailMetricsReportHundredthsPercent='0',VoiceChatCallEndTelemetryHundredthsPercentage='0',VoiceChatNoIceCandidatesTelemetryHundredthsPercentage='0',VoiceChatPeerConnectionFailedTelemetryThrottleHundredthsPercent='0',VoiceRtcStatsEventIngestThrottleHundredthsPercent='0',VoiceRtcStatsSplitEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsChangePerUserEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsJoinEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsLeaveEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsPointsThrottleHundredthsPercent='0',WHAM1707UploadFailureTelemetryPercent='0',WeakExpiredRequireReportHundredthsPercent='0',WebSocketConnectResultPointsHundredthsPercent='0',WebSocketDisconnectPointsHundredthsPercent='0',WebStreamClientEventReportThrottleHundredthPercent='0',WinLinkingProtocolInfluxHundredthsPercentage='0',WinLinkingProtocolInfluxPriorityHundredthsPercentage='0',WindowsNewWebBrowserTelemetryThrottleHundredthsPercent='0',WindowsWebViewTelemetryThrottleHundredthsPercent='0',WiringApiEventIngestHundredthsPercent='0',WiringApiReportingHundredthsPercent='0',WrapDeformerCreationLoggingHundredthsPercentage='0',kAssetsUploadApiFlowTelemetryEventLoggingPerMyriad='0',WrapLayeredDeformerTextureTransferLoggingHundredthsPercentage='0',WrapTextureTransferOnPerformTransferLoggingHundredthsPercentage='0'}return
a end function a.b()local c=a.cache.b if not c then c={c=b()}a.cache.b=c end return c.c end end do local function b()local a=pcall local b=error local c=rawget local d=getfenv local e=setfenv local f=table.pack local g=table.unpack local h=task.spawn local i=coroutine.running local j=coroutine.yield local k=debug local l=k.getmemorycategory local k=k.setmemorycategory local m={}local n='PlotController'local o={'cloneref','getrenv','getupvalues','getnamecallmethod','superflow_bytecode'}local p={RemoteEvent=true,RemoteFunction=true,UnreliableRemoteEvent=true,Connect=true,ConnectUnreliable=true,Invoke=true}local q local function r()local b,e=a(b,'bahah')if b or e~='bahah'then return'error'end local b=l()if b==''or b=='--'then return'category'end for b=1,64 do local a,b=a(d,b)if not a then if b=='attempt to call a nil value'then return'nilcall'end break end if b.script and b._G and b.shared and not c(b,'_G')and not c(b,'shared')then return'proxy'end for a,a in o do if b[a]then return a end end end return nil end local function b(b,c,...)e(0,m)k(n)local d=r()if d then b.Result=f(false,"unsafe stack: "..d)else local d=b.Net b.Result=f(a(d[c],d,...))end b.Done=true if b.Waiting then h(b.Caller)end end local function a(a)e(0,m)k(n)a.Reason=r()end e(r,m)e(b,m)e(a,m)local function c()if q then return q end local a=game:GetService'ReplicatedStorage':FindFirstChild'Packages'local a=a and a:FindFirstChild'Net'if not(a and a:IsA"ModuleScript")then return nil,'no net module'end local a,b=pcall(require,a)if not a or type(b)~='table'then return nil,'net require failed: '..tostring(b)end q=b return b end local function d(a,...)if not p[a]then return false,"unknown net method: "..a end local c,d=c()if not c then return false,d end local c={Net=c,Waiting=false,Done=false,Caller=i()}h(b,c,a,...)if not c.Done then c.Waiting=true j()end local a=c.Result return g(a,1,a.n)end local function b()local b={}h(a,b)return b.Reason end return{Call=d,Check=b}end function a.d()local c=a.cache.d if not c then c={c=b()}a.cache.d=c end return c.c end end do local function b()

local a = a.d()

				local NL, NLn, NLt0 = {}, 0, os.clock()
				local function nlog(s)
					NLn += 1
					if NLn > 400 then
						return
					end
					NL[#NL + 1] = string.format("%7.2f  %s", os.clock() - NLt0, s)
					pcall(writefile, "aeterna_net.txt", table.concat(NL, "\n"))
				end
				nlog("resolver up | PlaceId " .. tostring(game.PlaceId) .. " PlaceVersion " .. tostring(game.PlaceVersion) .. " JobId " .. string.sub(game.JobId, 1, 8))
				local b = os.clock
				local c = task.wait
				local d = task.spawn
				local e = string.match
				local f = math.min
				local g = {
					UseItem = "441e3c00-cb3d-44be-ad0b-043707454ffe",
					["Tools/Flash/Activate"] = "8799141b-e076-4574-b97b-cfc34d6862d5",
					["Tools/Waverider/Boost"] = "33bad560-5899-4df5-9c12-bbe3d12979a8",
					["Tools/SantasSleigh/DropPresent"] = "c9f77b75-33cd-43ac-af8c-496bee8132d5",
					["Tools/CupidsWings/Invisibility"] = "f11d182b-c99c-4198-bbe2-6079289645ae",
					["Tools/FlyingBee/Attack"] = "3b4c9636-0651-48ff-9788-4a4b4637b786",
				}
				local h = { ["RE/"] = "RemoteEvent", ["RF/"] = "RemoteFunction" }
				local i = false
				local j = false
				local k = {}
				local l = {}
				local m = {}
				local function n()
					local a = game:FindFirstChildOfClass("ReplicatedStorage")
					local a = a and a:FindFirstChild("Packages")
					return a and a:FindFirstChild("Net")
				end
				local function o(a)
					nlog("RESOLVER DEAD (stale): " .. tostring(a) .. " -> every lookup returns nil from here")
					j = true
				end
				local p, q = -1, 0
				local function r(a)
					local a = #a:GetChildren()
					if a ~= p then
						p, q = a, b()
					end
					return a >= 100 and b() - q >= 0.2
				end
				local function p(d)
					if i then
						return true
					end
					local d = b() + d
					while not j do
						local e = n()
						if e and (workspace:GetAttribute("EventServiceLTM") or time() > 10 or r(e)) then
							local a = a.Check()
							if a then
								o("unsafe stack at load: " .. a)
								return false
							end
							nlog("net loaded: " .. #e:GetChildren() .. " remotes in Packages.Net, stack check clean")
							i = true
							return true
						end
						if b() >= d then
							if d > 0 and not l.__waitLogged then
								l.__waitLogged = true
								nlog("load wait timed out: Net folder " .. (e and (#e:GetChildren() .. " kids") or "MISSING") .. ", time() " .. string.format("%.1f", time()))
							end
							return false
						end
						c(0.100059791709)
					end
					return false
				end
				local function i(c, f, g, h)
					l[f] = true
					d(function()
						local t0 = b()
						task.delay(3, function()
							if l[f] then
								nlog("PENDING >3s (Net call hasn't returned) " .. f)
							end
						end)
						local a, c = a.Call(c, g)
						l[f] = nil
						if a and typeof(c) == "Instance" then
							nlog(string.format("OK   %s -> %s (%s) %.2fs", f, c.Name, c.ClassName, b() - t0))
							k[f] = c
							return
						end
						nlog(string.format("FAIL %s | ok=%s ret=%s (%s) %.2fs", f, tostring(a), tostring(c), typeof(c), b() - t0))
						m[f] = b() + 5
						if not a and type(c) == "string" and e(c, "^unsafe") then
							o(c)
						end
					end)
				end
				local function d(a, d, e)
					local j = a .. d
					local n = k[j]
					if n and n.Parent then
						return n
					end
					local a = h[a]
					if not a or not p(e or 0) then
						return nil
					end
					local h = m[j]
					if h and b() < h then
						return nil
					end
					if not l[j] then
						i(a, j, g[d] or d, d)
					end
					local a = b() + f(e or 0, 1)
					while not k[j] and l[j] and b() < a do
						c(0.050084652777)
					end
					return k[j]
				end

				local SCR, KEYOF = {}, {}
				do
					local CUR = {
						hold = "44a4f119-e7a3-42e2-a8db-683123d65b0e",
						steal = "1ff45f21-eb94-4ded-af51-96cd52fd51a8",
						delivery = "a1b620b6-d442-44fb-b283-9ed46d44f22c",
						useitem = "441e3c00-cb3d-44be-ad0b-043707454ffe",
						cloneswap = "61e9ea0e-5b48-4408-94fc-046c519b8122",
						flash = "8799141b-e076-4574-b97b-cfc34d6862d5",
						wave = "33bad560-5899-4df5-9c12-bbe3d12979a8",
						bee = "3b4c9636-0651-48ff-9788-4a4b4637b786",
						sleigh = "c9f77b75-33cd-43ac-af8c-496bee8132d5",
						cupid = "f11d182b-c99c-4198-bbe2-6079289645ae",
						grapple = "75c9466d-e4c0-4b02-b26a-c3615fcc1e42",
					}
					for k, v in CUR do
						KEYOF[v] = k
					end

					local ARGK = {
						["94fa9dee-cfa2-4cc2-ac2a-0659e5169fac"] = "hold",
						["173cd914-bfdd-4c77-80bc-86864bd1ecb4"] = "hold",
						["859270da-f6e7-4110-af2e-4c58fa259c75"] = "steal",
						["b231811b-fa22-4265-81fe-424ea71ddb92"] = "steal",
						["ac28d486-82cf-438e-9bc3-566ef66cc4ce"] = "delivery",
					}
					local PAT = "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$"
					local genv_ = getgenv and getgenv() or {}
					local gsc = rawget(genv_, "getscriptclosure") or getscriptclosure or rawget(genv_, "getscriptfunction")
					local gk = (debug and debug.getconstants) or getconstants
					local gp = (debug and debug.getprotos) or getprotos
					local log = {}
					local function say(s)
						log[#log + 1] = s
					end

					local function funcs(scr)
						local out = {}
						if typeof(scr) ~= "Instance" or not scr:IsA("LuaSourceContainer") then
							return out
						end
						local ok, cl = pcall(gsc, scr)
						if not ok or type(cl) ~= "function" then
							return out
						end
						local seen = {}
						local function walk(f, depth)
							if seen[f] or depth > 8 then
								return
							end
							seen[f] = true
							local u = {}
							local okK, ks = pcall(gk, f)
							if okK and type(ks) == "table" then
								for _, k in ks do
									if type(k) == "string" and string.match(k, PAT) then
										u[#u + 1] = k
									end
								end
							end
							out[#out + 1] = u
							local okP, ps = pcall(gp, f)
							if okP and type(ps) == "table" then
								for _, q in ps do
									walk(q, depth + 1)
								end
							end
						end
						walk(cl, 0)
						return out
					end
					local function scriptsUnder(inst)
						local l = {}
						if not inst then
							return l
						end
						if inst:IsA("LuaSourceContainer") then
							l[1] = inst
						end
						for _, x in inst:GetDescendants() do
							if x:IsA("LuaSourceContainer") then
								l[#l + 1] = x
							end
						end
						return l
					end

					local function argKeyed(scr, key)
						local cand, n = {}, 0
						for _, u in funcs(scr) do
							local has = false
							for _, id in u do
								if ARGK[id] == key then
									has = true
								end
							end
							if has then
								for _, id in u do
									if not ARGK[id] and not cand[id] then
										cand[id] = true
										n += 1
									end
								end
							end
						end
						if n == 1 then
							return next(cand)
						end
						say(key .. ": " .. n .. " candidates in " .. (scr and scr.Name or "?") .. ", skipped")
						return nil
					end
					local function unique(list, key, skip)
						local cand, n = {}, 0
						for _, scr in list do
							for _, u in funcs(scr) do
								for _, id in u do
									if not ARGK[id] and id ~= skip and not cand[id] then
										cand[id] = true
										n += 1
									end
								end
							end
							task.wait()
						end
						if n == 1 then
							return next(cand)
						end
						say(key .. ": " .. n .. " candidates, skipped")
						return nil
					end

					local KNOWN = {
						hold = { "44a4f119-e7a3-42e2-a8db-683123d65b0e", "cb528b80-f00e-4720-a499-1c9e14a8972e", "013cd365-e1d8-4228-baf9-fae8834008c7" },
						steal = { "1ff45f21-eb94-4ded-af51-96cd52fd51a8", "704dddb7-312c-422b-b702-e6d46f330d1e", "29321064-75da-47b2-9b1b-5fdc8e980e1b" },
						delivery = { "a1b620b6-d442-44fb-b283-9ed46d44f22c", "715846ec-c7d0-4a35-b3c8-d1c4e2f9f29c", "9153258f-7a54-4d9e-9695-378f1025ac5b" },
						useitem = { "441e3c00-cb3d-44be-ad0b-043707454ffe", "ad5aa71a-68eb-416f-bcfb-34ee5878475c", "d0526927-ea94-4baa-886e-d6b7dc22c96b", "a8ce5ca6-60fa-4138-95d3-2895950cd7b0" },
						cloneswap = { "61e9ea0e-5b48-4408-94fc-046c519b8122", "fc448955-aa13-4385-bd0f-df0b61d9ac62", "7090e3b4-7d50-442b-bc59-f437d59e7649" },
						flash = { "8799141b-e076-4574-b97b-cfc34d6862d5", "4f5f07ae-951e-4df5-9736-a449669fd652", "61a1f29b-bc07-4d3b-b1ff-f40f82e35106" },
						wave = { "33bad560-5899-4df5-9c12-bbe3d12979a8", "6fe26aa3-060e-47c5-854a-e86e712b65ee", "a352d30e-f375-48c6-996e-f5ea8a92ad34" },
						bee = { "3b4c9636-0651-48ff-9788-4a4b4637b786", "a5e2182c-b79d-41bd-bbcc-3ec3591e1e30", "10327c49-a920-45d9-8478-b7d97c89e63a" },
						sleigh = { "c9f77b75-33cd-43ac-af8c-496bee8132d5", "b15a631e-4007-4a32-9a4b-56f26f6e835e", "5454897d-6db1-4649-909e-1d662c232343" },
						cupid = { "f11d182b-c99c-4198-bbe2-6079289645ae", "cbc27d8d-b5eb-4460-a642-87780ce39644", "d3d4863c-e9c7-4580-a440-ba4c8d8a54fc" },
						grapple = { "75c9466d-e4c0-4b02-b26a-c3615fcc1e42" },
					}
					local ORDER = { "hold", "steal", "delivery", "useitem", "cloneswap", "flash", "wave", "bee", "sleigh", "cupid", "grapple" }
					local function run()
						local RS_ = game:GetService("ReplicatedStorage")
						local ver = tostring(game.PlaceVersion)
						local file = "Aeterna/routes_v" .. ver .. ".json"
						local posFile = "Aeterna/route_pos.json"
						local Http = game:GetService("HttpService")
						pcall(function()
							if not isfolder("Aeterna") then
								makefolder("Aeterna")
							end
						end)
						local okR, cached = pcall(function()
							return Http:JSONDecode(readfile(file))
						end)

						if okR and type(cached) == "table" and cached.hold and cached.steal then
							for k, v in cached do
								if CUR[k] and type(v) == "string" and string.match(v, PAT) then
									SCR[k] = v
								end
							end
							say("loaded cache " .. file)
						elseif type(gsc) ~= "function" or type(gk) ~= "function" then
							say("executor lacks getscriptclosure/getconstants, scraper off")
						else
							if not game:IsLoaded() then
								game.Loaded:Wait()
							end
							local okP, POS = pcall(function()
								return Http:JSONDecode(readfile(posFile))
							end)
							if not okP or type(POS) ~= "table" then
								POS = {}
							end
							POS.steal = POS.steal or { p = "ReplicatedStorage.Classes.PlotClient", f = 1, u = 6, n = 8 }
							POS.delivery = POS.delivery or { p = "ReplicatedStorage.Classes.PlotClient", f = 1, u = 7, n = 8 }
							local Classes = RS_:WaitForChild("Classes", 30)
							local Items = RS_:WaitForChild("Items", 30)
							local Ctl = RS_:FindFirstChild("Controllers")
							local IC = Ctl and Ctl:FindFirstChild("ItemController")
							local PlotClient = Classes and Classes:WaitForChild("PlotClient", 30)
							local AnimalPrompt = PlotClient and PlotClient:FindFirstChild("AnimalPrompt")
							local function item(n)
								return Items and Items:FindFirstChild(n)
							end
							local cl_ = RS_:FindFirstChild("Client")
							local SCRIPTS = {
								hold = { AnimalPrompt },
								steal = { PlotClient },
								delivery = { PlotClient },
								cloneswap = scriptsUnder(item("Quantum Cloner")),
								wave = scriptsUnder(item("Waverider")),
								bee = scriptsUnder(item("Flying Bee")),
								sleigh = scriptsUnder(item("Santa's Sleigh")),
								cupid = scriptsUnder(item("Cupid's Wings")),
								flash = (#scriptsUnder(item("Flash Teleport")) > 0) and scriptsUnder(item("Flash Teleport")) or scriptsUnder(cl_ and cl_:FindFirstChild("FlashController")),
								grapple = scriptsUnder(item("Grapple Hook")),
							}
							for _, x in scriptsUnder(IC and IC:FindFirstChild("GrappleHookController")) do
								SCRIPTS.grapple[#SCRIPTS.grapple + 1] = x
							end

							local FC = {}
							local function F(scr)
								local f = FC[scr]
								if not f then
									f = funcs(scr)
									FC[scr] = f
								end
								return f
							end
							local function path(scr)
								local ok, n = pcall(function()
									return scr:GetFullName()
								end)
								return ok and n or "?"
							end

							local learned = 0
							local function learn(key)
								local want = {}
								for _, id in KNOWN[key] or {} do
									want[id] = true
								end
								for _, scr in SCRIPTS[key] or {} do
									for fi, u in F(scr) do
										for ui, id in u do
											if want[id] then
												POS[key] = { p = path(scr), f = fi, u = ui, n = #u }
												learned += 1
												return id
											end
										end
									end
								end
								return nil
							end
							local function byPos(key)
								local ps = POS[key]
								if type(ps) ~= "table" then
									return nil
								end
								for _, scr in SCRIPTS[key] or {} do
									if path(scr) == ps.p then
										local u = F(scr)[ps.f]
										if u and #u == ps.n and u[ps.u] then
											return u[ps.u]
										end
										say(key .. ": position mismatch in " .. ps.p .. " (fn " .. tostring(ps.f) .. " has " .. tostring(u and #u) .. " ids, learned " .. tostring(ps.n) .. ")")
										return nil
									end
								end
								return nil
							end

							do
								local count, best, bn = {}, nil, 0
								local pool = scriptsUnder(Items)
								for _, x in scriptsUnder(IC) do
									pool[#pool + 1] = x
								end
								for i, scr in pool do
									local seenS = {}
									for _, u in F(scr) do
										for _, id in u do
											if not seenS[id] then
												seenS[id] = true
												count[id] = (count[id] or 0) + 1
												if count[id] > bn then
													best, bn = id, count[id]
												end
											end
										end
									end
									if i % 8 == 0 then
										task.wait()
									end
								end
								if best and bn >= 5 then
									SCR.useitem = best
									say("useitem: shared by " .. bn .. " item scripts")
								else
									say("useitem: no shared uuid (best " .. bn .. ")")
								end
							end
							local ui = SCR.useitem
							for _, key in ORDER do
								if key ~= "useitem" then
									local how
									local id = learn(key)
									if id then
										how = "known id present"
									end
									if not id then
										if key == "steal" or key == "delivery" then
											id = argKeyed(PlotClient, key)
											how = id and "same fn as arg key"
										else
											id = unique(SCRIPTS[key] or {}, key, ui)
											how = id and "only id in script"
										end
									end
									if not id then
										id = byPos(key)
										how = id and "learned position"
									end
									SCR[key] = id
									if id then
										say(key .. ": " .. how)
									else
										local n = 0
										for _, scr in SCRIPTS[key] or {} do
											for _, u in F(scr) do
												n += #u
											end
										end
										say(key .. ": NOT FOUND (" .. #(SCRIPTS[key] or {}) .. " scripts, " .. n .. " uuid consts, position " .. (POS[key] and "known" or "never learned") .. ")")
									end
								end
							end
							pcall(function()
								if learned > 0 then
									writefile(posFile, Http:JSONEncode(POS))
								end
								local save = {}
								for k, v in SCR do
									save[k] = v
								end
								if next(save) then
									writefile(file, Http:JSONEncode(save))
								end
							end)
							say("scraped v" .. ver .. ", learned " .. learned .. " positions")
						end
						for _, k in ORDER do
							local s = SCR[k]
							say(string.format("%-9s scraped %s | hardcoded %s %s", k, tostring(s), CUR[k], s == nil and "" or (s == CUR[k] and "SAME" or "DIFF")))
						end
						pcall(writefile, "aeterna_routes.txt", os.date("%H:%M:%S") .. "  PlaceVersion " .. ver .. "\n" .. table.concat(log, "\n"))
					end
					task.spawn(function()
						local okRun, err = pcall(run)
						if not okRun then
							pcall(writefile, "aeterna_routes.txt", "scraper error: " .. tostring(err) .. "\n" .. table.concat(log, "\n"))
						end
					end)
				end

				local FB = {
					["44a4f119-e7a3-42e2-a8db-683123d65b0e"] = { "cb528b80-f00e-4720-a499-1c9e14a8972e", "013cd365-e1d8-4228-baf9-fae8834008c7" }, 
					["1ff45f21-eb94-4ded-af51-96cd52fd51a8"] = { "704dddb7-312c-422b-b702-e6d46f330d1e", "29321064-75da-47b2-9b1b-5fdc8e980e1b" }, 
					["a1b620b6-d442-44fb-b283-9ed46d44f22c"] = { "715846ec-c7d0-4a35-b3c8-d1c4e2f9f29c", "9153258f-7a54-4d9e-9695-378f1025ac5b" }, 
					["441e3c00-cb3d-44be-ad0b-043707454ffe"] = { "ad5aa71a-68eb-416f-bcfb-34ee5878475c", "d0526927-ea94-4baa-886e-d6b7dc22c96b", "a8ce5ca6-60fa-4138-95d3-2895950cd7b0" }, 
					["61e9ea0e-5b48-4408-94fc-046c519b8122"] = { "fc448955-aa13-4385-bd0f-df0b61d9ac62", "7090e3b4-7d50-442b-bc59-f437d59e7649" }, 
					["8799141b-e076-4574-b97b-cfc34d6862d5"] = { "4f5f07ae-951e-4df5-9736-a449669fd652", "61a1f29b-bc07-4d3b-b1ff-f40f82e35106" }, 
					["33bad560-5899-4df5-9c12-bbe3d12979a8"] = { "6fe26aa3-060e-47c5-854a-e86e712b65ee", "a352d30e-f375-48c6-996e-f5ea8a92ad34" }, 
					["3b4c9636-0651-48ff-9788-4a4b4637b786"] = { "a5e2182c-b79d-41bd-bbcc-3ec3591e1e30", "10327c49-a920-45d9-8478-b7d97c89e63a" }, 
					["c9f77b75-33cd-43ac-af8c-496bee8132d5"] = { "b15a631e-4007-4a32-9a4b-56f26f6e835e", "5454897d-6db1-4649-909e-1d662c232343" }, 
					["f11d182b-c99c-4198-bbe2-6079289645ae"] = { "cbc27d8d-b5eb-4460-a642-87780ce39644", "d3d4863c-e9c7-4580-a440-ba4c8d8a54fc" }, 
				}
				local function rf(kind, name, t)

					local cur = g[name] or name
					local sk = KEYOF[cur] and SCR[KEYOF[cur]]
					local r
					if sk then
						r = d(kind, sk, t)
						if r or sk == cur then
							return r
						end
					end
					r = d(kind, name, t)
					if r then
						return r
					end
					local fb = FB[cur]
					if fb then
						for _, id in ipairs(fb) do
							r = d(kind, id, t)
							if r then
								return r
							end
						end
					end
					return nil
				end
				return {
					Resolve = rf,
					Load = p,
					Call = a.Call,
					Stale = function()
						return j
					end,
					Event = function(a)
						return (rf("RE/", a))
					end,
					Function = function(a)
						return (rf("RF/", a))
					end,
				}
end
 function a.e()local
c=a.cache.e if not c then c={c=b()}a.cache.e=c end return c.c end end do local function b()local b=a.a()local a=a.e()local c='^%x+%-%x+%-%x+%-%x+%-%x+$'local function d(a,b)local c=type(a)~='table'local a=if c then string.split(tostring(a),'.')else a local b,d,e=b for f=1,#a do e=a[f]if c then e=tonumber(e)or e end local a=b[e]if a==nil then return nil,b,e end d,b=b,a end return b,d,e end local function e(a,b)local a,c,d=d(b[1],a)local b,e,f=b[2],b[3],b[4]if'Changed'==b then if c then c[d]=e end elseif type(a)~='table'then return elseif'ArrayInsert'==b then table.insert(a,f,e)elseif b=='ArrayRemoved'then table.remove(a,f)elseif b=='DictionaryInsert'then a[f]=e elseif b=='DictionaryRemoved'then a[f]=nil end end return function()local d={}local f={}local g={}local function h(a)for b in g do task.spawn(b,a)end end local function i(r,b)local n=0 while true do n+=1 local ok,res=pcall(r.InvokeServer,r,b)if ok and type(res)=="table"then d[b]=res h(b)return end if n>=10 then local P=workspace:FindFirstChild"Plots"if not(P and P:FindFirstChild(b))then return end end task.wait(math.min(n,3))r=a.Function"Synchronizer/RequestData"or r end end local function j(a,b)a.OnClientEvent:Connect(function(a)local c=d[b]if type(a)~='table'or not c then return end for a,a in a do if type(a)=="table"then pcall(e,c,a)end end h(b)end)end task.spawn(function()task.spawn(function()while not a.Function'Synchronizer/RequestData'do task.wait()end end)local e=b"Workspace":WaitForChild'Plots'while true do local g=false local k=a.Function'Synchronizer/RequestData'if not k then if a.Stale()then return end g=true end for b,b in e:GetChildren()do local b=b.Name if not b:match(c)or f[b]then continue end f[b]=true task.spawn(function()local c repeat c=a.Event('Synchronizer/Channel/Index/'..b)if not c then task.wait()end until c j(c,b)local c repeat c=a.Function'Synchronizer/RequestData'if not c then task.wait()end until c i(c,b)end)end getgenv().__SXE_SyncQueued=true if k then if not f.__player and(workspace:GetAttribute"EventServiceLTM"or time()>10)then local b=b'Players'local b=b.LocalPlayer if b then local a=a.Event('Synchronizer/Channel/Player/'..b.UserId)if a then f.__player=true j(a,'Player')task.spawn(function()local r,n=k,0 while true do n+=1 local ok,res=pcall(r.InvokeServer,r,b)if ok and type(res)=='table'then d.Player=res h('Player')return end task.wait(math.min(n,3))r=a.Function'Synchronizer/RequestData'or r end end)else g=true end end end end task.wait(if g then 0 else 0.100026060815)end end)return d,function(a)g[a]=true return function()g[a]=nil end end end end function a.f()local c=a.cache.f if not c then c={c=b()}a.cache.f=c end return c.c end end do local function b()local a=a.a()local b={ThirdFloor='BlockEndTimeThirdFloor',SecondFloor='BlockEndTimeSecondFloor',Main='BlockEndTimeFirstFloor'}return function(c)task.spawn(function()local d=a'Players'local a=a'Workspace'while not d.LocalPlayer do task.wait()end local d=d.LocalPlayer local e,f,g={},{},setmetatable({},{__mode='k'})local function h(a)if typeof(a)~='Instance'then return false end local b=e[a]if b~=nil then return b end if not f[a]then f[a]=true task.spawn(function()local b,c=pcall(d.IsFriendsWith,d,a.UserId)e[a]=b and c==true f[a]=nil end)end return false end local function e(a,b)local c=d.Character local c=c and c:FindFirstChild'HumanoidRootPart'if not c then return false end local d=g[a]if not d then local b,c=pcall(a.GetBoundingBox,a)d=b and c.Position or a:GetPivot().Position g[a]=d end local a=b.Size local a=(a.X<=a.Y and a.X<=a.Z)and b.CFrame.RightVector or(a.Y<=a.Z and b.CFrame.UpVector or b.CFrame.LookVector)local c=(c.Position-b.Position):Dot(a)local a=(d-b.Position):Dot(a)return c*a>0 end while true do local f=a:FindFirstChild"Plots"local a=a:GetServerTimeNow()if f then for f,f in f:GetChildren()do local g=f:FindFirstChild'LaserHitbox'if g then local c=c[f.Name]local i=c and c.Owner for g,g in g:GetChildren()do if g:IsA'BasePart'then local b=c and(c[b[g.Name]or"BlockEndTime"]or c.BlockEndTime)local a=i~=nil and i~=d and type(b)=='number'and b>a if a and c.FriendsAllowed==true and h(i)then a=false end if a and _G.ElsLaserEscape~=false and e(f,g)then a=false end if g.CanCollide~=a then g.CanCollide=a end if g.CanQuery~=a then g.CanQuery=a end end
end end end end task.wait(0.200062265042)end end)end end function a.g()local c=a.cache.g if not c then c={c=b()}a.cache.g=c end return c.c end end do local function b()local a=a.a()return function()task.spawn(function()local b=a'Players'local c=a'UserInputService'local d=a'RunService'local a=a'Workspace'while not b.LocalPlayer do task.wait()end local b=b.LocalPlayer local e,f,g,h=0,math.rad(-20),12,12 local i=false local j={}c.InputBegan:Connect(function(a,b)if a.UserInputType==Enum.UserInputType.MouseButton2 then i=true c.MouseBehavior=Enum.MouseBehavior.LockCurrentPosition elseif not b and a.KeyCode.Value~=0 then j[a.KeyCode]=true end end)c.InputEnded:Connect(function(a)if a.UserInputType==Enum.UserInputType.MouseButton2 then i=false c.MouseBehavior=Enum.MouseBehavior.Default else j[a.KeyCode]=nil end end)c.InputChanged:Connect(function(a,b)if a.UserInputType==Enum.UserInputType.MouseMovement and i then e-=a.Delta.X*0.008039651167 f=math.clamp(f-a.Delta.Y*0.008071782345,-1.400062667146,1.400047586517)elseif a.UserInputType==Enum.UserInputType.MouseWheel and not b then h=math.clamp(h-a.Position.Z*3,2,60)end end)c.WindowFocusReleased:Connect(function()table.clear(j)i=false end)d:BindToRenderStep('LiteCamera',Enum.RenderPriority.Camera.Value,function(c)g+=(h-g)*(1-math.exp(-12*c))local a=a.CurrentCamera local b=b.Character local c=b and(b:FindFirstChild'HumanoidRootPart')local b=b and b:FindFirstChildOfClass"Humanoid"if not(a and c and b)then return end a.CameraType=Enum.CameraType.Scriptable local c=c.Position+Vector3.new(0,1.500065584266,0)a.CFrame=CFrame.new(c)*CFrame.Angles(0,e,0)*CFrame.Angles(f,0,0)*CFrame.new(0,0,g)a.Focus=CFrame.new(c)local a=(if j[Enum.KeyCode.D]then 1 else 0)-(if j[Enum.KeyCode.A]then 1 else 0)local c=(if j[Enum.KeyCode.S]then 1 else 0)-(if j[Enum.KeyCode.W]then 1 else 0)b:Move(CFrame.Angles(0,e,0):VectorToWorldSpace(Vector3.new(a,0,c)),false)b.Jump=j[Enum.KeyCode.Space]==true end)end)end end function a.h()local c=a.cache.h if not c then c={c=b()}a.cache.h=c end return c.c end end do local function b()local b=a.a()local a=a.e()local c='75c9466d-e4c0-4b02-b26a-c3615fcc1e42'local d={'441e3c00-cb3d-44be-ad0b-043707454ffe'}local e={'61e9ea0e-5b48-4408-94fc-046c519b8122'}local f='Tools/Flash/Activate'local g=40 local h=2 local i=Vector3.new(1,0,1)local j=29.430072161051 local k=196.200006875757 local l={["Flying Carpet"]=1.500051069197,["Witch's Broom"]=1.650097183796,Waverider=1.650039307472,["Santa's Sleigh"]=1.650058974784,["Cupid's Wings"]=1.750014811577,['Flying Bee']=1.750069286053}local m={Waverider={Frame='WaveriderBoost',Remote="Tools/Waverider/Boost"},["Santa's Sleigh"]={Frame='SantasSleighPresent',Remote='Tools/SantasSleigh/DropPresent'},["Cupid's Wings"]={Frame='CupidsWingsInvisibility',Remote='Tools/CupidsWings/Invisibility'},['Flying Bee']={Frame='FlyingBeeAttack',Remote='Tools/FlyingBee/Attack'}}local n={['Heart Balloon']=true,["Coil Combo"]=true,['Gravity Coil']=true,['Polarity Coil']=true,['Candy Coils']=true,['Christmas Coils']=true}return function()task.spawn(function()local o=b'Players'local p=b'RunService'local q=b'Workspace'local r=b'CollectionService'local s=b'UserInputService'local t=b'GuiService'local b=b'ReplicatedStorage'while not o.LocalPlayer do task.wait()end local u=o.LocalPlayer local function v()local a=u.Character local b=a and(a:FindFirstChild'HumanoidRootPart')local c=a and a:FindFirstChildOfClass'Humanoid'return a,b,c end local function w(b,...)local a=a.Event(b)if a then a:FireServer(...)end end getgenv().SXE_GrappleRemote=function()return a.Event(c)end getgenv().SXE_CloneTeleport=function()for b,b in ipairs(e)do local a=a.Event(b)if a then a:FireServer()return true end end return false end local x={}local function y(a,b)local c=os.clock()if(x[a]or 0)>c then return true end x[a]=c+b return false end local function x()local a=q.CurrentCamera local b=s:GetMouseLocation()local a=a:ViewportPointToRay(b.X,b.Y)local b=RaycastParams.new()local c=table.clone(r:GetTagged'ExcludeFromRaycast')if
u.Character then table.insert(c,u.Character)end b.FilterDescendantsInstances=c b.FilterType=Enum.RaycastFilterType.Exclude local c=a.Direction*1000 local b=q:Raycast(a.Origin,c,b)if b then return b.Position,b.Instance end return a.Origin+c,nil end local function z(a)local b,b=v()if not b then return nil end local a,c=a for d,d in o:GetPlayers()do local e=d.Character local e=e and(e:FindFirstChild'HumanoidRootPart')if d~=u and e then local b=(b.Position-e.Position).Magnitude if a>=b then c,a=d,b end end end return c end local function A(a,b,c,d)local e local function f(a)if a and(not e or a.Distance<e.Distance)then e=a end end f(q:Blockcast(a,b,c,d))f(q:Raycast(a.Position,c,d))if(c*i).Magnitude>0.001056952404 then local e=math.max(b.X,b.Y,b.Z)local g=c.Unit*e local a=q:Blockcast(a-g,b,c+g,d)if a then f{Instance=a.Instance,Position=a.Position,Normal=a.Normal,Distance=math.max(0,a.Distance-e)}end end return e end local function B()local a=RaycastParams.new()a.IgnoreWater=true a.RespectCanCollide=true a.CollisionGroup='Player'local b=table.clone(r:GetTagged'FlashTeleportIgnore')for a,a in o:GetPlayers()do if a.Character then table.insert(b,a.Character)end end a.FilterType=Enum.RaycastFilterType.Exclude a.FilterDescendantsInstances=b return a end local function r()local a=u.Character local b=a and a.PrimaryPart local a=a and a:FindFirstChildWhichIsA"Humanoid"if not(b and a)then return nil,nil end local a={RootCFrame=b.CFrame,RootSize=b.Size,HipHeight=a.HipHeight,CameraCFrame=q.CurrentCamera.CFrame,Distance=g}local b=B()local c,d=a.RootSize,a.HipHeight local e=a.RootCFrame*CFrame.new(0,-(d+c.Y*0.500096325524),0)local f=a.CameraCFrame*CFrame.fromOrientation(math.rad(15),0,0)local e=CFrame.lookAlong(e.Position,f.LookVector)local f=e*CFrame.new(0,0,-g)local j=-math.huge local k=math.sqrt(c.X^2+c.Z^2)local c=Vector3.new(k,d+c.Y,k)local d=CFrame.new(0,c.Y*0.500073537005,0)local function l(a)local b=((e.Position-a.Position)*i).Magnitude if j<b then j,f=b,a end end local i=e*CFrame.new(0,0,-g)local m=i.Position-e.Position local n=A(e*d,c,m,b)if n then l(CFrame.new(e.Position+m.Unit*n.Distance)*i.Rotation)for a,a in{c.Y*0.250044116154,c.Y*0.500093183189,c.Y,c.Y*1.250022413466,c.Y*1.500061035157,c.Y*2,0.500064671298,1,2.500067196897,5}do local e=e for a,a in{CFrame.new(0,a,0),CFrame.new(0,0,-g),CFrame.new(0,-a,0)}do local a=e*a local f=a.Position-e.Position local b=A(e*d,c,f,b)e=if b then CFrame.new(e.Position+f.Unit*b.Distance)*a.Rotation else a end l(e)end else l(i)end local b,b=f:ToOrientation()return a,{CFrame=CFrame.new(f.Position)*CFrame.fromOrientation(0,b,0),Valid=math.max(h,k)<=j}end local function g(a)local a=a:GetAttribute'CooldownUntil'return type(a)=="number"and q:GetServerTimeNow()<a end local function h(b)local c,c,d=v()if not(c and d)or d.Health<=0 or c.Anchored or u:GetAttribute'Stealing'or g(b)then return end local b=u:GetAttribute'RagdollEndTime'if type(b)=="number"and q:GetServerTimeNow()<b then return end local b,c=r()local a=a.Function(f)if b and c and c.Valid and a and not y('Flash',0.300039292692)then task.spawn(function()a:InvokeServer(b,c)end)end end local function f()w'UseItem'end local function A()local a=x()w('UseItem',a)end local function B()w("UseItem",x())end local function C(a)local b=x()w("UseItem",b,a:FindFirstChild'Handle')end local function D(a)return function()w("UseItem",z(a))end end local function E(a,b)return function()if not y(a,b)then w'UseItem'end end end local function F()local a=x()local b=RaycastParams.new()local c={}for a,a in o:GetPlayers()do if a.Character then table.insert(c,a.Character)end end b.FilterType=Enum.RaycastFilterType.Exclude b.FilterDescendantsInstances=c local b=q:Raycast(a+Vector3.new(0,5,0),Vector3.new(0,-50,0),b)return if b then b.Position+Vector3.new(0,0.020065071233,0)else a end local function G()local a=q.CurrentCamera local b=x()local b=b-a.CFrame.Position if b.Magnitude<0.001094084728 then return end local a=a.ViewportSize*0.500041053609 local c=s:GetMouseLocation()-t:GetGuiInset()local
c=c-a w('UseItem',b.Unit,math.clamp(c.Magnitude/math.min(a.X,a.Y),0,1))end local function s(a,b)return function()if u:GetAttribute'Stealing'then return end local c,d=x()local e,e=v()if not(d and e)then return end local f=c-e.Position local g=f.Magnitude if g<10 or 50<g or y(b,15)then return end w('UseItem',g/120,c,d)local b=d:FindFirstAncestorOfClass"Model"if not a or(b and o:GetPlayerFromCharacter(b))then return end local a=Instance.new'BodyVelocity'a.Name='FlightPower'a.MaxForce=Vector3.one*math.huge a.Velocity=f.Unit*100 a.P=2000 a.Parent=e local b b=u:GetAttributeChangedSignal"Stealing":Connect(function()if u:GetAttribute'Stealing'then b:Disconnect()a:Destroy()end end)task.delay(g/120,function()b:Disconnect()a:Destroy()end)end end local o=(setmetatable({},{__mode='k'}))local h={["Paintball Gun"]=A,['Web Slinger']=B,['Laser Cape']=B,['Lava Blaster']=B,["Jelly Gun"]=C,['Pumpkin Launcher']=C,['Bee Launcher']=D(30),["Confetti Cannon"]=D(30),Heatseeker=D(40),['Body Swap Potion']=D(50),['Fire Extinguisher']=D(20),Trap=E('Trap',2),['Lotus Trap']=E('Trap',2),['Taser Gun']=function()if not y('Taser',5)then local a,a=x()w("UseItem",a)end end,['Radioactive Airstrike']=function()w('UseItem',F())end,["Blackhole Bomb"]=G,['Tripple Plungers']=s(true,'Plungers'),['Sabuk Bepak']=s(false,"Sabuk"),['Ice Staff']=function()local a=a.Function'UseItem'if a then task.spawn(pcall,a.InvokeServer,a)end end,['Flash Teleport']=h,Slingshot=function(a)if not y('Slingshot',10)then o[a]=os.clock()end end}for a,a in{'Invisibility Cloak','Megaphone','Microbe Launcher','All Seeing Sentry','Subspace Mine','Remote Mine','BeeHive','Poisioned Phoenix','Phoenix Pet',"Cake Trap",'Candy Sentry','Dart Trap','Flashbang','Boogie Bomb','Skeleton Bomb','Zombie Grip Bomb','Candy Bomb','Donut Teleport','Victrola','Sound Horeg','Decoy Deploy','Holo Decoy','Magnet','Shield Remote','Rage Table',"Demon's Head","Medusa's Head",'Dark Spellbook Of The Forgotten','Agarrini Shovel'}do h[a]=f end h['Quantum Cloner']=function()local b=nil for c,c in ipairs(d)do b=a.Event(c)if b then break end end if b then b:FireServer()getgenv().__SXE_CloneFiredAt=os.clock()end end for a,a in{'Candycane Bow','Zombie Blaster','Christmas Launcher','Wormhole Tunneler','Summer Soaker','Gravity Gun','Hunter Crossbow','Sandal Jepit','Candy Launcher','Snowball','Freeze Ray','Snowball Cannon','BlowDryer',"Super-GLS33"}do h[a]=A end local d={Slingshot=function(a)local b=o[a]if not b then return end o[a]=nil local a,c=x()w('UseItem',os.clock()-(b),a,c)end}local f local function s(a)if not(f and f.Parent)then local a=u:FindFirstChildOfClass"PlayerGui"f=a and a:FindFirstChild'ToolsFrames'local b=b:FindFirstChild'ReplicatedGui'local b=b and b:FindFirstChild"ToolsFrames"if a and not f and b then local b=b:Clone()b.Parent=a f=b end end return if f then(f:FindFirstChild(a))else nil end local f local t={}local function x(a,b)local c,c,d=v()if not(c and d)or f then return end local e=(c:FindFirstChild"FlightSpin")local g=(c:FindFirstChild'FlightPower')local h=(c:FindFirstChild'FlightHold')if not(e and g and h)then return end f=a local j=m[a.Name]local j=if j then s(j.Frame)else nil if j then j.Visible=true end local k=d.WalkSpeed d.WalkSpeed=0 d.PlatformStand=true d.AutoRotate=false local l=d:GetPropertyChangedSignal'Jump':Connect(function()d.Jump=false end)c.AssemblyLinearVelocity=Vector3.zero c.AssemblyAngularVelocity=Vector3.zero while f==a and a.Parent==u.Character and e.Parent and g.Parent and h.Parent and d.Health>0 do local a=tonumber(a:GetAttribute'FlightSpeed')or 60*(tonumber(a:GetAttribute'SpeedMultiplier')or b)local b=q.CurrentCamera.CFrame local f=b:VectorToWorldSpace(Vector3.new(0,0,-1))local j=b:VectorToWorldSpace(Vector3.new(-1,0,0))local b=CFrame.new(Vector3.zero,b.LookVector*i):VectorToObjectSpace(d.MoveDirection)local a=f*a*-b.Z+j*a*(0.6666226082117759)*-b.X e.CFrame=CFrame.new(Vector3.zero,if a.Magnitude>1 then a.Unit else f)if a.Magnitude<1 then h.MaxForce=Vector3.new(h.P,h.P,h.P)g.MaxForce=Vector3.zero
h.Position=c.Position else h.MaxForce=Vector3.zero g.MaxForce=Vector3.new(g.P,g.P,g.P)*100 end g.Velocity=a p.Heartbeat:Wait()end l:Disconnect()if j then j.Visible=false end if f==a then f=nil end if d.Health>0 and c.Parent then c.AssemblyLinearVelocity=Vector3.zero c.AssemblyAngularVelocity=Vector3.zero d.WalkSpeed=k d.PlatformStand=false d.AutoRotate=true d:ChangeState(Enum.HumanoidStateType.Freefall)end end local function i(a,b)local c,c,c=v()if not c or type(b)~="table"or typeof(b.Animation)~='Instance'then return end local d=b.Animation local e=t[d]if e then e:Stop()t[d]=nil end if'PlayAnimation'==a then local a=c:LoadAnimation(d)t[d]=a a:Play(b.FadeTime,b.Weight,b.Speed)end end local A local B local function C(a,c)if B then B:Disconnect()B=nil end if A then A:Destroy()A=nil end if not a or not c then return end local a=b:FindFirstChild"Assets"local a=a and a:FindFirstChild'Tools'local a=a and a:FindFirstChild'Flash Teleport'local a=a and a:FindFirstChild'Ghost'if not(a and a:IsA'Model')then return end local a=a:Clone()A=a B=p.RenderStepped:Connect(function()a.Parent=if g(c)then nil else q local b,b=r()if not b then return end a:PivotTo(b.CFrame)local b=if b.Valid then Color3.fromRGB(0,200,254)else Color3.fromRGB(255,0,0)for a,a in a:GetDescendants()do if a:IsA'BasePart'then a.Color=b end end end)end local function b(a)local b=a:FindFirstChild'Handle'local b=a.Name=='Heart Balloon'and b~=nil and b:IsA'BasePart'and b.Transparency==1 q.Gravity=if a.Parent==u.Character and not b then j else k end local g=(setmetatable({},{__mode='k'}))local function j(a)if not a:IsA'Tool'or g[a]then return end g[a]=true local c=h[a.Name]if c then a.Activated:Connect(function()c(a)end)end local c=d[a.Name]if c then a.Deactivated:Connect(function()c(a)end)end local c=a:FindFirstChild'ClientControl'if c and c:IsA"RemoteFunction"then c.OnClientInvoke=function(a,b)if a=='PlayAnimation'or a=='StopAnimation'then i(a,b)elseif'PlaySound'==a and typeof(b)=='Instance'and b:IsA'Sound'then b:Play()elseif'StopSound'==a and typeof(b)=='Instance'and b:IsA'Sound'then b:Stop()end end end if n[a.Name]then local c=a:FindFirstChild'Handle'if c and c:IsA'BasePart'then c:GetPropertyChangedSignal'Transparency':Connect(function()if a.Parent==u.Character then b(a)end end)end end local c=l[a.Name]local d a.Equipped:Connect(function()if a.Name=="Flash Teleport"then C(true,a)end if n[a.Name]then b(a)end if c then local b,b=v()if b then d=b.ChildAdded:Connect(function(b)if b.Name=="FlightHold"then task.defer(x,a,c)end end)if b:FindFirstChild"FlightHold"then task.defer(x,a,c)end end end end)a.Unequipped:Connect(function()if a.Name=='Flash Teleport'then C(false)elseif a.Name=='Quantum Cloner'then local a=s'QuantumCloner'if a then a.Visible=false end elseif a.Name=="Slingshot"then o[a]=nil end if n[a.Name]then q.Gravity=k end if d then d:Disconnect()d=nil end if f==a then f=nil end for a,b in t do b:Stop()t[a]=nil end end)end local b={}local function d(a,c)if a and a:IsA"GuiButton"and not b[a]then b[a]=true a.Activated:Connect(c)end end local function b()local b=s"QuantumCloner"d(b and b:FindFirstChild'TeleportToClone',function()if not y('CloneTeleport',5)then local b=nil for c,c in ipairs(e)do b=a.Event(c)if b then break end end if b then b:FireServer()end end end)for a,b in m do local c=s(b.Frame)d(c and c:FindFirstChild'Activate',function()if a=='Flying Bee'then local a=f local a=z(tonumber(a and a:GetAttribute'AbilityRange')or 30)if a then w(b.Remote,a)end else w(b.Remote)end end)end end for b,b in{c}do task.spawn(function()while not getgenv().__SXE_SyncQueued do task.wait()end while not a.Event(b)do task.wait(0.5)end end)end task.spawn(function()local b=a.Event"Tools/Cooldown"while not b do task.wait(0.500079208818)b=a.Event'Tools/Cooldown'end local a={}local b=b b.OnClientEvent:Connect(function(b,c)if typeof(b)~="Instance"or type(c)~='number'then return end local d=a[b.Name]if d and coroutine.status(d)~="dead"then task.cancel(d)end local d=os.clock()a[b.Name]=task.spawn(function()while
true do local a=c-(os.clock()-d)if a<=0 then break end b:SetAttribute('CooldownTime',a)task.wait(0.050072169131)end b:SetAttribute("CooldownTime",nil)a[b.Name]=nil end)end)end)while true do for a,a in{u:FindFirstChildOfClass'Backpack',u.Character}do if a then for a,a in a:GetChildren()do j(a)end end end b()local a=u.Character and u.Character:FindFirstChildOfClass'Tool'local b=s'QuantumCloner'if b and a and a.Name=='Quantum Cloner'then b.Visible=q:FindFirstChild(u.UserId..'_Clone')~=nil end task.wait(0.200053757843)end end)end end function a.i()local c=a.cache.i if not c then c={c=b()}a.cache.i=c end return c.c end end do local function b()local b=a.a()local a=a.e()local c={{{'44a4f119-e7a3-42e2-a8db-683123d65b0e'},{{79,'94fa9dee-cfa2-4cc2-ac2a-0659e5169fac'},{79,'173cd914-bfdd-4c77-80bc-86864bd1ecb4'}}}}local d={{{'1ff45f21-eb94-4ded-af51-96cd52fd51a8'},{{141,'859270da-f6e7-4110-af2e-4c58fa259c75'},{141,'b231811b-fa22-4265-81fe-424ea71ddb92'}}}}local function e(b,...)local b=b[1]local c=nil for b,b in ipairs(b[1])do c=a.Event(b)or a.Resolve('RE/',b,1)if c then break end end if not c then return end local a=workspace:GetServerTimeNow()for b,b in b[2]do c:FireServer(a+b[1],b[2],...)end end local function __grabFire(T,isHold,...)local i=T[1]local j=nil for _,id in ipairs(i[1])do j=a.Event(id)or a.Resolve("RE/",id,0)if j then break end end if not j then return false end local k=workspace:GetServerTimeNow()if isHold then local bk=tonumber(_G.SXE_GrabHoldBack)or tonumber(_G.__SXE_HoldBackNow)or 0.5 local ar=_G.__SXE_ArrAt if _G.SXE_HoldBackArr==true and type(ar)=="number"and tick()-ar<5 then bk=math.clamp(tick()-ar-0.03,0,bk)end k=k-bk if _G.SXE_Mark then _G.SXE_Mark(("grab: HOLD backdate %d ms (%d ms since arriving)"):format(math.floor(bk*1000+0.5),type(ar)=="number"and math.floor((tick()-ar)*1000+0.5)or -1))end end for _,m in ipairs(i[2])do j:FireServer(k+m[1],m[2],...)end return true end do local G_=getgenv and getgenv()or _G G_.SXE_GrabHold=function()return __grabFire(c,true)end G_.SXE_GrabTrig=function(plot,slot)return __grabFire(d,false,plot,slot)end _G.SXE_GrabHold=G_.SXE_GrabHold _G.SXE_GrabTrig=G_.SXE_GrabTrig end return function(f,g)task.spawn(function()if a.Load(60)then for b,b in ipairs({c,d})do for b,b in ipairs(b[1][1])do task.spawn(a.Resolve,'RE/',b,5)end end end end)task.spawn(function()local a=b'Players'local b=b'Workspace'while not a.LocalPlayer do task.wait()end local a=a.LocalPlayer local h={}local function i(a,b,f)local g=h[a]if g and g.Parent==a then return g end local g=a:FindFirstChild'Steal'if g and g:IsA'ProximityPrompt'then h[a]=g return g end local g=Instance.new'ProximityPrompt'g.Name='Steal'g.ActionText='Steal'g.HoldDuration=1.6 g.MaxActivationDistance=10 g.RequiresLineOfSight=false g.KeyboardKeyCode=Enum.KeyCode.E g.PromptButtonHoldBegan:Connect(function()e(c)end)g.Triggered:Connect(function()e(d,b,f)end)g.Parent=a h[a]=g return g end local function c(b)local c=f[b.Name]local d=c and c.Owner local c=c and c.AnimalList local e=a:GetAttribute'IsTrading'==true or a:GetAttribute'IsDuelSelecting'==true local a=nil~=d and d~=a and type(c)=='table'local d=b:FindFirstChild'AnimalPodiums'local d=if d then d:GetChildren()else{}for d,d in d do local f=tonumber(d.Name)local d=d:FindFirstChild'Base'local d=d and d:FindFirstChild'Spawn'local d=d and d:FindFirstChild'PromptAttachment'if f and d then local c=if a then c[f]else nil local e=type(c)=='table'and not e and(not c.Steal or c.Steal=="FuseMachine")and not(type(c.Machine)=='table'and c.Machine.Active)if a or h[d]then local a=i(d,b.Name,f)a.Enabled=e a.ObjectText=if type(c)=="table"then tostring(c.Index)else''end end end end local a={}local function d(b)if a[b]then return end a[b]=true task.defer(function()a[b]=nil c(b)end)end g(function(a)local b=b:FindFirstChild'Plots'local a=b and b:FindFirstChild(a)if a then d(a)end end)b.DescendantAdded:Connect(function(a)if a.Name~='PromptAttachment'then return end local a=a:FindFirstAncestor"AnimalPodiums"local a=a and a.Parent if a and a.Parent and a.Parent.Name=='Plots'then d(a)end end)end)end end function a.m()local c=a.cache.m if not c then c={c=b()}a.cache.m=c end return c.c end end do local function b()local b=a.a()local a=a.e()local c={{{'a1b620b6-d442-44fb-b283-9ed46d44f22c'},'ac28d486-82cf-438e-9bc3-566ef66cc4ce'}}local d=Vector3.new(4,4,2)local e=0.050014617131 local f=[[%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x]]return function(f)task.spawn(function()for b,b in c do for b,b in ipairs(b[1])do task.spawn(a.Event,b)end end end)task.spawn(function()local g=b'Players'local h=b'CollectionService'local i=b'Workspace'local b=b'RunService'local j local k=OverlapParams.new()k.FilterType=Enum.RaycastFilterType.Include k.MaxParts=1 local l=0 b.Heartbeat:Connect(function()local b=g.LocalPlayer local g=b and b.Character if not(b and g and b:GetAttribute'Stealing')or os.clock()-l<e then return end local e local m=i:FindFirstChild'Plots'for
a,c in f do if c.Owner==b then e=m and m:FindFirstChild(a)for a,a in if type(c.AnimalList)=='table'then c.AnimalList else{}do if type(a)=='table'and a.Steal==b.UserId then return end end end end if not e then return end if e~=j or#k.FilterDescendantsInstances==0 then j=e local a={}for b,b in h:GetTagged'PlotDeliveryHitbox'do if b:IsA'BasePart'and b:IsDescendantOf(e)then a[#a+1]=b end end k.FilterDescendantsInstances=a end if#i:GetPartBoundsInBox(CFrame.new(g:GetPivot().Position),d,k)>0 then for b,b in c do local c=nil for b,b in ipairs(b[1])do c=a.Event(b)if c then break end end if c then l=os.clock()c:FireServer(b[2])c:FireServer(b[2])break end end end end)end)end end function a.q()local c=a.cache.q if not c then c={c=b()}a.cache.q=c end return c.c end end do local function b()local b=a.a()local a=a.e()return function()task.spawn(function()local b=b'Players'while not b.LocalPlayer do task.wait()end local b=b.LocalPlayer local function c(b)local c=a.Event'Tools/Cooldown'for b=1,50 do if c then break end task.wait(0.200041933687)c=a.Event'Tools/Cooldown'end if c and b.Parent and b.WalkSpeed>0 then c:FireServer(string.pack("<ff",b.WalkSpeed,b.WalkSpeed))end end local function a(a)local a=a:WaitForChild('Humanoid',10)if not(a and a:IsA"Humanoid")then return end local a=a c(a)a:GetPropertyChangedSignal'WalkSpeed':Connect(function()c(a)end)end b.CharacterAdded:Connect(a)if b.Character then task.spawn(a,b.Character)end end)end end function a.r()local c=a.cache.r if not c then c={c=b()}a.cache.r=c end return c.c end end do local function b()local a=a.a()return function()task.spawn(function()local a=a'ReplicatedStorage'local a=a:WaitForChild"Packages":WaitForChild'ReplicatorClient'local a=require(a)a.init()end)task.spawn(function()local b=a'ReplicatedStorage'local b,c=pcall(function()return b:WaitForChild('UserGenerated',30):WaitForChild('Analytics',30):WaitForChild('ClientKit',30):WaitForChild('Ping',30)end)if not(b and c)then return end local b=0 local d=0 local e=a'Workspace'local function f()b+=1 pcall(c.FireServer,c,b,e:GetServerTimeNow())end f()a'RunService'.Heartbeat:Connect(function(a)d+=a if d<1 then return end d%=1 f()end)end)end end function a.u()local c=a.cache.u if not c then c={c=b()}a.cache.u=c end return c.c end end end local b={[109983668079237]=true,[96342491571673]=true,[123923334828954]=true,[120148879522453]=true,[132789240423707]=true}while game.PlaceId==0 do task.wait()end if not b[game.PlaceId]then return end local b=a.a()local c=a.b()local d=a.f()local e=a.g()local f=a.h()local g=a.i()local h=a.m()local i=a.q()local j=a.r()local k=a.u()local l=(setmetatable({},{__mode="k"}))local m={Synchronizer=true,SynchronizerDead=true}local function n(a)local a=a while a and a.Parent do if m[a.Name]and a.Parent.Name=="Packages"then return true end a=a.Parent end return false end local m local function o(a)l[a]=true local b=a.Name a.Name=b..'Dead'local c=Instance.new'Folder'c.Name=b c.Parent=a.Parent local function b(a)task.defer(function()if l[a]then return end if pcall(function()a.Parent=c end)then m(a)end end)end a.ChildAdded:Connect(b)for a,a in a:GetChildren()do b(a)end task.defer(function()a.Parent=nil end)end local p={EventController='Controllers',Sounds='ReplicatedStorage',Events='Workspace',PlayWaveEvents='ReplicatedStorage'}local q={AdventCalendar=true,BrosMachine=true,StPatricksPot=true,LosTraders=true,Baolidget=true,FuseMachine=true,RNGMachine=true,Shop=true,RobuxShop=true,Beehive=true,JumpLTMMachine=true,HackerSpinWheel=true,Sounds=true,EventBoard=true,TradePlazaPortal=true}local r={Script=true,LocalScript=true}local s={Folder=true,ModuleScript=true}local t={StarterScript=true}m=function(a)if q[a.Name]and a.Parent==workspace then a:Destroy()return end local b=a.ClassName if'CoreScript'==b then if not t[a.Name]and not string.find(a.Name,'Purchase',1,true)then pcall(function()(a).Enabled=false end)end return end if r[b]then if a.Name=='LocalScript  'then return end pcall(function()(a).Enabled=false end)return end if
not s[b]then return end local c=p[a.Name]local d=c and a.Parent if d and(d.Name==c or d.ClassName==c)then task.defer(a.Destroy,a)return end if'ModuleScript'==b and not l[a]and n(a)then o(a)end end game.DescendantAdded:Connect(m)local l={RobloxReplicatedStorage=true,CoreGui=true,CorePackages=true}local n=0 for a,a in game:GetChildren()do local b,c=pcall(function()return a.ClassName end)if b and not l[c]then local a,b=pcall(a.GetDescendants,a)local a=if a then b else{}for a,a in a do m(a)end n+=#a end end local l=game:FindFirstChildOfClass'CoreGui'local l=l and l:FindFirstChild"RobloxGui"local l=if l then l:GetChildren()else{}for a,a in l do if a.ClassName=='CoreScript'then m(a)end end local l={ClientPacketHealthyAllocationPercent='100',ClientPacketMinMicroseconds='0',MaxProcessPacketsStepsPerCyclic='50',MaxProcessPacketsJobScaling='100',MaxProcessPacketsStepsAccumulated='150',ClientPacketMaxFrameMicroseconds='200000',ClientPacketHealthyMsPerSecondLimit='1000',ClientPacketUnhealthyContEscMsPerSecond='1000',AssetProviderWorkflowExecutorSleepMicroSeconds='1000',RakNetLoopMs='1',MaxStreamPacketsPerStep='128',MaxConsecutiveStreamJobWorkLoad='8',NetAssetInlineBytesPerStep='65536',ContentProviderJobDutyCycleMicroseconds='8000',MaxContentProviderRunsPerStep='40',MaxContentProviderRunsAccumulated='80',HttpBatchApi_minWaitMs='0',HttpBatchApi_maxWaitMs='5',NumConcurrentBatchWorkflowsPerAssetProviderInstance='8',TaskSchedulerTasksDefaultMaxTimeMsPerCycle='30',GCReducesQuotaPercent='0',DynamicTextureManagerPrepareBudgetMicroSeconds='8000',DebugDisableExpensiveDedupNetAssetCompare='true',DebugFRMQualityLevelOverride='1',RenderLocalLightUpdatesMax='1',RenderLocalLightUpdatesMin='1',DebugGraphicsPreferD3D11='True',DebugGraphicsPreferD3D11FL10='True',GraphicsEnableD3D10Compute='True',DebugGraphicsDisableDirect3D11='False',FastGPULightCulling3='True',TM2SkipMipsForUnstreamable2='True',FixTextureCompositorFramebufferManagement2='True'}local m={DebugRenderMeshPauseContentRequests={'true','false'},DebugContentProviderSkipPreloadFromTextureManager={'true','false'},DebugPauseVoxelizer={'true','false'}}local n=type(setfflag)=='function'if n then for a,b in l do pcall(setfflag,a,b)end for a,b in c do pcall(setfflag,a,b)end for a,b in m do pcall(setfflag,a,b[1])end end task.spawn(function()local a=b'RunService'local b=b'Players'local c c=a.Heartbeat:Connect(function()local a=b.LocalPlayer local a=a and a.Character if not(a and a:FindFirstChild'HumanoidRootPart')then return end c:Disconnect()if n then for a,b in m do pcall(setfflag,a,b[2])end end end)end)k()local b,c=d()getgenv().Lobby=b getgenv().LobbyListen=c pcall(function()getgenv().ElsNet=a.e()end)e(b)h(b,c)i(b)j()f()g()return true end)()if not __sxeLoaderOk then return end task.spawn(function()local a=game:GetService'Players'while not a.LocalPlayer do task.wait()end local a=a.LocalPlayer local b=RaycastParams.new()b.FilterType=Enum.RaycastFilterType.Exclude local function c(c)local d=c:WaitForChild('HumanoidRootPart',10)if not d then return end local e=Instance.new'Part'e.Name='FLAntiVoid'e.Anchored=true e.CanCollide=true e.CanQuery=false e.CanTouch=false e.Transparency=1 e.Size=Vector3.new(2048,1,2048)e.CFrame=CFrame.new(d.Position.X,-9.5,d.Position.Z)e.Parent=workspace b.FilterDescendantsInstances={c,e}local c=false task.spawn(function()pcall(a.RequestStreamAroundAsync,a,d.Position)c=true end)while d.Parent do local a=d.Position if a.Y<-9 then d.CFrame=CFrame.new(a.X,-6,a.Z)*d.CFrame.Rotation d.AssemblyLinearVelocity=Vector3.zero end local a=c and workspace:Raycast(a,Vector3.new(0,-12,0),b)if a and not a.Instance:IsA'SpawnLocation'then break end task.wait()end e:Destroy()end a.CharacterAdded:Connect(c)if a.Character then task.spawn(c,a.Character)end end)task.spawn(function()local a=game:GetService("Players")local b=a.LocalPlayer
while not b do a:GetPropertyChangedSignal("LocalPlayer"):Wait();b=a.LocalPlayer end local function a(a,c)_G.__SXE_Placed=c==true if c then return end local c=a:WaitForChild("HumanoidRootPart")_G.__SXE_UnanchoredAt=nil c:GetPropertyChangedSignal("Anchored"):Connect(function()_G.__SXE_UnanchoredAt=not c.Anchored and os.clock()or nil end)local d,e local function f()if _G.__SXE_Placed then return end _G.__SXE_Placed=true _G.__SXE_PlacedAt=os.clock()d:Disconnect()e:Disconnect()if _G.SXE_TryTP then task.defer(_G.SXE_TryTP)end end d=c:GetPropertyChangedSignal("CFrame"):Connect(function()f()end)e=c:GetPropertyChangedSignal("Anchored"):Connect(function()f()end)task.delay(1.5,function()if b.Character==a then f()end end)end b.CharacterAdded:Connect(a)if b.Character then task.spawn(a,b.Character,true)end end)task.spawn(function()local a=game:GetService("Players")local b=a.LocalPlayer while not b do a:GetPropertyChangedSignal("LocalPlayer"):Wait();b=a.LocalPlayer end local a=setmetatable({},{__mode="k"})local function c(a)if a:IsA("BasePart")then a.LocalTransparencyModifier=1 elseif a:IsA("Decal")or a:IsA("Texture")then a.Transparency=1 elseif a:IsA("ParticleEmitter")or a:IsA("Beam")or a:IsA("Trail")or a:IsA("Light")then a.Enabled=false end end local function d(b)if not b:IsA("Tool")or a[b]then return end a[b]=true for a,a in ipairs(b:GetDescendants())do c(a)end b.DescendantAdded:Connect(c)end local function a(a)for a,a in ipairs(a:GetChildren())do d(a)end a.ChildAdded:Connect(d)end b.CharacterAdded:Connect(a)if b.Character then a(b.Character)end end)

task.spawn(function()
	local P,RS=game:GetService("Players"),game:GetService("RunService")
	while not P.LocalPlayer do task.wait()end
	local lp=P.LocalPlayer
	lp.CharacterAdded:Connect(function(c)
		local t0=os.clock()
		local h=c:WaitForChild("HumanoidRootPart",10)
		if not h then return end
		while lp.Character==c and(_G.__SXE_PlacedAt or 0)<t0 do RS.Heartbeat:Wait()end
		local at,t1=h.Position,os.clock()
		while h.Parent and os.clock()-t1<2 do
			RS.Heartbeat:Wait()
			local d=(h.Position-at).Magnitude
			if d>25 and c:GetAttribute("SpeedAllowance")==nil then _G.__SXE_ServerMovedAt=os.clock()_G.__SXE_ServerMovedD=d end
			at=h.Position
		end
	end)
end)
local ab=[===[if _G.__SXE_ExtrasCleanup then pcall(_G.__SXE_ExtrasCleanup)end _G.__SXE_ExtrasEpoch=(_G.__SXE_ExtrasEpoch or 0)+1 _G.__SXE_MainUIReadyAt=nil _G.__SXE_ExtrasReady=false _G.KXM_AutoKickPS=false _G.__SXE_T0=os.clock()_G.SXE_At8=function(fn)task.delay(math.max(0,8-(os.clock()-_G.__SXE_T0)),fn)end do local Players=game:GetService("Players")local RunService=game:GetService("RunService")local lp=Players.LocalPlayer or Players.PlayerAdded:Wait()local function ping()local ok,p=pcall(lp.GetNetworkPing,lp)return(ok and type(p)=="number")and p or 0.1 end local function findTool(name)local c,bp=lp.Character,lp:FindFirstChild("Backpack")local t=(c and c:FindFirstChild(name))or(bp and bp:FindFirstChild(name))return(t and t:IsA("Tool"))and t or nil end local function body()local c=lp.Character return c,c and c:FindFirstChild("HumanoidRootPart"),c and c:FindFirstChildOfClass("Humanoid")end _G.SXE_GrappleCooldown=tonumber(_G.SXE_GrappleCooldown)or 2.95 local __gA={}function __gA.bad(p)local L=_G.__SXE_GrappleBad if type(L)~="table"then return false end local now=os.clock()for i=#L,1,-1 do if now-L[i].t>90 then table.remove(L,i)end end if p==nil then return#L>0 end local r=tonumber(_G.SXE_GrappleBadRadius)or 20 for _,e in ipairs(L)do if(e.p-p).Magnitude<r then return true end end return false end local function grappleAimAny(char,hrp,tgt,_noBad)local plots=workspace:FindFirstChild("Plots")local pr=RaycastParams.new()pr.FilterType=Enum.RaycastFilterType.Exclude local ex={char}for _,p in ipairs(workspace:GetChildren())do if p.Name=="FLAntiVoid"then ex[#ex+1]=p end end pr.FilterDescendantsInstances=ex pr.RespectCanCollide=true local pr2=RaycastParams.new()pr2.FilterType=Enum.RaycastFilterType.Exclude pr2.FilterDescendantsInstances=ex pr2.RespectCanCollide=false local _cB=(_G.SXE_GrappleClear~=false)and(tonumber(_G.SXE_GrappleClearBonus)or 2000)or 0 local _aB=(_G.SXE_GrappleAxis~=false)and(tonumber(_G.SXE_GrappleAxisBonus)or 500)or 0 local best,bestPos,bestInst,bestClr,bestAx=(tgt and-math.huge or 0),nil,nil,false,false local _g=tgt and Vector3.new(tgt.X-hrp.Position.X,0,tgt.Z-hrp.Position.Z)if _g and _g.Magnitude<1 then _g=nil end for ang=0,(_g and 345 or 330),(_g and 15 or 30)do local dv=CFrame.Angles(0,math.rad(ang),0):VectorToWorldSpace(Vector3.new(0,0,-1))for _,k in ipairs({95,80})do if not _g and k+_cB+_aB<=best then break end local rr=workspace:Raycast(hrp.Position+dv*k+Vector3.new(0,3,0),Vector3.new(0,-60,0),pr)if rr and(rr.Position-hrp.Position).Magnitude>=80 and(rr.Position-hrp.Position).Magnitude<=100 and rr.Instance.Name~="Carpet"and not(plots and rr.Instance:IsDescendantOf(plots))and(_noBad or not __gA.bad(rr.Position))then local seg=rr.Position-hrp.Position local ls=workspace:Raycast(hrp.Position,seg+seg.Unit,pr)if not ls or ls.Instance==rr.Instance then local sc=seg.Magnitude if _g then local fl=Vector3.new(seg.X,0,seg.Z)if fl.Magnitude>0.1 then sc=fl.Unit:Dot(_g.Unit)*1000+seg.Magnitude end end local _clr=false if _cB>0 then local o2=hrp.Position+Vector3.new(0,1.5,0)local d2=rr.Position-o2 local s1=workspace:Raycast(hrp.Position,seg+seg.Unit,pr2)local s2=workspace:Raycast(o2,d2+d2.Unit,pr2)_clr=(not s1 or s1.Instance==rr.Instance)and(not s2 or s2.Instance==rr.Instance)end local _ax=(ang%90==0)sc=sc+(_clr and _cB or 0)+(_ax and _aB or 0)if sc>best then best,bestPos,bestInst,bestClr,bestAx=sc,rr.Position,rr.Instance,_clr,_ax end break end end end end if not bestPos and not _noBad and __gA.bad(nil)then return grappleAimAny(char,hrp,tgt,true)end if bestPos then __gA.pos,__gA.inst,__gA.clr,__gA.ax=bestPos,bestInst,bestClr,bestAx end return bestPos end local busy,lastRes,lastWhy=false,nil,nil function _G.SXE_GrappleUse(fresh)if busy then local tb=os.clock()+1.2 while busy and os.clock()<tb do RunService.Heartbeat:Wait()end if not fresh or busy then return lastRes,lastWhy end end busy=true local okI,r,w=pcall(_G.SXE_GrappleUseImpl)if not okI then r,w=nil,"error: "..tostring(r)end lastRes,lastWhy=r,w busy=false return r,w end function _G.SXE_GrappleUseImpl()local char,hrp,hum=body()if not(char and hrp and hum)then return nil,"no character"end if lp:GetAttribute("Stealing")then return nil,"stealing"end local remote=getgenv().SXE_GrappleRemote and getgenv().SXE_GrappleRemote()while not remote do if lp.Character~=char then return nil,"no character"end if lp:GetAttribute("Stealing")then return nil,"stealing"end RunService.Heartbeat:Wait()remote=getgenv().SXE_GrappleRemote and getgenv().SXE_GrappleRemote()end _G.__SXE_GrappleFiredLocal=false local tool=char:FindFirstChild("Grapple Hook")local equippedAt=os.clock()if not tool then local g=findTool("Grapple Hook")if not g then return nil,"no Grapple Hook"end while os.clock()-(_G.__SXE_PlacedAt or 0)<0.02 do RunService.Heartbeat:Wait()end pcall(function()hum:EquipTool(g)end)equippedAt=os.clock()local c0=char repeat RunService.Heartbeat:Wait()char=lp.Character tool=char and char:FindFirstChild("Grapple Hook")until tool or char~=c0 if not tool then return nil,"could not equip the grapple"end hrp=char:FindFirstChild("HumanoidRootPart")if not hrp then return nil,"no character"end end local equipWait=tonumber(_G.SXE_GrappleEquipWait)or math.max(0.04,ping()/2+0.016)while os.clock()-equippedAt<equipWait do RunService.Heartbeat:Wait()end local hit=grappleAimAny(char,hrp)while hrp.Anchored and hrp.Parent and lp.Character==char do RunService.Heartbeat:Wait()if not hit then hit=grappleAimAny(char,hrp)end end if tool.Parent~=char then return nil,"grapple left the hand"end local _h0=os.clock()while not hit do if os.clock()-_h0>3 then return nil,"no grapple spot"end if lp.Character~=char or tool.Parent~=char then return nil,"grapple left the hand"end if lp:GetAttribute("Stealing")then return nil,"stealing"end RunService.Heartbeat:Wait()hit=grappleAimAny(char,hrp)end local _pw0=os.clock()while true do local okL,pets=pcall(_G.SXE_ScanPets)if((okL and type(pets)=="table"and#pets>0)or _G.__SXE_TPStarted or _G.__SXE_GrapplePreNow or os.clock()-_pw0>(tonumber(_G.SXE_GrappleTargetWaitMax)or 4))and not hrp.Anchored then break end if lp.Character~=char or tool.Parent~=char then return nil,"grapple left the hand"end if lp:GetAttribute("Stealing")then return nil,"stealing"end RunService.Heartbeat:Wait()local h2=grappleAimAny(char,hrp)if h2 then hit=h2 end end local _gt,_gw=nil,nil if _G.SXE_GrappleAimBase~=false then local okR,errR=pcall(function()local e=(_G.SXE_GetTarget and _G.SXE_GetTarget())or(_G.__SXE_LastTargets or{})[1]if not e then _gw="no target yet" return end if typeof(e.position)=="Vector3"then _gt=e.position return end local P=workspace:FindFirstChild("Plots")local pl=P and P:FindFirstChild(tostring(e.plot))if not pl then _gw="plot not loaded" return end local pods=pl:FindFirstChild("AnimalPodiums")local pod=pods and pods:FindFirstChild(tostring(e.slot))local b=pod and pod:FindFirstChild("Base")local s=b and b:FindFirstChild("Spawn")if s and s:IsA("BasePart")then _gt=s.Position return end if pod then local ok2,cf=pcall(pod.GetPivot,pod)if ok2 and cf then _gt=cf.Position return end end local ok3,cf3=pcall(pl.GetPivot,pl)if ok3 and cf3 then _gt=cf3.Position _gw="podium not loaded, aimed at plot center" end end)if not okR then _gw="error "..tostring(errR)end if _gt then local h4=grappleAimAny(char,hrp,_gt)if h4 then hit=h4 else _gw="no free grapple spot toward the base" end end end local fireFloor=0.03 while lp.Character==char and tool.Parent==char and not hrp.Anchored do local ua=_G.__SXE_UnanchoredAt if not ua or os.clock()-ua>=fireFloor then break end RunService.Heartbeat:Wait()end do local bpq=lp:FindFirstChild("Backpack")local qc=(bpq and bpq:FindFirstChild("Quantum Cloner"))or char:FindFirstChild("Quantum Cloner")local qcd=qc and tonumber(qc:GetAttribute("CooldownTime"))or 0 local lead=tonumber(_G.SXE_CloneCdLead)or 0.4 if _G.SXE_WaitCloneCd~=false and not _G.__SXE_GrappleNoCloneWait and qcd>lead and qcd<20 then if _G.SXE_Mark then _G.SXE_Mark(("Quantum Cloner on cooldown (%.1fs left): waiting before the grapple so the speed allowance is not wasted"):format(qcd))end local tw=os.clock()+qcd-lead while os.clock()<tw do if lp.Character~=char or tool.Parent~=char then return nil,"grapple left the hand"end if lp:GetAttribute("Stealing")then return nil,"stealing"end RunService.Heartbeat:Wait()end end end do local okAt=_G.__SXE_GrappleOkAt local cdw=tonumber(_G.SXE_GrappleCooldown)or 3.5 local tcd=tonumber(tool:GetAttribute("CooldownTime"))or 0 local w=math.max(tcd,(okAt and _G.SXE_GrappleWaitCD~=false)and(cdw-(os.clock()-okAt))or 0)if w>0.02 and w<6 then if _G.SXE_Mark then _G.SXE_Mark(("grapple cooldown: waiting %d ms before firing"):format(math.floor(w*1000+0.5)))end local tw=os.clock()+w while os.clock()<tw do if lp.Character~=char or tool.Parent~=char then return nil,"grapple left the hand"end if lp:GetAttribute("Stealing")then return nil,"stealing"end RunService.Heartbeat:Wait()end end end local _rode=false if _G.SXE_GrappleBroomKill~=false and(hum.PlatformStand or hum.Sit or hrp:FindFirstChild("FlightHold")or hrp:FindFirstChild("FlightPower"))then _rode=true for _,nm in ipairs({"FlightHold","FlightPower","FlightSpin"})do local mv=hrp:FindFirstChild(nm)if mv then pcall(mv.Destroy,mv)end end pcall(function()hum.PlatformStand=false hum.Sit=false end)end do local tb=os.clock()+(tonumber(_G.SXE_GrappleBroomWait)or(_G.SXE_GrappleBroomKill~=false and 0 or 0.15))while os.clock()<tb and lp.Character==char and tool.Parent==char and(hum.PlatformStand or hum.Sit or hrp:FindFirstChild("FlightHold")or hrp:FindFirstChild("FlightPower"))do _rode=true pcall(function()hum.PlatformStand=false hum.Sit=false end)RunService.Heartbeat:Wait()end end if tool.Parent~=char then return nil,"grapple left the hand"end local d=(hit-hrp.Position).Magnitude if d<80 or d>100 then local h3=grappleAimAny(char,hrp,_gt)if h3 then hit=h3 d=(hit-hrp.Position).Magnitude end end if d<80 or d>100 then return nil,"aim point out of range"end local okA=pcall(function()tool:Activate()end)if not okA then return nil,"activate failed"end local okF=pcall(remote.FireServer,remote,d/120,hit)if not okF then return nil,"fire failed"end _G.__SXE_GrappleFiredLocal=true _G.__SXE_GrappleLastHit=hit if _G.SXE_Mark then _G.SXE_Mark(("grapple fired (aim %.0f studs%s%s%s%s)"):format(d,(function()local nm=(__gA.pos==hit and __gA.inst)and __gA.inst.Name or"?"return(", on %s at %.0f,%.0f,%.0f%s%s"):format(nm,hit.X,hit.Y,hit.Z,(__gA.pos==hit)and(__gA.clr and", line clear of all parts"or", line crosses a non-solid part")or"",(__gA.pos==hit and __gA.ax)and", straight along the map"or"")end)(),_gw and(", base aim: "..tostring(_gw))or"",_gt and(function()local a=Vector3.new(hit.X-hrp.Position.X,0,hit.Z-hrp.Position.Z)local b=Vector3.new(_gt.X-hrp.Position.X,0,_gt.Z-hrp.Position.Z)if a.Magnitude<0.1 or b.Magnitude<0.1 then return""end return(", %d deg off target base"):format(math.floor(math.deg(math.acos(math.clamp(a.Unit:Dot(b.Unit),-1,1)))+0.5))end)()or"",_rode and", broom was still on, taken off first"or""))end local tw=os.clock()+(tonumber(_G.SXE_GrappleAckWait)or math.clamp(0.25+ping()*2,0.3,0.6))while os.clock()<tw and lp.Character and lp.Character:GetAttribute("SpeedAllowance")==nil do RunService.Heartbeat:Wait()end local okSA=lp.Character and lp.Character:GetAttribute("SpeedAllowance")~=nil return okSA and"ok"or"no ack"end _G.SXE_GrappleSpot=function()local c,h=body()return c~=nil and h~=nil and grappleAimAny(c,h)~=nil end end task.spawn(function()local Players=game:GetService("Players")local lp=Players.LocalPlayer or Players.PlayerAdded:Wait()local function onChar(char)local RunService=game:GetService("RunService")local hum=char:FindFirstChildOfClass("Humanoid")or char:WaitForChild("Humanoid",8)if not hum then return end local t0=os.clock()_G.__SXE_PrewarmStage="pulse"local okP,why=false,nil local names=_G.SXE_CarpetNames or{"Witch's Broom"}local bee while not bee and os.clock()-t0<5 and lp.Character==char and not _G.__SXE_TPStarted do local bp=lp:FindFirstChild("Backpack")for _,n in ipairs(names)do bee=char:FindFirstChild(n)or(bp and bp:FindFirstChild(n))if bee then break end end if not bee then RunService.Heartbeat:Wait()end end local hrp=char:FindFirstChild("HumanoidRootPart")or char:WaitForChild("HumanoidRootPart",5)if bee and hrp then local function mounted()if hum.PlatformStand or hum:GetState()==Enum.HumanoidStateType.PlatformStanding then return"PlatformStand"end for _,n in ipairs({"FlightHold","FlightPower","FlightSpin"})do if hrp:FindFirstChild(n)then return n end end return nil end local lastAct,_m0=-math.huge,os.clock()while not okP and os.clock()-_m0<1.5 and lp.Character==char and not _G.__SXE_TPStarted do if bee.Parent~=char then pcall(function()hum:EquipTool(bee)end)end if bee.Parent==char and bee.Enabled~=false and os.clock()-lastAct>0.25 then pcall(function()bee:Activate()end)lastAct=os.clock()end why=mounted()if why then okP=true break end RunService.Heartbeat:Wait()end end _G.__SXE_PrewarmStage="done"if hrp then local tf=os.clock()while os.clock()-tf<0.15 and lp.Character==char and not(hrp:FindFirstChild("FlightHold")or hrp:FindFirstChild("FlightPower")or hrp:FindFirstChild("FlightSpin"))do RunService.Heartbeat:Wait()end local dc dc=hrp.ChildRemoved:Connect(function(o)if o.Name~="FlightHold"and o.Name~="FlightPower"and o.Name~="FlightSpin"then return end dc:Disconnect()if hum.PlatformStand then hum.PlatformStand=false end pcall(function()local an=hum:FindFirstChildOfClass("Animator")for _,tr in ipairs((an or hum):GetPlayingAnimationTracks())do if string.find(string.lower(tr.Name),"sit",1,true)then tr:Stop()end end end)end)end 

local _gh,_ghT,_ghN,_ghS=nil,-1,0,os.clock()
local function _grab()
	if _G.SXE_GrappleReady==false or _G.__SXE_TPStarted or lp.Character~=char or not hrp then return end
	if not _gh then
		local bp=lp:FindFirstChild("Backpack")
		_gh=char:FindFirstChild("Grapple Hook")or(bp and bp:FindFirstChild("Grapple Hook"))
		if not _gh then return end
		pcall(function()_gh.Equipped:Connect(function()_G.__KXM_GrappleHeldAt=os.clock()end)end)
	end
	if _gh.Parent==char then
		if _ghN==0 then _ghN=1 _G.__KXM_GrappleHeldAt=_G.__KXM_GrappleHeldAt or os.clock()end
		return
	end
	local cur=char:FindFirstChildOfClass("Tool")

	if _gh.Parent==nil or(cur and cur~=bee)or(_ghN>0 and cur)or(_ghN>0 and os.clock()-_ghS>6)or os.clock()-_ghT<0.1 then return end
	_ghT=os.clock()
	pcall(function()hum:EquipTool(_gh)end)
	if _gh.Parent==char then
		for _,n in ipairs({"FlightHold","FlightPower","FlightSpin"})do local m=hrp:FindFirstChild(n)if m then pcall(m.Destroy,m)end end
		pcall(function()hum.PlatformStand=false hum.Sit=false end)
		if _ghN==0 and _G.SXE_Mark then _G.SXE_Mark(("broom %s %.2fs after spawn, grapple in the hand right after (%.2fs)"):format(okP and"mounted"or"not mounted",_ghS-t0,os.clock()-t0))end
		_ghN+=1
	end
end
if okP then _G.__KXM_BroomDone=char end
_grab()
local _pre=_G.SXE_PreGrapple~=false and not _G.__SXE_PreGrappleDone _G.__SXE_PreGrappleDone=true local _preWhy=nil while lp.Character==char and not _G.__SXE_TPStarted do _grab()local okL,pets=pcall(_G.SXE_ScanPets)if okL and type(pets)=="table"and#pets>0 then _preWhy="target list ready" break end if _pre and _G.SXE_PrioOnly~=true and _G.__SXE_Placed and not hrp.Anchored then local okB,hasB=pcall(function()local L=(getgenv and getgenv().Lobby)or _G.Lobby return type(L)=="table"and next(L)~=nil end)if okB and hasB then _preWhy="base data in, target list not yet" break end end RunService.Heartbeat:Wait()end if _pre and _preWhy=="target list ready"then local tw=os.clock()+0.3 while os.clock()<tw and not _G.__SXE_TPStarted and lp.Character==char do RunService.Heartbeat:Wait()end end if(_pre or _G.SXE_RespawnGrapple==true)and lp.Character==char and char:GetAttribute("SpeedAllowance")==nil and not _G.__SXE_TPStarted then if _pre then _G.__SXE_PreGrappleAt=os.clock()if _G.SXE_Mark then _G.SXE_Mark("grapple pre-fire on join ("..tostring(_preWhy)..")")end end _G.__SXE_GrapplePreNow=_pre or nil pcall(_G.SXE_GrappleUse)_G.__SXE_GrapplePreNow=nil end end lp.CharacterAdded:Connect(function(c)task.spawn(onChar,c)end)if lp.Character then task.spawn(onChar,lp.Character)end end)local SRC=[==[local Players=game:GetService('Players')while not Players.LocalPlayer do Players:GetPropertyChangedSignal('LocalPlayer'):Wait()end local LocalPlayer=Players.LocalPlayer RunService=game:GetService('RunService')Workspace=game:GetService('Workspace')RunService.PreSimulation:Connect(function(dt)local f=_G.__SXE_FlyPre if f then f(dt)end end)RunService.Heartbeat:Connect(function(dt)local f=_G.__SXE_FlyHb if f then f(dt)end end)do local function hookChar(char)if not char then return end task.defer(function()local h=char:FindFirstChild('HumanoidRootPart')or char:WaitForChild('HumanoidRootPart',8)if not(h and h:IsA('BasePart'))then return end pcall(function()h.Anchored=false LocalPlayer.ReplicationFocus=h end)end)end if LocalPlayer.Character then hookChar(LocalPlayer.Character)end LocalPlayer.CharacterAdded:Connect(hookChar)end priorityList={'Headless Horseman','Polaroidini','Signore Carapace','Strawberry Elephant','Meowl','Plant Bros','Orchidox','John Pork','Skibidi Toilet','Dragon Skeletonini','Los Dragons','Dragon Gingerini','Phoenix','Griffin','Dragon Aquanini','Arcadragon','Kalika Bros','Elefano Frigo','Love Love Bear','Antonio','Digi Narwhal','La Supreme Combinasion','Hydra Bunny','Bunny and Eggy','Fishino Clownino','Moby Bros','Cola Cat','Ginger Gerat','Tirilikalika Tirilikalako','Kraken','Hydra Dragon Cannelloni','Venuspino','Jelly Moby','Medusini and Demonini','Dragon Cannelloni','Ketupat Bros','Duggy Bros','Pancake and Syrup','Hydra Serpant','Skelly and Coffy','Grabatron','La Casa Boo','Sammyni Cakini','Los Secret Combinasionas','Bumbatron','Sammyni Truckini','Dug dug dug','Rosey and Teddy','Rico Dinero','Rubiko and Kubiko','Foxini Lanternini','La Breakfast Combinasion','Los Admins','Los Sekolahs','Rubrikiko','Los Hackers','Gold and Diamond','Los Chillis','Capitano Americano','Reinito Sleighito','Spooky and Pumpky','Cerberus','Cooki and Milki','Los Amigos','Sammyni Spookyni','Guest 666','Globa Steppa',"S'more Serat",'Bearito Cabinito','Fortunu and Cashuru','Examen Bros','La Craft Machine','Draculino','Capitano Moby','Celestial Pegasus','Popcuru and Fizzuru','Fragrama and Chocrama','Pizza and Ranch','Lazy Ducky','Burguro and Fryuro','La Fuse Machine','Candini Fluffini','Noo my Examine','Cash or Card','Money Money Bros','Tralaledon','Cloverat Clapat','Yetimatic','Fragola La La La','La Food Combinasion','Los Tangcitos','Jolly Jolly Sahur','Abyssaloco','Steakini Fattini','Caylusaurus','Garama and Madundung','La Secret Combinasion','Los Tictacs','Nacho Spyder','La Anniversary Grande','La Easter Grande','La Summer Grande','La Ginger Sekolah','Los Hotspotsitos','Chillin Chili','Los Puggies','Ketupat Kepat','Ventoliero Pavonero','Chicli Chicla','Lavadorito Spinito','Bufalino Boomberino','los bros','boppin bunny','lavadorito spinito','cangurato gelato','orcaledon','la romantic grande','ketchuru and musturu','Tang Tang Keletang'}Config={PriorityList=priorityList,InfiniteJump=true,WaveriderSpeedEnabled=false,WaveriderSpeed=140,WaveriderSpeedKey='Q',AutoClone=true,TpSettings={CloneDelayVal=0.24,GtbSpeed=120}}do local defaults={}for i,name in ipairs(priorityList)do defaults[i]=name end _G.SXE_PrioDefault=defaults pcall(function()if not(isfile and readfile)then return end local file=isfile('SXE_PrioList.json')and'SXE_PrioList.json'or(isfile('SXE_prio.json')and'SXE_prio.json'or nil)if not file then return end local saved=game:GetService('HttpService'):JSONDecode(readfile(file))if type(saved)~='table'or#saved==0 then return end local clean={}for _,name in ipairs(saved)do if type(name)=='string'and name~=''then clean[#clean+1]=name end end if#clean==0 then return end table.clear(priorityList)for i,name in ipairs(clean)do priorityList[i]=name end end)end function instantClone()local c=LocalPlayer.Character if not c then return end local h=c:FindFirstChildOfClass('Humanoid')if not h then return end local cl=LocalPlayer.Backpack:FindFirstChild('Quantum Cloner')or c:FindFirstChild('Quantum Cloner')if not cl then return end pcall(function()h:UnequipTools()end)task.wait()if cl.Parent~=c then h:EquipTool(cl)task.wait()end local cname=tostring(LocalPlayer.UserId)..'_Clone'local old=workspace:FindFirstChild(cname)local oldPos=old and old:IsA('PVInstance')and old:GetPivot().Position _G.isCloning=true cl:Activate()local t1=os.clock()repeat RunService.Heartbeat:Wait()local m=workspace:FindFirstChild(cname)local pos=m and m:IsA('PVInstance')and m:GetPivot().Position if pos and(m~=old or not oldPos or(pos-oldPos).Magnitude>0.5)then break end until os.clock()-t1>=1 getgenv().SXE_CloneTeleport()task.delay(0.55,function()_G.isCloning=false end)end _G.SXE_CarpetNames={"Witch's Broom"}do local RunService=game:GetService('RunService')local LP=Players.LocalPlayer do pcall(function()settings().Physics.AllowSleep=false settings().Physics.PhysicsEnvironmentalThrottle=Enum.EnviromentalPhysicsThrottle.Disabled settings().Physics.ThrottleAdjustTime=0 end)pcall(function()game:GetService('NetworkClient'):SetOutgoingKBPSLimit(100000)end)end local function getPlotChannel(plotName)local channel pcall(function()channel=_G.XenSyncGet(plotName)end)return channel end local function channelGet(channel,key)return _G.sProp(channel,key)end local _myPlotYes=setmetatable({},{__mode='k'})local function isMyPlot(channel)if not channel then return false end if _myPlotYes[channel]then return true end local owner=channelGet(channel,'Owner')if not owner then return false end local result=false pcall(function()if typeof(owner)=='Instance'and owner:IsA('Player')then result=owner.UserId==LP.UserId elseif type(owner)=='table'and owner.UserId then result=owner.UserId==LP.UserId elseif typeof(owner)=='Instance'then result=owner==LP end end)if result then _myPlotYes[channel]=true end return result end local function isPlotUnlocked(plotName)local ok,res=pcall(function()local channel=getPlotChannel(plotName)if not channel then return false end return channelGet(channel,'BlockEndTimeFirstFloor')==nil end)return ok and(res==true)end local _podiumPos=setmetatable({},{__mode='k'})local _slotStr={}local function _slotKey(slot)local s=_slotStr[slot]if s==nil then s=tostring(slot)_slotStr[slot]=s end return s end local function _cheapPos(inst)if not inst then return nil end if inst:IsA('BasePart')then return inst.Position end local pp=inst.PrimaryPart if pp then return pp.Position end local p=inst:FindFirstChildWhichIsA('BasePart')return p and p.Position or nil end local function _plotWorldPos(plot)local p=_cheapPos(plot)if p then return p end for _,n in ipairs({'PlotSign','MainRoot','Base','Floor','Spawn'})do p=_cheapPos(plot:FindFirstChild(n))if p then return p end end return nil end local function getPetPosition(plot,slot)if not plot then return nil end slot=_slotKey(slot)local sub=_podiumPos[plot]if sub==nil then sub={}_podiumPos[plot]=sub end local hit=sub[slot]if hit then return hit end local podiums=plot:FindFirstChild('AnimalPodiums')if not podiums then return nil end local podium=podiums:FindFirstChild(slot)if not podium then for _,ch in ipairs(podiums:GetChildren())do if tostring(ch.Name)==slot then podium=ch break end end end if not podium then return nil end local base=podium:FindFirstChild('Base')local spawn=base and base:FindFirstChild('Spawn')local pos=_cheapPos(spawn)or _cheapPos(base)or _cheapPos(podium)if pos then sub[slot]=pos return pos end return nil end local function _findPlot(plotName)local Plots=workspace:FindFirstChild('Plots')if not Plots or plotName==nil then return nil end local name=tostring(plotName)local plot=Plots:FindFirstChild(name)if plot then return plot end for _,pl in ipairs(Plots:GetChildren())do if pl.Name==name or tostring(pl.Name)==name then return pl end end return nil end local function _ensurePetPos(p)if not p then return nil end if p.position then return p.position end local plot=_findPlot(p.plot)if not plot then return nil end local pos=getPetPosition(plot,p.slot)if pos then p.position=pos return pos end local hint=_plotWorldPos(plot)if hint then p.plotHint=hint end return nil end local _BLOCKING_MACHINE_TYPES={Fuse=true,Duel=true,Trade=true,Crafting=true}local function _ANGVELSIsFusing(animalData)if type(animalData)~='table'then return false end local m=animalData.Machine if type(m)~='table'then return false end return _BLOCKING_MACHINE_TYPES[m.Type]==true and m.Active==true end local _prioRank={}local _GEN_RANK,_GEN_MIN local function rebuildPriority()table.clear(_prioRank)_GEN_RANK,_GEN_MIN=nil,nil local list=Config.PriorityList or priorityList _G.SXE_PrioListRef=list for i,name in ipairs(list)do if type(name)=='string'then local lower=string.lower(name)local generation=lower:match('^over%s*([%d%.]+)%s*b/s$')if generation then _GEN_RANK,_GEN_MIN=i,tonumber(generation)*1e9 else _prioRank[lower]=i end end end end _G.SXE_GetPrio=function()return Config.PriorityList or priorityList end _G.SXE_SetPrio=function(list)if type(list)~='table'then return false end local copy={}for _,name in ipairs(list)do if type(name)=='string'and name~=''then copy[#copy+1]=name end end local current=Config.PriorityList or priorityList table.clear(current)for i,name in ipairs(copy)do current[i]=name end Config.PriorityList=current rebuildPriority()pcall(function()if writefile then writefile('SXE_PrioList.json',game:GetService('HttpService'):JSONEncode(current))end end)if _G.SXE_ScanPets then pcall(_G.SXE_ScanPets)end if _G.SXE_PaintTargets then pcall(_G.SXE_PaintTargets)end return true end rebuildPriority()local _MUT_RANK={hacker=1,eclipse=2,crystal=3,phantom=4,cyber=5,bloodrot=6,yinyang=7,yingyang=7,candy=8,lava=9,cursed=10,radioactive=11,galaxy=12,divine=13,divin=13,rainbow=14,diamond=15,gold=16,base=17,['']=17}local function _adMut(ad)if type(ad)~='table'then return''end local m=ad.Mutation or ad.mutation or ad.Mut if type(m)=='table'then m=m.Name or m.Index or m.Type or m[1]end if type(m)~='string'then return''end return m end local function _mutRank(m)local k=tostring(m or''):lower():gsub('[%s%-_]','')return _MUT_RANK[k]or 99 end local function _rankOf(ad)if type(ad)~='table'or type(ad.Index)~='string'then return nil end local r=_prioRank[string.lower(ad.Index)]if _GEN_RANK and(not r or r>_GEN_RANK)and _G.SXE_GenOf then local ok,g=pcall(_G.SXE_GenOf,{index=ad.Index,mutation=_adMut(ad),traits=ad.Traits or ad.traits or ad.TraitList or ad.traitList})if ok and tonumber(g)and g>=_GEN_MIN then r=_GEN_RANK end end return r end local function _bestPrioOnBase(plotName,animalList)local best,bestRank,bestMut=nil,math.huge,99 if type(animalList)~='table'then return nil end for slot,animalData in pairs(animalList)do if type(animalData)~='table'then continue end local animalName=animalData.Index if not animalName then continue end local rank=_rankOf(animalData)if not rank then continue end if _ANGVELSIsFusing(animalData)then continue end local mut=_adMut(animalData)local mutRank=_mutRank(mut)local same=best and string.lower(animalName)==string.lower(best.index)local take=false if not best then take=true elseif rank<bestRank then take=true elseif same and mutRank<bestMut then take=true end if take then bestRank=rank bestMut=mutRank best={name=animalName,index=animalName,position=nil,plotHint=nil,mutation=mut,plot=tostring(plotName),slot=tostring(slot)}end end return best end local function scanAllPets()local pets,all={},{}local isKey=_G.SXE_IsPlotChanKey local best,bestPlot local reg=_G.XenSyncAll and _G.XenSyncAll()if type(reg)=='table'then for name,ch in next,reg do if not(isKey and isKey(name))then continue end if not ch then continue end if isMyPlot(ch)then _G.__SXE_MyPlot=tostring(name)continue end local list=channelGet(ch,'AnimalList')if not best then local cand=_bestPrioOnBase(name,list)if cand then best,bestPlot=cand,tostring(name)end end if type(list)=='table'then for slot,ad in pairs(list)do if type(ad)=='table'and type(ad.Index)=='string'and not _ANGVELSIsFusing(ad)then local rank=_rankOf(ad)if rank then local mut=_adMut(ad)local e={name=ad.Index,index=ad.Index,mutation=mut,traits=ad.Traits or ad.traits or ad.TraitList or ad.traitList,plot=tostring(name),slot=tostring(slot),rank=rank,mr=_mutRank(mut)}local okg,gv=pcall(_G.SXE_GenOf or function()end,e)e.gen=okg and tonumber(gv)or 0 all[#all+1]=e end end end end end end if best then pets[1]=best end table.sort(all,function(a,b)if a.rank~=b.rank then return a.rank<b.rank end if a.mr~=b.mr then return a.mr<b.mr end if(a.gen or 0)~=(b.gen or 0)then return(a.gen or 0)>(b.gen or 0)end if a.plot~=b.plot then return a.plot<b.plot end return a.slot<b.slot end)_G.__SXE_LastTargets=all if _G.SXE_ShowTargets then pcall(_G.SXE_ShowTargets,all)end return pets end _G.SXE_ScanPets=scanAllPets _G.SXE_PrioRank=_prioRank 

_G.SXE_InPlot=function(x,z)
	if _G.SXE_SkipPlots==false then return false end
	local pb=_G.__SXE_PB
	if type(pb)~="table" then return false end
	for k=1,8 do
		local b=pb[k]
		if b and x>=b.minX and x<=b.maxX and z>=b.minZ and z<=b.maxZ then return true end
	end
	return false
end
_G.SXE_BuildLift=function(sp,wps,destPos,cy,facing)
	local R=tonumber(_G.SXE_DropDist) or 22
	local mids={}
	for i=1,#wps-1 do mids[#mids+1]=wps[i] end
	local ux,uz
	local function take(dx,dz)
		local m=math.sqrt(dx*dx+dz*dz)
		if m>0.1 then ux,uz=dx/m,dz/m end
	end
	if facing then take(facing.X,facing.Z) end
	if not ux and #mids>0 then take(destPos.X-mids[#mids].X,destPos.Z-mids[#mids].Z) end
	if not ux then take(destPos.X-sp.X,destPos.Z-sp.Z) end
	local L={Vector3.new(sp.X,cy,sp.Z)}
	if not ux or R<=0 then
		for _,w in ipairs(mids) do L[#L+1]=Vector3.new(w.X,cy,w.Z) end
		L[#L+1]=Vector3.new(destPos.X,cy,destPos.Z)
		L[#L+1]=destPos
		return L
	end
	for _,w in ipairs(mids) do
		if math.sqrt((w.X-destPos.X)^2+(w.Z-destPos.Z)^2)>R then L[#L+1]=Vector3.new(w.X,cy,w.Z) end
	end
	L[#L+1]=Vector3.new(destPos.X-ux*R,cy,destPos.Z-uz*R)
	L[#L+1]=destPos
	return L
end
_G.SXE_LiftPath=function(sp,wps)
	if type(wps)~="table" or #wps==0 then return nil end
	local destPos=wps[#wps]
	if Vector3.new(destPos.X-sp.X,0,destPos.Z-sp.Z).Magnitude>(tonumber(_G.SXE_LiftMaxDist) or 800) then return nil end
	local flat,prev=0,sp
	for _,w in ipairs(wps) do flat+=math.sqrt((w.X-prev.X)^2+(w.Z-prev.Z)^2) prev=w end
	if flat<(tonumber(_G.SXE_LiftMinDist) or 4) then return nil end
	local surf=-math.huge
	if _G.SXE_StairFollow~=false then
		pcall(function()
			local hiY=math.max(sp.Y,destPos.Y)+(tonumber(_G.SXE_StairMaxRise) or 24)
			local rp=RaycastParams.new()
			rp.FilterType=Enum.RaycastFilterType.Exclude
			rp.RespectCanCollide=true
			rp.IgnoreWater=true
			local ex={}
			for _,pl in ipairs(game:GetService("Players"):GetPlayers()) do if pl.Character then ex[#ex+1]=pl.Character end end
			for _,nm in ipairs({"AePickupPlatform","AeHubLandPlatform","AeAntiVoid"}) do local o=workspace:FindFirstChild(nm) if o then ex[#ex+1]=o end end
			rp.FilterDescendantsInstances=ex
			local pts={sp}
			for i=1,#wps-1 do pts[#pts+1]=wps[i] end
			pts[#pts+1]=destPos
			local sl=math.max(1.5,tonumber(_G.SXE_StairSample) or 3)
			local sd=math.clamp(tonumber(_G.SXE_StairWidth) or 6,0,12)
			local function probe(x,z)
				if _G.SXE_InPlot(x,z) then return end
				local r=workspace:Raycast(Vector3.new(x,hiY,z),Vector3.new(0,-(hiY+80),0),rp)
				if r and r.Position.Y>surf then surf=r.Position.Y end
			end
			for k=2,#pts do
				local a,b=pts[k-1],pts[k]
				local dx,dz=b.X-a.X,b.Z-a.Z
				local len=math.sqrt(dx*dx+dz*dz)
				local n=math.max(1,math.ceil(len/sl))
				local ux,uz=0,1
				if len>0.01 then ux,uz=dx/len,dz/len end
				for j=0,n do
					local x,z=a.X+dx*(j/n),a.Z+dz*(j/n)
					for _,off in ipairs({0,sd,-sd}) do probe(x-uz*off,z+ux*off) end
				end
			end
			for _,c in ipairs({sp,destPos}) do
				for ang=0,315,45 do
					for _,rad in ipairs({5,10,16}) do probe(c.X+math.cos(math.rad(ang))*rad,c.Z+math.sin(math.rad(ang))*rad) end
				end
			end
		end)
	end
	local clear=tonumber(_G.SXE_StairClear) or 8 local distFlat=Vector3.new(destPos.X-sp.X,0,destPos.Z-sp.Z).Magnitude if distFlat>120 then clear=math.max(clear,tonumber(_G.SXE_StairClearFar) or 12) end local cy=math.max(math.max(sp.Y,destPos.Y,tonumber(_G.SXE_StairTopY) or 0,surf)+clear,tonumber(_G.SXE_CruiseMin) or 0)
	local L=_G.SXE_BuildLift(sp,wps,destPos,cy,nil)
	if _G.SXE_Mark then _G.SXE_Mark(("stairfix: lifted flight, height %.0f (highest thing on the path %.1f), %d studs"):format(cy,surf>-1e8 and surf or -999,math.floor(flat+0.5))) end

	pcall(function()
		local marks={}
		if surf and surf>-1e8 then

			marks[#marks+1]=Vector3.new((sp.X+destPos.X)/2,surf, (sp.Z+destPos.Z)/2)
			marks[#marks+1]=Vector3.new(destPos.X,surf,destPos.Z)
		end
		for _,w in ipairs(L) do
			if typeof(w)=="Vector3" and math.abs(w.Y-cy)<1 then marks[#marks+1]=w end
		end
		if _G.SXE_HighlightStairs then _G.SXE_HighlightStairs(marks) end
	end)
	return L
end

_G.SXE_HighlightStairs=function(points)
	if _G.SXE_StairHighlight==false then return end
	pcall(function()
		local folder=workspace:FindFirstChild("AE_StairHighlights")
		if folder then folder:Destroy() end
		folder=Instance.new("Folder")
		folder.Name="AE_StairHighlights"
		folder.Parent=workspace
		local col=Color3.fromRGB(255,60,60)
		for i,p in ipairs(points or {}) do
			if typeof(p)=="Vector3" then
				local part=Instance.new("Part")
				part.Name="StairMark"..tostring(i)
				part.Anchored=true
				part.CanCollide=false
				part.CanQuery=false
				part.CanTouch=false
				part.Material=Enum.Material.Neon
				part.Color=col
				part.Size=Vector3.new(3,0.4,3)
				part.CFrame=CFrame.new(p+Vector3.new(0,0.2,0))
				part.Transparency=0.25
				part.Parent=folder
				local bb=Instance.new("BillboardGui")
				bb.Size=UDim2.fromOffset(60,18)
				bb.StudsOffset=Vector3.new(0,1.5,0)
				bb.AlwaysOnTop=true
				bb.Parent=part
				local t=Instance.new("TextLabel")
				t.Size=UDim2.fromScale(1,1)
				t.BackgroundTransparency=1
				t.Text="STAIR"
				t.TextColor3=col
				t.Font=Enum.Font.GothamBold
				t.TextSize=12
				t.Parent=bb
			end
		end
		task.delay(tonumber(_G.SXE_StairHighlightTime) or 6, function()
			if folder and folder.Parent then folder:Destroy() end
		end)
	end)
end
_G.SXE_LiftSpeedCall=function(fn,hrp,wps)
	local old=_G.SXE_TPSpeed
	local cap=tonumber(_G.SXE_LiftSpeed) or 500
	if _G.SXE_StairLift~=false and cap>0 and (old==nil or old>cap) then
		_G.SXE_TPSpeed=cap
		if _G.SXE_Mark then _G.SXE_Mark(("stairfix: lifted flight speed capped to %d"):format(cap)) end
	end
	local ok,e=pcall(fn,hrp,wps)
	_G.SXE_TPSpeed=old
	if not ok then error(e,0) end
end
_G.SXE_VelLift=function(fn,hrp,wps)
	local lifted
	if _G.SXE_StairLift~=false and hrp and hrp.Parent then
		local ok,res=pcall(_G.SXE_LiftPath,hrp.Position,wps)
		if ok and res then
			lifted=res
			_G.__SXE_GhostUntil=os.clock()+(tonumber(_G.SXE_GhostAfter) or 20)
		end
	end
	if lifted then return _G.SXE_LiftSpeedCall(fn,hrp,lifted) end return fn(hrp,wps)
end

task.spawn(function() pcall(function()
	if _G.SXE_GhostInvisible==false then return end
	local Players=game:GetService("Players")
	local RunService=game:GetService("RunService")
	local lp=Players.LocalPlayer
	while not lp do task.wait() lp=Players.LocalPlayer end
	local ghosted={}
	_G.__KXM_Ghosted=ghosted
	local activeUntil=0
	local said=false
	local op=OverlapParams.new()
	op.FilterType=Enum.RaycastFilterType.Exclude
	op.MaxParts=250
	local function restore()
		for p in pairs(ghosted) do
			if p.Parent then pcall(function() p.CanCollide=true end) end
			ghosted[p]=nil
		end
		said=false
	end
	local function isObstacle(p,char,feetY,maxSize)
		if not p:IsA("BasePart") or not p.CanCollide then return false end
		if p.Transparency<(tonumber(_G.SXE_GhostMinTransparency) or 0.9) then return false end
		if p:IsDescendantOf(char) then return false end
		local n=p.Name
		if n:sub(1,2)=="Ae" or n:match("^%d+_Clone$") then return false end
		local m=p:FindFirstAncestorOfClass("Model")
		if m and (Players:GetPlayerFromCharacter(m) or m.Name:match("^%d+_Clone$")) then return false end
		local sz=p.Size
		if math.max(sz.X,sz.Y,sz.Z)>maxSize then return false end
		local cf=p.CFrame
		local halfY=(math.abs(cf.RightVector.Y)*sz.X+math.abs(cf.UpVector.Y)*sz.Y+math.abs(cf.LookVector.Y)*sz.Z)/2
		local topY=cf.Position.Y+halfY
		return topY>feetY+0.75
	end
	RunService.Stepped:Connect(function()
		local now=os.clock()
		if _G.__SXE_TPStarted then activeUntil=now+(tonumber(_G.SXE_GhostAfter) or 20) end
		if _G.__SXE_GhostUntil and _G.__SXE_GhostUntil>activeUntil then activeUntil=_G.__SXE_GhostUntil end
		local char=lp.Character
		local hrp=char and char:FindFirstChild("HumanoidRootPart")
		if now>activeUntil or not hrp then
			if next(ghosted) then restore() end
			return
		end
		op.FilterDescendantsInstances={char}
		local hum=char:FindFirstChildOfClass("Humanoid")
		local feetY=hrp.Position.Y-((hum and hum.HipHeight or 2)+hrp.Size.Y*0.5)
		local maxSize=tonumber(_G.SXE_GhostMaxSize) or 150
		local ok,parts=pcall(workspace.GetPartBoundsInRadius,workspace,hrp.Position,tonumber(_G.SXE_GhostRadius) or 45,op)
		if not ok or type(parts)~="table" then return end
		local newly={}
		for _,p in ipairs(parts) do
			if isObstacle(p,char,feetY,maxSize) then
				if not ghosted[p] then newly[#newly+1]=p end
				ghosted[p]=true
				p.CanCollide=false
			end
		end
		if #newly>0 and not said and _G.SXE_Mark then
			said=true
			local info={}
			for i=1,math.min(3,#newly) do
				local q=newly[i]
				info[#info+1]=("%s at %.0f,%.1f,%.0f size %.0fx%.0fx%.0f"):format(q:GetFullName(),q.Position.X,q.Position.Y,q.Position.Z,q.Size.X,q.Size.Y,q.Size.Z)
			end
			_G.SXE_Mark(("stairfix: %d invisible solid parts next to you are not solid for this teleport: %s"):format(#newly,table.concat(info," | ")))
		end
	end)
end) end)
if _G.SXE_DataSpy~=false then task.spawn(function()pcall(function()local LP=game:GetService("Players").LocalPlayer while not LP do task.wait()LP=game:GetService("Players").LocalPlayer end while not LP.Character do task.wait(0.1)end local t0=os.clock()for _,at in ipairs({2,5,10,20})do while os.clock()-t0<at do task.wait(0.1)end local lt=_G.__SXE_LastTargets if type(lt)=="table"and#lt>0 then return end if _G.__SXE_TPStarted then return end local nCh,nList,nAni=0,0,0 pcall(function()local lob=(getgenv and getgenv().Lobby)or _G.Lobby if type(lob)=="table"then for name,ch in next,lob do if name~="Player"and type(ch)=="table"then nCh=nCh+1 if type(ch.AnimalList)=="table"then nList=nList+1 for _,v in next,ch.AnimalList do if type(v)=="table"then nAni=nAni+1 end end end end end end local reg=_G.AeSyncAll and _G.AeSyncAll()local isKey=_G.SXE_IsPlotChanKey if type(reg)=="table"then for name,ch in next,reg do if not isKey or isKey(name)then nCh=nCh+1 local okL,l=pcall(_G.sProp or function()end,ch,"AnimalList")if okL and type(l)=="table"then nList=nList+1 for _ in pairs(l)do nAni=nAni+1 end end end end end end)local plots=workspace:FindFirstChild("Plots")if _G.SXE_Mark then pcall(_G.SXE_Mark,("data spy %ds after spawn: no target yet: %d base channels from the server, %d with a brainrot list (%d brainrots), %d plot models in workspace"):format(at,nCh,nList,nAni,plots and#plots:GetChildren()or -1))end end end)end)end
if _G.SXE_CarrySpy~=false then task.spawn(function()pcall(function()local Pl=game:GetService("Players")local RunS=game:GetService("RunService")local LP=Pl.LocalPlayer while not LP do task.wait()LP=Pl.LocalPlayer end local st,maxV,lastP,jumps,tools=nil,0,nil,0,{} local function mk(s)if _G.SXE_Mark then pcall(_G.SXE_Mark,s)end end local function flat(v)return Vector3.new(v.X,0,v.Z).Magnitude end RunS.Heartbeat:Connect(function()if not st then return end local c=LP.Character local r=c and c:FindFirstChild("HumanoidRootPart")if not r then return end local h=flat(r.AssemblyLinearVelocity)if h>maxV then maxV=h end if lastP then local d=(r.Position-lastP).Magnitude if d>12 then jumps=jumps+1 if jumps<=3 then mk(("carry spy: moved %.0f studs in one frame while carrying"):format(d))end end end lastP=r.Position local t=c:FindFirstChildOfClass("Tool")if t and not tools[t.Name]then tools[t.Name]=true mk("carry spy: tool in hand while carrying: "..t.Name)end end) LP:GetAttributeChangedSignal("Stealing"):Connect(function()if LP:GetAttribute("Stealing")==true then st=os.clock()maxV,lastP,jumps,tools=0,nil,0,{} return end if not st then return end local held=os.clock()-st st=nil local c=LP.Character local r=c and c:FindFirstChild("HumanoidRootPart")local h=c and c:FindFirstChildOfClass("Humanoid")local near={}if r then for _,p in ipairs(Pl:GetPlayers())do if p~=LP and p.Character then local q=p.Character:FindFirstChild("HumanoidRootPart")if q and(q.Position-r.Position).Magnitude<15 then near[#near+1]=p.Name..("(%.0f)"):format((q.Position-r.Position).Magnitude)end end end end local home="?"pcall(function()local mp=_G.__SXE_MyPlot local pl=mp and workspace:FindFirstChild("Plots")and workspace.Plots:FindFirstChild(mp)if pl and r then home=((pl:GetPivot().Position-r.Position).Magnitude<70)and"YES (delivered?)"or"no"end end)local rag=tonumber(LP:GetAttribute("RagdollEndTime"))local ragOn=rag and rag>workspace:GetServerTimeNow()-0.5 local W=_G.SXE_Walk local t=c and c:FindFirstChildOfClass("Tool")mk(("carry ended after %.2fs: at own base %s, speed now %.0f (max %.0f), walk %s, WalkSpeed %s, ragdoll %s, health %s, tool %s, jumps %d, players within 15: %s"):format(held,home,r and flat(r.AssemblyLinearVelocity)or -1,maxV,(W and W.on)and tostring(W.v)or"off",h and tostring(math.floor(h.WalkSpeed))or"?",ragOn and"YES"or"no",h and tostring(math.floor(h.Health))or"dead/none",t and t.Name or"none",jumps,#near>0 and table.concat(near,", ")or"none"))end)end)end)end
if _G.SXE_PrioOnly==nil then _G.SXE_PrioOnly=true end

if _G.SXE_StairPathH==nil then _G.SXE_StairPathH=12 end
if _G.SXE_LiftMaxDist==nil then _G.SXE_LiftMaxDist=800 end
if _G.SXE_StairClear==nil then _G.SXE_StairClear=8 end
if _G.SXE_StairHighlight==nil then _G.SXE_StairHighlight=true end

do
	local buf,pend={},false
	_G.SXE_Mark=function(m)
		buf[#buf+1]=("%.2f %s"):format(os.clock(),tostring(m))
		if pend then return end
		pend=true
		task.delay(1,function() pend=false local t=table.concat(buf,"\n") table.clear(buf) if _G.KXM_Log then pcall(_G.KXM_Log,"[TP]",t) end end)
	end
	_G.SXE_TPPenalty=function(d) if _G.SXE_TPAdapt~=false then _G.__SXE_TPPen=math.clamp((tonumber(_G.__SXE_TPPen)or 0)+d,0,130) end end
	if _G.SXE_TPAdapt==nil then _G.SXE_TPAdapt=false end

	if _G.SXE_GrabBackMax==nil then _G.SXE_GrabBackMax=2 end
	if _G.SXE_GrabMoveLock==nil then _G.SXE_GrabMoveLock=2.2 end
	if _G.SXE_BaseBlock==nil then _G.SXE_BaseBlock=false end
	if _G.SXE_RecoverMinSA==nil then _G.SXE_RecoverMinSA=0 end
	if _G.SXE_RedoMax==nil then _G.SXE_RedoMax=0 end

	if _G.SXE_HopServerOff==nil then _G.SXE_HopServerOff=false end
	if _G.SXE_TPRecoverSpeed==nil then _G.SXE_TPRecoverSpeed=false end

	Config.TpSettings=Config.TpSettings or{}
	Config.TpSettings.CloneDelayHigh=Config.TpSettings.CloneDelayHigh or 0.25
	Config.TpSettings.NearCloneLow=Config.TpSettings.NearCloneLow or 0.22
	Config.TpSettings.NearCloneHigh=Config.TpSettings.NearCloneHigh or 0.25

	pcall(function()
		if not(isfile and readfile and isfile("aeterna_tp.json")) then return end
		local d=game:GetService("HttpService"):JSONDecode(readfile("aeterna_tp.json"))
		if type(d)~="table" then return end
		if tonumber(d.ng)and _G.SXE_NearHopWindow==nil then _G.SXE_NearHopWindow=math.clamp(tonumber(d.ng),0.1,0.3) end
		if tonumber(d.fg)and _G.SXE_FrontHopWindow==nil then _G.SXE_FrontHopWindow=math.clamp(tonumber(d.fg),0.1,0.3) end
		if tonumber(d.nc) then Config.TpSettings=Config.TpSettings or{} Config.TpSettings.NearCloneLow=math.clamp(tonumber(d.nc),0.05,0.6) end
	end)
end
local UPPER={B={{coord=Vector3.new(-487.921448,16.850713,-75.768013),facing="NORTH"},{coord=Vector3.new(-332.379730,16.850722,-75.762100),facing="NORTH"},{coord=Vector3.new(-487.134918,16.850713,-18.094154),facing="SOUTH"},{coord=Vector3.new(-316.300171,16.850713,-17.845898),facing="SOUTH"}},C={{coord=Vector3.new(-330.765381,16.850713,31.424425),facing="NORTH"},{coord=Vector3.new(-502.989349,16.850713,31.172430),facing="NORTH"},{coord=Vector3.new(-489.077087,16.850713,89.010147),facing="SOUTH"},{coord=Vector3.new(-330.908936,16.850713,88.930145),facing="SOUTH"}},D={{coord=Vector3.new(-331.264893,16.850713,138.209167),facing="NORTH"},{coord=Vector3.new(-487.935181,16.850713,138.026321),facing="NORTH"},{coord=Vector3.new(-487.774933,16.850713,195.882538),facing="SOUTH"},{coord=Vector3.new(-330.799133,16.850575,196.022354),facing="SOUTH"}},}local LOWER={B={{coord=Vector3.new(-335.725586,-3.048217,-74.984589),facing="NORTH"},{coord=Vector3.new(-503.214233,-3.048217,-75.043137),facing="NORTH"},{coord=Vector3.new(-483.619385,-3.718430,-18.844337),facing="SOUTH"},{coord=Vector3.new(-316.147095,-3.048218,-18.818844),facing="SOUTH"}},C={{coord=Vector3.new(-335.985413,-3.048218,32.051426),facing="NORTH"},{coord=Vector3.new(-503.277008,-3.048217,31.956175),facing="NORTH"},{coord=Vector3.new(-483.749390,-3.048218,88.147003),facing="SOUTH"},{coord=Vector3.new(-315.793823,-3.048217,88.163979),facing="SOUTH"}},D={{coord=Vector3.new(-335.476654,-3.048218,139.001083),facing="NORTH"},{coord=Vector3.new(-503.710083,-3.048218,138.989883),facing="NORTH"},{coord=Vector3.new(-315.654938,-3.048218,195.302444),facing="SOUTH"},{coord=Vector3.new(-483.859253,-3.048218,195.269043),facing="SOUTH"}},}local UPPER_Y_THRESHOLD=23.15 local TALL_PETS={["La Secret Combinasion"]=true,["La Jolly Grande"]=true}local TALL_OFFSET=3 local COLUMN_SPLIT_X=-410 local SIDE_NEAR_Z=45 local SIDE_CORNER_MARGIN=6 local BASES_LOW={[1]=Vector3.new(-476.52,-2,220.94),[2]=Vector3.new(-476.52,-2,113.77),[3]=Vector3.new(-476.52,-2,6.18),[4]=Vector3.new(-476.52,-2,-101.07),[5]=Vector3.new(-342.66,-2,221.45),[6]=Vector3.new(-342.66,-2,113.41),[7]=Vector3.new(-342.66,-2,6.25),[8]=Vector3.new(-342.66,-2,-99.73),}local BASES_HIGH={[1]=Vector3.new(-479.51,18,220.94),[2]=Vector3.new(-479.51,18,113.77),[3]=Vector3.new(-479.51,18,6.18),[4]=Vector3.new(-479.51,18,-101.07),[5]=Vector3.new(-339.48,18,221.45),[6]=Vector3.new(-339.48,18,113.41),[7]=Vector3.new(-339.48,18,6.25),[8]=Vector3.new(-339.48,18,-99.73),}local _PLOT_BOXES={[1]={minX=-525.25,maxX=-479.75,minZ=196.61,maxZ=242.11},[2]={minX=-525.25,maxX=-479.75,minZ=89.61,maxZ=135.11},[3]={minX=-525.25,maxX=-479.75,minZ=-17.39,maxZ=28.11},[4]={minX=-525.25,maxX=-479.75,minZ=-124.39,maxZ=-78.89},[5]={minX=-339.44,maxX=-293.94,minZ=199.11,maxZ=244.61},[6]={minX=-339.44,maxX=-293.94,minZ=92.11,maxZ=137.61},[7]={minX=-339.44,maxX=-293.94,minZ=-14.89,maxZ=30.61},[8]={minX=-339.44,maxX=-293.94,minZ=-121.89,maxZ=-76.39},}local _PLOT_PAD=8 local function _segHitsPlotPad(a,b,k)local box=_PLOT_BOXES[k]local minX,maxX=box.minX-_PLOT_PAD,box.maxX+_PLOT_PAD local minZ,maxZ=box.minZ-_PLOT_PAD,box.maxZ+_PLOT_PAD local dx,dz=b.X-a.X,b.Z-a.Z local t0,t1=0,1 local function clip(p,q)if p>-1e-12 and p<1e-12 then return q>=0 end local r=q/p if p<0 then if r>t1 then return false end if r>t0 then t0=r end else if r<t0 then return false end if r<t1 then t1=r end end return true end if not clip(-dx,a.X-minX)then return false end if not clip(dx,maxX-a.X)then return false end if not clip(-dz,a.Z-minZ)then return false end if not clip(dz,maxZ-a.Z)then return false end return true end _PLOT_BOXES.hit=function(a,b,k,p)local o=_PLOT_PAD _PLOT_PAD=p local ok,r=pcall(_segHitsPlotPad,a,b,k)_PLOT_PAD=o return ok and r end local FRONT_Y_LOW=-3.048217 local FRONT_Y_HIGH=16.850713 local FRONT_Z_CLAMP=20.25 local function getClosestBaseIdx(pos)local closest,dist=1,math.huge for i=1,8 do local b=BASES_LOW[i]local d=(pos.X-b.X)^2+(pos.Z-b.Z)^2 if d<dist then dist=d;closest=i end end return closest end local function buildFrontCandidate(idx,isUpper,playerZ)local base=isUpper and BASES_HIGH[idx]or BASES_LOW[idx]local frontY=isUpper and FRONT_Y_HIGH or FRONT_Y_LOW local frontZ=math.clamp(playerZ-base.Z,-FRONT_Z_CLAMP,FRONT_Z_CLAMP)+base.Z local coord=Vector3.new(base.X,frontY,frontZ)local faceDir=(idx<=4)and Vector3.new(-1,0,0)or Vector3.new(1,0,0)return coord,faceDir end local function plotSides(coordTable,idx)local base=BASES_LOW[idx]local isWest=idx<=4 local out={}for _,coords in pairs(coordTable)do for _,data in ipairs(coords)do if((data.coord.X<COLUMN_SPLIT_X)==isWest)and math.abs(data.coord.Z-base.Z)<SIDE_NEAR_Z then out[#out+1]=data end end end return out end local function cloneDestCandidates(hrpPos,petPos,petName)local adjY=petPos.Y if TALL_PETS[petName]then adjY=petPos.Y-TALL_OFFSET end local coordTable=adjY>UPPER_Y_THRESHOLD and UPPER or LOWER local isUpper=(coordTable==UPPER)local idx=getClosestBaseIdx(petPos)local frontCoord,frontFace=buildFrontCandidate(idx,isUpper,hrpPos.Z)local list={{coord=frontCoord,face=frontFace}}local box=_PLOT_BOXES[idx]for _,d in ipairs(plotSides(coordTable,idx))do local face=d.facing=="NORTH"and Vector3.new(0,0,-1)or Vector3.new(0,0,1)local c=d.coord if box then c=Vector3.new(math.clamp(hrpPos.X,box.minX+SIDE_CORNER_MARGIN,box.maxX-SIDE_CORNER_MARGIN),c.Y,c.Z)end list[#list+1]={coord=c,face=face}end return list end local function _antiFall(hrp,destPos)local char=hrp and hrp.Parent local hum=char and char:FindFirstChildOfClass("Humanoid")local plat local stopped=false local conn plat=Instance.new("Part")plat.Name="AeHubLandPlatform"plat.Size=Vector3.new(14,1,14)plat.Position=Vector3.new(destPos.X,destPos.Y-3.15,destPos.Z)plat.Anchored=true plat.CanCollide=true plat.Transparency=1 plat.Parent=workspace if hum then pcall(function()hum.Sit=false hum.PlatformStand=false hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown,false)hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,false)hum:SetStateEnabled(Enum.HumanoidStateType.Freefall,false)hum:ChangeState(Enum.HumanoidStateType.Running)end)end local tEnd=os.clock()+1.1 local function stop(killPlatNow)if stopped then return end stopped=true if conn then conn:Disconnect();conn=nil end if hum and hum.Parent then pcall(function()hum:SetStateEnabled(Enum.HumanoidStateType.Freefall,true)hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown,true)hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,true)end)end if killPlatNow then if plat and plat.Parent then plat:Destroy()end else task.delay(5,function()if plat and plat.Parent then plat:Destroy()end end)end end conn=RunService.Heartbeat:Connect(function()if stopped then return end if _G.SXE_StealingNow and _G.SXE_StealingNow()then stop(true);return end if os.clock()>tEnd then stop(false);return end local h=(hrp and hrp.Parent)and hrp or nil if h then local v=h.AssemblyLinearVelocity if v.Y<-2 then h.AssemblyLinearVelocity=Vector3.new(v.X,0,v.Z)end h.AssemblyAngularVelocity=Vector3.zero end if hum and hum.Parent then pcall(function()hum.Sit=false local st=hum:GetState()if st==Enum.HumanoidStateType.FallingDown or st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.GettingUp then hum:ChangeState(Enum.HumanoidStateType.Running)end end)end end)return stop end local function vZero(hrp)if not hrp then return end hrp.AssemblyLinearVelocity=Vector3.zero hrp.AssemblyAngularVelocity=Vector3.zero pcall(function()hrp.Velocity=Vector3.zero end)end local _velMoveRaw local function velMoveThrough(hrp,waypoints)local ch=hrp and hrp.Parent local conn,saved,parts=nil,{},{}if ch and _G.SXE_TPNoclip~=false then for _,q in ipairs(ch:GetDescendants())do if q:IsA("BasePart")then parts[#parts+1]=q end end conn=RunService.Stepped:Connect(function()for _,q in ipairs(parts)do if q.CanCollide then saved[q]=true q.CanCollide=false end end end)end _G.__SXE_NoclipStop=function()if conn then conn:Disconnect()conn=nil end for q in pairs(saved)do if q.Parent then pcall(function()q.CanCollide=true end)end end end local ok,e=pcall(_velMoveRaw,hrp,waypoints)if conn then conn:Disconnect()end for q in pairs(saved)do if q.Parent then pcall(function()q.CanCollide=true end)end end _G.__SXE_NoclipStop=nil if not ok then error(e,0)end end _velMoveRaw=function(hrp,waypoints)if not hrp or not hrp.Parent or#waypoints==0 then return end if _G.AE_StairPath then local _sok,_sw=pcall(_G.AE_StairPath,hrp.Position,waypoints,_PLOT_BOXES,4)if _sok and _sw then waypoints=_sw end end local landAt=waypoints[#waypoints]_G.__SXE_VelFlying=true local _pgT=0.1 pcall(function()_pgT=game:GetService("Players").LocalPlayer:GetNetworkPing()end)local _runSpeed=tonumber(_G.SXE_TPSpeed)or(_G.__SXE_HopMissSlow and(tonumber(_G.SXE_HopMissSpeed)or 480))or((_pgT>(tonumber(_G.SXE_TPHighPing)or 0.17))and(tonumber(_G.SXE_TPSpeedHighPing)or 500)or(_pgT<=(tonumber(_G.SXE_GoodPing)or 0.17)and(tonumber(_G.SXE_TPSpeedGood)or 580))or 580)_runSpeed=math.max(300,_runSpeed-(tonumber(_G.__SXE_TPPen)or 0))local _fw=_G.__KXM_FlyWatch if _fw then _runSpeed=_fw.spd _fw.k=#_fw+1 end if _G.SXE_Mark then _G.SXE_Mark(("TP speed %d (ping %d ms)%s"):format(_runSpeed,math.floor(_pgT*1000+0.5),(_G.SXE_TPStartSlow==true and(tonumber(_G.SXE_TPStartSpeed)or 600)<_runSpeed)and(", first %d%% at %d, last %d%% at %d"):format(math.floor((tonumber(_G.SXE_TPStartFrac)or 0.1)*100+0.5),tonumber(_G.SXE_TPStartSpeed)or 600,math.floor((1-(tonumber(_G.SXE_TPEndFrac)or 0.9))*100+0.5),tonumber(_G.SXE_TPEndSpeed)or 630)or""))end hrp.Anchored=false local char=hrp.Parent local hum=char and char:FindFirstChildOfClass("Humanoid")local function releaseFall()if not(hum and hum.Parent)then return end pcall(function()hum.Jump=false hum:SetStateEnabled(Enum.HumanoidStateType.Landed,true)hum:SetStateEnabled(Enum.HumanoidStateType.Running,true)hum:SetStateEnabled(Enum.HumanoidStateType.Jumping,true)end)end if hum then pcall(function()hum.PlatformStand=false hum.Sit=false hum:SetStateEnabled(Enum.HumanoidStateType.Jumping,true)hum:SetStateEnabled(Enum.HumanoidStateType.Landed,false)hum:SetStateEnabled(Enum.HumanoidStateType.Running,false)hum:ChangeState(Enum.HumanoidStateType.Jumping)hum.Jump=true end)task.defer(function()pcall(function()hum.Jump=false hum:ChangeState(Enum.HumanoidStateType.Freefall)end)end)end local pts={hrp.Position}for i=1,#waypoints do local p=waypoints[i]if(p-pts[#pts]).Magnitude>0.25 then pts[#pts+1]=p end end local n=#pts if n<2 then vZero(hrp)releaseFall()_G.__SXE_VelFlying=false return end local wpIdx=2 local done=false local lastVel=Vector3.zero local lastClock=0 local function finish()if done then return end done=true _G.__SXE_FlyPre=nil _G.__SXE_FlyHb=nil releaseFall()if hrp and hrp.Parent then pcall(function()hrp.CanCollide=true end)local dest=landAt or pts[n]if dest and(hrp.Position-dest).Magnitude<=12 then hrp.CFrame=CFrame.new(dest)*hrp.CFrame.Rotation end vZero(hrp)end end pcall(function()hrp.CanCollide=false end)local _pathLen=0 for _k=2,n do _pathLen=_pathLen+(pts[_k]-pts[_k-1]).Magnitude end local _trav,_lastP=0,hrp.Position local _startSpd=tonumber(_G.SXE_TPStartSpeed)or 600 local _startFrac=math.clamp(tonumber(_G.SXE_TPStartFrac)or 0.1,0,1)local _endSpd=tonumber(_G.SXE_TPEndSpeed)or math.floor(_runSpeed*(tonumber(_G.SXE_TPEndMul)or 0.9)+0.5)local _endMk,_rampT0,_wh,_rampHP=false,nil,{},nil local _endFrac=math.clamp(tonumber(_G.SXE_TPEndFrac)or 0.9,0,1)local function setALV(dir,dtHint)if not(hrp and hrp.Parent)or dir.Magnitude<0.1 then return end local now=os.clock()local step=tonumber(dtHint)if not(step and step>0)then if lastClock>0 then step=now-lastClock else step=0.016 end end lastClock=now _trav=_trav+(hrp.Position-_lastP).Magnitude _lastP=hrp.Position local _rs=_runSpeed if _fw and _fw.s0t and now<_fw.s0t then _rs=math.min(_rs,150)end local spd=_fw and _rs or math.min(_rs,12/math.max(step,1/240))if not _fw and _G.SXE_TPRamp~=false then if not _rampT0 then _rampT0=now if _G.SXE_TPRampHighPing~=false then local okp,pp=pcall(function()return game:GetService("Players").LocalPlayer:GetNetworkPing()end)if okp and type(pp)=="number"and pp>(tonumber(_G.SXE_TPRampHPPing)or 0.17)then _rampHP=pp if _G.SXE_Mark then _G.SXE_Mark(("high ping: slow start over %d ms from %d%%"):format(math.floor((math.max(tonumber(_G.SXE_TPRampTime)or 0.15,0.15+pp))*1000+0.5),math.floor(math.min(tonumber(_G.SXE_TPRampFrom)or 0.5,tonumber(_G.SXE_TPRampHPFrom)or 0.4)*100+0.5)))end end end end local _rt=tonumber(_G.SXE_TPRampTime)or 0.15 if _rampHP then _rt=math.max(_rt,0.15+_rampHP)end local _el=now-_rampT0 if _el<_rt then local _r0=tonumber(_G.SXE_TPRampFrom)or 0.5 if _rampHP then _r0=math.min(_r0,tonumber(_G.SXE_TPRampHPFrom)or 0.4)end spd=spd*(_r0+(1-_r0)*_el/_rt)end end if not _fw and _G.SXE_TPClimbCap~=false and math.abs(dir.Unit.Y)>0.2 then spd=math.min(spd,tonumber(_G.SXE_TPClimbSpeed)or 525)end if _G.SXE_ClimbVYCap~=false and dir.Unit.Y>0.1 then local _okp,_pp=pcall(function()return game:GetService("Players").LocalPlayer:GetNetworkPing()end)if not(_okp and type(_pp)=="number")or _pp<=(tonumber(_G.SXE_GoodPing)or 0.17)then local _vy=tonumber(_G.SXE_ClimbVY)or 130 local _cap=math.max(tonumber(_G.SXE_ClimbMinSpeed)or 300,_vy/dir.Unit.Y)if _cap<spd then spd=_cap if not _G.__SXE_ClimbMarked and _G.SXE_Mark then _G.__SXE_ClimbMarked=true _G.SXE_Mark(("climb: speed %d (rising %d studs/s max, good ping)"):format(math.floor(spd+0.5),_vy))end end end end lastVel=dir.Unit*spd if _fw and pts[wpIdx]then local dt=math.max(step,1/240)local left,q=spd*dt,hrp.Position while true do local d=pts[wpIdx]-q local m=d.Magnitude if m>=left then q+=d*(left/m)break end q=pts[wpIdx]left-=m if wpIdx>=n then break end wpIdx+=1 end lastVel=(q-hrp.Position)/dt end hrp.AssemblyLinearVelocity=lastVel hrp.AssemblyAngularVelocity=Vector3.zero end local _spP=nil local _spT=0 local function _spReplan(p)local bi,bd=math.min(wpIdx,n),math.huge for k=2,math.min(wpIdx,n)do local A=pts[k-1]local AB=pts[k]-A local f=math.clamp((p-A):Dot(AB)/math.max(AB:Dot(AB),0.01),0,1)local dd=(A+AB*f-p).Magnitude if dd<bd then bd,bi=dd,k end end local rest={}for k=bi,n do rest[#rest+1]=pts[k]end local ok,w=pcall(_G.AE_StairPath,p,rest,_PLOT_BOXES,4)if ok and w then rest=w end local np={p}for _,q in ipairs(rest)do if(q-np[#np]).Magnitude>0.25 then np[#np+1]=q end end if #np>=2 then pts,n,wpIdx=np,#np,2 _spT+=2 if _G.SXE_Mark then _G.SXE_Mark("path finder: pulled back, new way from here")end end end local function stepLine(dtHint)if _spP and _G.AE_StairAvoid~=false and _G.AE_StairPath and lastVel.Magnitude>10 then local mv=hrp.Position-_spP if mv.Magnitude>15 and mv:Dot(lastVel)<0 then _spReplan(hrp.Position)end end _spP=hrp.Position if wpIdx>n then finish();return end local dest=landAt or pts[n]if dest then local toDest=dest-hrp.Position if toDest.Magnitude<8 then finish();return end if lastVel.Magnitude>10 and wpIdx>=n and lastVel.Unit:Dot(toDest)<=0 then finish();return end end local A=pts[wpIdx-1]or hrp.Position local B=pts[wpIdx]if not B then finish();return end local AB=B-A local len=AB.Magnitude if len<0.05 then if wpIdx>=n then finish();return end wpIdx+=1 B=pts[wpIdx]if not B then finish();return end AB=B-hrp.Position len=AB.Magnitude if len<0.05 then return end end local dir=AB.Unit local along=(hrp.Position-A):Dot(dir)local toB=B-hrp.Position if wpIdx>=n then if toB.Magnitude<8 or dir:Dot(toB)<=0 then finish();return end dir=toB.Magnitude>0.1 and toB.Unit or dir elseif along>=len or dir:Dot(toB)<=0 then wpIdx+=1 if wpIdx>n then finish();return end local nxt=pts[wpIdx]if not nxt then finish();return end local toN=nxt-hrp.Position if toN.Magnitude>0.05 then dir=toN.Unit end end setALV(dir,dtHint)end _G.__SXE_FlyPre=function(dt)if done or not hrp or not hrp.Parent then _G.__SXE_FlyPre=nil;return end local ok=pcall(stepLine,dt)if not ok then finish()end end pcall(stepLine,1/60)_G.__SXE_FlyHb=function()if done or not hrp or not hrp.Parent then _G.__SXE_FlyHb=nil;return end if hum and hum.Parent and hum:GetState()~=Enum.HumanoidStateType.Freefall then pcall(function()hum:ChangeState(Enum.HumanoidStateType.Freefall)end)end pcall(function()local an=hum and hum:FindFirstChildOfClass("Animator")for _,tr in ipairs((an or hum):GetPlayingAnimationTracks())do if string.find(string.lower(tr.Name),"sit",1,true)then tr:Stop()end end end)end local total=0 for i=2,n do total=total+(pts[i]-pts[i-1]).Magnitude end local timeout=total/math.max(_runSpeed,1)+2 local tVel=os.clock()local _pbP,_pbN=hrp.Position,0 while not done and(os.clock()-tVel)<timeout+_spT do RunService.Heartbeat:Wait()if hrp.Parent then local _np=hrp.Position local _dv=_np-_pbP if _fw and not done then _fw[#_fw+1]={os.clock(),_np}if lastVel.Magnitude>10 then local _u=lastVel.Unit local _f=_dv:Dot(_u)if _f<-6 or(_dv-_u*_f).Magnitude>12 then _fw.at,_fw.from,_fw.to=os.clock(),_pbP,_np break end end local _k=_fw.k while _fw[_k+1]and os.clock()-_fw[_k+1][1]>=0.3 do _k+=1 end _fw.k=_k if os.clock()-_fw[_k][1]>=0.3 and(_np-_fw[_k][2]).Magnitude<4 then _fw.at,_fw.from,_fw.to,_fw.stuck=os.clock(),_pbP,_np,true break end end if _dv.Magnitude>25 and lastVel.Magnitude>10 and _dv:Dot(lastVel)<0 then _G.__SXE_FlyPulledN=(_G.__SXE_FlyPulledN or 0)+1 _pbN+=1 if _pbN>=(tonumber(_G.SXE_FlyPulledMax)or 3)and _G.SXE_FlyPulledStop~=false then if _G.SXE_Mark then _G.SXE_Mark(("pulled back %d times while flying (even slower): stopping this flight, the server is not letting you through"):format(_pbN))end break end if _G.SXE_FlyPulledSlow~=false then local _sl=(_pgT>(tonumber(_G.SXE_TPHighPing)or 0.17))and(tonumber(_G.SXE_FlyPulledSpeedHP)or 460)or(tonumber(_G.SXE_FlyPulledSpeed)or 500)local _mn=tonumber(_G.SXE_FlyPulledMin)or 420 if _runSpeed>_sl then _runSpeed=_sl elseif _runSpeed>_mn then _runSpeed=math.max(_mn,_runSpeed-(tonumber(_G.SXE_FlyPulledStep)or 50))end if _G.SXE_Mark then _G.SXE_Mark(("pulled back %.0f studs while flying: rest of the flight at %d"):format(_dv.Magnitude,_runSpeed))end end end _pbP=_np end end finish()_G.__SXE_VelFlying=false _G.__SXE_FlyPre=nil _G.__SXE_FlyHb=nil end local _XB={static={},clones={},cloneT=0}
do
	local Players = game:GetService("Players")

	local function padOf() return tonumber(_G.SXE_AvoidPad) or 5 end

	local function matches(name)
		name = string.lower(name)
		if string.sub(name, -6) == "_clone" then return false end
		local words = type(_G.SXE_AvoidWords) == "table" and _G.SXE_AvoidWords or { "shop", "store", "tree", "christmas", "xmas", "stair", "steps" }
		for _, word in ipairs(words) do
			if string.find(name, string.lower(tostring(word)), 1, true) then return true end
		end
		return false
	end

	local function footprint(cf, size)
		local r, u, l = cf.RightVector, cf.UpVector, cf.LookVector
		local ex = (math.abs(r.X) * size.X + math.abs(u.X) * size.Y + math.abs(l.X) * size.Z) / 2
		local ez = (math.abs(r.Z) * size.X + math.abs(u.Z) * size.Y + math.abs(l.Z) * size.Z) / 2
		local p = cf.Position
		return { minX = p.X - ex, maxX = p.X + ex, minZ = p.Z - ez, maxZ = p.Z + ez }
	end

	local function scan()
		local plots = workspace:FindFirstChild("Plots")
		local matched, found = {}, {}
		local list = workspace:GetDescendants()

		for i = 1, #list do
			if i % 1500 == 0 then task.wait() end
			local object = list[i]

			if (object:IsA("Model") or object:IsA("BasePart")) and matches(object.Name) then
				local skip = (plots ~= nil and object:IsDescendantOf(plots)) or object:FindFirstAncestor("StairsChamsESP_Anchors") ~= nil

				local parent = object.Parent
				while not skip and parent and parent ~= workspace do
					if matched[parent] then skip = true end
					parent = parent.Parent
				end

				if not skip then
					local top = object
					while top.Parent and top.Parent ~= workspace do top = top.Parent end
					if top:FindFirstChildOfClass("Humanoid") then skip = true end
				end

				matched[object] = true

				if not skip then
					local ok, box = pcall(function()
						if object:IsA("Model") then
							local cf, size = object:GetBoundingBox()
							return footprint(cf, size)
						end
						return footprint(object.CFrame, object.Size)
					end)

					if ok and box then
						local w, d = box.maxX - box.minX, box.maxZ - box.minZ
						if w >= 1 and d >= 1 and w <= 160 and d <= 160 then found[#found + 1] = box end
					end
				end
			end
		end

		_XB.static = found
		if _G.SXE_Mark then pcall(_G.SXE_Mark, ("map avoid: %d obstacles (shops, trees, stairs)"):format(#found)) end
	end

	task.spawn(function()
		while true do
			pcall(scan)
			task.wait(60)
		end
	end)

	local function refreshClones()
		if os.clock() - _XB.cloneT < 0.25 then return end
		_XB.cloneT = os.clock()

		local mine = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0) .. "_Clone"
		local clones = {}
		for _, object in ipairs(workspace:GetChildren()) do
			if object.Name ~= mine and string.sub(object.Name, -6) == "_Clone" and object:IsA("PVInstance") then
				local ok, position = pcall(function() return object:GetPivot().Position end)
				if ok and position then
					local radius = tonumber(_G.SXE_CloneAvoidR) or 3
					clones[#clones + 1] = { minX = position.X - radius, maxX = position.X + radius, minZ = position.Z - radius, maxZ = position.Z + radius }
				end
			end
		end
		_XB.clones = clones
	end

	local function clip(state, p, q)
		if p > -1e-12 and p < 1e-12 then return q >= 0 end
		local r = q / p
		if p < 0 then
			if r > state.t1 then return false end
			if r > state.t0 then state.t0 = r end
		else
			if r < state.t0 then return false end
			if r < state.t1 then state.t1 = r end
		end
		return true
	end

	local function inside(box, pad, x, z)
		return x >= box.minX - pad and x <= box.maxX + pad and z >= box.minZ - pad and z <= box.maxZ + pad
	end

	local function eachBox(callback)
		if _G.SXE_AvoidMap==false then return false end
		refreshClones()
		for _, box in ipairs(_XB.static) do
			if callback(box) then return true end
		end
		for _, box in ipairs(_XB.clones) do
			if callback(box) then return true end
		end
		return false
	end

	function _XB.segHit(a, b)
		local pad = padOf()
		return eachBox(function(box)
			if inside(box, pad, a.X, a.Z) or inside(box, pad, b.X, b.Z) then return false end
			local state = { t0 = 0, t1 = 1 }
			local dx, dz = b.X - a.X, b.Z - a.Z
			return clip(state, -dx, a.X - (box.minX - pad)) and clip(state, dx, (box.maxX + pad) - a.X)
				and clip(state, -dz, a.Z - (box.minZ - pad)) and clip(state, dz, (box.maxZ + pad) - a.Z)
		end)
	end

	function _XB.ptHit(p)
		local pad = padOf()
		return eachBox(function(box) return inside(box, pad, p.X, p.Z) end)
	end

	function _XB.boxesFor(a, b)
		local pad = padOf()
		local out = {}
		eachBox(function(box)
			if not (inside(box, pad, a.X, a.Z) or inside(box, pad, b.X, b.Z)) then
				out[#out + 1] = { minX = box.minX - pad, maxX = box.maxX + pad, minZ = box.minZ - pad, maxZ = box.maxZ + pad }
			end
			return false
		end)
		return out
	end
end

local function _clearWide(a,b,ignA,ignB)if not _G.__KXM_Exact and _XB.segHit(a,b)then return false end local rp=_PLOT_BOXES.rpad for k=1,8 do if rp then local p=rp[k]if p and _PLOT_BOXES.hit(a,b,k,p)then return false end elseif k~=ignA and k~=ignB and _segHitsPlotPad(a,b,k)then return false end end return true end local function _len(pts)local s,prev=0,pts[1]for k=2,#pts do s=s+(pts[k]-prev).Magnitude;prev=pts[k]end return s end local function _nearestBase(p)for i=1,8 do local box=_PLOT_BOXES[i]if p.X>=box.minX and p.X<=box.maxX and p.Z>=box.minZ and p.Z<=box.maxZ then return i end end local bi,bd=nil,math.huge for i=1,8 do local b=BASES_LOW[i]local d=(p.X-b.X)^2+(p.Z-b.Z)^2 if d<bd then bd=d;bi=i end end if bd>90*90 then return nil end return bi end local function _ptHitsBase(px,pz,k,ignB)if k==ignB then return false end local box=_PLOT_BOXES[k]return px>=(box.minX-_PLOT_PAD)and px<=(box.maxX+_PLOT_PAD)and pz>=(box.minZ-_PLOT_PAD)and pz<=(box.maxZ+_PLOT_PAD)end local function _segmentHitsOtherBase(a,b,ignA,ignB)return not _clearWide(a,b,ignA,ignB)end local function _canSeeSide(p,dest,iTo)if not iTo then iTo=getClosestBaseIdx(dest)end if(dest-p).Magnitude<6 then return true end if iTo and _ptHitsBase(p.X,p.Z,iTo,nil)then return false end if _segmentHitsOtherBase(p,dest,nil,iTo)then return false end return true end local function _routeLen(pts)if not pts or#pts<2 then return math.huge end;return _len(pts)end local function _pullPath(pts,y,iFrom,iTo)if not pts or#pts<3 then return pts end local out={pts[1]}local i=1 while i<#pts do local far=i+1 for j=i+2,#pts do local a=Vector3.new(pts[i].X,y,pts[i].Z)local b=Vector3.new(pts[j].X,y,pts[j].Z)if _clearWide(a,b,iFrom,iTo)then far=j end end out[#out+1]=pts[far]i=far end if#out>=3 then local simp={out[1]}for k=2,#out-1 do local a,b,c=out[k-1],out[k],out[k+1]local v1,v2=b-a,c-b if not(v1.Magnitude>0.5 and v2.Magnitude>0.5 and v1.Unit:Dot(v2.Unit)>=0.995)then if(b-simp[#simp]).Magnitude>0.5 then simp[#simp+1]=b end end end local last=out[#out]if(last-simp[#simp]).Magnitude>0.5 then simp[#simp+1]=last end out=simp end return out end local function _visShort(fromPos,toPos,y,ignA,ignB)local a0=Vector3.new(fromPos.X,y,fromPos.Z)local b0=Vector3.new(toPos.X,y,toPos.Z)if(a0-b0).Magnitude<0.5 then return{a0,b0}end if _clearWide(a0,b0,ignA,ignB)then return{a0,b0}end local boxes={}local pad=_PLOT_PAD for k=1,8 do local rp=_PLOT_BOXES.rpad local pk if rp then pk=rp[k]elseif k~=ignA and k~=ignB then pk=pad end if pk then local b=_PLOT_BOXES[k]boxes[#boxes+1]={minX=b.minX-pk,maxX=b.maxX+pk,minZ=b.minZ-pk,maxZ=b.maxZ+pk,}end end for _,e in ipairs(_G.__SXE_GtbRoute and{}or _XB.boxesFor(a0,b0))do boxes[#boxes+1]=e end local function inBox(x,z)for i=1,#boxes do local b=boxes[i]if x>=b.minX and x<=b.maxX and z>=b.minZ and z<=b.maxZ then return true end end return false end local nx={fromPos.X,toPos.X}local nz={fromPos.Z,toPos.Z}local eps=tonumber(_G.SXE_RouteCornerGap)or 2 for i=1,#boxes do local b=boxes[i]local cx={b.minX-eps,b.maxX+eps,b.maxX+eps,b.minX-eps}local cz={b.minZ-eps,b.minZ-eps,b.maxZ+eps,b.maxZ+eps}for c=1,4 do if not inBox(cx[c],cz[c])then nx[#nx+1]=cx[c];nz[#nz+1]=cz[c]end end end local n=#nx if n<2 then return nil end local inf=1e18 local g=table.create(n,inf)local prv=table.create(n,0)local used=table.create(n,false)g[1]=0 for _=1,n do local u,best=0,inf for i=1,n do if not used[i]and g[i]<best then best=g[i];u=i end end if u==0 then break end used[u]=true if u==2 then break end local pa=Vector3.new(nx[u],y,nz[u])for v=1,n do if used[v]or v==u then continue end local dx,dz=nx[v]-nx[u],nz[v]-nz[u]local dist=math.sqrt(dx*dx+dz*dz)if dist<0.05 or g[u]+dist>=g[v]then continue end local pb=Vector3.new(nx[v],y,nz[v])if _clearWide(pa,pb,ignA,ignB)then g[v]=g[u]+dist;prv[v]=u end end end if g[2]>=inf*0.5 or prv[2]==0 then return nil end local chain={2}local c=2 local guard=0 while c~=1 do c=prv[c]if c==0 then return nil end chain[#chain+1]=c guard+=1 if guard>n then return nil end end local pts={}for i=#chain,1,-1 do local id=chain[i];pts[#pts+1]=Vector3.new(nx[id],y,nz[id])end pts[1]=a0 pts[#pts]=b0 return _pullPath(pts,y,ignA,ignB)end do
local function _boxNear(px,pz,k)
local b=_PLOT_BOXES[k]
local cx,cz=math.clamp(px,b.minX,b.maxX),math.clamp(pz,b.minZ,b.maxZ)
local dx,dz=px-cx,pz-cz
return math.sqrt(dx*dx+dz*dz),cx,cz,dx,dz
end
local function _crPoint(p0,p1,p2,p3,t)
local function kn(a,b)return math.max((b-a).Magnitude,0.001)^0.5 end
local t0=0 local t1=t0+kn(p0,p1)local t2=t1+kn(p1,p2)local t3=t2+kn(p2,p3)
local u=t1+(t2-t1)*t
local A1=p0*((t1-u)/(t1-t0))+p1*((u-t0)/(t1-t0))
local A2=p1*((t2-u)/(t2-t1))+p2*((u-t1)/(t2-t1))
local A3=p2*((t3-u)/(t3-t2))+p3*((u-t2)/(t3-t2))
local B1=A1*((t2-u)/(t2-t0))+A2*((u-t0)/(t2-t0))
local B2=A2*((t3-u)/(t3-t1))+A3*((u-t1)/(t3-t1))
return B1*((t2-u)/(t2-t1))+B2*((u-t1)/(t2-t1))
end
local function _offBases(p,iFrom,iTo)
for k=1,8 do if k~=iFrom and k~=iTo and _ptHitsBase(p.X,p.Z,k,nil)then return false end end
return true
end
local function _curveRoute(fromPos,route,iFrom,iTo)
if _G.SXE_CurveRoute==false or not route or#route==0 then return route end
local clear=tonumber(_G.SXE_CurveClear)or 20
local y=fromPos.Y
local pts={Vector3.new(fromPos.X,y,fromPos.Z)}
for i=1,#route do pts[#pts+1]=Vector3.new(route[i].X,y,route[i].Z)end
local out={pts[1]}
for i=2,#pts do
local a,b=out[#out],pts[i]
local len=(b-a).Magnitude
local n=math.max(2,math.ceil(len/3))
local detours={}
for k=1,8 do
if k~=iFrom and k~=iTo then
local bestD,bestS,bestCx,bestCz,bestP=clear,nil,0,0,nil
for s=1,n-1 do
local p=a:Lerp(b,s/n)
local d,cx,cz=_boxNear(p.X,p.Z,k)
if d>0.01 and d<bestD then bestD,bestS,bestCx,bestCz,bestP=d,s/n,cx,cz,p end
end
if bestS then
local dir=Vector3.new(bestP.X-bestCx,0,bestP.Z-bestCz).Unit
local q=Vector3.new(bestCx,y,bestCz)+dir*(clear+2)
if _offBases(q,iFrom,iTo)then detours[#detours+1]={t=bestS,q=q}end
end
end
end
table.sort(detours,function(l,r)return l.t<r.t end)
for _,d in ipairs(detours)do
if(d.q-out[#out]).Magnitude>4 then out[#out+1]=d.q end
end
out[#out+1]=b
end
if#out<3 then return route end
local curve={out[1]}
local m=#out
for i=1,m-1 do
local p1,p2=out[i],out[i+1]
local p0=out[i-1]or(p1*2-p2)
local p3=out[i+2]or(p2*2-p1)
local steps=math.max(3,math.ceil((p2-p1).Magnitude/8))
for s=1,steps do
local p=_crPoint(p0,p1,p2,p3,s/steps)
if s<steps and(not _offBases(p,iFrom,iTo)or _XB.ptHit(p))then return route end
curve[#curve+1]=p
end
end
curve[#curve]=route[#route]
return curve
end

_XB.curve=_curveRoute
end
local function computeRoute(fromPos,toPos,facingDir)_G.__SXE_PB=_PLOT_BOXES local _rp={}local _base=tonumber(_G.SXE_RoutePad)or(_G.__SXE_GtbRoute and 10 or 7) for k=1,8 do local b=_PLOT_BOXES[k]local p=_base for _,e in ipairs({fromPos,toPos})do local dx=math.max(b.minX-e.X,0,e.X-b.maxX)local dz=math.max(b.minZ-e.Z,0,e.Z-b.maxZ)local d=math.sqrt(dx*dx+dz*dz)if d<=1 then p=nil break end p=math.min(p,d-1)end _rp[k]=p end _PLOT_BOXES.rpad=_rp local okR,rR=pcall(function()local y=fromPos.Y local iFrom,iTo=_nearestBase(fromPos),_nearestBase(toPos)if not iTo then iTo=getClosestBaseIdx(toPos)end local route if _canSeeSide(fromPos,toPos,iTo)then route={toPos}else local best,bestL=nil,math.huge local function take(pts)if not pts or#pts<1 then return end local copy={}for i=1,#pts do copy[i]=pts[i]end if(copy[#copy]-toPos).Magnitude>0.5 then copy[#copy+1]=toPos end local L=_routeLen(copy)if L<bestL then best,bestL=copy,L end end take(_visShort(fromPos,toPos,y,iFrom,iTo))if best then route=best else route={toPos}end end return route end)_PLOT_BOXES.rpad=nil if okR and type(rR)=="table"then local _iF,_iT=_nearestBase(fromPos),_nearestBase(toPos)if not _iT then _iT=getClosestBaseIdx(toPos)end local _okC,_rC=pcall(_XB.curve,fromPos,rR,_iF,_iT)if not _G.__SXE_GtbRoute and _okC and type(_rC)=="table"and#_rC>0 then rR=_rC end if _G.SXE_Mark and #rR>1 then _G.SXE_Mark(("route around bases: %d turns"):format(#rR-1))end return rR end return{toPos}end _XB.routeA=computeRoute

do
local _said={}
local function _kind(p)
	if p:IsA("WedgePart") or p:IsA("CornerWedgePart") then return "wedge" end
	local n=p.Name:lower()
	if n:find("stair",1,true) or n:find("ramp",1,true) or n:match("^step") then return "name" end
	local par=p.Parent
	if par and par.Name:lower():find("stair",1,true) then return "parent" end
	if _G.SXE_StairTilted==true and p.CanCollide then
		local o=p.Orientation
		local function off(a) a=math.abs(a)%90 return a>2 and a<88 end
		if off(o.X) or off(o.Z) then return "tilted" end
	end
	return nil
end
_G.SXE_StairBad=function(c,idx)
	if _G.SXE_StairAvoid==false then return false end
	local why
	local zones=_G.SXE_StairZones
	if type(zones)=="table" then
		for _,z in ipairs(zones) do
			if type(z)=="table" and tonumber(z.minX) and c.X>=z.minX and c.X<=z.maxX and c.Z>=z.minZ and c.Z<=z.maxZ then why="zone" break end
		end
	end
	if not why then
		local ex={}
		for _,pl in ipairs(game:GetService("Players"):GetPlayers()) do if pl.Character then ex[#ex+1]=pl.Character end end
		for _,nm in ipairs({"AePickupPlatform","AeHubLandPlatform","AeAntiVoid"}) do local o=workspace:FindFirstChild(nm) if o then ex[#ex+1]=o end end
		local op=OverlapParams.new()
		op.FilterType=Enum.RaycastFilterType.Exclude
		op.FilterDescendantsInstances=ex
		op.RespectCanCollide=true
		op.MaxParts=80
		local e=math.clamp(tonumber(_G.SXE_StairProbe) or 8,2,30)
		local ok,parts=pcall(workspace.GetPartBoundsInBox,workspace,CFrame.new(c),Vector3.new(e,e+2,e),op)
		if ok and type(parts)=="table" then
			for _,p in ipairs(parts) do
				local k=_kind(p)
				if k then why=k.." "..p:GetFullName() break end
			end
		end
	end
	if why and _G.SXE_Mark then
		local key=tostring(idx)..why
		if not _said[key] then
			_said[key]=true
			_G.SXE_Mark(("stairfix: landing spot #%s at %.0f,%.1f,%.0f is on stairs (%s), trying another"):format(tostring(idx),c.X,c.Y,c.Z,why))
		end
	end
	return why~=nil
end
end

do

	local function topAt(part,x,z)
		local cf,h=part.CFrame,part.Size*0.5
		local o=cf:PointToObjectSpace(Vector3.new(x,0,z))
		local d=cf:VectorToObjectSpace(Vector3.new(0,1,0))
		local t0,t1=-math.huge,math.huge
		for _,ax in ipairs({"X","Y","Z"}) do
			local oo,dd,hh=o[ax],d[ax],h[ax]
			if math.abs(dd)<1e-5 then
				if math.abs(oo)>hh then return nil end
			else
				local a,b=(-hh-oo)/dd,(hh-oo)/dd
				if a>b then a,b=b,a end
				t0,t1=math.max(t0,a),math.min(t1,b)
				if t0>t1 then return nil end
			end
		end
		return t1
	end
	local IGNORE={FLAntiVoid=true,AeAntiVoid=true,AeHubLandPlatform=true,AePickupPlatform=true,XenHubLandPlatform=true,XenPickupPlatform=true}
	local BODY=Vector3.new(2.2,4,2.2)
	local function log(m) if _G.KXM_Log then pcall(_G.KXM_Log,"[STAIR]",m) end end

	local function wallParams()
		local ex={}
		for _,o in ipairs(workspace:GetChildren()) do
			if IGNORE[o.Name] or o.Name:match("^%d+_Clone$") then ex[#ex+1]=o end
		end
		for _,pl in ipairs(game:GetService("Players"):GetPlayers()) do if pl.Character then ex[#ex+1]=pl.Character end end
		local rp=RaycastParams.new()
		rp.FilterType=Enum.RaycastFilterType.Exclude
		rp.FilterDescendantsInstances=ex
		rp.RespectCanCollide=true
		rp.IgnoreWater=true
		return rp
	end

	local function blockedBy(a,b,rp)
		local d=b-a
		if d.Magnitude<0.05 then return nil end
		local r=workspace:Raycast(a,d,rp)or workspace:Blockcast(CFrame.new(a),BODY,d,rp)
		return r and r.Instance or nil
	end

	local function crossed(folder,from,toPos)
		local dx,dz=toPos.X-from.X,toPos.Z-from.Z
		local len=math.sqrt(dx*dx+dz*dz)
		if len<1 then return nil end
		local ux,uz=dx/len,dz/len
		for _,m in ipairs(folder:GetChildren()) do
			for _,p in ipairs(m:GetChildren()) do
				if p:IsA("BasePart") then
					local c,r=p.Position,p.Size.Magnitude*0.5+3
					local a=math.clamp((c.X-from.X)*ux+(c.Z-from.Z)*uz,0,len)
					local ex,ez=from.X+ux*a-c.X,from.Z+uz*a-c.Z
					if ex*ex+ez*ez<=r*r then
						for s=math.max(0,a-r),math.min(len,a+r),0.4 do
							for _,off in ipairs({0,1.25,-1.25,2.5,-2.5}) do
								if topAt(p,from.X+ux*s-uz*off,from.Z+uz*s+ux*off) then return m end
							end
						end
					end
				end
			end
		end
		return nil
	end

	local function plain(from,toPos,face,alts,iFrom,iTo)
		local dests={{p=toPos,face=face,extra=0}}
		for i,c in ipairs(alts or{}) do
			if (c.coord-toPos).Magnitude>0.5 and not(_G.SXE_StairBad and _G.SXE_StairBad(c.coord,i)) then dests[#dests+1]={p=c.coord,face=c.face,extra=40} end
		end
		local lane=iFrom<=4 and 1 or -1
		local cands={}
		for _,d in ipairs(dests) do
			if (d.p-from).Magnitude<=40 then cands[#cands+1]={p=d.p,d=d,cost=d.extra-100} end
			for _,f in ipairs({0.5,0.42,0.58}) do
				for _,ox in ipairs({0,4,8,12,18}) do
					for _,up in ipairs({0,3,6,10}) do
						local p=from:Lerp(d.p,f)+Vector3.new(lane*ox,up,0)
						local a,b=(p-from).Magnitude,(d.p-p).Magnitude
						cands[#cands+1]={p=p,d=d,cost=a+b+4*math.max(0,math.max(a,b)-44)+up*0.5+d.extra}
					end
				end
			end
		end
		table.sort(cands,function(l,r)return l.cost<r.cost end)
		local ghosts={}
		for p in pairs(_G.__KXM_Ghosted or{}) do if p.Parent and not p.CanCollide then ghosts[#ghosts+1]=p p.CanCollide=true end end
		local best,why
		local ok,err=pcall(function()
			local rp=wallParams()
			for _,c in ipairs(cands) do
				local w=blockedBy(from,c.p,rp)or blockedBy(c.p,c.d.p,rp)
				if not w then best=c break end
				why=why or w
			end
		end)
		for _,p in ipairs(ghosts) do p.CanCollide=false end
		local name=why and why:GetFullName()or"nada"
		if not best then
			log(("base %d -> %d sin escalera: ningun punto libre (%s), vuelo normal"):format(iFrom,iTo,ok and"primera: "..name or tostring(err)))
			return nil
		end
		log(("base %d -> %d sin escalera: desde %.0f,%.0f,%.0f hop1 %.0f,%.0f,%.0f hop2 %.0f,%.0f,%.0f | descartado antes por: %s"):format(iFrom,iTo,from.X,from.Y,from.Z,best.p.X,best.p.Y,best.p.Z,best.d.p.X,best.d.p.Y,best.d.p.Z,name))
		return {best.p,best.d.p,face=best.d.face}
	end

	_G.SXE_AdjStairRoute=function(hrp,toPos,face,alts)
		if _G.SXE_AdjStair==false then return nil end
		local from=hrp.Position
		local iFrom,iTo=_nearestBase(from),_nearestBase(toPos)or getClosestBaseIdx(toPos)
		if not iFrom or math.abs(iFrom-iTo)~=1 or(iFrom<=4)~=(iTo<=4) then return nil end
		local folder=workspace:FindFirstChild("StairsChamsESP_Anchors")
		local stair=folder and crossed(folder,from,toPos)
		if not stair then return plain(from,toPos,face,alts,iFrom,iTo) end
		local parts,minX,maxX,minZ,maxZ={},math.huge,-math.huge,math.huge,-math.huge
		for _,p in ipairs(stair:GetChildren()) do
			if p:IsA("BasePart") then
				parts[#parts+1]=p
				local c=p.Position
				minX,maxX,minZ,maxZ=math.min(minX,c.X),math.max(maxX,c.X),math.min(minZ,c.Z),math.max(maxZ,c.Z)
			end
		end
		local hum=hrp.Parent and hrp.Parent:FindFirstChildOfClass("Humanoid")
		local feet=(hum and hum.HipHeight or 2)+hrp.Size.Y*0.5
		local lift=feet+(tonumber(_G.SXE_AdjStairClear)or 7)

		local dests={{p=toPos,face=face,extra=0}}
		for i,c in ipairs(alts or{}) do
			if (c.coord-toPos).Magnitude>0.5 and not(_G.SXE_StairBad and _G.SXE_StairBad(c.coord,i)) then dests[#dests+1]={p=c.coord,face=c.face,extra=40} end
		end

		local lane=iFrom<=4 and 1 or -1
		local foot=lane>0 and maxX or minX
		local cz=(minZ+maxZ)*0.5
		local cands={}
		for back=-16,maxX-minX,4 do
			local x=foot-lane*back
			local top=-math.huge
			local near={}
			for _,p in ipairs(parts) do
				local d,h=p.CFrame:VectorToObjectSpace(Vector3.new(1,0,0)),p.Size*0.5
				if math.abs(p.Position.X-x)<=math.abs(d.X)*h.X+math.abs(d.Y)*h.Y+math.abs(d.Z)*h.Z+2.5 then near[#near+1]=p end
			end
			for ox=-2.5,2.5,1.25 do
				for z=minZ-1,maxZ+1,0.5 do
					for _,p in ipairs(near) do local y=topAt(p,x+ox,z) if y then top=math.max(top,y) end end
				end
			end
			local over=top>-math.huge
			local y0=math.max(over and top+lift or -math.huge,from.Y,toPos.Y)+(over and 0 or 4)
			for _,oz in ipairs({0,5,-5}) do
				for _,up in ipairs({0,5,10}) do
					local p=Vector3.new(x,y0+up,cz+oz)
					for _,d in ipairs(dests) do
						local a,b=(p-from).Magnitude,(d.p-p).Magnitude
						cands[#cands+1]={p=p,d=d,cost=a+b+2*math.max(0,math.max(a,b)-45)+(over and 0 or 15)+d.extra}
					end
				end
			end
		end
		table.sort(cands,function(l,r)return l.cost<r.cost end)

		local ghosts={}
		for p in pairs(_G.__KXM_Ghosted or{}) do if p.Parent and not p.CanCollide then ghosts[#ghosts+1]=p p.CanCollide=true end end
		local best,why
		local ok,err=pcall(function()
			local rp=wallParams()
			local seen={}
			for _,c in ipairs(cands) do
				local w=seen[c.p]
				if w==nil then w=blockedBy(from,c.p,rp)or false seen[c.p]=w end
				if not w then w=blockedBy(c.p,c.d.p,rp)or false end
				if not w then best=c break end
				why=why or w
			end
		end)
		for _,p in ipairs(ghosts) do p.CanCollide=false end
		local name=why and why:GetFullName()or"nada"
		if not best then
			log(("base %d -> %d: ningun punto libre de paredes (%s), vuelo normal"):format(iFrom,iTo,ok and"primera: "..name or tostring(err)))
			return nil
		end
		log(("base %d -> %d: desde %.0f,%.0f,%.0f hop1 %.0f,%.0f,%.0f hop2 %.0f,%.0f,%.0f | descartado antes por: %s"):format(iFrom,iTo,from.X,from.Y,from.Z,best.p.X,best.p.Y,best.p.Z,best.d.p.X,best.d.p.Y,best.d.p.Z,name))
		return {best.p,best.d.p,face=best.d.face}
	end

	_G.SXE_AdjStairHop=function(hrp,route)
		local char=hrp.Parent
		local hum=char and char:FindFirstChildOfClass("Humanoid")
		local _,yaw=hrp.CFrame:ToOrientation()
		local rot=CFrame.Angles(0,yaw,0)
		local f=route.face and Vector3.new(route.face.X,0,route.face.Z)
		if f and f.Magnitude>0.1 then rot=CFrame.lookAt(Vector3.zero,f.Unit)end
		if hum then hum.AutoRotate=false end
		local function put(p)
			hrp.CFrame=CFrame.new(p)*rot
			hrp.AssemblyLinearVelocity=Vector3.zero
			hrp.AssemblyAngularVelocity=Vector3.zero
		end
		_G.__SXE_GhostUntil=os.clock()+(tonumber(_G.SXE_GhostAfter)or 20)
		hrp.Anchored=false
		if hum then hum.PlatformStand=false hum.Sit=false end
		put(route[1])
		local t0,hold=os.clock(),route.hold or tonumber(_G.SXE_AdjStairWait)or 0.115
		while os.clock()-t0<hold do
			game:GetService("RunService").Heartbeat:Wait()
			if not char or hrp.Parent~=char then return end
			if os.clock()-t0<hold then put(route[1]) end
		end
		put(route[2])
	end
end

do
	local fly0=velMoveThrough
	local RS=game:GetService("RunService")

	local STAIR={{-386.8,-370.8,-141.1,-108.1,"Z",-108.1,-1},{-536.8,-469.8,-55.1,-39.1,"X",-469.8,-1},{-351.8,-284.8,-55.1,-39.1,"X",-351.8,1},{-536.8,-469.8,51.9,67.9,"X",-469.8,-1},{-450.8,-434.8,-141.1,-108.1,"Z",-108.1,-1},{-351.8,-284.8,51.9,67.9,"X",-351.8,1}}
	local function mark(m)if _G.SXE_Mark then _G.SXE_Mark(m)end end
	local function pingS()local ok,p=pcall(LP.GetNetworkPing,LP)return(ok and type(p)=="number")and p or 0.1 end
	local function saLeft(char)
		if char:GetAttribute("SpeedAllowance")==nil then return 0 end
		local on=_G.__SXE_SAOnAt
		return on and math.max(0,(tonumber(_G.SXE_SADur)or tonumber(_G.__SXE_SADurEst)or 1.3)-(os.clock()-on))or 0.1
	end

	local function clip(a,b,x0,x1,z0,z1)
		local t0,t1=0,1
		local d,o=b.X-a.X,a.X
		for _=1,2 do
			if math.abs(d)<1e-9 then
				if o<x0 or o>x1 then return nil end
			else
				local u,v=(x0-o)/d,(x1-o)/d
				if u>v then u,v=v,u end
				if u>t0 then t0=u end
				if v<t1 then t1=v end
				if t0>t1 then return nil end
			end
			d,o,x0,x1=b.Z-a.Z,a.Z,z0,z1
		end
		return t0,t1
	end
	local function inside(p,x0,x1,z0,z1,m)return p.X>=x0-m and p.X<=x1+m and p.Z>=z0-m and p.Z<=z1+m end

	local function rise(q,p)return(p[q[5]]-q[6])*q[7]end

	local function lineHit(a,b,from,rp,pads,side)
		for i,q in ipairs(STAIR)do
			local g=side or 1.5
			local t0,t1=clip(a,b,q[1]-((side and q[5]=="X"and q[7]>0)and 0 or g),q[2]+((side and q[5]=="X"and q[7]<0)and 0 or g),q[3]-g,q[4]+g)
			if t0 and not inside(from,q[1],q[2],q[3],q[4],1.5)then
				local p,r=a:Lerp(b,t0),a:Lerp(b,t1)
				local z=side and-1.5 or 1
				if p.Y<z+0.5*math.max(rise(q,p),0)or r.Y<z+0.5*math.max(rise(q,r),0)then return"stair "..i end
			end
		end
		for k=1,8 do
			local x,m=_PLOT_BOXES[k],pads and pads[k]or 1
			if clip(a,b,x.minX-m,x.maxX+m,x.minZ-m,x.maxZ+m)and not inside(from,x.minX,x.maxX,x.minZ,x.maxZ,1)then return"base "..k end
		end
		local r=rp and workspace:Raycast(a,b-a,rp)
		return r and r.Instance.Name or nil
	end

	local function padsFor(dest)
		local t={}
		for k=1,8 do
			local x=_PLOT_BOXES[k]
			t[k]=math.min(1,math.max(x.minX-dest.X,dest.X-x.maxX,x.minZ-dest.Z,dest.Z-x.maxZ)-0.3)
		end
		return t
	end
	local function mapParams()
		local ex={}
		for _,o in ipairs(workspace:GetChildren())do
			local n=o.Name
			if n=="FLAntiVoid"or n=="AeAntiVoid"or n=="AeHubLandPlatform"or n=="AePickupPlatform"or n=="XenHubLandPlatform"or n=="XenPickupPlatform"or n:match("^%d+_Clone$")then ex[#ex+1]=o end
		end
		for _,pl in ipairs(game:GetService("Players"):GetPlayers())do if pl.Character then ex[#ex+1]=pl.Character end end
		local rp=RaycastParams.new()
		rp.FilterType=Enum.RaycastFilterType.Exclude
		rp.FilterDescendantsInstances=ex
		rp.RespectCanCollide=true
		rp.IgnoreWater=true
		return rp
	end
local function _clearWide(a,b,ignA,ignB)local rp=_PLOT_BOXES.rpad for k=1,8 do if rp then local p=rp[k]if p and _PLOT_BOXES.hit(a,b,k,p)then return false end elseif k~=ignA and k~=ignB and _segHitsPlotPad(a,b,k)then return false end end return true end local function _len(pts)local s,prev=0,pts[1]for k=2,#pts do s=s+(pts[k]-prev).Magnitude;prev=pts[k]end return s end local function _nearestBase(p)for i=1,8 do local box=_PLOT_BOXES[i]if p.X>=box.minX and p.X<=box.maxX and p.Z>=box.minZ and p.Z<=box.maxZ then return i end end local bi,bd=nil,math.huge for i=1,8 do local b=BASES_LOW[i]local d=(p.X-b.X)^2+(p.Z-b.Z)^2 if d<bd then bd=d;bi=i end end if bd>90*90 then return nil end return bi end local function _ptHitsBase(px,pz,k,ignB)if k==ignB then return false end local box=_PLOT_BOXES[k]return px>=(box.minX-_PLOT_PAD)and px<=(box.maxX+_PLOT_PAD)and pz>=(box.minZ-_PLOT_PAD)and pz<=(box.maxZ+_PLOT_PAD)end local function _segmentHitsOtherBase(a,b,ignA,ignB)return not _clearWide(a,b,ignA,ignB)end local function _canSeeSide(p,dest,iTo)if not iTo then iTo=getClosestBaseIdx(dest)end if(dest-p).Magnitude<6 then return true end if iTo and _ptHitsBase(p.X,p.Z,iTo,nil)then return false end if _segmentHitsOtherBase(p,dest,nil,iTo)then return false end return true end local function _routeLen(pts)if not pts or#pts<2 then return math.huge end;return _len(pts)end local function _pullPath(pts,y,iFrom,iTo)if not pts or#pts<3 then return pts end local out={pts[1]}local i=1 while i<#pts do local far=i+1 for j=i+2,#pts do local a=Vector3.new(pts[i].X,y,pts[i].Z)local b=Vector3.new(pts[j].X,y,pts[j].Z)if _clearWide(a,b,iFrom,iTo)then far=j end end out[#out+1]=pts[far]i=far end if#out>=3 then local simp={out[1]}for k=2,#out-1 do local a,b,c=out[k-1],out[k],out[k+1]local v1,v2=b-a,c-b if not(v1.Magnitude>0.5 and v2.Magnitude>0.5 and v1.Unit:Dot(v2.Unit)>=0.995 and _clearWide(Vector3.new(simp[#simp].X,y,simp[#simp].Z),Vector3.new(c.X,y,c.Z),iFrom,iTo))then if(b-simp[#simp]).Magnitude>0.5 then simp[#simp+1]=b end end end local last=out[#out]if(last-simp[#simp]).Magnitude>0.5 then simp[#simp+1]=last end out=simp end return out end local function _visShort(fromPos,toPos,y,ignA,ignB)local a0=Vector3.new(fromPos.X,y,fromPos.Z)local b0=Vector3.new(toPos.X,y,toPos.Z)if(a0-b0).Magnitude<0.5 then return{a0,b0}end if _clearWide(a0,b0,ignA,ignB)then return{a0,b0}end local boxes={}local pad=_PLOT_PAD for k=1,8 do local rp=_PLOT_BOXES.rpad local pk if rp then pk=rp[k]elseif k~=ignA and k~=ignB then pk=pad end if pk then local b=_PLOT_BOXES[k]boxes[#boxes+1]={minX=b.minX-pk,maxX=b.maxX+pk,minZ=b.minZ-pk,maxZ=b.maxZ+pk,}end end local function inBox(x,z)for i=1,#boxes do local b=boxes[i]if x>=b.minX and x<=b.maxX and z>=b.minZ and z<=b.maxZ then return true end end return false end local nx={fromPos.X,toPos.X}local nz={fromPos.Z,toPos.Z}local eps=tonumber(_G.SXE_RouteCornerGap)or 2 for i=1,#boxes do local b=boxes[i]local cx={b.minX-eps,b.maxX+eps,b.maxX+eps,b.minX-eps}local cz={b.minZ-eps,b.minZ-eps,b.maxZ+eps,b.maxZ+eps}for c=1,4 do if not inBox(cx[c],cz[c])then nx[#nx+1]=cx[c];nz[#nz+1]=cz[c]end end end local n=#nx if n<2 then return nil end local inf=1e18 local g=table.create(n,inf)local prv=table.create(n,0)local used=table.create(n,false)g[1]=0 for _=1,n do local u,best=0,inf for i=1,n do if not used[i]and g[i]<best then best=g[i];u=i end end if u==0 then break end used[u]=true if u==2 then break end local pa=Vector3.new(nx[u],y,nz[u])for v=1,n do if used[v]or v==u then continue end local dx,dz=nx[v]-nx[u],nz[v]-nz[u]local dist=math.sqrt(dx*dx+dz*dz)if dist<0.05 or g[u]+dist>=g[v]then continue end local pb=Vector3.new(nx[v],y,nz[v])if _clearWide(pa,pb,ignA,ignB)then g[v]=g[u]+dist;prv[v]=u end end end if g[2]>=inf*0.5 or prv[2]==0 then return nil end local chain={2}local c=2 local guard=0 while c~=1 do c=prv[c]if c==0 then return nil end chain[#chain+1]=c guard+=1 if guard>n then return nil end end local pts={}for i=#chain,1,-1 do local id=chain[i];pts[#pts+1]=Vector3.new(nx[id],y,nz[id])end pts[1]=a0 pts[#pts]=b0 return _pullPath(pts,y,ignA,ignB)end local function computeRoute(fromPos,toPos,facingDir)local _rp={}local _base=tonumber(_G.SXE_RoutePad)or 10 for k=1,8 do local b=_PLOT_BOXES[k]local p=_base for _,e in ipairs({fromPos,toPos})do local dx=math.max(b.minX-e.X,0,e.X-b.maxX)local dz=math.max(b.minZ-e.Z,0,e.Z-b.maxZ)local d=math.sqrt(dx*dx+dz*dz)if d<=1 then p=nil break end p=math.min(p,d-1)end _rp[k]=p end _PLOT_BOXES.rpad=_rp local okR,rR=pcall(function()local y=fromPos.Y local iFrom,iTo=_nearestBase(fromPos),_nearestBase(toPos)if not iTo then iTo=getClosestBaseIdx(toPos)end local route if _canSeeSide(fromPos,toPos,iTo)then route={toPos}else local best,bestL=nil,math.huge local function take(pts)if not pts or#pts<1 then return end local copy={}for i=1,#pts do copy[i]=pts[i]end if(copy[#copy]-toPos).Magnitude>0.5 then copy[#copy+1]=toPos end local L=_routeLen(copy)if L<bestL then best,bestL=copy,L end end take(_visShort(fromPos,toPos,y,iFrom,iTo))if best then route=best else route={toPos}end end return route end)_PLOT_BOXES.rpad=nil if okR and type(rR)=="table"then return rR end return{toPos}end

	function _XB.farRoute(from,destPos,facing)
		_G.__SXE_GtbRoute,_G.__KXM_Exact=true,true
		local ok,r=pcall(_XB.routeA,from,destPos,facing)
		_G.__SXE_GtbRoute,_G.__KXM_Exact=nil,nil
		return ok and type(r)=="table"and#r>0 and r or{destPos}
	end

	local STEEP=math.tan(math.rad(40))
	local function low(from,route,dest,e,sl,fin,up,m,obs)
		local nH=nil
		if fin and not fin.drop then
			local a,cut=from,nil
			for i,w in ipairs(route)do
				for _,q in ipairs(STAIR)do
					if q[5]=="X"and clip(a,w,q[1]-(q[7]>0 and m or 0),q[2]+(q[7]<0 and m or 0),q[3],q[4])and not inside(from,q[1],q[2],q[3],q[4],1.5)then
						if not cut or i>cut[1]or(q[3]-cut[2][3])*(w.Z-a.Z)>0 then cut={i,q,w.Z>a.Z and 1 or-1}end
					end
				end
				a=w
			end
			if not cut then return nil,0 end
			local i,q,dir=cut[1],cut[2],cut[3]
			local x=q[6]-q[7]*3.5
			local z0,z1=dir>0 and q[3]-4 or q[4]+4,dir>0 and q[4]+4 or q[3]-4
			if(dest.Z-z1)*dir<4 then return nil,0 end
			local r={}
			for k=1,i-1 do if(route[k].Z-z0)*dir<0 then r[#r+1]=route[k]end end
			if(from.Z-z0)*dir<0 then r[#r+1]=Vector3.new(x,dest.Y,z0)end
			r[#r+1]=Vector3.new(x,dest.Y,z1)
			nH=#r
			for k=i,#route do if(route[k].Z-z1)*dir>2 then r[#r+1]=route[k]end end
			if#r==nH then r[#r+1]=dest end
			route=r
		end
		local P,S,total,sH={from},{0},0,nil
		for k,w in ipairs(route)do
			local a=P[#P]
			local l=math.sqrt((w.X-a.X)^2+(w.Z-a.Z)^2)
			if l>0.1 then total+=l P[#P+1]=w S[#S+1]=total end
			if k==nH then sH=total end
		end
		if total<1 then return{{p=dest}},0 end
		local over={}
		for i=2,#P do
			for _,q in ipairs(STAIR)do
				local x0,x1,z0,z1=q[1],q[2],q[3],q[4]
				if q[5]=="Z"then z1+=m elseif q[7]<0 then x1+=m else x0-=m end
				local t0,t1=clip(P[i-1],P[i],x0,x1,z0,z1)
				if t0 and t1>t0 and not inside(from,q[1],q[2],q[3],q[4],1.5)then
					local d=math.max(rise(q,P[i-1]:Lerp(P[i],t0)),rise(q,P[i-1]:Lerp(P[i],t1)),0)
					local l=S[i]-S[i-1]

					over[#over+1]={a=S[i-1]+t0*l-e,b=S[i-1]+t1*l+e,y=2+up+0.5*d}
				end
			end
		end

		for i=2,#P do
			for _,q in ipairs(obs or{})do
				local t0,t1=clip(P[i-1],P[i],q[1]-2,q[2]+2,q[3]-2,q[4]+2)
				if t0 and t1>t0 and not inside(from,q[1],q[2],q[3],q[4],1.5)then
					local l=S[i]-S[i-1]
					over[#over+1]={a=S[i-1]+t0*l-e,b=S[i-1]+t1*l+e,y=q[5]+5+up}
				end
			end
		end
		table.sort(over,function(p,q)return p.a<q.a end)
		local yH,near=nil,-1
		for _,o in ipairs(over)do near=math.max(near,o.b-e+2)end
		local function Y(x)

			if yH and x>sH then return yH+(dest.Y-yH)*math.min(1,(x-sH)/math.max(1,math.min(total-sH,(total-sH)*0.9)))end
			local y=from.Y+(dest.Y-from.Y)*x/total+(tonumber(_G.SXE_FarOver)or 1)
			for _,o in ipairs(over)do y=math.max(y,o.y-math.max(0,o.a-x,x-o.b)*sl)end
			for i=2,fin and fin.dip and 0 or#over do
				local p,q=over[i-1],over[i]
				if x>p.b and x<q.a then y=math.max(y,p.y+(q.y-p.y)*(x-p.b)/(q.a-p.b))end
			end

			return math.min(y,from.Y+x*STEEP,math.max(dest.Y,from.Y)+(total-x)*STEEP)
		end
		local function at(x)
			for i=2,#P do
				if x<=S[i]or i==#P then
					local k=math.clamp((x-S[i-1])/(S[i]-S[i-1]),0,1)
					return Vector3.new(P[i-1].X+(P[i].X-P[i-1].X)*k,Y(x),P[i-1].Z+(P[i].Z-P[i-1].Z)*k)
				end
			end
		end

		if fin and fin.drop and near>0 and near<total-4 and Y(total-12)>dest.Y+1.5 then sH=near end
		if sH then yH=Y(sH)end
		local B={math.min(6,total*0.3)}
		if sH then B[2],B[3]=sH,sH+math.min(total-sH,(total-sH)*0.9)
		else B[2]=total-math.min(math.max(6,Y(total)-dest.Y),total*0.4)end
		for i=2,#S-1 do B[#B+1]=S[i]end
		for _,o in ipairs(over)do
			local r=math.max(0,o.y-Y(0))/sl
			for _,x in ipairs({o.a-r,o.a,o.b,o.b+r})do B[#B+1]=x end
		end
		for x=6,math.min(42,total-4),6 do B[#B+1]=x end
		table.sort(B)
		local L={}
		local prev=0
		for _,x in ipairs(B)do
			local h=sH and math.abs(x-sH)<0.01
			if h and L[#L]and sH-prev<=0.5 then L[#L]=nil prev=-1 end
			if h or x>prev+0.5 and x<total-3 then L[#L+1]={p=at(x),hold=h and fin.hold or nil,cut=h and not fin.drop or nil,v=sH and x>sH+0.01 and fin.v or nil}prev=x end
		end

		L[#L+1]={p=dest,v=sH and fin.v or nil}

		L.drop=sH~=nil
		return L,#over,not sH and#over>0 and dest.Y<10 and total>20 and Y(total-12)>dest.Y+5.5
	end

	local function sim(from,legs,spd)
		local T,p,left={from},from,1/60
		for _,l in ipairs(legs)do
			while true do
				local d=l.p-p
				local m=d.Magnitude
				local v,uy=spd,m>0 and d.Y/m or 0
				if uy>0.1 and pingS()<=(tonumber(_G.SXE_GoodPing)or 0.17)then v=math.min(v,math.max(tonumber(_G.SXE_ClimbMinSpeed)or 300,(tonumber(_G.SXE_ClimbVY)or 130)/uy))end
				if m<=v*left then p=l.p left-=m/v break end
				p+=d*(v*left/m)
				T[#T+1]=p
				left=1/60
			end
			if l.hold then
				for _=1,math.ceil(l.hold*60)do T[#T+1]=p end
				left=1/60
			end
		end
		T[#T+1]=p
		return T
	end

	local function check(T,from,rp,pads,side)
		local n,bad,why,part=#T,0,nil,nil
		local function at(i)return T[math.clamp(i,1,n)]end
		for i=-17,n-1,2 do
			for g=6,15,3 do
				local a,b=at(i),at(i+g)
				if a~=b then
					local w=lineHit(a,b,from,nil,pads,side)
					if w then bad+=1 why=why or w if side then return bad,why end end
				end
			end
		end
		if bad==0 and rp then
			for i=-14,n-1,3 do
				for g=5,15,5 do
					local a,b=at(i),at(i+g)
					local r=a~=b and workspace:Raycast(a,b-a,rp)
					if r and side then

						local h,l=r.Position,T[n]
						if(h.X-from.X)^2+(h.Z-from.Z)^2<36 or(h.X-l.X)^2+(h.Z-l.Z)^2<36 then r=nil end
					end
					if r then bad+=1 why=why or r.Instance.Name part=part or r.Instance end
				end
			end
		end
		return bad,why,part
	end

	function _XB.what(a,b)
		local out={}
		pcall(function()
			local rp=mapParams()
			rp.RespectCanCollide=false
			local ex=rp.FilterDescendantsInstances
			for _=1,8 do
				local r=workspace:Raycast(a,b-a,rp)
				if not r then break end
				local p=r.Instance
				local up=p.Parent
				out[#out+1]=("%s.%s at %.0f,%.0f,%.0f size %.0fx%.0fx%.0f%s"):format(up and up.Name or"?",p.Name,p.Position.X,p.Position.Y,p.Position.Z,p.Size.X,p.Size.Y,p.Size.Z,p.CanCollide and""or" not solid")
				ex[#ex+1]=p
				rp.FilterDescendantsInstances=ex
			end
		end)
		return#out>0 and table.concat(out," | ")or"no part seen from the client"
	end

	_XB.tp={kind="larga",n=0,t=-99}

	function _XB.pose(on)
		if _XB.poseStop then pcall(_XB.poseStop)_XB.poseStop=nil end
		if not on or _G.SXE_TPPose==false then return end
		local char=LP.Character
		local hum=char and char:FindFirstChildOfClass("Humanoid")
		if not hum then return end

		if _G.ElsInvisActive and LP:GetAttribute("Stealing")~=true and _G.ElsInvisToggle then pcall(_G.ElsInvisToggle)end
		if _G.KXM_PoseOff then pcall(_G.KXM_PoseOff)end
		local an=hum:FindFirstChildOfClass("Animator")
		if not an then return end
		local tr
		pcall(function()
			local idle=char:FindFirstChild("Animate")
			idle=idle and idle:FindFirstChild("idle")
			local a=idle and idle:FindFirstChildWhichIsA("Animation",true)
			if not a then return end
			tr=an:LoadAnimation(a)
			tr.Priority=Enum.AnimationPriority.Action4
			tr.Looped=true
		end)
		local cut={}
		local function clean()
			for _,t in ipairs(an:GetPlayingAnimationTracks())do
				if t~=tr then
					if not cut[t]then cut[t]=true cut[#cut+1]=t.Name end
					t:Stop(0)
				end
			end
			if tr and not tr.IsPlaying then tr:Play(0)end
		end
		pcall(clean)
		if _G.SXE_Mark and#cut>0 then _G.SXE_Mark("animations stopped for the teleport: "..table.concat(cut,", "))end
		local c=game:GetService("RunService").Heartbeat:Connect(function()if hum.Parent~=LP.Character then return end if LP:GetAttribute("Stealing")==true then return end pcall(clean)end)

		local sc;sc=LP:GetAttributeChangedSignal("Stealing"):Connect(function()if LP:GetAttribute("Stealing")==true then sc:Disconnect() if _XB.poseStop then pcall(_XB.poseStop) _XB.poseStop=nil end end end)
		_XB.poseStop=function()
			if sc then pcall(function()sc:Disconnect()end)sc=nil end
			c:Disconnect()
			if not tr then return end

			tr.Priority=Enum.AnimationPriority.Core
			local d
			d=an.AnimationPlayed:Connect(function(t)if t~=tr then d:Disconnect()tr:Stop(0.15)end end)
		end
	end

	function _XB.body(char,hrp)
		local hum=char and char:FindFirstChildOfClass("Humanoid")
		if not hum then return end
		pcall(_XB.unseat,char,hrp,hum)
		pcall(function()
			hum.AutoRotate=false
			hum.PlatformStand=false
			hum.Sit=false
		end)
	end
	function _XB.start()
		_XB.shaky=nil
		pcall(_XB.pose,true)
		if not(_G.__KXM_RetryRun and _XB.tp.c==LP.Character)then _XB.tp={kind="larga",n=0,t=-99,c=LP.Character}end
	end
	function _XB.strict()
		local tp=_XB.tp
		return tp.c==LP.Character and os.clock()-tp.t<(tonumber(_G.SXE_StrictS)or 9)and tp.n or 0
	end

	function _XB.slow()return _XB.strict()>=2 end
	function _XB.pulled()
		_G.__KXM_Pulls=(tonumber(_G.__KXM_Pulls)or 0)+1
		local tp=_XB.tp
		tp.c=LP.Character
		if os.clock()-tp.t>0.15 then tp.n+=1 end
		tp.t=os.clock()
	end

	function _XB.plan(from,d,spd,rec)
		local pg=pingS()
		local best
		local tb,tm=os.clock(),rec and 0.015 or 0.04

		local ghosts={}
		for p in pairs(_G.__KXM_Ghosted or{})do if p.Parent and not p.CanCollide then ghosts[#ghosts+1]=p p.CanCollide=true end end
		local ok,e=pcall(function()
			local rp,pads=mapParams(),padsFor(d.coord)
			local r=_XB.farRoute(from,d.coord,d.face)
			local obs={}
			local function try(v,e,sl,fin,up,m,alt)
				if best and os.clock()-tb>tm then return false,0 end
				local legs,k,high=low(from,alt or r,d.coord,e,sl,fin,up,m,obs)
				if not legs then return false,k end
				local T=sim(from,legs,v)
				local bad,why,part=check(T,from,rp,pads,1)
				if high and bad==0 then bad,why=1,"stair, arrives too high"end
				local t=(#T-1)/60
				local cost=t+(bad>0 and 5+bad*0.05 or 0)
				if not best or cost<best.cost then best={part=part,cost=cost,T=t,legs=legs,dest=d,stop=fin and fin.hold or nil,bad=bad,why=why,stairs=k,spd=v,h=up}end
				return bad==0,k
			end

			local good=try(spd,4,1/6,{drop=true},-1,1)

			for _=1,8 do
				local p=not good and best.part
				if not p then break end
				local c,z=p.CFrame,p.Size*0.5
				local function ext(k)return math.abs(c.RightVector[k])*z.X+math.abs(c.UpVector[k])*z.Y+math.abs(c.LookVector[k])*z.Z end
				local top=c.Y+ext("Y")
				if top>30 then break end
				obs[#obs+1]={c.X-ext("X"),c.X+ext("X"),c.Z-ext("Z"),c.Z+ext("Z"),top}
				best=nil
				good=try(spd,4,1/6,{drop=true},-1,1)
			end

			if not good then
				for _,stop in ipairs((rec or _G.SXE_StairStop==true)and{false,0.24}or{false})do

					for _,up in ipairs({-1,0,1,2,4,7,11})do
						if not rec and _G.SXE_StairStop~=true and up>-1 and best.legs.drop then break end
						for _,dip in ipairs({false,true})do
						for _,e in ipairs({4,15,30,50,80})do
							for _,sl in ipairs({1/6,1/3,0.6})do
								for _,m in ipairs({1,6,16})do
									if not good then good=try(spd,e,sl,{drop=true,hold=stop or nil,dip=dip},up,m)end
								end
							end
						end
						end
					end
				end
			end
		end)
		for _,p in ipairs(ghosts)do p.CanCollide=false end
		if not best then
			mark("path: "..tostring(e)..", going straight over")
			best={T=1,legs=low(from,{d.coord},d.coord,4,1/6,false,0,6),dest=d,bad=0,stairs=0,spd=spd,h=0}
		end
		return best
	end

	local function fly(hrp,pl)
		local char=hrp.Parent
		local w={spd=pl.spd,s0t=pl.soft and os.clock()+0.22 or nil}
		local function gone()return LP.Character~=char or hrp.Parent~=char end
		_G.__KXM_FlyWatch=w
		local ok,e=pcall(function()
			local i=1
			while i<=#pl.legs do
				local seg={}
				w.spd=math.min(pl.spd,pl.legs[i].v or pl.spd)
				repeat seg[#seg+1]=pl.legs[i].p i+=1 until pl.legs[i-1].hold or pl.legs[i-1].cut or i>#pl.legs
				local to,h=seg[#seg],pl.legs[i-1].hold
				fly0(hrp,seg)
				if w.at or gone()or(hrp.Position-to).Magnitude>12 then
					w.at=w.at or os.clock()
					w.to=hrp.Position
					return
				end
				local t0=os.clock()
				while h and os.clock()-t0<h do
					hrp.CFrame=CFrame.new(to)*hrp.CFrame.Rotation
					vZero(hrp)
					RS.Heartbeat:Wait()
					w[#w+1]={os.clock(),hrp.Position}
					if gone()or(hrp.Position-to).Magnitude>8 then w.at,w.to=os.clock(),hrp.Position return end
				end
			end
		end)
		_G.__KXM_FlyWatch=nil
		if not ok then error(e,0)end
		return w.at and w or nil
	end
	local function front(f)return f~=nil and math.abs(f.X)>math.abs(f.Z)end
	_XB.front=front

	local function spot(destPos,facing)
		if front(facing)and destPos.X>-346 and destPos.X<-336 and math.abs(destPos.Z-93.2)<4 then return(buildFrontCandidate(6,destPos.Y>5,113.4))end
		return destPos
	end

	function _XB.pre(from,destPos,facing)
		_XB.ready=nil
		local dx,dz=math.abs(destPos.X-from.X),math.abs(destPos.Z-from.Z)
		if math.sqrt(dx*dx+dz*dz)<=100 or dx>=80 and dz<=30 then return end
		local t0=os.clock()
		local v=tonumber(_G.SXE_FarSpeed)or 525
		_XB.ready={from=from,to=destPos,v=v,pl=_XB.plan(from,{coord=spot(destPos,facing),face=facing},v),t=os.clock(),ms=math.floor((os.clock()-t0)*1000+0.5)}
	end
	local function grappleTool()
		local c,b=LP.Character,LP:FindFirstChild("Backpack")
		return c and c:FindFirstChild("Grapple Hook")or b and b:FindFirstChild("Grapple Hook")
	end
	local function grappleCd()
		local g=grappleTool()
		local w=g and tonumber(g:GetAttribute("CooldownTime"))or 0
		if _G.__KXM_GrappleCdAttr~=true then w=math.max(w,(tonumber(_G.SXE_GrappleCooldown)or 3.5)-(os.clock()-(tonumber(_G.__SXE_GrappleOkAt)or-99)))end
		return w
	end
	local function rideTool()
		local c,b=LP.Character,LP:FindFirstChild("Backpack")
		for _,n in ipairs(_G.SXE_CarpetNames or{"Witch's Broom"})do
			local f=c and c:FindFirstChild(n)or b and b:FindFirstChild(n)
			if f then return f end
		end
	end

	local function ride(hrp,legs,stop,ready,out)
		local char=hrp.Parent
		local hum,fl,g=char:FindFirstChildOfClass("Humanoid"),rideTool(),grappleTool()
		local rot,at,eqT,t0=hrp.CFrame.Rotation,hrp.Position,-9,os.clock()
		local v=fl and math.clamp((tonumber(fl:GetAttribute("FlightSpeed"))or 60*(tonumber(fl:GetAttribute("SpeedMultiplier"))or 1.5))*0.92,30,100)or 0
		local i,on,mv=1,nil,nil
		while not ready()and os.clock()-t0<8 do
			local w=(out or grappleCd()>0.2)and fl or g
			if w and w.Parent~=char and os.clock()-eqT>0.1 then
				eqT=os.clock()
				pcall(hum.EquipTool,hum,w)
				if w==fl then pcall(w.Activate,w)on=on or os.clock()end
			end
			if w==fl and fl and fl.Parent==char and not on then
				on=os.clock()
				if not hrp:FindFirstChild("FlightHold")then pcall(fl.Activate,fl)end
			end
			local dt=RS.Heartbeat:Wait()
			if LP.Character~=char or hrp.Parent~=char then return false end
			if(hrp.Position-at).Magnitude>6 then

				if mv and os.clock()-mv>0.35+pingS()and _XB.noRide~=game.JobId then _XB.noRide=game.JobId mark(("recover: the server does not take the flying tool at %d studs/s, standing still from now on"):format(v))end
				return"back"
			end
			local up=fl and w==fl and fl.Parent==char and on and _XB.noRide~=game.JobId and(os.clock()-on>0.3+pingS()or os.clock()-on>pingS()+0.05 and hrp:FindFirstChild("FlightHold")~=nil)
			if up or out and(not fl or _XB.noRide==game.JobId)then
				local left,q=-stop,at
				for k=i,#legs do left+=(legs[k].p-q).Magnitude q=legs[k].p end
				mv=mv or up and os.clock()
				local step=math.min((up and(left>10 and v or 36)or 30)*math.min(dt,0.05),left)
				while step>0 and legs[i]do
					local d=legs[i].p-at
					local m=d.Magnitude
					if m>step then at+=d*(step/m)break end
					at=legs[i].p
					step-=m
					i+=1
				end
				if not legs[i]then _XB.rode=mv and os.clock()-mv>0.35+pingS()and os.clock()or nil _XB.unseat(char,hrp,hum)hrp.CFrame=CFrame.new(at)*rot vZero(hrp)return"there"end
			end
			hrp.CFrame=CFrame.new(at)*rot
			vZero(hrp)
		end
		return true
	end

	local function ready(hrp)
		local char,g=hrp.Parent,grappleTool()
		local hum=char:FindFirstChildOfClass("Humanoid")
		local cf,eqT,t0=hrp.CFrame,-9,os.clock()
		if hum then _XB.unseat(char,hrp,hum)end
		while grappleCd()>0.02 and os.clock()-t0<5 do
			if g and g.Parent~=char and os.clock()-eqT>0.1 then
				eqT=os.clock()
				pcall(hum.EquipTool,hum,g)
			end
			RS.Heartbeat:Wait()
			if LP.Character~=char or hrp.Parent~=char or LP:GetAttribute("Stealing")==true then return false end
			if(hrp.Position-cf.Position).Magnitude>4 then cf=hrp.CFrame end
			hrp.CFrame=cf
			vZero(hrp)
		end
		return true
	end

	function _XB.retreat(char,hrp)
		local p=hrp.Position
		local x=p.X<-410 and-452 or-368
		if(x-p.X)*(p.X<-410 and 1 or-1)<4 then return end
		mark("recover: the grapple gives nothing next to the base, moving out")
		local at,to,rot,t0=p,Vector3.new(x,math.min(p.Y,-4),p.Z),hrp.CFrame.Rotation,os.clock()
		while os.clock()-t0<1.6 and(to-at).Magnitude>0.5 do
			local dt=RS.Heartbeat:Wait()
			if LP.Character~=char or hrp.Parent~=char or(hrp.Position-at).Magnitude>5 then return end
			local d=to-at
			at+=d.Unit*math.min(30*math.min(dt,0.05),d.Magnitude)
			hrp.CFrame=CFrame.new(at)*rot
			vZero(hrp)
		end
	end

	local function still()
		local t=_G.SXE_GetTarget and _G.SXE_GetTarget()
		local ok,L=pcall(_G.SXE_ScanPets)
		if not t or not ok or type(L)~="table"or#L==0 then return true end
		for _,p in ipairs(L)do if tostring(p.plot)==tostring(t.plot)and tostring(p.slot)==tostring(t.slot)then return true end end
		return false
	end

	local UP={0,3,6,10,14}
	local function chain(from,pl,dest,cap,cap1)
		local A,a={from},from
		for _,l in ipairs(pl.legs)do
			local n=math.ceil((l.p-a).Magnitude/4)
			for k=1,n do A[#A+1]=a:Lerp(l.p,k/n)end
			a=l.p
		end
		local n,rp,pads=#A,mapParams(),padsFor(dest)
		local ghosts={}
		for p in pairs(_G.__KXM_Ghosted or{})do if p.Parent and not p.CanCollide then ghosts[#ghosts+1]=p p.CanCollide=true end end
		local function free(p,q)
			local m=(q-p).Magnitude

			if m>(p==from and cap1 or cap)or lineHit(p,q,from,nil,pads,1)then return false end
			local r=m>0.1 and workspace:Raycast(p,q-p,rp)
			if not r then return true end
			local h=r.Position
			return(h.X-from.X)^2+(h.Z-from.Z)^2<36 or(h.X-dest.X)^2+(h.Z-dest.Z)^2<36
		end
		local out
		local ok,e=pcall(function()
			local F,top={{i=1,p=from}},{}
			for _=1,16 do
				local N={}
				for _,f in ipairs(F)do
					local m=(dest-f.p).Magnitude

					if(dest.Y>=10 or m<=12 or(f.p.Y-dest.Y)*12/m<=5.5)and free(f.p,dest)then
						out={dest}
						while f.from do table.insert(out,1,f.p)f=f.from end
						return
					end
					for u,h in ipairs(UP)do
						for i=math.min(n-1,f.i+math.ceil(cap/3)),math.max(f.i,top[u]or 1)+1,-1 do
							local q=A[i]+Vector3.new(0,h,0)
							if free(f.p,q)then
								top[u]=i
								N[u]={i=i,p=q,from=f}
								break
							end
						end
					end
				end
				F={}
				for u=1,#UP do if N[u]then F[#F+1]=N[u]end end
				if#F==0 then return end
			end
		end)
		for _,p in ipairs(ghosts)do p.CanCollide=false end
		if not ok then mark("recover: "..tostring(e))end
		return out
	end

	local FULL,SAFE,GAP,CYCLE=525,195,0.115,0.235

	local function hops(hrp,pts,k,facing,gap)
		local char=hrp.Parent
		local f=facing and Vector3.new(facing.X,0,facing.Z)
		local rot=f and f.Magnitude>0.1 and CFrame.lookAt(Vector3.zero,f.Unit)or hrp.CFrame.Rotation
		hrp.Anchored=false
		for i=1,k do
			local p,t0=pts[i],os.clock()
			hrp.CFrame=CFrame.new(p)*rot
			vZero(hrp)
			while i<#pts and os.clock()-t0<gap do
				RS.Heartbeat:Wait()
				if LP.Character~=char or hrp.Parent~=char then return{at=os.clock(),to=p}end
				if(hrp.Position-p).Magnitude>6 then return{at=os.clock(),to=hrp.Position}end
				hrp.CFrame=CFrame.new(p)*rot
				vZero(hrp)
			end
		end
	end

	local function rest(pl,from,dest)
		if not pl or(pl.legs[#pl.legs].p-dest).Magnitude>1 then return nil end
		local best,bi,a=14,nil,pl.from
		for i,l in ipairs(pl.legs)do
			local d=l.p-a
			local t=math.clamp((from-a):Dot(d)/math.max(d:Dot(d),0.01),0,1)
			local e=(a+d*t-from).Magnitude
			if e<best then best,bi=e,i end
			a=l.p
		end
		if not bi then return nil end
		local L={}
		for i=bi,#pl.legs do
			if i==#pl.legs or(pl.legs[i].p-from).Magnitude>4 then L[#L+1]={p=pl.legs[i].p}end
		end
		return L
	end
	local function len(from,legs)
		local n=0
		for _,l in ipairs(legs)do n+=(l.p-from).Magnitude from=l.p end
		return n
	end

	local function cfLegs(tp,from,dest)
		local r=tp.kind=="lado"and tp.route
		if r and(r[1]-dest).Magnitude>3 and(from-r[1]).Magnitude>12 and(from-dest).Magnitude>(r[1]-dest).Magnitude then return{{p=r[1]},{p=dest}}end
		return{{p=dest}}
	end

	local function again(hrp,tp,dest,facing,left)
		local from=hrp.Position
		if left<=0.02 then return nil,false end
		if tp.kind~="larga"then

			local pts,a={},from
			for _,l in ipairs(cfLegs(tp,from,dest))do
				local n=math.max(1,math.ceil((l.p-a).Magnitude/(tp.kind=="lado"and 58 or 46)))
				for k=1,n do pts[#pts+1]=a:Lerp(l.p,k/n)end
				a=l.p
			end
			local gap=tp.kind=="lado"and 0.23 or GAP
			if tp.n<=1 and left>(#pts-1)*gap+0.02 then
				mark(("recover %s: %d CFrame hops again, %d ms apart"):format(tp.kind,#pts,math.floor(gap*1000+0.5)))
				return hops(hrp,pts,#pts,facing,gap),true
			end
			pts=chain(from,{legs=cfLegs(tp,from,dest)},dest,44,os.clock()-tp.t<0.4 and 38 or 44)
			if not pts then
				pts,a={},from
				for _,l in ipairs(cfLegs(tp,from,dest))do
					local n=math.max(1,math.ceil((l.p-a).Magnitude/44))
					for k=1,n do pts[#pts+1]=a:Lerp(l.p,k/n)end
					a=l.p
				end
			end
			local k=math.min(#pts,math.floor((left-0.02)/CYCLE)+1)

			while k>0 and k<#pts and(pts[k]-dest).Magnitude<40 do k-=1 end
			if k<1 then return nil,false end
			mark(("recover %s: %d of %d CFrame hops, %d ms apart"):format(tp.kind,k,#pts,math.floor(CYCLE*1000+0.5)))
			return hops(hrp,pts,k,facing,CYCLE),k==#pts
		end
		if tp.n<=1 and left>(dest-from).Magnitude/FULL+0.05 then
			local L=rest(_XB.last,from,dest)
			local pl=L and{spd=FULL,legs=L}or _XB.plan(from,{coord=dest,face=facing},FULL)
			pl.spd=FULL
			return fly(hrp,pl),true
		end
		local new=os.clock()-tp.t<0.4
		local pl=_XB.plan(from,{coord=dest,face=facing},SAFE,true)
		pl.soft=new
		local can=SAFE*(left-0.05)-(new and 10 or 0)
		local all=len(from,pl.legs)+(pl.stop or 0)*SAFE
		if can>=all then return fly(hrp,pl),true end
		can=math.min(can,all-45)
		if can<12 then return nil,false end
		local L,a={},from
		for _,l in ipairs(pl.legs)do
			local m=(l.p-a).Magnitude
			if m>=can then L[#L+1]={p=a:Lerp(l.p,can/m)}break end
			L[#L+1]={p=l.p}
			can-=m
			a=l.p
		end
		pl.legs=L
		return fly(hrp,pl),false
	end

	local function creep(hrp,dest)
		local char,at,rot=hrp.Parent,hrp.Position,hrp.CFrame.Rotation
		while(dest-at).Magnitude>0.05 do
			local dt=RS.Heartbeat:Wait()
			if LP.Character~=char or hrp.Parent~=char or(hrp.Position-at).Magnitude>4 then return false end
			local d=dest-at
			at+=d.Unit*math.min(36*math.min(dt,0.05),d.Magnitude)
			hrp.CFrame=CFrame.new(at)*rot
			vZero(hrp)
		end
		return true
	end
	function _XB.recover(hrp,dest,facing)
		local near=0
		local char,tp=hrp.Parent,_XB.tp
		local tEnd=os.clock()+(tonumber(_G.SXE_FarMax)or 12)

		if _XB.rode and os.clock()-_XB.rode<0.6 then _XB.noRide=game.JobId mark("recover: the server does not take the flying tool, not using it again here")end
		_XB.rode=nil
		local function alive()return LP.Character==char and hrp.Parent==char and LP:GetAttribute("Stealing")~=true end

		if _G.__SXE_EarlyFly then
			local w0=os.clock()
			while char:GetAttribute("SpeedAllowance")==nil and(tonumber(_G.__SXE_GrappleOkAt)or-99)<(tonumber(_G.__KXM_FlyT0)or 0)-0.5 and os.clock()-w0<pingS()+0.2 and alive()do vZero(hrp)RS.Heartbeat:Wait()end
			_G.__SXE_EarlyFly=nil
		end
		while os.clock()<tEnd and alive()do
			local d,left=(dest-hrp.Position).Magnitude,saLeft(char)-pingS()
			if d<=9 then
				hrp.CFrame=CFrame.new(dest)*hrp.CFrame.Rotation
				vZero(hrp)
				return true,dest,facing
			end
			if left<=0.02 and d<=22 and near<2 then
				near+=1
				mark(("recover: %.0f studs left, going there in CFrame"):format(d))
				if creep(hrp,dest)then return true,dest,facing end
				continue
			end
			mark(("recover %s, pull-back %d: %.0f studs, %.2fs of speed allowance left"):format(tp.kind,tp.n,d,math.max(0,left)))
			local w,there=again(hrp,tp,dest,facing,left)
			if not alive()then return false,dest,facing end
			if w then
				_XB.pulled()
				mark(("recover: pulled back again, now at %.0f,%.0f,%.0f"):format(w.to.X,w.to.Y,w.to.Z))
			elseif there then
				return true,dest,facing
			else
				if tp.kind=="larga"then

					local g=ride(hrp,_XB.plan(hrp.Position,{coord=dest,face=facing},SAFE,true).legs,0,function()return grappleCd()<=0.05 end)
					if g=="there"then return true,dest,facing end
					if g=="back"then continue end
					if not g then return false,dest,facing end
				elseif not ready(hrp)then return false,dest,facing end
				if not still()then return false,dest,facing end
				if not _XB.grapple(char,hrp,2,("recover: %.0f studs left"):format((dest-hrp.Position).Magnitude))then
					_XB.retreat(char,hrp)
					if not _XB.grapple(char,hrp,2.5,"recover: second place")then return false,dest,facing end
				end
				tp.n=math.max(tp.n,2)
			end
		end
		return false,dest,facing
	end

	function _XB.far(hrp,destPos,facing)
		local char=hrp.Parent
		_G.__SXE_PB=_PLOT_BOXES
		_G.__SXE_GhostUntil=os.clock()+(tonumber(_G.SXE_GhostAfter)or 20)
		_G.__KXM_HoverS=nil
		local pick=destPos
		destPos=spot(destPos,facing)
		if(hrp.Position-destPos).Magnitude<8 then
			hrp.CFrame=CFrame.new(destPos)*hrp.CFrame.Rotation
			vZero(hrp)
			return true,destPos,facing
		end
		if _XB.slow()then return _XB.recover(hrp,destPos,facing)end
		_XB.tp.kind="larga"
		local v,t1=tonumber(_G.SXE_FarSpeed)or FULL,os.clock()
		local rd=_XB.ready
		_XB.ready=nil
		local pl=rd and rd.v==v and t1-rd.t<3 and(rd.from-hrp.Position).Magnitude<1.5 and(rd.to-pick).Magnitude<1 and rd.pl or nil
		local early=pl and rd.ms
		pl=pl or _XB.plan(hrp.Position,{coord=destPos,face=facing},v)
		pl.from=hrp.Position
		_XB.last=pl
		mark(("Andrey route: %d points, %.0f studs, %.2fs at %d, %d stairs%s, server line check %s (%d ms%s)"):format(#pl.legs,(destPos-hrp.Position).Magnitude,pl.T,pl.spd,pl.stairs,pl.stairs>0 and(", %d studs over them%s"):format(2+(pl.h or 0),pl.stop and(", %.2fs right after the last one"):format(pl.stop)or"")or"",pl.bad==0 and"clear"or("blocked by "..tostring(pl.why)),early or math.floor((os.clock()-t1)*1000+0.5),early and", ready before takeoff"or""))
		local s0=os.clock()
		local w=fly(hrp,pl)
		if LP.Character~=char or hrp.Parent~=char then return false,destPos,facing end
		if not w then return true,destPos,facing end
		_XB.pulled()
		mark(("pulled back %.2fs into the flight, now at %.0f,%.0f,%.0f"):format(w.at-s0,w.to.X,w.to.Y,w.to.Z))
		return _XB.recover(hrp,destPos,facing)
	end
end

local function pickStraightDest(hrpPos,petPos,petName)local list=cloneDestCandidates(hrpPos,petPos,petName)local _bad=_G.__SXE_BadClone if not(_bad and _bad.p and os.clock()-(_bad.t or 0)<60 and _G.SXE_AltClone~=false and#list>1)then _bad=nil end local best,bestL,bi local _av=_G.SXE_StairBad for i=1,#list do local c=list[i]local L=(c.coord-hrpPos).Magnitude if _bad and(c.coord-_bad.p).Magnitude<4 then L=L+1e6 end if not bestL or L<bestL then local bad=false if _av then local okB,rB=pcall(_av,c.coord,i)bad=okB and rB==true end if not bad then best,bestL,bi=c,L,i end end end if not best then for i=1,#list do local c=list[i]local L=(c.coord-hrpPos).Magnitude if _bad and(c.coord-_bad.p).Magnitude<4 then L=L+1e6 end if not bestL or L<bestL then best,bestL,bi=c,L,i end end end if _G.AE_PathDest==true and best and _G.AE_StairCross and _G.AE_StairAvoid~=false then local _up=best.coord.Y>=8.9 if bi and bi>1 and list[1]and not(_bad and _bad.p and(list[1].coord-_bad.p).Magnitude<4)then local x=(list[1].coord-hrpPos).Magnitude-bestL local okC,cross=pcall(_G.AE_StairCross,hrpPos,best.coord)if x<=(tonumber(_G.AE_FrontExtra)or 45)and(bestL>(tonumber(_G.AE_SideMax)or 60)or(okC and cross))then best,bi=list[1],1 if _G.SXE_Mark then _G.SXE_Mark(("path finder: front of the base instead of its side (%.0f studs more)"):format(math.max(x,0)))end end end if _G.AE_StairFront~=false and(not _up or bi==1)then local okS,hit=pcall(_G.AE_StairCross,hrpPos,best.coord)if okS and hit then local ix=getClosestBaseIdx(petPos)local c,f=buildFrontCandidate(ix,_up,(_up and BASES_HIGH or BASES_LOW)[ix].Z)local okB,rB=false,false if _av then okB,rB=pcall(_av,c,1)end if not(okB and rB==true)then if _G.SXE_Mark then _G.SXE_Mark("path finder: stairs on the way, going to the middle of the base front, not to its side")end return c,f,false end end end end return best.coord,best.face,(bi or 1)>1 end local function _ping()local ok,p=pcall(LP.GetNetworkPing,LP)return(ok and type(p)=="number")and p or 0.1 end 
local function _cloneCd(cl)
	local at=_G.__KXM_CloneAt
	return math.max(cl and tonumber(cl:GetAttribute("CooldownTime"))or 0,at and 10.05-(os.clock()-at)or 0)
end
local function doClone(petPos,look)_G.__SXE_CloneWhy=nil _G.__SXE_PreSwap=nil _G.__SXE_OldSwap=nil local char=LP.Character local hum=char and char:FindFirstChildOfClass("Humanoid")local hrp=char and char:FindFirstChild("HumanoidRootPart")local bp=LP:FindFirstChild("Backpack")local cl=(bp and bp:FindFirstChild("Quantum Cloner"))or(char and char:FindFirstChild("Quantum Cloner"))if not(hum and hrp and cl)then return false end local cname=tostring(LP.UserId).."_Clone"local old=workspace:FindFirstChild(cname)local oldPos=old and old:IsA("PVInstance")and old:GetPivot().Position if cl.Parent~=char then pcall(function()hum:EquipTool(cl)end)end local t0=os.clock()while cl.Parent~=char and os.clock()-t0<1 do RunService.Heartbeat:Wait()end if cl.Parent~=char then return false end do local tc=os.clock()while _cloneCd(cl)>0 and os.clock()-tc<(tonumber(_G.SXE_CloneCdWait)or 1.5)do if LP.Character~=char or cl.Parent~=char then return false end RunService.Heartbeat:Wait()end end if(tonumber(cl:GetAttribute("CooldownTime"))or 0)>0 then _G.__SXE_CloneWhy=("Quantum Cloner still on cooldown (%.1fs left)"):format(tonumber(cl:GetAttribute("CooldownTime"))or 0)return false end pcall(function()hum:Move(Vector3.zero,false)end)vZero(hrp)_G.isCloning=true getgenv().__SXE_CloneFiredAt=nil local _newC=nil pcall(function()local _cc _cc=workspace.ChildAdded:Connect(function(o)if o.Name==cname and o~=old then _newC=o end end)task.delay(5,function()_cc:Disconnect()end)end)pcall(function()cl:Activate()end)task.delay(0.12,function()if not getgenv().__SXE_CloneFiredAt and type(firesignal)=="function" then pcall(firesignal,cl.Activated)end end)local tF=os.clock()_G.__SXE_CloneUseAt=tF while not getgenv().__SXE_CloneFiredAt and os.clock()-tF<0.5 do RunService.Heartbeat:Wait()end if _G.__SXE_PinStop then pcall(_G.__SXE_PinStop)end if not getgenv().__SXE_CloneFiredAt or LP.Character~=char then _G.isCloning=false return false end local start=hrp.Position local tmaxRe=math.clamp(_ping()*3+0.2,0.5,2)local tmax=math.clamp(_ping()*3+0.2,tonumber(_G.SXE_CloneSeenMin)or 0.3,2) if old and old.Parent and _G.SXE_OldCloneFastRefire~=false then tmax=math.min(tmax,math.max(0.3,_ping()*2+0.2))end local function cloneOk()local m=(_newC and _newC.Parent and _newC)or workspace:FindFirstChild(cname)local pos=m and m:IsA("PVInstance")and m:GetPivot().Position return pos and(m~=old or not oldPos or(pos-oldPos).Magnitude>0.5)and(pos-start).Magnitude>1.5 end local cPos,pullAt=nil,nil _G.__KXM_ClonePos=nil
local cSeen={}
local function track()
	vZero(hrp)
	local m=(_newC and _newC.Parent and _newC)or workspace:FindFirstChild(cname)
	if m and m:IsA("PVInstance")then
		local q=m:GetPivot().Position
		if(m~=old or not oldPos or(q-oldPos).Magnitude>0.5)and(q-start).Magnitude>1.5 and(not cPos or(q-cSeen[#cSeen]).Magnitude>1)then cPos=q cSeen[#cSeen+1]=q _G.__KXM_ClonePos=q _G.__KXM_CloneAt=tF end
	end
end
local boxK=petPos and getClosestBaseIdx(petPos)
local function inBase(p)
	local b=boxK and _PLOT_BOXES[boxK]
	return not b or p.X>b.minX-2.5 and p.X<b.maxX+2.5 and p.Z>b.minZ-2.5 and p.Z<b.maxZ+2.5
end
local function boxed(p)
	local b=boxK and _PLOT_BOXES[boxK]
	return b~=nil and p.X>b.minX and p.X<b.maxX and p.Z>b.minZ and p.Z<b.maxZ
end

local function landed(r)
	local d=r.Position-start
	if d.Magnitude<=1.2 then return false end
	if _G.__SXE_OldSwap then return d.Magnitude>2.5 end
	local flat=Vector3.new(d.X,0,d.Z)
	for _,q in ipairs(cSeen)do
		local c=(r.Position-q).Magnitude
		if c<=6 and c<d.Magnitude and(d.Magnitude>12 or inBase(r.Position)and(d.Magnitude>=2.3 or os.clock()-tF>0.17+_ping()))then return true end
	end
	if flat.Magnitude>=2.5 and flat.Magnitude<=14 and math.abs(d.Y)<8 and boxed(r.Position)and(not boxed(start)or not look or flat.Unit:Dot(look)>0.7)then return true end
	if not cPos and flat.Magnitude>=2.5 and flat.Magnitude<=14 and(not look or flat.Unit:Dot(look)>0.7)then return true end
	if d.Magnitude>14 and not pullAt then pullAt=os.clock()if _G.SXE_Mark then _G.SXE_Mark(("clone: server moved you %.0f studs but that is not the clone, still swapping"):format(d.Magnitude))end end
	return false
end

local function settled(r)
	local p,c0=r.Position,os.clock()
	for _=1,2 do
		vZero(r)
		RunService.Heartbeat:Wait()
		if LP.Character~=char or r.Parent~=char or(r.Position-p).Magnitude>4 then return false end
	end
	if _G.SXE_Mark then _G.SXE_Mark(("clone: you are in it, %.1f studs from the clone spot, %s the base, %d ms after use"):format((p-start).Magnitude,inBase(p)and"inside"or"OUTSIDE",math.floor((c0-tF)*1000+0.5)))end
	_G.__KXM_CloneAt=tF
	return true
end
local function finishClone(r)
	if _G.__SXE_PinStop then pcall(_G.__SXE_PinStop)end
	task.delay(0.55,function()_G.isCloning=false end)
	if not inBase(r.Position)then _G.__SXE_CloneWhy="the clone came out outside the base"if(r.Position-start).Magnitude>12 then _XB.pulled()end return false end
	_G.__SXE_SwapAt=os.clock()
	return true
end
local _ps=_G.SXE_PreSwap~=false and not old and _ping()>=(tonumber(_G.SXE_PreSwapPing)or 0)and type(getgenv().SXE_CloneTeleport)=="function" local _psL,_psN=0,0 if _ps then _G.__SXE_PreSwap=true end 
local function lost()return pullAt and not cPos and not _G.__SXE_OldSwap and(hrp.Position-start).Magnitude>20 end
while not cloneOk()and os.clock()-tF<tmax and not(lost()and os.clock()-pullAt>_ping()+0.1)do RunService.Heartbeat:Wait()if LP.Character~=char then _G.__SXE_PreSwap=nil _G.isCloning=false return false end if _ps then local r=char:FindFirstChild("HumanoidRootPart")if r and landed(r)and settled(r)then _G.__SXE_PreSwap=nil return finishClone(r)end track()if os.clock()-_psL>=(tonumber(_G.SXE_SwapEvery)or 0.02)then _psL=os.clock()_psN+=1 pcall(getgenv().SXE_CloneTeleport)end end end _G.__SXE_PreSwap=nil if _G.SXE_Mark then _G.SXE_Mark(("clone %s %d ms after use"):format(cloneOk()and"appeared"or"NOT seen",math.floor((os.clock()-tF)*1000+0.5)))end if not cloneOk()and lost()then
	_XB.pulled()
	_G.__SXE_CloneWhy=("pulled back %.0f studs while cloning, going back to the clone spot"):format((hrp.Position-start).Magnitude)
	_G.isCloning=false
	return false
end
if not cloneOk()and _G.SXE_CloneRefire~=false and LP.Character==char then local _m=workspace:FindFirstChild(cname)local _md="not there" pcall(function()if _m then _md=("there, %.1f studs from you"):format((_m:GetPivot().Position-hrp.Position).Magnitude)end end)local _cdv=tonumber(cl:GetAttribute("CooldownTime"))or 0 local _oldNear=_G.SXE_OldCloneSwap==true and _m~=nil and _m==old and(function()local okd,dd=pcall(function()return(_m:GetPivot().Position-hrp.Position).Magnitude end)return okd and dd<(tonumber(_G.SXE_OldCloneSwapR)or 25)end)()if _G.SXE_Mark then _G.SXE_Mark(("clone missing: cloner cooldown %.1fs, clone model %s%s"):format(_cdv,_md,_oldNear and" (your clone from the last TP to this base): swapping to it"or""))end if _oldNear then _G.__SXE_OldSwap=true if _G.__SXE_PinStop then pcall(_G.__SXE_PinStop)end end if _cdv<=0 and not _oldNear then getgenv().__SXE_CloneFiredAt=nil if cl.Parent~=char then pcall(function()hum:EquipTool(cl)end)end pcall(function()cl:Activate()end)local tF2=os.clock()_G.__SXE_CloneUseAt=tF2 while not cloneOk()and os.clock()-tF2<tmaxRe do RunService.Heartbeat:Wait()if LP.Character~=char then _G.isCloning=false return false end end if _G.SXE_Mark then _G.SXE_Mark(("clone used again: %s %d ms after"):format(cloneOk()and"appeared"or"still NOT seen",math.floor((os.clock()-tF2)*1000+0.5)))end end end if not cloneOk()and not _G.__SXE_OldSwap then _G.__SXE_CloneWhy="clone never appeared" if _G.SXE_NoCloneStop~=false then _G.isCloning=false return false end end if not(getgenv().SXE_CloneTeleport and getgenv().SXE_CloneTeleport())then _G.isCloning=false return false end local tS=os.clock()local lastSwap=tS track()while os.clock()-tS<2.5 and not(pullAt and os.clock()-pullAt>((_newC and _newC.Parent or workspace:FindFirstChild(cname))and 2.4 or 0.8))do RunService.Heartbeat:Wait()if LP.Character~=char then _G.isCloning=false return false end local r=char:FindFirstChild("HumanoidRootPart")if r and landed(r)and settled(r)then return finishClone(r)end track()if os.clock()-lastSwap>=(tonumber(_G.SXE_SwapEvery)or 0.02)then lastSwap=os.clock()getgenv().SXE_CloneTeleport()end end _G.__SXE_CloneWhy=_G.__SXE_CloneWhy or"swap to the clone did not move you" if lost()then _XB.pulled()end _G.isCloning=false return false end local function _stealingNow()local v=LP:GetAttribute("Stealing")if v==nil or v==false then local c=LP.Character v=c and c:GetAttribute("Stealing")end return v~=nil and v~=false end _G.SXE_StealingNow=_stealingNow if not _G.__SXE_PlatStealHook then _G.__SXE_PlatStealHook=true task.spawn(function()local function killPlats()if not _stealingNow()then return end for _,o in ipairs(workspace:GetChildren())do if o.Name=="AeHubLandPlatform"or o.Name=="AePickupPlatform"then pcall(o.Destroy,o)end end end LP:GetAttributeChangedSignal("Stealing"):Connect(killPlats)local function hookChar(c)if c then c:GetAttributeChangedSignal("Stealing"):Connect(killPlats)end end hookChar(LP.Character)LP.CharacterAdded:Connect(hookChar)end)end local _FLIGHTN={FlightHold=true,FlightPower=true,FlightSpin=true}local function _pickupSpot(plot,pet,petPos,hrp)local char=LP.Character local pods=plot and plot:FindFirstChild("AnimalPodiums")local podium=pods and pods:FindFirstChild(tostring(pet.slot))local prm=RaycastParams.new()prm.FilterType=Enum.RaycastFilterType.Exclude prm.FilterDescendantsInstances={char}prm.RespectCanCollide=true prm.IgnoreWater=true local floorY local r=workspace:Raycast(petPos+Vector3.new(0,1,0),Vector3.new(0,-24,0),prm)if r then floorY=r.Position.Y end local base=podium and podium:FindFirstChild("Base")local baseY pcall(function()if base and base:IsA("BasePart")then baseY=base.Position.Y-base.Size.Y*0.5 elseif base then local cf,sz=base:GetBoundingBox()baseY=cf.Position.Y-sz.Y*0.5 end end)if baseY and(not floorY or math.abs(floorY-baseY)>4)then floorY=baseY end floorY=floorY or(petPos.Y-2.5)local anchor=petPos local spawn=base and base:FindFirstChild("Spawn")local att=spawn and spawn:FindFirstChild("PromptAttachment")if att and math.abs(att.WorldPosition.Y-petPos.Y)<12 then anchor=att.WorldPosition end local toP=Vector3.new(hrp.Position.X-anchor.X,0,hrp.Position.Z-anchor.Z)toP=toP.Magnitude<0.5 and Vector3.new(0,0,1)or toP.Unit local dirs={toP,Vector3.new(-toP.Z,0,toP.X),Vector3.new(toP.Z,0,-toP.X),-toP}local op=OverlapParams.new()op.FilterType=Enum.RaycastFilterType.Exclude op.FilterDescendantsInstances={char}op.RespectCanCollide=true for _,d in ipairs({1.5,2.5,3.5,5})do for _,dir in ipairs(dirs)do local o=Vector3.new(anchor.X,floorY+4,anchor.Z)+dir*d local h=workspace:Raycast(o,Vector3.new(0,-8,0),prm)if h and math.abs(h.Position.Y-floorY)<=2 then local p=Vector3.new(o.X,h.Position.Y,o.Z)if#workspace:GetPartBoundsInBox(CFrame.new(p+Vector3.new(0,3,0)),Vector3.new(1.8,4.6,1.8),op)==0 then return p end end end end return Vector3.new(anchor.X,floorY,anchor.Z)end   local _GH={}
_GH._FLYN={Waverider=true,["Flying Bee"]=true,["Witch's Broom"]=true,["Flying Carpet"]=true,["Santa's Sleigh"]=true,["Cupid's Wings"]=true}
function _GH._flyHeldG(ch)if not ch then return false end for _,t in ipairs(ch:GetChildren())do if t:IsA("Tool")and(t:GetAttribute("IgnoreAntiCheat")~=nil or _GH._FLYN[t.Name])then return true end end return false end
function _GH._ragdolled()local v=tonumber(LP:GetAttribute("RagdollEndTime"))return v~=nil and v-workspace:GetServerTimeNow()>0 end
function _GH._pingS()local ok,p=pcall(LP.GetNetworkPing,LP)return(ok and type(p)=="number")and p or 0.1 end
function _GH._unseat(char,hrp,hum)for _,nm in ipairs({"FlightHold","FlightPower","FlightSpin"})do local mv=hrp:FindFirstChild(nm)if mv then pcall(mv.Destroy,mv)end end pcall(function()if hum.Sit then hum.Sit=false end if hum.PlatformStand then hum.PlatformStand=false end local sp=hum.SeatPart local sw=sp and sp:FindFirstChild("SeatWeld")if sw then sw:Destroy()end local st=hum:GetState()if st==Enum.HumanoidStateType.Seated or st==Enum.HumanoidStateType.PlatformStanding or st==Enum.HumanoidStateType.Physics then hum:ChangeState(Enum.HumanoidStateType.GettingUp)end end)end
function _GH._toolsAway(char)local bp=LP:FindFirstChildOfClass("Backpack")if not bp then return end for nm in pairs(_GH._FLYN)do local t=char:FindFirstChild(nm)if t and t:IsA("Tool")then pcall(function()t.Parent=bp end)end end end
function _GH._noclip(char)local saved={}for _,p in ipairs(char:GetDescendants())do if p:IsA("BasePart")then saved[p]=p.CanCollide p.CanCollide=false end end return function()for p,v in pairs(saved)do pcall(function()p.CanCollide=v end)end end end

function _GH._saAge(char)
	local on=tonumber(_G.__SXE_GrappleOkAt)
	if not on then return char:GetAttribute("SpeedAllowance")~=nil and 0 or 99 end
	return os.clock()-on
end
function _GH._sameRun()
	local tok,gen=_G.__KXM_TPTok,_G.__SXE_GtbGen

	return function()return _G.__KXM_TPTok==tok and _G.__SXE_GtbGen==gen and not(_G.__SXE_Holding and _G.__SXE_AbortHold)end
end

function _GH._grapple(char,hrp,maxS,what)
	local live,n=_GH._sameRun(),0
	if _G.SXE_Mark then _G.SXE_Mark(what..", no speed allowance: next grapple from here")end

	local t0=os.clock()
	while char:GetAttribute("SpeedAllowance")~=nil and os.clock()-t0<1.6 and LP.Character==char and not _stealingNow()do RunService.Heartbeat:Wait()end
	t0=os.clock()
	while char:GetAttribute("SpeedAllowance")==nil and os.clock()-t0<maxS and n<3 and LP.Character==char and hrp.Parent==char and not _stealingNow()and live()do
		n+=1
		local done,why=false,nil
		_G.__SXE_GrappleNoCloneWait,_G.__SXE_GrapplePreNow,_G.__SXE_GrappleLastHit=true,true,nil
		task.spawn(function()
			local _,r,w=pcall(_G.SXE_GrappleUse,true)
			why=w or r
			_G.__SXE_GrappleNoCloneWait,_G.__SXE_GrapplePreNow=nil,nil
			done=true
		end)
		while not done and char:GetAttribute("SpeedAllowance")==nil and os.clock()-t0<maxS+0.4 and LP.Character==char and live()do RunService.Heartbeat:Wait()end
		if char:GetAttribute("SpeedAllowance")==nil then
			local h=_G.__SXE_GrappleLastHit
			if typeof(h)=="Vector3"then
				local L=_G.__SXE_GrappleBad or{}
				_G.__SXE_GrappleBad=L
				L[#L+1]={p=h,t=os.clock()}
			end
			if _G.SXE_Mark then _G.SXE_Mark(("grapple %d gave nothing: %s"):format(n,tostring(why)))end
		end
	end
	local got=char:GetAttribute("SpeedAllowance")~=nil
	if _G.SXE_Mark then _G.SXE_Mark(("speed allowance %s after %.2fs, %d grapples"):format(got and"back"or"NOT back",os.clock()-t0,n))end
	return got
end
_XB.grapple=_GH._grapple
_XB.unseat=_GH._unseat
_XB.saAge=_GH._saAge

_GH._gtbScale,_GH._gtbLagAt=1,-1e9

function _GH._arrMark(p)if not p then if _GH._arrHop then _GH._arrHop=nil _G.__SXE_ArrAt=nil end return end if _GH._arrHop then _GH._arrHop=p return end local pp=_GH._promptPos()if pp and(pp-p).Magnitude<=10 then _GH._arrHop=p _G.__SXE_VelFlying=false _G.__SXE_ArrAt=tick()end end
function _GH._gtbTriple(char,hrp,hum,p,via)
	local rot=hrp.CFrame-hrp.Position
	local gap=tonumber(_G.SXE_GtbHopGap)or 0.1
	local n,back=0,0
	local function out()return LP.Character~=char or hrp.Parent~=char end
	local function hold(q,w)
		local t0=os.clock()
		repeat
			RunService.Heartbeat:Wait()
			if out()then return"gone"end
			if _stealingNow()then return"stealing"end
			if(hrp.Position-q).Magnitude<4 then vZero(hrp)end
		until os.clock()-t0>=w
		return nil
	end
	_GH._unseat(char,hrp,hum)
	for _,q in ipairs(via or{})do
		hrp.CFrame=CFrame.new(q)*rot
		vZero(hrp)
		local r=hold(q,math.clamp(_GH._pingS()*0.6+0.02,0.06,0.2))
		if r then return r,n,back end
	end
	for k=1,math.max(1,tonumber(_G.SXE_GtbHops)or 3)do
		if out()then return"gone",n,back end
		if _stealingNow()then return"stealing",n,back end
		local mark=not _G.__SXE_Holding
		if k>1 and(hrp.Position-p).Magnitude>4 then
			back+=1
			if mark then _GH._arrMark(nil)end
		end
		if mark then _GH._arrMark(p)end
		hrp.CFrame=CFrame.new(p)*rot
		vZero(hrp)
		n+=1
		local r=hold(p,gap)
		if r then return r,n,back end
	end
	if(hrp.Position-p).Magnitude<=4 then return"arrived",n,back end
	if not _G.__SXE_Holding then _GH._arrMark(nil)end
	return"pulled",n,back+1
end
function _GH._gtbMove(char,hrp,hum,pts)
	local rot=hrp.CFrame-hrp.Position
	local scale,lag,hops=1,0,0
	local function size()
		if _GH._saLeft(char)>0.3 then return 30,math.clamp(_GH._pingS()*0.6+0.02,0.06,0.2),true end
		return 7.6*math.clamp((tonumber(hum:GetAttribute("_speed"))or 34)/34,0.6,1)*scale,0.235*(2-scale),false
	end
	local tot,prev=0,hrp.Position
	for _,p in ipairs(pts)do tot+=(p-prev).Magnitude prev=p end
	local s0,h0=size()
	if _G.SXE_Mark then _G.SXE_Mark(("gtb cframe hops: %.0f studs, %.1f studs every %d ms (ping %d ms, SpeedAllowance %s)"):format(tot,s0,math.floor(h0*1000+0.5),math.floor(_GH._pingS()*1000+0.5),tostring(char:GetAttribute("SpeedAllowance"))))end
	local from,want,i=hrp.Position,hrp.Position,1
	local t0,tmax=os.clock(),tot/8*0.5+3
	while true do
		if LP.Character~=char or hrp.Parent~=char or hum.Health<=0 then return false,"character gone"end
		if _stealingNow()then vZero(hrp)return true,"stealing"end
		if os.clock()-t0>tmax then vZero(hrp)return false,"timeout"end
		if hrp.Anchored or _GH._ragdolled()then
			local w0=os.clock()
			while(hrp.Anchored and os.clock()-w0<0.8 or _GH._ragdolled())and hrp.Parent==char do vZero(hrp)RunService.Heartbeat:Wait()end
			if hrp.Anchored then return false,"anchored"end
			tmax+=os.clock()-w0
			want=hrp.Position
		end
		_GH._unseat(char,hrp,hum)
		local left,hold,sa=size()
		while i<=#pts and left>0.01 do
			local d=pts[i]-want
			local m=d.Magnitude
			if m<=left then want=pts[i]left-=m i+=1 if sa and i<=#pts then break end else want+=d*(left/m)left=0 end
		end
		local last=i>#pts
		if last then hold=sa and _GH._saLeft(char)<0.35 and 0.25+_GH._pingS()or 0.15 end
		if last and not _G.__SXE_Holding then _GH._arrMark(want)end
		hrp.CFrame=CFrame.new(want)*rot
		vZero(hrp)
		hops+=1
		local h1,back=os.clock(),0
		repeat
			RunService.Heartbeat:Wait()
			if LP.Character~=char or hrp.Parent~=char then return false,"character gone"end
			if _stealingNow()then vZero(hrp)return true,"stealing"end
			back=(hrp.Position-want).Magnitude
			if back>3 then break end
			hrp.CFrame=CFrame.new(want)*rot
			vZero(hrp)
		until os.clock()-h1>=hold
		if back>3 then
			lag+=1
			_GH._gtbPulled=true
			vZero(hrp)
			if not _G.__SXE_Holding then _GH._arrMark(nil)end
			if lag>6 then return false,"lagback"end
			local w0,w=os.clock(),math.clamp(_GH._pingS(),0.05,0.3)
			while os.clock()-w0<w do RunService.Heartbeat:Wait()end
			if hrp.Parent~=char then return false,"character gone"end
			tmax+=w+1
			if not sa then scale=math.max(0.6,scale*0.85)end
			want=hrp.Position

			local bd,a,near=math.huge,from,1
			for k=1,math.min(i,#pts)do
				local d=pts[k]-a
				local t=d.Magnitude>0.01 and math.clamp((want-a):Dot(d)/d:Dot(d),0,1)or 0
				local m=(a+d*t-want).Magnitude
				if m<bd-0.1 then bd,near=m,k end
				a=pts[k]
			end
			i=near
			if _G.SXE_Mark then _G.SXE_Mark(("gtb recover %d: the server pulled you back %.0f studs, hopping again from here"):format(lag,back))end
		elseif last then
			if _G.SXE_Mark then _G.SXE_Mark(("gtb hops done: %d CFrame hops, %d ms, pulled back %d times"):format(hops,math.floor((os.clock()-t0)*1000+0.5),lag))end
			return true,"arrived"
		end
	end
end
function _GH._gtbSlideV11(char,hrp,hum,pts,tol,cap)
	_GH._gtbPulled=false
	_GH._pfRaw=nil
	if#pts==0 then return true,"arrived"end
	local grab=_G.__SXE_Holding
	local ex={char}
	local pf=workspace:FindFirstChild("AePickupPlatform")
	if pf then ex[#ex+1]=pf end
	local bp=RaycastParams.new()
	bp.FilterType=Enum.RaycastFilterType.Exclude
	bp.RespectCanCollide=true
	bp.FilterDescendantsInstances=ex
	local function box(a,b,size)
		if(b-a).Magnitude<0.05 then return true end
		local ok,h=pcall(workspace.Blockcast,workspace,CFrame.new(a),size,b-a,bp)
		return ok and h==nil
	end
	local function los(a,b)return box(a,b,Vector3.new(2.2,2,2.2))end
	local from,finish=hrp.Position,pts[#pts]
	if not grab then _GH._gtbTo=finish end
	local function allowed()
		local on=_G.__SXE_SAOnAt
		return char:GetAttribute("SpeedAllowance")~=nil or on~=nil and os.clock()-on<1.45
	end
	local via
	if _G.SXE_GtbHop~=false and not hrp.Anchored and(finish-from).Magnitude<=(tonumber(_G.SXE_GtbHopDist)or 100)and not grab and not los(from,finish)then

		local y=math.max(from.Y,finish.Y)
		local function F(h)return Vector3.new(from.X,y+h,from.Z)end
		local function T(h)return Vector3.new(finish.X,y+h,finish.Z)end
		for _,q in ipairs({{F(0)},{T(0)},{F(4),T(4)},{F(7),T(7)},{Vector3.new(finish.X,y,from.Z)},{Vector3.new(from.X,y,finish.Z)}})do
			local a,ok=from,true
			for _,p in ipairs(q)do ok=ok and los(a,p)a=p end
			if ok and los(a,finish)then
				via=q
				if _G.SXE_Mark then _G.SXE_Mark("gtb: something in the way, hopping around it")end
				break
			end
		end
		if not via and _GH._saLeft(char)>=0.4 and _G.SXE_GtbPathfind~=false then
			local hip=hum.HipHeight+hrp.Size.Y*0.5
			local okP,path=pcall(function()
				local p=game:GetService("PathfindingService"):CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=true,AgentCanClimb=true,WaypointSpacing=6})
				p:ComputeAsync(from-Vector3.new(0,hip,0),finish-Vector3.new(0,hip,0))
				return p
			end)
			if okP and path and path.Status==Enum.PathStatus.Success then
				local w={}
				for _,wp in ipairs(path:GetWaypoints())do w[#w+1]=wp.Position+Vector3.new(0,hip,0)end
				if#w>1 then
					w[#w]=finish
					local raw={}
					for k=2,#w do raw[#raw+1]=w[k]end
					_GH._pfRaw=raw
					local cl,a,k={},from,2
					while k<=#w do
						local f=k
						for q=#w,k,-1 do if box(a+Vector3.new(0,0.3,0),w[q]+Vector3.new(0,0.3,0),Vector3.new(2.6,4,2.6))then f=q break end end
						cl[#cl+1]=w[f]
						a=w[f]
						k=f+1
					end
					pts=cl
					via={}
					for q=1,#cl-1 do via[q]=cl[q]end
					if _G.SXE_Mark then _G.SXE_Mark(("gtb: wall in the way, pathfinder route %d points, hopping along it"):format(#cl))end
				end
			end
		end
	end
	for round=1,3 do
		if _G.SXE_GtbHop==false or hrp.Anchored then break end
		local d=(finish-hrp.Position).Magnitude

		if d>(tonumber(_G.SXE_GtbHopDist)or 100)or d>8 and not allowed()then break end
		local t0=os.clock()
		local r,n,back=_GH._gtbTriple(char,hrp,hum,finish,via)
		if _G.SXE_Mark then _G.SXE_Mark(("gtb: %d hops to the brainrot, %.0f studs, %d ms, %d taken back, %s"):format(n,d,math.floor((os.clock()-t0)*1000+0.5),back,r=="stealing"and"brainrot taken, stopping here"or r=="arrived"and"there"or r=="gone"and"character gone"or"not there"))end
		if r=="arrived"or r=="stealing"then return true,r end
		if r=="gone"then return false,"character gone"end
		_GH._gtbPulled=true
		via=nil

		if back>=n then break end
	end
	return _GH._gtbMove(char,hrp,hum,pts)
end

function _GH._gtbSlide(char,hrp,hum,pts,tol,cap)if _G.AE_StairPath then local _sok,_sw=pcall(_G.AE_StairPath,hrp.Position,pts,_PLOT_BOXES,1)if _sok and _sw then pts=_sw end end if _G.SXE_GtbV11~=false and _GH._gtbSlideV11 then return _GH._gtbSlideV11(char,hrp,hum,pts,tol,cap) end _GH._gtbPulled=false _GH._gtbScale=math.clamp(_GH._gtbScale+(os.clock()-_GH._gtbLagAt)*0.1,0.6,1)
local function speed()local _gp=_GH._pingS()<=(tonumber(_G.SXE_GoodPing)or 0.17)local v=math.min(cap or 1e9,tonumber(_G.SXE_GtbSlideSpeed)or(_gp and(tonumber(_G.SXE_GtbSpeedGood)or 100)or(tonumber(_G.SXE_GtbSpeedBad)or 100)))local _saGone=char:GetAttribute("SpeedAllowance")==nil or(_G.SXE_GtbSAEndEarly~=false and _GH._saLeft(char)<_GH._pingS()*1.5+0.05)if(_G.SXE_GtbSafeSpeed==true or((_GH._gtbPulled or _saGone)and _G.SXE_GtbSafeSpeed~=false))and not _GH._flyHeldG(char)then local sa=char:GetAttribute("SpeedAllowance")local lim if type(sa)=="number"and sa>0 and not _saGone then lim=sa else lim=tonumber(hum:GetAttribute("_speed"))or 36 end v=math.min(v,lim*0.92)end if _GH._pingS()>(tonumber(_G.SXE_GtbSlowPing)or 0.24)then v=v*(tonumber(_G.SXE_GtbSlowMul)or 0.85)end return math.max(5,(_G.SXE_GtbLagSlow and v*_GH._gtbScale)or v)end
local total,prev=0,hrp.Position for _,p in ipairs(pts)do total+=(p-prev).Magnitude prev=p end local tmax=total/speed()+2 local t0=os.clock()if _G.SXE_Mark then local _pm=math.floor(_GH._pingS()*1000+0.5)local _sa=char:GetAttribute("SpeedAllowance")_G.SXE_Mark(("gtb speed %.0f (ping %d ms %s, SpeedAllowance %s)"):format(speed(),_pm,_pm<=(tonumber(_G.SXE_GoodPing)or 0.17)*1000 and"good"or"bad",tostring(_sa)))end local i=1 local best,bestAt=math.huge,os.clock()local lastPos,lastVel,lagN,unstick=hrp.Position,Vector3.zero,0,0
local rp=RaycastParams.new()rp.FilterType=Enum.RaycastFilterType.Exclude rp.FilterDescendantsInstances={char}
while i<=#pts do if LP.Character~=char or hrp.Parent~=char or hum.Health<=0 then return false,"character gone"end if _stealingNow()then return true,"stealing"end if os.clock()-t0>tmax then vZero(hrp)return false,"timeout"end
local dt=RunService.Heartbeat:Wait()
if _G.SXE_StopOnMove~=false and _GH._userMoving()then vZero(hrp)if _G.SXE_Mark then _G.SXE_Mark("gtb: you pressed a move key, stopping")end _G.__SXE_NoRedo="player moved" return false,"player moved"end if hrp.Anchored then local w0=os.clock()while hrp.Anchored and hrp.Parent==char and os.clock()-w0<0.8 do RunService.Heartbeat:Wait()end if hrp.Anchored then return false,"anchored"end tmax+=os.clock()-w0 bestAt=os.clock()continue end
if _GH._ragdolled()then local w0=os.clock()while _GH._ragdolled()and hrp.Parent==char do vZero(hrp)RunService.Heartbeat:Wait()end tmax+=os.clock()-w0 bestAt=os.clock()lastPos,lastVel=hrp.Position,Vector3.zero continue end
do local cur=hrp.Position local jump=cur-lastPos if lastVel.Magnitude>1 and jump.Magnitude>math.max(8,lastVel.Magnitude*dt*3)and jump:Dot(lastVel)<0 then lagN+=1 _GH._gtbPulled=true _GH._gtbScale=math.max(0.6,_GH._gtbScale*0.75)_GH._gtbLagAt=os.clock()vZero(hrp)lastVel=Vector3.zero if lagN>4 then return false,"lagback"end local wt=math.clamp(_GH._pingS(),0.05,0.3)local pw=os.clock()while os.clock()-pw<wt do RunService.Heartbeat:Wait()end best,bestAt=math.huge,os.clock()tmax+=wt+0.5 if _G.AE_StairPath then local rest={}for k=i,#pts do rest[#rest+1]=pts[k]end local ok,w=pcall(_G.AE_StairPath,hrp.Position,rest,_PLOT_BOXES,1)if ok and w then pts,i=w,1 tmax+=2 end end lastPos=hrp.Position continue end lastPos=cur end
_GH._unseat(char,hrp,hum)
local d=pts[i]-hrp.Position local m=d.Magnitude
if m<=((i==#pts)and tol or math.max(tol,3))then i+=1 best,bestAt=math.huge,os.clock()else
if m<best-0.3 then best,bestAt=m,os.clock()elseif os.clock()-bestAt>1 then unstick+=1 if unstick>2 or workspace:Raycast(hrp.Position,Vector3.new(0,4,0),rp)then vZero(hrp)return false,"stalled"end hrp.CFrame=hrp.CFrame+Vector3.new(0,3,0)tmax+=1 best,bestAt=math.huge,os.clock()end
if _G.SXE_GtbFace~=false then local fl=Vector3.new(d.X,0,d.Z)if fl.Magnitude>0.5 then local hp=hrp.Position hrp.CFrame=CFrame.lookAt(hp,hp+fl)end end hrp.AssemblyLinearVelocity=d.Unit*math.min(speed(),m*0.65/math.max(dt,1/240))lastVel=hrp.AssemblyLinearVelocity hrp.AssemblyAngularVelocity=Vector3.zero end end
vZero(hrp)_GH._gtbScale=math.min(1,_GH._gtbScale+0.05)return true,"arrived"end
function _GH._userMoving()local ok,r=pcall(function()local U=game:GetService("UserInputService")if U:GetFocusedTextBox()then return false end local K=Enum.KeyCode for _,k in ipairs({K.W,K.A,K.S,K.D,K.Up,K.Down,K.Left,K.Right})do if U:IsKeyDown(k)then return true end end return false end)return ok and r==true end
function _GH._saLeft(char)if not char or char:GetAttribute("SpeedAllowance")==nil then return 0 end local on=_G.__SXE_SAOnAt if not on then return 0.1 end return math.max(0,(tonumber(_G.SXE_SADur)or tonumber(_G.__SXE_SADurEst)or 1.3)-(os.clock()-on))end
function _GH._freeAt(char,p)local op=OverlapParams.new()op.FilterType=Enum.RaycastFilterType.Exclude op.RespectCanCollide=true local ex={char}for _,pl in ipairs(Players:GetPlayers())do if pl.Character and pl.Character~=char then ex[#ex+1]=pl.Character end end for _,nm in ipairs({"AePickupPlatform","AeHubLandPlatform"})do local o=workspace:FindFirstChild(nm)if o then ex[#ex+1]=o end end op.FilterDescendantsInstances=ex local ok,r=pcall(function()return workspace:GetPartBoundsInBox(CFrame.new(p),Vector3.new(2,4.4,1.4),op)end)return not ok or #r==0 end
function _GH._fixHop(char,p,dir)if _GH._freeAt(char,p)then return p end dir=Vector3.new(dir.X,0,dir.Z)dir=dir.Magnitude>0.1 and dir.Unit or Vector3.new(1,0,0)local side=Vector3.new(-dir.Z,0,dir.X)for _,o in ipairs({dir*1.5,-dir*1.5,side*2,-side*2,dir*3,-dir*3,side*3.5,-side*3.5,Vector3.new(0,1.5,0),Vector3.new(0,3,0)})do local q=p+o if _GH._freeAt(char,q)then return q end end return p end
function _GH._gtbHops(char,start,list,target,minTwo,maxN)local all={start}for _,q in ipairs(list)do if(q-all[#all]).Magnitude>0.3 then all[#all+1]=q end end if(all[#all]-target).Magnitude>0.3 then all[#all+1]=target end local cum={0}for k=2,#all do cum[k]=cum[k-1]+(all[k]-all[k-1]).Magnitude end local tot=cum[#all]local hopMax=math.max(4,tonumber(_G.SXE_GtbHopMax)or((_GH._pingS()>(tonumber(_G.SXE_GtbSlowPing)or 0.17)and _G.SXE_Gtb3Jumps~=false)and 18 or 27))local n=math.clamp(math.ceil(tot/hopMax),1,math.max(1,maxN or 5))if tot<(tonumber(_G.SXE_GtbCFDist)or 10)then n=1 elseif n<2 and(maxN or 2)>=2 then n=2 end if minTwo and n<2 and tot>=6 then n=2 end if _G.SXE_GtbInstant~=false then n=(tot>(tonumber(_G.SXE_GtbInstantMax)or 29)and math.max(1,maxN or 2)>=2)and 2 or 1 end local hops={}for j=1,n-1 do local want=tot*j/n for k=2,#all do if cum[k]>=want then local seg=cum[k]-cum[k-1]local f=seg>0 and(want-cum[k-1])/seg or 0 hops[#hops+1]=_GH._fixHop(char,all[k-1]:Lerp(all[k],f),all[k]-all[k-1])break end end end hops[#hops+1]=target return hops,tot end
function _GH._gtbCF(char,hrp,pts,target,noRetry)if _G.AE_StairBlocked then local ok,b=pcall(_G.AE_StairBlocked,hrp.Position,pts)if ok and b then _GH._gtbLastWhy="stairs" if _G.SXE_Mark then _G.SXE_Mark("path finder: stairs in the way, flying instead of CFrame")end return false end end  _GH._gtbLastWhy=nil
local rot=hrp.CFrame-hrp.CFrame.Position pcall(function()hrp.Anchored=false end)local start=hrp.Position local pg=_GH._pingS()
local ac=_GH._afterClone _GH._afterClone=false local fwd=nil  
local hold=tonumber(_G.SXE_GtbHopHold)or tonumber(_G.SXE_GtbCFMidHold)or math.clamp(pg*0.6+0.02,0.06,0.2)local maxN=math.clamp(math.floor((tonumber(_G.SXE_GtbMidMax)or 0.4)/hold)+1,2,tonumber(_G.SXE_GtbHopMaxN)or 3)
local hops,tot if fwd then hops,tot=_GH._gtbHops(char,fwd,pts,target,true,maxN-1)table.insert(hops,1,fwd)tot+=(fwd-start).Magnitude else hops,tot=_GH._gtbHops(char,start,pts,target,false,maxN)end
local rd=tonumber(_G.SXE_GtbRevertDist)or 5
local function pin(p,w)hrp.CFrame=CFrame.new(p)*rot vZero(hrp)local t0=os.clock()while os.clock()-t0<w do RunService.Heartbeat:Wait()if LP.Character~=char or hrp.Parent~=char then return false,"character gone"end if _stealingNow()then return true,"stealing"end local off=(hrp.Position-p).Magnitude if off>rd then return false,"reverted"end if off>0.05 then hrp.CFrame=CFrame.new(p)*rot end vZero(hrp)end return true,nil end
local okA,why=true,nil local midMs=0 for i,p in ipairs(hops)do if _G.SXE_GtbFace~=false then local fp=hrp.Position local dv=Vector3.new(p.X-fp.X,0,p.Z-fp.Z)if dv.Magnitude>0.5 then rot=CFrame.lookAt(Vector3.zero,dv.Unit)end end local last=(i==#hops)local w=last and(tonumber(_G.SXE_GtbVerify)or math.clamp(pg*0.5+0.015,0.03,0.1))or hold local t0=os.clock()okA,why=pin(p,w)if not last then midMs+=math.floor((os.clock()-t0)*1000+0.5)end if not okA or why=="stealing"then break end end
local d=(hrp.Position-target).Magnitude if okA and why~="stealing"then okA=d<4 if not okA then why="missed"end end _GH._gtbLastWhy=why
_G.__SXE_GtbCFStuds=tot if _G.SXE_Mark then _G.SXE_Mark(("gtb cframe: %.0f studs, %d hops%s, mid holds %d ms, %s"):format(tot,#hops,fwd and" (side: forward first)"or"",midMs,okA and"ok"or(why=="reverted"and("server pulled back %.0f studs"):format(d)or tostring(why))))end
if not okA and why=="reverted"and not noRetry and LP.Character==char and hrp.Parent==char and _GH._saLeft(char)>pg+0.1 then if _G.SXE_Mark then _G.SXE_Mark(("gtb: pulled back while speed allowance has %.2fs left, hopping again"):format(_GH._saLeft(char)))end return _GH._gtbCF(char,hrp,{target},target,true)end
return okA end
function _GH._elevated(char,p)local rp=RaycastParams.new()rp.FilterType=Enum.RaycastFilterType.Exclude rp.RespectCanCollide=true local ex={char}for _,pl in ipairs(Players:GetPlayers())do if pl.Character and pl.Character~=char then ex[#ex+1]=pl.Character end end for _,nm in ipairs({"AePickupPlatform","AeHubLandPlatform"})do local o=workspace:FindFirstChild(nm)if o then ex[#ex+1]=o end end rp.FilterDescendantsInstances=ex local ok,h=pcall(function()return workspace:Raycast(p,Vector3.new(0,-40,0),rp)end)if not ok then return false end return h==nil or(p.Y-h.Position.Y)>(tonumber(_G.SXE_ElevatedGap)or 5.5)end

function _GH._gtbRecover(char,hrp,hum,dest,tag)tag=tag or"gtb"local reach=tonumber(_G.SXE_GrabReach)or 8.5 local mk=_G.SXE_Mark local pp=_GH._promptPos()
if pp and(pp-hrp.Position).Magnitude<=reach then if mk then mk(("%s: brainrot %.1f studs away, in grab reach, not moving"):format(tag,(pp-hrp.Position).Magnitude))end return true,"inreach"end
local pg=_GH._pingS()
if _G.SXE_RecoverCF~=false and _GH._saLeft(char)>pg+0.1 then local rs=_GH._noclip(char)local okC,rC=pcall(_GH._gtbCF,char,hrp,{dest},dest,true)rs()if okC and rC then return true,"cframe"end end
if math.abs(dest.Y-hrp.Position.Y)>4 or _G.SXE_RecoverWalk~=true or _GH._elevated(char,dest)then _GH._toolsAway(char)_GH._unseat(char,hrp,hum)do local tw=os.clock()+0.3 while os.clock()<tw and LP.Character==char and(hrp:FindFirstChild("FlightHold")or hrp:FindFirstChild("FlightPower")or hum.PlatformStand)do _GH._unseat(char,hrp,hum)RunService.Heartbeat:Wait()end end local rs=_GH._noclip(char)local ok2,a,b=pcall(_GH._gtbSlide,char,hrp,hum,{dest},1,tonumber(_G.SXE_GtbBackSpeed))rs()if ok2 then return a,b end return false,"error"end
local st=tonumber(_G.SXE_RecoverSettle)or math.clamp(pg*1.5+0.1,0.12,0.4)local t0=os.clock()while os.clock()-t0<st do RunService.Heartbeat:Wait()if LP.Character~=char or hrp.Parent~=char or hum.Health<=0 then return false,"character gone"end if _stealingNow()then return true,"stealing"end pcall(function()hum:Move(Vector3.zero,false)end)end
pp=_GH._promptPos()if pp and(pp-hrp.Position).Magnitude<=reach then if mk then mk(tag..": in grab reach after the server settled, not moving")end return true,"inreach"end
_GH._unseat(char,hrp,hum)_GH._toolsAway(char)pcall(function()hum.PlatformStand=false hum.AutoRotate=true end)
local from=hrp.Position local flat=Vector3.new(dest.X,from.Y,dest.Z)local okR,route=pcall(computeRoute,from,flat,nil)if not okR or type(route)~="table"or#route==0 then route={flat}end if(route[#route]-flat).Magnitude>0.5 then route[#route+1]=flat end
local ws=math.max(8,hum.WalkSpeed)local tot,prev=0,from for _,q in ipairs(route)do tot+=(q-prev).Magnitude prev=q end
local dir=Vector3.zero local mc=RunService.Stepped:Connect(function()if hum.Parent then hum:Move(dir,false)end end)
local res,why=false,"timeout"local okW,eW=pcall(function()local tmax=tot/ws+1.5 local t1=os.clock()local i=1 local lastP=hrp.Position local best,bestAt=math.huge,os.clock()local jumped=0
while i<=#route do if LP.Character~=char or hrp.Parent~=char or hum.Health<=0 then why="character gone"return end if _G.SXE_StopOnMove~=false and _GH._userMoving()then why="player moved"_G.__SXE_NoRedo="player moved" return end if _stealingNow()then res,why=true,"stealing"return end if os.clock()-t1>tmax then return end
local p=route[i]local v=Vector3.new(p.X-hrp.Position.X,0,p.Z-hrp.Position.Z)local m=v.Magnitude
if m<=((i==#route)and 1.2 or 2.5)then i+=1 best,bestAt=math.huge,os.clock()else dir=v.Unit if i==#route then local pq=_GH._promptPos()if pq and(pq-hrp.Position).Magnitude<=reach-1.5 then break end end
if m<best-0.2 then best,bestAt=m,os.clock()elseif os.clock()-bestAt>0.5 then if jumped>=3 then why="stuck"return end jumped+=1 pcall(function()hum.Jump=true end)best,bestAt=math.huge,os.clock()end end
RunService.Heartbeat:Wait()if(hrp.Position-lastP).Magnitude>8 then why="lagback"return end lastP=hrp.Position end res,why=true,"walked"end)
dir=Vector3.zero mc:Disconnect()pcall(function()hum:Move(Vector3.zero,false)end)if hrp.Parent then vZero(hrp)end if not okW then why="error: "..tostring(eW)end
pp=_GH._promptPos()local dd=pp and(pp-hrp.Position).Magnitude or Vector3.new(dest.X-hrp.Position.X,0,dest.Z-hrp.Position.Z).Magnitude if pp and dd<=reach+0.5 and why~="lagback"then res=true end if not res and(why=="stuck"or why=="timeout")and _G.SXE_RecoverSlide~=false and LP.Character==char and hrp.Parent==char and not _stealingNow()then if mk then mk(("%s: walking made no progress (%s), sliding there instead"):format(tag,why))end local rsS=_GH._noclip(char)local okS,aS,bS=pcall(_GH._gtbSlide,char,hrp,hum,{dest},1,nil)rsS()pp=_GH._promptPos()dd=pp and(pp-hrp.Position).Magnitude or Vector3.new(dest.X-hrp.Position.X,0,dest.Z-hrp.Position.Z).Magnitude if(okS and aS)or(pp and dd<=reach+0.5)then res,why=true,"slid" elseif okS and bS=="lagback"then why="lagback" end end 
if mk then mk(("%s: walked like a player (speed %.0f, route %.0f studs), %s, brainrot %.1f studs away"):format(tag,ws,tot,why,dd))end return res,why end
_GH._RS_SEED={["2>6L"]=620,["1>6L"]=610,["3>7L"]=610,["7>2L"]=600,["2>7L"]=590,["7>5L"]=590,["6>3L"]=570,["6>2L"]=525,["5>2L"]=540,["8>2U"]=500}
function _GH._rsLoad()if _GH._RS then return _GH._RS end local t={}pcall(function()if isfile and readfile and isfile("SXE_RouteSpeed.json")then local d=game:GetService("HttpService"):JSONDecode(readfile("SXE_RouteSpeed.json"))if type(d)=="table"then t=d end end end)_GH._RS=t return t end
function _GH._rsSave()pcall(function()if writefile then writefile("SXE_RouteSpeed.json",game:GetService("HttpService"):JSONEncode(_GH._RS or{}))end end)end
function _GH._routeLo(key)if string.sub(key,-1)=="H"then return tonumber(_G.SXE_RouteMinHigh)or 420 end return tonumber(_G.SXE_RouteMin)or 480 end function _GH._routeSpeed(key)local lo,hi=_GH._routeLo(key),(string.sub(key,-1)=="H"and(tonumber(_G.SXE_RouteMaxHigh)or 540)or(tonumber(_G.SXE_RouteMax)or 590)) local t=_GH._rsLoad()local v=tonumber(t[key])if not v then local hp=string.sub(key,-1)=="H" local bk=hp and string.sub(key,1,-2)or key local lv=tonumber(t[bk])or(string.sub(bk,-1)=="U"and(tonumber(_G.SXE_RouteDefaultU)or 625)or(tonumber(_G.SXE_RouteDefault)or 635))v=hp and math.floor(lv*(tonumber(_G.SXE_RouteHighMul)or 1)+0.5)or lv end do local tg=string.match(key,">(.+)$")local cap=tg and tonumber(t["*>"..tg])if cap and _G.SXE_RouteTargetLearn~=false then v=math.min(v,cap)end end local _sm=(_G.SXE_ServerAdapt~=false)and(tonumber(_G.__SXE_ServerMul)or 1)or 1 return math.clamp(math.floor(v*_sm+0.5),math.min(lo,math.floor(v*_sm+0.5)),hi)end
function _GH._routeResult(key,ok)if _G.SXE_ServerAdapt~=false then local m=tonumber(_G.__SXE_ServerMul)or 1 local nm=ok and math.min(1,m+0.02)or math.max(tonumber(_G.SXE_ServerMulMin)or 0.82,m-0.06)_G.__SXE_ServerMul=nm if nm~=m and _G.SXE_Mark then _G.SXE_Mark(("this server: speed factor %.2f (%s)"):format(nm,ok and"clean run"or"pulled back"))end end local lo,hi=_GH._routeLo(key),(string.sub(key,-1)=="H"and(tonumber(_G.SXE_RouteMaxHigh)or 540)or(tonumber(_G.SXE_RouteMax)or 590)) local t=_GH._rsLoad()local _svm=_G.__SXE_ServerMul _G.__SXE_ServerMul=1 local v=_GH._routeSpeed(key)_G.__SXE_ServerMul=_svm if ok then v=v+(tonumber(_G.SXE_RouteUp)or 10)else v=v-(tonumber(_G.SXE_RouteDown)or 40)end v=math.clamp(v,lo,hi)t[key]=v do local tg=string.match(key,">(.+)$")if tg and _G.SXE_RouteTargetLearn~=false then local ck="*>"..tg if not ok then t[ck]=math.min(tonumber(t[ck])or hi,v)if _G.SXE_Mark then _G.SXE_Mark(("route speed: pulled back near base %s, every route there now max %d"):format(tg,t[ck]))end elseif t[ck]then t[ck]=math.min(hi,t[ck]+(tonumber(_G.SXE_RouteUp)or 10))end end end _GH._rsSave()if _G.SXE_Mark then _G.SXE_Mark(("route %s: %s, next TP speed on this route %d"):format(key,ok and"clean"or"pulled back",v))end end
function _GH._promptPos()local f=_G.SXE_TargetPrompt local ok,p=pcall(function()return f and f()end)p=ok and p or nil local pp=p and p.Parent if pp then if pp:IsA("Attachment")then return pp.WorldPosition elseif pp:IsA("BasePart")then return pp.Position end end return nil end
function _GH._settleDown(hrp,hum)local need=(hum.HipHeight or 2)+hrp.Size.Y*0.5 local rot=hrp.CFrame-hrp.CFrame.Position local w=tonumber(_G.SXE_GrabSettleWait)or math.clamp(_GH._pingS()*0.5+0.03,0.05,0.12)
local pp=_GH._promptPos()local under=pp~=nil and(pp.Y-hrp.Position.Y)>1.5 local onPf=false local pf=workspace:FindFirstChild("AePickupPlatform")
if pf and pf:IsA("BasePart")then local lp=pf.CFrame:PointToObjectSpace(hrp.Position)local up=lp.Y-pf.Size.Y*0.5 onPf=math.abs(lp.X)<=pf.Size.X*0.5+1 and math.abs(lp.Z)<=pf.Size.Z*0.5+1 and up>=-0.5 and up<=need+2 end
if not under and not onPf then local rp=RaycastParams.new()rp.FilterType=Enum.RaycastFilterType.Exclude rp.RespectCanCollide=true local ex={hrp.Parent}for _,pl in ipairs(Players:GetPlayers())do if pl.Character then ex[#ex+1]=pl.Character end end rp.FilterDescendantsInstances=ex local hit=workspace:Raycast(hrp.Position+Vector3.new(0,1,0),Vector3.new(0,-20,0),rp)if hit then local y=hit.Position.Y+need if hrp.Position.Y-y>0.2 then pcall(function()hrp.CFrame=CFrame.new(hrp.Position.X,y,hrp.Position.Z)*rot end)end end end
vZero(hrp)local pin=hrp.Position local t0=os.clock()while hrp.Parent and os.clock()-t0<w do RunService.Heartbeat:Wait()local o=(hrp.Position-pin).Magnitude if o>0.3 and o<6 then pcall(function()hrp.CFrame=CFrame.new(pin)*rot end)end vZero(hrp)end end
function _GH._fullStop(hrp,hum)local function kill()pcall(function()hum:Move(Vector3.zero,false)end)for _,nm in ipairs({"FlightHold","FlightPower","FlightSpin"})do local mv=hrp:FindFirstChild(nm)if mv then pcall(function()mv.MaxForce=Vector3.zero end)pcall(function()mv.MaxTorque=Vector3.zero end)pcall(function()mv.Velocity=Vector3.zero end)pcall(function()mv.P=0 end)end end vZero(hrp)end
kill()local t0,still=os.clock(),0 while hrp.Parent and os.clock()-t0<0.2 do RunService.Heartbeat:Wait()kill()if hrp.AssemblyLinearVelocity.Magnitude<0.3 then still+=1 if still>=2 then break end else still=0 end end kill()end
function _GH._underSpot(char,hrp,hip,plot,pet,petPos,target)local rp=RaycastParams.new()rp.FilterType=Enum.RaycastFilterType.Exclude rp.RespectCanCollide=true local ex={char}for _,pl in ipairs(Players:GetPlayers())do if pl.Character then ex[#ex+1]=pl.Character end end for _,nm in ipairs({"AePickupPlatform","AeHubLandPlatform"})do local o=workspace:FindFirstChild(nm)if o then ex[#ex+1]=o end end rp.FilterDescendantsInstances=ex
local op=OverlapParams.new()op.FilterType=Enum.RaycastFilterType.Exclude op.RespectCanCollide=true op.FilterDescendantsInstances=ex local lo=hrp.Position.Y local feet=lo-hip
local pp=petPos pcall(function()local pods=plot and plot:FindFirstChild("AnimalPodiums")local pod=pods and pods:FindFirstChild(tostring(pet.slot))local att=pod.Base.Spawn:FindFirstChild("PromptAttachment")if att then pp=att.WorldPosition end end)
local function spotAt(x,z)local up=workspace:Raycast(Vector3.new(x,feet+1,z),Vector3.new(0,40,0),rp)local ceil=up and up.Position.Y or(pp.Y-1)local hy=math.max(lo,math.min(ceil-(tonumber(_G.SXE_UnderHeadGap)or 2.8),pp.Y-(tonumber(_G.SXE_UnderPromptGap)or 3.5)))while hy>=lo do local q=Vector3.new(x,hy,z)if#workspace:GetPartBoundsInBox(CFrame.new(q),Vector3.new(2,4,1.2),op)==0 then return q end hy-=1 end return nil end
local pick for _,o in ipairs({{0,0},{2.5,0},{-2.5,0},{0,2.5},{0,-2.5}})do pick=spotAt(target.X+o[1],target.Z+o[2])if pick then break end end if not pick then pick=spotAt(pp.X,pp.Z)end if not pick then return nil end
local old=workspace:FindFirstChild("AePickupPlatform")if old then old:Destroy()end local pf=Instance.new("Part")pf.Name="AePickupPlatform"pf.Anchored=true pf.CanCollide=true pf.CanTouch=false pf.CanQuery=false pf.CastShadow=false pf.Transparency=1 pf.Size=Vector3.new(8,1,8)pf.Position=Vector3.new(pick.X,pick.Y-hip-0.5,pick.Z)pf:SetAttribute("SXE_Under",true)if _GH._pendUnderPf then pcall(function()_GH._pendUnderPf:Destroy()end)end _GH._pendUnderPf=pf return pick+Vector3.new(0,0.5,0)end
function _GH._cloneClimb(hrp,look,T)local cfg={}pcall(function()if isfile and readfile and isfile("nonoandrey_MiniTP.json")then local d=game:GetService("HttpService"):JSONDecode(readfile("nonoandrey_MiniTP.json"))if type(d)=="table"then cfg=d end end end)
local chU=math.clamp(tonumber(_G.SXE_CloneClimbH)or tonumber(cfg.CloneClimbH)or 2.5,0,5)local gap=math.clamp(tonumber(_G.SXE_CloneWallGap)or tonumber(cfg.CloneWallGap)or 2.5,0.5,3)local char=hrp.Parent
pcall(function()local rp=RaycastParams.new()rp.FilterType=Enum.RaycastFilterType.Exclude rp.FilterDescendantsInstances={char}local h=workspace:Raycast(hrp.Position,Vector3.new(0,chU+2.5,0),rp)if h then chU=math.max(0,(h.Position.Y-hrp.Position.Y)-2.5)end end)if chU<=0.05 then chU=0 end
local k=Vector3.new(look.X,0,look.Z)local wdir=k.Magnitude>0.1 and k.Unit or nil local wGo=0
if wdir then pcall(function()local rp=RaycastParams.new()rp.FilterType=Enum.RaycastFilterType.Exclude rp.RespectCanCollide=true rp.IgnoreWater=true local ex={char}for _,pl in ipairs(Players:GetPlayers())do if pl.Character then ex[#ex+1]=pl.Character end end for _,nm in ipairs({"AeHubLandPlatform","AePickupPlatform"})do local o=workspace:FindFirstChild(nm)if o then ex[#ex+1]=o end end rp.FilterDescendantsInstances=ex local reach=6 local best for _,yy in ipairs({0,chU})do local h=workspace:Raycast(hrp.Position+Vector3.new(0,yy,0),wdir*(reach+gap),rp)if h and h.Instance and h.Instance.CanCollide then local dd=(h.Position-hrp.Position):Dot(wdir)-gap best=best and math.min(best,dd)or dd end end if best and best>0.05 then wGo=math.min(best,reach)end end)end
if chU<=0.05 and wGo<=0.05 then return end local face=wdir or(hrp.CFrame.LookVector*Vector3.new(1,0,1))local lpf=workspace:FindFirstChild("AeHubLandPlatform")local t0,done=os.clock(),0 pcall(function()hrp.Anchored=false end)
task.spawn(function()while hrp.Parent do RunService.Heartbeat:Wait()local u=math.min(1,(os.clock()-t0)/T)local du=u-done done=u local mv=Vector3.new(0,chU*du,0)+(wdir and wdir*(wGo*du)or Vector3.zero)local np=hrp.Position+mv hrp.CFrame=CFrame.new(np,np+face)_GH._pinPos=np hrp.AssemblyLinearVelocity=Vector3.zero hrp.AssemblyAngularVelocity=Vector3.zero if lpf and lpf.Parent then lpf.Position=lpf.Position+mv end if u>=1 then break end end end)end
local function _holdPickup(char,hrp,hum)local tw=os.clock()+(tonumber(_G.SXE_PreGrabStillMax)or 0.15)local still,lp=0,hrp.Position while os.clock()<tw do vZero(hrp)RunService.Heartbeat:Wait()if LP.Character~=char or hrp.Parent~=char then return false end if _stealingNow()then break end local p=hrp.Position still=(p-lp).Magnitude<0.05 and still+1 or 0 lp=p if still>=2 then break end end
local pos=hrp.Position local need=hum.HipHeight+hrp.Size.Y*0.5 local old=workspace:FindFirstChild("AePickupPlatform")local rp=RaycastParams.new()rp.FilterType=Enum.RaycastFilterType.Exclude rp.RespectCanCollide=true rp.FilterDescendantsInstances=old and{char,old}or{char}
local g=workspace:Raycast(pos,Vector3.new(0,-60,0),rp)local grounded=g~=nil and(pos.Y-g.Position.Y)<=need+1.5 local plat=nil
do local feetY=pos.Y-need local placed=false local function onIt(p)if not(p and p:IsA("BasePart"))then return false end local q=p.CFrame:PointToObjectSpace(pos)local up=q.Y-p.Size.Y*0.5 return math.abs(q.X)<=p.Size.X*0.5+1 and math.abs(q.Z)<=p.Size.Z*0.5+1 and up>=-0.5 and up<=need+2 end if old and(old:GetAttribute("SXE_Under")or onIt(old))then plat=old elseif not grounded or _G.SXE_GroundGrabPlat~=false then plat=(old and old:IsA("BasePart"))and old or nil if not plat then if old then old:Destroy()end plat=Instance.new("Part")plat.Name="AePickupPlatform"plat.Anchored=true plat.CanCollide=true plat.CanTouch=false plat.CanQuery=false plat.CastShadow=false plat.Transparency=1 plat.Size=Vector3.new(8,1,8)end plat.CFrame=CFrame.new(pos.X,feetY-plat.Size.Y*0.5,pos.Z)plat.Parent=workspace placed=true elseif old then old:Destroy()end if plat and(placed or onIt(plat))then pcall(function()hrp.CFrame=CFrame.new(pos.X,plat.Position.Y+plat.Size.Y*0.5+need,pos.Z)*(hrp.CFrame-hrp.CFrame.Position)end)vZero(hrp)if _G.SXE_Mark then _G.SXE_Mark("grab platform under feet (kept), vel 0")end end end
_GH._toolsAway(char)_GH._unseat(char,hrp,hum)for _=1,2 do if _stealingNow()then break end vZero(hrp)RunService.Heartbeat:Wait()if LP.Character~=char then if plat then plat:Destroy()end return false end end
local function _stillForGrab()local sw=tonumber(_G.SXE_PreGrabStill)or math.clamp(_GH._pingS()*0.25,0.02,0.06)local tS=os.clock()while os.clock()-tS<sw and not _stealingNow()and LP.Character==char and hrp.Parent==char do vZero(hrp)pcall(function()hum:Move(Vector3.zero,false)end)RunService.Heartbeat:Wait()end return math.floor((os.clock()-tS)*1000+0.5)end local _stMs=0 if not _stealingNow()then local _es=_GH.__earlySettle _GH.__earlySettle=nil if _G.SXE_GrabSettle~=false and not(_G.SXE_GrabSettleTwice~=true and type(_es)=="number"and os.clock()-_es<0.5)then pcall(_GH._settleDown,hrp,hum)end pcall(_GH._fullStop,hrp,hum)_stMs=_stillForGrab()end if _G.SXE_GrabPushDown~=false then local _pOk,_pErr=pcall(function()local need=(hum.HipHeight or 2)+hrp.Size.Y*0.5 local rp=RaycastParams.new()rp.FilterType=Enum.RaycastFilterType.Exclude rp.RespectCanCollide=true local ex={char}for _,pl in ipairs(Players:GetPlayers())do if pl.Character then ex[#ex+1]=pl.Character end end rp.FilterDescendantsInstances=ex local hit=workspace:Raycast(hrp.Position,Vector3.new(0,-(need+3),0),rp)local gap=hit and(hrp.Position.Y-hit.Position.Y-need)or 0.4 local pd=tonumber(_G.SXE_GrabPushDist)or 0.2 local dn=math.clamp(math.max(gap,0)+pd,0,pd+0.2)if dn>0.02 then hrp.CFrame=hrp.CFrame-Vector3.new(0,dn,0)end local v=hrp.AssemblyLinearVelocity hrp.AssemblyLinearVelocity=Vector3.new(0,-(tonumber(_G.SXE_GrabPushVel)or 5),0)if _G.SXE_Mark then _G.SXE_Mark(("grab push down %.2f studs"):format(dn))end end)if not _pOk then pcall(function()hrp.CFrame=hrp.CFrame-Vector3.new(0,tonumber(_G.SXE_GrabPushDist)or 0.2,0)hrp.AssemblyLinearVelocity=Vector3.new(0,-(tonumber(_G.SXE_GrabPushVel)or 5),0)end)if _G.SXE_Mark then _G.SXE_Mark("grab push down fallback (error: "..tostring(_pErr)..")")end end end _G.__SXE_ArrAt=tick() if _G.SXE_Mark then _G.SXE_Mark(("at brainrot, speed 0 for %d ms, grab hold start"):format(_stMs))end 
local spot=hrp.Position local got,back=false,0 _G.__SXE_AbortHold=nil local t0=os.clock()local lim=tonumber(_G.SXE_GrabWaitMax)or 6 local fixN,lastFix=0,0 local goneAt,chkAt=nil,0 _G.__SXE_Holding=true
local _driftN,_keysMk,_userMoved=0,false,false local _ctl,_lockOn=nil,false local _lockS=tonumber(_G.SXE_GrabMoveLock)or 1.5 if _G.SXE_GrabMoveLock~=false then pcall(function()local ps=LP:FindFirstChild("PlayerScripts")local pm=ps and ps:FindFirstChild("PlayerModule")if pm then _ctl=require(pm):GetControls()end end)if _ctl then local okD=pcall(function()_ctl:Disable()end)if okD then _lockOn=true local _lc=_ctl task.delay(_lockS+0.3,function()pcall(function()_lc:Enable()end)end)if _G.SXE_Mark then _G.SXE_Mark(("grab: move keys locked until STOLEN (max %.1fs)"):format(_lockS))end end end end while LP.Character==char and hrp.Parent==char and hum.Health>0 do if _lockOn and(_stealingNow()or os.clock()-t0>=_lockS or _G.__SXE_AbortHold or _GH._ragdolled())then _lockOn=false pcall(function()_ctl:Enable()end)if _G.SXE_Mark then _G.SXE_Mark(_stealingNow()and"grab: move keys unlocked (STOLEN)"or("grab: move keys unlocked after %.1fs"):format(os.clock()-t0))end end if _stealingNow()then got=true break end if _G.__SXE_AbortHold then if _G.SXE_Mark then _G.SXE_Mark(("grab stopped: hold aborted (%s) %.1fs in"):format(tostring(_G.__SXE_AbortHold),os.clock()-t0))end break end if _GH._ragdolled()then if _G.SXE_Mark then _G.SXE_Mark(("grab stopped: you got ragdolled %.1fs in"):format(os.clock()-t0))end break end if os.clock()-t0>lim then break end RunService.Heartbeat:Wait()
if _G.SXE_StopOnMove~=false and not _userMoved and not _lockOn and not _stealingNow()and _GH._userMoving()then _userMoved=true _G.__SXE_NoRedo="player moved" if _G.SXE_Mark then _G.SXE_Mark(("grab: you pressed a move key (%.1fs in): not pulling you back, grab keeps going while you stay close"):format(os.clock()-t0))end end if _userMoved and not _stealingNow()and(hrp.Position-spot).Magnitude>(tonumber(_G.SXE_MoveAwayStop)or 14)then if _G.SXE_Mark then _G.SXE_Mark("grab: you walked away, stopping the grab")end break end if _G.SXE_HoldNoDrift~=false and not _userMoved and hum.MoveDirection.Magnitude<0.05 and not _stealingNow()and hrp.Parent==char and not hrp.Anchored then local dv=hrp.Position-spot local fl=Vector3.new(dv.X,0,dv.Z).Magnitude local v=hrp.AssemblyLinearVelocity if fl<6 then if fl>(tonumber(_G.SXE_HoldDriftMax)or 0.3)then local bk=Vector3.new(-dv.X,0,-dv.Z).Unit*math.min(tonumber(_G.SXE_HoldDriftBack)or 16,fl*8)hrp.AssemblyLinearVelocity=Vector3.new(bk.X,math.min(v.Y,0),bk.Z)_driftN+=1 if _driftN==1 and _G.SXE_Mark then _G.SXE_Mark(("grab: drifting %.1f studs during hold, holding in place"):format(fl))end else hrp.AssemblyLinearVelocity=Vector3.new(0,math.min(v.Y,0),0)end hrp.AssemblyAngularVelocity=Vector3.zero end end
if os.clock()-chkAt>0.5 then chkAt=os.clock()local tfG=_G.SXE_TargetPrompt local okG,prG=pcall(function()return tfG and tfG()end)if okG and prG then goneAt=nil else goneAt=goneAt or os.clock()if os.clock()-goneAt>3 then if _G.SXE_Mark then _G.SXE_Mark("grab stopped: brainrot gone from podium")end _G.__SXE_NoRedo="brainrot gone" break end end end
if not _userMoved and not _stealingNow()and fixN<(tonumber(_G.SXE_GrabFixMax)or 2)and os.clock()-t0>(tonumber(_G.SXE_GrabFixAfter)or 0.2)and os.clock()-lastFix>0.6 then local tf=_G.SXE_TargetPrompt local okp,pr=pcall(function()return tf and tf()end)local pa=okp and typeof(pr)=="Instance"and pr.Parent or nil local pp=pa and(pa:IsA("Attachment")and pa.WorldPosition or pa:IsA("BasePart")and pa.Position)or nil if pp then local dv=pp-hrp.Position local up=dv.Y local flat=Vector3.new(dv.X,0,dv.Z).Magnitude local underOk=up>1.5 and flat<=(tonumber(_G.SXE_UnderGrabFlat)or 9)and up<=(tonumber(_G.SXE_UnderGrabUp)or 22) if dv.Magnitude>(tonumber(_G.SXE_GrabFixDist)or 9.5)and not underOk then fixN+=1 lastFix=os.clock()local d0=dv.Magnitude local dir=Vector3.new(-dv.X,0,-dv.Z)if dir.Magnitude<0.1 then dir=Vector3.new(1,0,0)end dir=dir.Unit local nd=hum.HipHeight+hrp.Size.Y*0.5 local tg=pp+dir*2.5 local rq=RaycastParams.new()rq.FilterType=Enum.RaycastFilterType.Exclude rq.RespectCanCollide=true rq.FilterDescendantsInstances=plat and{char,plat}or{char} local hit=workspace:Raycast(tg+Vector3.new(0,0.5,0),Vector3.new(0,-30,0),rq) tg=Vector3.new(tg.X,hit and(hit.Position.Y+nd)or math.min(pp.Y,spot.Y),tg.Z) do local _okF,_aF,_wF=pcall(_GH._gtbRecover,char,hrp,hum,tg,"grab fix")if _okF and _wF=="lagback"then _G.__SXE_NoRedo="lagback" if _G.SXE_Mark then _G.SXE_Mark("grab stopped: lagback while fixing position")end break end end vZero(hrp) if not hit and hrp.Parent==char then if not plat then plat=Instance.new("Part")plat.Name="AePickupPlatform"plat.Anchored=true plat.CanCollide=true plat.CanTouch=false plat.CanQuery=false plat.CastShadow=false plat.Transparency=1 plat.Size=Vector3.new(8,1,8)end plat.CFrame=CFrame.new(hrp.Position.X,hrp.Position.Y-nd-plat.Size.Y*0.5,hrp.Position.Z)plat.Parent=workspace end pcall(_stillForGrab)spot=hrp.Position _G.__SXE_ArrAt=tick() if _G.SXE_Mark then _G.SXE_Mark(("grab fix %d: brainrot was %.1f studs away (%.1f up, %.1f flat), moved next to it -> %.1f studs%s"):format(fixN,d0,up,flat,(pp-hrp.Position).Magnitude,hit and""or", on platform"))end end end end 
if not _userMoved and not _stealingNow()and(hrp.Position-spot).Magnitude>(tonumber(_G.SXE_GrabBackDist)or 7)then if back>=(tonumber(_G.SXE_GrabBackMax)or 2)then if _G.SXE_Mark then _G.SXE_Mark(("grab: pulled back again (%.0f studs), out of tries"):format((hrp.Position-spot).Magnitude))end break end back+=1 if _G.SXE_Mark then _G.SXE_Mark(("grab: lag back %.0f studs, sliding back to brainrot (try %d)"):format((hrp.Position-spot).Magnitude,back))end task.wait(math.clamp(_GH._pingS()*0.5,0.03,0.15))local _okB,_okS,_whyB=pcall(_GH._gtbRecover,char,hrp,hum,spot,"grab back")if _okB and _okS and _whyB~="lagback"and hrp.Parent==char then spot=hrp.Position end vZero(hrp)if _whyB~="inreach"then _G.__SXE_ArrAt=tick()end if _whyB=="lagback"then _G.__SXE_NoRedo="lagback" if _G.SXE_Mark then _G.SXE_Mark("grab stopped: lagback while going back to brainrot")end break end end
local d=hrp.Position-spot if Vector3.new(d.X,0,d.Z).Magnitude>60 then break end end
_G.__SXE_Holding=nil if plat then plat:Destroy()end if hrp.Parent==char then vZero(hrp)end return got end
local function gtbEls(pet,petPos)local char=LP.Character local hrp=char and char:FindFirstChild("HumanoidRootPart")local hum=char and char:FindFirstChildOfClass("Humanoid")if not(hrp and hum)then return false end
do local w=os.clock()+(tonumber(_G.SXE_GtbAnchorWait)or 0.15)while hrp.Anchored and os.clock()<w do if LP.Character~=char then return false end RunService.Heartbeat:Wait()end if hrp.Anchored then pcall(function()hrp.Anchored=false end)end if hrp.Anchored then return false end end do local hipU=hum.HipHeight+hrp.Size.Y*0.5 local rpU=RaycastParams.new()rpU.FilterType=Enum.RaycastFilterType.Exclude rpU.RespectCanCollide=true rpU.FilterDescendantsInstances={char}local hU=workspace:Raycast(hrp.Position+Vector3.new(0,6,0),Vector3.new(0,-12,0),rpU)if hU and hU.Position.Y>hrp.Position.Y-hipU+0.3 then local lift=hU.Position.Y+hipU+0.1-hrp.Position.Y pcall(function()hrp.CFrame=hrp.CFrame+Vector3.new(0,lift,0)end)vZero(hrp)if _G.SXE_Mark then _G.SXE_Mark(("unstuck after clone: lifted %.1f studs onto floor"):format(lift))end end end do local cd=_G.__SXE_CloneDoneAt _GH._afterClone=(cd~=nil and os.clock()-cd<3)if cd and os.clock()-cd<3 and _G.SXE_Mark then _G.SXE_Mark(("gtb start %d ms after clone"):format(math.floor((os.clock()-cd)*1000+0.5)))end _G.__SXE_CloneDoneAt=nil end
_GH._toolsAway(char)_GH._unseat(char,hrp,hum)
if _GH._pendUnderPf then pcall(function()_GH._pendUnderPf:Destroy()end)_GH._pendUnderPf=nil end local plot=_findPlot(pet.plot)local spot=_pickupSpot(plot,pet,petPos,hrp)local hip=hum.HipHeight+hrp.Size.Y*0.5 local target=spot+Vector3.new(0,hip+0.5,0)
if _G.SXE_Mark then _G.SXE_Mark(("gtb target: brainrot at Y %.1f, standing spot Y %.1f"):format(petPos.Y,target.Y))end local _cu=_G.__SXE_ClickFast and os.clock()-_G.__SXE_ClickFast<6 _G.__SXE_ClickFast=nil local _uDone=false if _cu and _G.SXE_ClickUnder~=false and petPos.Y-hrp.Position.Y>(tonumber(_G.SXE_ClickUnderDY)or 6)then local okU,u=pcall(_GH._underSpot,char,hrp,hip,plot,pet,petPos,target)if okU and u then target=u _uDone=true if _G.SXE_Mark then _G.SXE_Mark(("click: brainrot is %.0f studs above you, going under it and grabbing from below"):format(petPos.Y-hrp.Position.Y))end end end if _uDone then elseif petPos.Y>(tonumber(_G.SXE_Floor3Y)or 38)then if _G.SXE_Mark then _G.SXE_Mark("gtb target: above the 2nd floor (3rd floor), keeping its own floor height")end elseif petPos.Y>23.15 then target=Vector3.new(target.X,23.5,target.Z)elseif _G.SXE_Floor2Under~=false and petPos.Y>=8 and hrp.Position.Y<8 then local okU,u=pcall(_GH._underSpot,char,hrp,hip,plot,pet,petPos,target)if okU and u then target=u end end
local prm=RaycastParams.new()prm.FilterType=Enum.RaycastFilterType.Exclude local exr={char}local pfx=workspace:FindFirstChild("AePickupPlatform")if pfx then exr[#exr+1]=pfx end prm.FilterDescendantsInstances=exr prm.RespectCanCollide=true prm.IgnoreWater=true
local function clear(a,b)local d=b-a if d.Magnitude<0.05 then return true end return workspace:Blockcast(CFrame.new(a),Vector3.new(2.2,2,2.2),d,prm)==nil end
local otherFloor=math.abs(target.Y-hrp.Position.Y)>6 local pts if clear(hrp.Position,target)then pts={target} else local flat=Vector3.new(target.X,hrp.Position.Y,target.Z)pts=computeRoute(hrp.Position,flat,nil)or{flat}if#pts==0 then pts={flat}end if(pts[#pts]-flat).Magnitude>0.5 then pts[#pts+1]=flat end pts[#pts+1]=target end
if target.Y-hrp.Position.Y>3 and#pts>0 then local all={hrp.Position}for _,q in ipairs(pts)do all[#all+1]=q end local cum={0}for k=2,#all do local dx,dz=all[k].X-all[k-1].X,all[k].Z-all[k-1].Z cum[k]=cum[k-1]+math.sqrt(dx*dx+dz*dz)end local tot=cum[#all]
if tot>2 then local y0,y1=hrp.Position.Y,target.Y local nd,prevQ,okC={},hrp.Position,true for k=2,#all do local q=all[k]local ny=(k==#all)and y1 or(y0+(y1-y0)*(cum[k]/tot))local nq=Vector3.new(q.X,ny,q.Z)if(nq-prevQ).Magnitude>0.3 then if not clear(prevQ,nq)then okC=false break end nd[#nd+1]=nq prevQ=nq end end if okC and#nd>0 then if(nd[#nd]-target).Magnitude>0.3 then nd[#nd+1]=target end pts=nd end end end
local ok,whyS=false,nil local cfOk=false local _clk=_G.SXE_ClickGtbVel==true and _G.__SXE_ClickGtbAt and os.clock()-_G.__SXE_ClickGtbAt<3 _G.__SXE_ClickGtbAt=nil if _clk and _G.SXE_Mark then _G.SXE_Mark("gtb from Steal Target click: velocity slide")end local _ncl=_G.__SXE_NoCloneGtbAt and os.clock()-_G.__SXE_NoCloneGtbAt<15 and _G.SXE_UnlockedGtbVel==true _G.__SXE_NoCloneGtbAt=nil if _ncl and not _clk and _G.SXE_Mark then _G.SXE_Mark("gtb no clone (unlocked base): velocity slide")end local _noSA=(char:GetAttribute("SpeedAllowance")==nil or _GH._saLeft(char)<(tonumber(_G.SXE_GtbMinSA)or math.max(tonumber(_G.SXE_GtbMinSALow)or 0.05,_GH._pingS()*(tonumber(_G.SXE_GtbSAPingMul)or 0.5)+0.03)))and _G.SXE_GtbNoSAWalk==true and not _stealingNow()if _noSA then if _G.SXE_Mark then _G.SXE_Mark(("gtb: speed allowance gone or about to end (%.2fs left), going to brainrot the safe way instead of CFrame"):format(_GH._saLeft(char)))end local okW,aW,bW=pcall(_GH._gtbRecover,char,hrp,hum,target,"gtb")if okW then ok,whyS=aW,bW else ok,whyS=false,"error"end else if _G.SXE_Mark then _G.SXE_Mark(("gtb: %.2fs speed allowance left (ping %d ms), CFrame"):format(_GH._saLeft(char),math.floor(_GH._pingS()*1000+0.5)))end if _G.SXE_GtbCF~=false and not(_clk and _G.SXE_ClickGtbVel~=false)and not _ncl then local okC,rC=pcall(_GH._gtbCF,char,hrp,pts,target)cfOk=okC and rC==true _GH._cfTried=true end if cfOk then ok,whyS=true,"cframe" elseif _GH._cfTried and _G.SXE_GtbRecover~=false and _GH._saLeft(char)<=_GH._pingS()+0.1 and not _stealingNow()then _GH._cfTried=false local okR,a,b=pcall(_GH._gtbRecover,char,hrp,hum,target,"gtb")if okR then ok,whyS=a,b else ok,whyS=false,"error" end else _GH._cfTried=false local restore=(otherFloor and not clear(hrp.Position,target))and _GH._noclip(char)or nil ok,whyS=_GH._gtbSlide(char,hrp,hum,pts,1.2,nil)if restore then restore()end end end  if not ok and whyS=="lagback"and not _stealingNow()and LP.Character==char then _G.__SXE_NoRedo="lagback" if _G.SXE_Mark then _G.SXE_Mark("gtb stopped: server pulled back (lagback), no more tries")end local pfL=workspace:FindFirstChild("AePickupPlatform")if pfL then pfL:Destroy()end return false end 
if _stealingNow()then return true end if LP.Character~=char or hrp.Parent~=char then return false end
if not ok then local d=target-hrp.Position if(Vector3.new(d.X,0,d.Z).Magnitude>6 or math.abs(d.Y)>4)and _G.SXE_GtbRetry~=true then if _G.SXE_Mark then _G.SXE_Mark("walk to brainrot failed ("..math.floor(d.Magnitude).." studs away), no retry")end local pfN=workspace:FindFirstChild("AePickupPlatform")if pfN then pfN:Destroy()end return false end if Vector3.new(d.X,0,d.Z).Magnitude>6 or math.abs(d.Y)>4 then if _G.SXE_Mark then _G.SXE_Mark("walk to brainrot failed ("..math.floor(d.Magnitude).." studs away), retrying straight")end local rs=_GH._noclip(char)local ok2,whyS2=_GH._gtbSlide(char,hrp,hum,{target},1.2,nil)rs()if not ok2 and whyS2=="lagback"and not _stealingNow()and LP.Character==char then _G.__SXE_NoRedo="lagback" if _G.SXE_Mark then _G.SXE_Mark("gtb stopped: server pulled back (lagback), no more tries")end local pfL=workspace:FindFirstChild("AePickupPlatform")if pfL then pfL:Destroy()end return false end if _stealingNow()then return true end if LP.Character~=char or hrp.Parent~=char then return false end d=target-hrp.Position if not ok2 and(Vector3.new(d.X,0,d.Z).Magnitude>6 or math.abs(d.Y)>4)then if _G.SXE_Mark then _G.SXE_Mark("walk to brainrot failed again ("..math.floor(d.Magnitude).." studs away)")end local pf=workspace:FindFirstChild("AePickupPlatform")if pf then pf:Destroy()end return false end end end
if _G.SXE_SettleEarly~=false and not _stealingNow()and hrp.Parent==char then local y0=hrp.Position.Y pcall(_GH._settleDown,hrp,hum)_GH.__earlySettle=os.clock()if _G.SXE_Mark and y0-hrp.Position.Y>0.2 then _G.SXE_Mark(("gtb done: down %.1f studs before grab"):format(y0-hrp.Position.Y))end end do local pu=_GH._pendUnderPf _GH._pendUnderPf=nil if pu then if LP.Character==char and hrp.Parent==char then local hipP=hum.HipHeight+hrp.Size.Y*0.5 pu.Position=Vector3.new(hrp.Position.X,math.min(pu.Position.Y,hrp.Position.Y-hipP-pu.Size.Y*0.5-0.05),hrp.Position.Z)pu.Parent=workspace if _G.SXE_Mark then _G.SXE_Mark("gtb done: platform under brainrot placed")end else pu:Destroy()end end end do hrp.AssemblyLinearVelocity=Vector3.zero hrp.AssemblyAngularVelocity=Vector3.zero pcall(function()hum:Move(Vector3.zero,false)end)end local ghosted={}local ghost=RunService.Stepped:Connect(function()for _,pl in ipairs(Players:GetPlayers())do local c=pl~=LP and pl.Character if c then for _,p in ipairs(c:GetDescendants())do if p:IsA("BasePart")and p.CanCollide then ghosted[p]=true p.CanCollide=false end end end end end)
local okH,got=pcall(_holdPickup,char,hrp,hum)_G.__SXE_Holding=nil ghost:Disconnect()for p in pairs(ghosted)do if p.Parent then p.CanCollide=true end end return okH and got end
local function goToBrainrotEls(pet,petPos)local okC,got=pcall(gtbEls,pet,petPos)if not okC and _G.SXE_Mark then _G.SXE_Mark("walk to brainrot error: "..tostring(got))end if not(okC and got)and not _stealingNow()then _G.__SXE_NoRedo="gtb failed" if _G.SXE_Mark then _G.SXE_Mark("go to brainrot failed: stopping here; do not teleport back to the base or run another grab")end end return okC and got end local _tpTarget=nil local isTeleporting=false local _tpStartedAt=0 local function _promptOf(pet)if not(pet and pet.plot and pet.slot)then return nil end local plots=workspace:FindFirstChild('Plots')local plot=plots and plots:FindFirstChild(tostring(pet.plot))local pods=plot and plot:FindFirstChild('AnimalPodiums')local podium=pods and pods:FindFirstChild(tostring(pet.slot))local base=podium and podium:FindFirstChild('Base')local sp=base and base:FindFirstChild('Spawn')if not sp then return nil end local att=sp:FindFirstChild('PromptAttachment')for _,list in ipairs({att and att:GetChildren()or{},sp:GetDescendants()})do for _,p in ipairs(list)do if p:IsA('ProximityPrompt')and string.find(tostring(p.ActionText),'Steal',1,true)then return p end end end return nil end local _fbPet=nil _G.SXE_TargetPrompt=function()local p=_promptOf(_tpTarget)if p then return p,_tpTarget end p=_promptOf(_fbPet)if p then return p,_fbPet end _fbPet=nil local L=_G.__SXE_LastTargets if type(L)=='table'then for _,pet in ipairs(L)do p=_promptOf(pet)if p then _fbPet=pet return p,pet end end end return nil end _G.SXE_ArmPet=function(pet)if pet and pet.plot and pet.slot then _tpTarget=pet end if _G.SXE_PaintTargets then pcall(_G.SXE_PaintTargets)end end _G.SXE_GetTarget=function()return _tpTarget end local _lastHeld=nil LP:GetAttributeChangedSignal('Stealing'):Connect(function()if LP:GetAttribute('Stealing')==true then _lastHeld=_tpTarget or _lastHeld _tpTarget=nil return end local pet=_lastHeld _lastHeld=nil if not(pet and pet.plot and pet.slot and pet.index)or _G.ElsAutoRegrab==false then return end task.spawn(function()local function back()local L=(getgenv and getgenv().Lobby)or _G.Lobby local d=type(L)=='table'and L[tostring(pet.plot)]local list=type(d)=='table'and d.AnimalList local ad=type(list)=='table'and(list[tonumber(pet.slot)]or list[tostring(pet.slot)])return type(ad)=='table'and ad.Index==pet.index and(ad.Steal==nil or ad.Steal==false)end local function rag()return(tonumber(LP:GetAttribute('RagdollEndTime'))or 0)>workspace:GetServerTimeNow()end local t0=os.clock()local hit=rag()while not hit and os.clock()-t0<0.3 do RunService.Heartbeat:Wait()if LP:GetAttribute('Stealing')==true then return end hit=rag()end if not hit then return end local ok=false repeat RunService.Heartbeat:Wait()if LP:GetAttribute('Stealing')==true then return end ok=not rag()and back()until ok or os.clock()-t0>6 if not ok or _G.__SXE_TPStarted then return end if _G.SXE_ArmPet then pcall(_G.SXE_ArmPet,pet)end if _G.SXE_GoToPet then pcall(_G.SXE_GoToPet,pet)end end)end)do local function _saHook(c)c:GetAttributeChangedSignal("SpeedAllowance"):Connect(function()if c:GetAttribute("SpeedAllowance")~=nil then _G.__SXE_SAOnAt=os.clock()_G.__SXE_GrappleOkAt=os.clock()else local on=_G.__SXE_SAOnAt if on then local d=os.clock()-on if d>0.6 and d<3 then _G.__SXE_SADurEst=(tonumber(_G.__SXE_SADurEst)or d)*0.7+d*0.3 end end _G.__SXE_SAOnAt=nil end end)end if LP.Character then _saHook(LP.Character)end LP.CharacterAdded:Connect(_saHook)end local function _doVelocityTPImpl(pre)if _G.__SXE_Holding and isTeleporting then _G.__SXE_AbortHold=true if _G.SXE_Mark then _G.SXE_Mark("grab hold stopped for new TP")end _G.__SXE_NoRedo="new TP" local tw=os.clock()+1.5 while isTeleporting and os.clock()<tw do task.wait()end end if isTeleporting and(os.clock()-_tpStartedAt)<30 then return end isTeleporting=true _XB.start()_G.__SXE_TPStarted=true _G.__KXM_HoverS=nil _G.__KXM_FlyWatch=nil _G.__SXE_GrappleNoCloneWait=nil _G.__SXE_GrapplePreNow=nil _G.__KXM_AimAny=nil _G.__SXE_ClimbMarked=nil _G.__SXE_LastHopKind=nil _G.__SXE_GtbCFStuds=nil _G.__SXE_EarlyFly=nil _G.__SXE_HopMissSlow=nil if not _G.SXE_HopGapRaise then _G.SXE_HopGapRaise=function(why)if _G.__SXE_EarlyFly and _G.__SXE_LastHopKind then _G.__SXE_HPHopOffJob=game.JobId if _G.SXE_Mark then _G.SXE_Mark("high-ping hop pulled back: this server flies again at high ping")end end local k=_G.__SXE_LastHopKind if k=="diag"then _G.__SXE_LastHopKind=nil _G.__SXE_DiagOffJob=game.JobId if _G.SXE_Mark then _G.SXE_Mark("diagonal hop pulled back ("..tostring(why).."): this server flies to diagonal bases again")end return end if not k or _G.SXE_HopGapAuto==false then return end _G.__SXE_LastHopKind=nil local key=k=="near"and"__SXE_NearGapAdd"or"__SXE_FrontGapAdd" local base=tonumber(k=="near"and _G.SXE_NearHopWindow or _G.SXE_FrontHopWindow)or(k=="near"and 0.1 or 0.115)local top=math.max(base,tonumber(_G.SXE_HopGapAutoMax)or 0.12)local add=tonumber(_G[key])or 0 local nw=math.min(top,base+add+(tonumber(_G.SXE_HopGapStep)or 0.02))if nw>base+add+0.001 then _G[key]=nw-base if _G.SXE_Mark then _G.SXE_Mark(("%s base jump gap raised to %d ms for this server (%s)"):format(k,math.floor(nw*1000+0.5),why))end end end end if _G.SXE_Mark then _G.SXE_Mark("TP start, KXM "..tostring(_G.KXM_VERSION))end   _tpStartedAt=os.clock()local char=LP.Character local hrp=char and char:FindFirstChild("HumanoidRootPart")local hum=char and char:FindFirstChildOfClass("Humanoid")if not hrp or not hum then isTeleporting=false;_G.__SXE_TPStarted=nil if _G.SXE_Mark then _G.SXE_Mark("TP stopped: no character (respawning?)")end return end do local _v0=hrp.AssemblyLinearVelocity.Magnitude local _rode=hrp:FindFirstChild("FlightHold")or hrp:FindFirstChild("FlightPower")pcall(function()_GH._unseat(char,hrp,hum)end)vZero(hrp)if(_v0>40 or _rode)and _G.SXE_Mark then _G.SXE_Mark(("stopped broom/movement before flying (was %.0f studs/s)"):format(_v0))end end  local allPets if type(pre)=="table"and(pre.plot or pre.name or pre.index)then allPets={pre}elseif type(pre)=="table"and#pre>0 then allPets=pre else allPets=scanAllPets()if#allPets==0 then local _t0=os.clock()while#allPets==0 and(os.clock()-_t0)<2 do task.wait(0.1);allPets=scanAllPets()end end end if#allPets==0 then isTeleporting=false;_G.__SXE_TPStarted=nil local _pr=_G.SXE_PrioOnly==true if _G.SXE_Mark then _G.SXE_Mark("TP stopped: no brainrot to steal"..(_pr and" (priority only is ON, no priority brainrot on this server)"or""))end if _G.SXE_Banner and os.clock()-(_G.__SXE_NoTgtBan or -99)>5 then _G.__SXE_NoTgtBan=os.clock()pcall(_G.SXE_Banner,"NO TARGET",_pr and"no priority brainrot on this server"or"no brainrot found","orange",3)end return end local pet=allPets[1]_tpTarget=pet pcall(_ensurePetPos,pet)local petPos=pet.position or pet.plotHint if not petPos then local _t0=os.clock()repeat RunService.Heartbeat:Wait()pcall(_ensurePetPos,pet)petPos=pet.position or pet.plotHint until petPos or(os.clock()-_t0)>2 end local petName=pet.name if not petPos then isTeleporting=false;_G.__SXE_TPStarted=nil if _G.SXE_Mark then _G.SXE_Mark("TP stopped: brainrot position not found (base not loaded yet?)")end return end _G.__SXE_TPReal=pet task.defer(function()pcall(function()if LP.Character~=char then return end local p=hrp.Position local d,f=pickStraightDest(p,petPos,petName)if d then _XB.pre(p,d,f)end end)end)pcall(function()if not _G.SXE_Mark then return end local pr=_G.SXE_TargetPrompt and _G.SXE_TargetPrompt()local s="target check: prompt "..(pr and(pr.Enabled and"on"or"OFF")or"not found")local bn,bd,bs=nil,1e9,false for _,pl in ipairs(game:GetService("Players"):GetPlayers())do if pl~=LP then local c=pl.Character local r=c and c:FindFirstChild("HumanoidRootPart")if r and petPos then local d=(r.Position-petPos).Magnitude if d<bd then bn,bd=pl,d end end if pl:GetAttribute("Stealing")==true and r and petPos and(r.Position-petPos).Magnitude<60 then bs=true end end end s=s..((bn and bd<40)and(", %s %.0f studs from it"):format(bn.DisplayName,bd)or", nobody within 40 studs")..(bs and", a player near it is STEALING"or"")local ca=_G.__SXE_CharAt s=s..(ca and(", character %.1fs old"):format(os.clock()-ca)or"")_G.SXE_Mark(s)end)_G.__SXE_SAWasOld=nil if char:GetAttribute("SpeedAllowance")~=nil and _G.__SXE_SAOnAt and _G.__SXE_PreGrappleAt and os.clock()-_G.__SXE_PreGrappleAt<5 and _G.SXE_Mark then _G.SXE_Mark(("TP start with the pre-fired grapple: speed allowance %d ms old (used if under %d ms)"):format(math.floor((os.clock()-_G.__SXE_SAOnAt)*1000+0.5),math.floor((tonumber(_G.SXE_SAMaxAge)or 0.7)*1000+0.5)))end if char:GetAttribute("SpeedAllowance")~=nil and _G.SXE_SAFresh~=false and(_G.__KXM_RetryRun or _G.__SXE_SAOnAt)and os.clock()-(_G.__SXE_SAOnAt or-9)>(_G.__KXM_RetryRun and 0.1 or tonumber(_G.SXE_SAMaxAge)or 0.7)then if _G.SXE_Mark then _G.SXE_Mark(("speed allowance is old (%.1fs), waiting for a fresh grapple"):format(os.clock()-(_G.__SXE_SAOnAt or os.clock())))end _G.__SXE_SAWasOld=true local tw=os.clock()+0.9 while char:GetAttribute("SpeedAllowance")~=nil and os.clock()<tw and LP.Character==char do RunService.Heartbeat:Wait()end end _G.__SXE_PwGapAdd=nil if char:GetAttribute("SpeedAllowance")==nil then if _G.__SXE_PrewarmStage=="pulse"then if tonumber(_G.SXE_BroomWaitMax)then local tw=os.clock()+tonumber(_G.SXE_BroomWaitMax)while os.clock()<tw and _G.__SXE_PrewarmStage=="pulse"do RunService.Heartbeat:Wait()end else _G.__SXE_PrewarmStage="done" if _G.SXE_PrewarmGap~=false then _G.__SXE_PwGapAdd=tonumber(_G.SXE_PrewarmGapAdd)or 0.045 end if _G.SXE_Mark then _G.SXE_Mark("broom pre-warm was still running: cancelled it, not waiting"..(_G.__SXE_PwGapAdd and(", hop jumps %d ms further apart this TP (hops right after a cancelled pre-warm got pulled back 6 of 21 times)"):format(math.floor(_G.__SXE_PwGapAdd*1000+0.5))or""))end if _G.SXE_PrewarmSettle~=false then local _t0=os.clock()local function _rid()return hrp:FindFirstChild("FlightHold")or hrp:FindFirstChild("FlightPower")or hum.PlatformStand end while not _rid()and os.clock()-_t0<(tonumber(_G.SXE_PrewarmMountWait)or 0.2)and LP.Character==char do RunService.Heartbeat:Wait()end if _rid()and LP.Character==char then local _t1=os.clock()pcall(function()_GH._unseat(char,hrp,hum)end)pcall(vZero,hrp)while _rid()and os.clock()-_t1<0.2 and LP.Character==char do RunService.Heartbeat:Wait()end if _G.SXE_Mark then _G.SXE_Mark(("broom pre-warm: its late broom mount came %d ms after the cancel, taken off again before the grapple (%d ms)"):format(math.floor((_t1-_t0)*1000+0.5),math.floor((os.clock()-_t1)*1000+0.5)))end end end end end  if _G.SXE_BroomFirst~=false and not _G.__KXM_RetryRun and _G.__KXM_BroomDone~=char and not(hrp:FindFirstChild("FlightHold")or hrp:FindFirstChild("FlightPower"))then pcall(function()local bp=LP:FindFirstChild("Backpack")local bee for _,n in ipairs(_G.SXE_CarpetNames or{"Witch's Broom"})do if char:FindFirstChild(n)then return end bee=bee or(bp and bp:FindFirstChild(n))end if not bee then return end local tb=os.clock()pcall(function()hum:EquipTool(bee)end)local la=-1 while os.clock()-tb<(tonumber(_G.SXE_BroomFirstMax)or 0.25)and LP.Character==char do if bee.Parent==char and os.clock()-la>0.1 then la=os.clock()pcall(function()bee:Activate()end)end if hum.PlatformStand or hrp:FindFirstChild("FlightHold")or hrp:FindFirstChild("FlightPower")then break end RunService.Heartbeat:Wait()end local on=hum.PlatformStand or hrp:FindFirstChild("FlightHold")~=nil or hrp:FindFirstChild("FlightPower")~=nil if _G.SXE_Mark then _G.SXE_Mark(("broom was in the backpack: %s it first (%d ms) before the grapple"):format(on and"mounted"or"equipped",math.floor((os.clock()-tb)*1000+0.5)))end pcall(function()_GH._unseat(char,hrp,hum)end)vZero(hrp)end)end do local ca=_G.__SXE_CharAt local need=tonumber(_G.SXE_MinCharAge)or 1.3 local _yh=nil if not tonumber(_G.SXE_MinCharAge)then ca=nil end if ca and _G.SXE_YoungHopSkip~=false and typeof(petPos)=="Vector3"then local _h=hrp.Position local _dx,_dz=math.abs(petPos.X-_h.X),math.abs(petPos.Z-_h.Z)local _fl=math.sqrt(_dx*_dx+_dz*_dz)if _dx<=70 and _fl<=(tonumber(_G.SXE_YoungHopDist)or 110)and petPos.Y<=8.9 then _yh="near base" elseif _dz<=35 and _dx>=70 and _fl<=200 then _yh="front base" end end if _yh and os.clock()-ca<need and _G.SXE_Mark then _G.SXE_Mark(("character only %.2fs old, no wait: %s uses CFrame hops (young-character pull-backs were flights)"):format(os.clock()-ca,_yh))end if ca and _G.SXE_MinCharAge~=false and not _yh then local _pg=0.1 pcall(function()local v=LP:GetNetworkPing()if type(v)=="number"then _pg=v end end)local _cr=0 if _G.SXE_CharAgePing~=false then _cr=math.clamp(_pg*0.5+math.max(0,_pg-0.02),0,tonumber(_G.SXE_CharAgePingMax)or 0.45)end local w=need-(os.clock()-ca)-_cr if w>0.02 then if _G.SXE_Mark then _G.SXE_Mark(("character only %.2fs old: waiting %d ms before the grapple (fresh characters get pulled back; %d ms less for ping %d ms)"):format(os.clock()-ca,math.floor(w*1000+0.5),math.floor(_cr*1000+0.5),math.floor(_pg*1000+0.5)))end local te=os.clock()+w while os.clock()<te and LP.Character==char do RunService.Heartbeat:Wait()end end end end do local sm=_G.__SXE_ServerMovedAt local sw=tonumber(_G.SXE_ServerMoveSettle)or 0.3 _G.__SXE_SettleUntil=nil if sm and sw>0 and os.clock()-sm<sw and _G.SXE_SettleOverlap~=false then local w=sw-(os.clock()-sm)_G.__SXE_SettleUntil=os.clock()+w if _G.SXE_Mark then _G.SXE_Mark(("the game just moved you %.0f studs (spawn): grapple now, flying waits until %d ms are over"):format(tonumber(_G.__SXE_ServerMovedD)or 0,math.floor(w*1000+0.5)))end elseif sm and sw>0 and os.clock()-sm<sw then local w=sw-(os.clock()-sm)if _G.SXE_Mark then _G.SXE_Mark(("the game just moved you %.0f studs (spawn): waiting %d ms before the grapple so the server settles"):format(tonumber(_G.__SXE_ServerMovedD)or 0,math.floor(w*1000+0.5)))end local te=os.clock()+w while os.clock()<te and LP.Character==char do RunService.Heartbeat:Wait()end end end local okSA=false local _fires=math.max(1,tonumber(_G.SXE_GrappleFires)or 3)for _fire=1,_fires do local gDone=false _G.__SXE_GrappleFiredLocal=nil _G.__SXE_GrappleLastHit=nil task.spawn(function()pcall(_G.SXE_GrappleUse,_fire>1)gDone=true end)do local early=false local unFloor=0.05 while LP.Character==char and not(gDone and not _G.__SXE_GrappleFiredLocal)do local ua=_G.__SXE_UnanchoredAt if not hrp.Anchored and(not ua or os.clock()-ua>=unFloor)then if char:GetAttribute("SpeedAllowance")~=nil then break end if _G.__SXE_GrappleFiredLocal then early=true break end end RunService.Heartbeat:Wait()end okSA=char:GetAttribute("SpeedAllowance")~=nil or early if early and char:GetAttribute("SpeedAllowance")==nil and _G.SXE_WaitSA~=false then local _w0=os.clock()local _wm=tonumber(_G.SXE_WaitSAMax)or(_fire>1 and math.clamp(_ping()*2+0.25,0.3,0.6))or(tonumber(_G.SXE_WaitSARetry)and((_G.__SXE_TryN or 0)>0 or _G.__SXE_SAWasOld)and tonumber(_G.SXE_WaitSARetry))or math.clamp(_ping()*2+0.2,0.25,1.0)local _ff=_fire==1 and not _G.__KXM_RetryRun and _XB.strict()==0 and _G.SXE_FlyOnFire~=false and _ping()>=(tonumber(_G.SXE_FlyOnFirePing)or 0.17)if _ff then _wm=math.min(_wm,_ping()*0.5+(tonumber(_G.SXE_FlyOnFireAdd)or 0.06))end while char:GetAttribute("SpeedAllowance")==nil and os.clock()-_w0<_wm and LP.Character==char do RunService.Heartbeat:Wait()end okSA=char:GetAttribute("SpeedAllowance")~=nil if not okSA and _ff and LP.Character==char then okSA=true _G.__SXE_EarlyFly=true _G.__KXM_FlyT0=os.clock() if _G.SXE_Mark then _G.SXE_Mark(("high ping: flying %d ms after grapple fire, before speed allowance shows here (the server has it already)"):format(math.floor((os.clock()-_w0)*1000+0.5)))end end if _G.SXE_Mark then _G.SXE_Mark(("speed allowance %s after %d ms wait (grapple fire %d)"):format(okSA and"came"or"NOT came",math.floor((os.clock()-_w0)*1000+0.5),_fire))end end end if okSA or LP.Character~=char then break end do local h=_G.__SXE_GrappleLastHit if typeof(h)=="Vector3"then local L=_G.__SXE_GrappleBad if type(L)~="table"then L={}_G.__SXE_GrappleBad=L end L[#L+1]={p=h,t=os.clock()}if _G.SXE_Mark then _G.SXE_Mark(("grapple spot %.0f,%.0f,%.0f gave no speed allowance: next fires aim at least 20 studs away from it"):format(h.X,h.Y,h.Z))end end end if _fire<_fires and _G.SXE_Mark then _G.SXE_Mark(("grapple fire %d got no speed allowance, firing a new one"):format(_fire))end if _fire<_fires then task.wait(tonumber(_G.SXE_GrappleRefireWait)or 0.8)end end if not okSA then _G.__SXE_TPRetries=(_G.__SXE_TPRetries or 0)+1 _G.__SXE_RetryWait=tonumber(_G.SXE_GrappleFailWait)or 3 if _G.SXE_Mark then _G.SXE_Mark("TP retry ".._G.__SXE_TPRetries..": grapple got no speed allowance")end _G.__SXE_TPRetry=true isTeleporting=false _G.__SXE_TPStarted=nil return end end _G.__SXE_LastTPSide=false _G.__SXE_NoCloneGtbAt=nil if _G.SXE_Mark then pcall(function()local _bi=getClosestBaseIdx(petPos)local _ch=getPlotChannel(pet.plot)local _now=workspace:GetServerTimeNow()local function _lk(k)local v=_ch and channelGet(_ch,k)if type(v)~="number"then return"none"end local l=v-_now if l<=0 then return"open"end return("LOCKED %.0fs"):format(l)end local _fk=petPos.Y>25 and"BlockEndTimeThirdFloor"or(petPos.Y>8.9 and"BlockEndTimeSecondFloor"or"BlockEndTimeFirstFloor")_G.SXE_Mark(("target base %s (floor %s): ground lock %s, target floor lock %s"):format(tostring(_bi),petPos.Y>25 and"3"or(petPos.Y>8.9 and"2"or"1"),_lk("BlockEndTimeFirstFloor"),_lk(_fk)))end)end local _clkNC=pet.__noClone==true pet.__noClone=nil if _clkNC and _G.SXE_Mark then _G.SXE_Mark("Steal Target click: no cloner, flying to the base front and walking in")end if _clkNC or(petPos.Y<=8.9 and _G.SXE_UnlockedNoClone==true and isPlotUnlocked(pet.plot))then if _clkNC and _G.SXE_ClickFastGo~=false then _G.__SXE_ClickFast=os.clock()else _G.__SXE_NoCloneGtbAt=os.clock()end local _to=Vector3.new(petPos.X,FRONT_Y_LOW,petPos.Z)local _faceDir do local idx=getClosestBaseIdx(petPos)local _fc,frontFace=buildFrontCandidate(idx,false,hrp.Position.Z)_faceDir=frontFace if _fc and _G.SXE_UnlockedToPet~=true then _to=_fc end end do local su=_G.__SXE_SettleUntil _G.__SXE_SettleUntil=nil if su and os.clock()<su then if _G.SXE_Mark then _G.SXE_Mark(("spawn settle: grapple done, waiting the last %d ms before flying"):format(math.floor((su-os.clock())*1000+0.5)))end while os.clock()<su and LP.Character==char do RunService.Heartbeat:Wait()end end end _G.__SXE_VelFlying=true local route=computeRoute(hrp.Position,_to,_faceDir)if not route or#route==0 then route={_to}end local _okS,_over=pcall(_G.SXE_AdjStairRoute,hrp,_to)if _okS and _over then _G.SXE_AdjStairHop(hrp,_over)else _XB.far(hrp,_to,_faceDir)end if hrp and hrp.Parent then hrp.AssemblyLinearVelocity=Vector3.zero hrp.AssemblyAngularVelocity=Vector3.zero end
do local _sw=os.clock()+math.clamp(_ping()*2+0.05,0.08,0.25)while os.clock()<_sw and LP.Character==char and hrp.Parent==char do hrp.AssemblyLinearVelocity=Vector3.zero RunService.Heartbeat:Wait()end end
if _G.SXE_UnlockPullCheck~=false and LP.Character==char and hrp.Parent==char then local _ld=(hrp.Position-_to).Magnitude if _ld>15 then _G.SXE_TPPenalty(65)_G.__SXE_TPRetries=(_G.__SXE_TPRetries or 0)+1 if _G.SXE_Mark then _G.SXE_Mark(("TP retry %d: pulled back on way to unlocked base (%d studs off)"):format(_G.__SXE_TPRetries,math.floor(_ld+0.5)))end _G.__SXE_TPRetry=true isTeleporting=false _G.__SXE_TPStarted=nil return end _G.SXE_TPPenalty(-15)end
if LP.Character==char and hrp.Parent==char then _tpTarget=pet _G.__SXE_Swapped=true _G.__SXE_ArrAt=nil   goToBrainrotEls(pet,petPos)end isTeleporting=false return end  do local su=_G.__SXE_SettleUntil _G.__SXE_SettleUntil=nil if su and os.clock()<su then if _G.SXE_Mark then _G.SXE_Mark(("spawn settle: grapple done, waiting the last %d ms before flying"):format(math.floor((su-os.clock())*1000+0.5)))end while os.clock()<su and LP.Character==char do RunService.Heartbeat:Wait()end end end _XB.body(char,hrp)if _G.SXE_Mark then _G.SXE_Mark("speed ok, flying to base")end local destPos,facingDir,_isSide=pickStraightDest(hrp.Position,petPos,petName)local _okS,_over=pcall(_G.SXE_AdjStairRoute,hrp,destPos,facingDir,cloneDestCandidates(hrp.Position,petPos,petName))_over=_okS and _over or nil if _over then destPos,facingDir=_over[2],_over.face or facingDir end local _slow=_XB.slow()_XB.tp.kind="larga"if _over then _XB.tp.kind,_XB.tp.route="lado",_over if _slow then _over=nil end end _G.__SXE_LastTPSide=_isSide==true _G.__SXE_VelFlying=true local _opp do local _hp=hrp.Position local _fd=Vector3.new(destPos.X-_hp.X,0,destPos.Z-_hp.Z).Magnitude _opp=_XB.tp.kind~="lado"and(_G.SXE_OppHop==true or(_G.SXE_OppHop~=false and(_G.SXE_FarFly==false or math.abs(destPos.Z-_hp.Z)<=(tonumber(_G.SXE_OppStraightDZ)or 30)or(_G.SXE_DiagHop==true and _G.__SXE_DiagOffJob~=game.JobId))))and math.abs(destPos.X-_hp.X)>=(tonumber(_G.SXE_OppHopDX)or 80)and math.abs(destPos.Z-_hp.Z)<=(tonumber(_G.SXE_OppHopDZ)or 140)and _fd>=(tonumber(_G.SXE_OppHopMin)or 80)and _fd<=(tonumber(_G.SXE_OppHopMax)or 175)and typeof(petPos)=="Vector3"and(petPos.Y<=25 or _G.SXE_OppHopFloor3~=false) if _opp then _XB.tp.kind="frente"end _opp=_opp and not _slow end local _route=_opp and computeRoute(hrp.Position,destPos,facingDir)or{destPos}if not _route or#_route==0 then _route={destPos}end if _opp and _isSide and _G.SXE_SideStraight~=false and facingDir then local _fd=Vector3.new(facingDir.X,0,facingDir.Z)if _fd.Magnitude>0.1 then local _ap=destPos-_fd.Unit*(tonumber(_G.SXE_SideStraightDist)or 5)local _prevPt=#_route>=2 and _route[#_route-1]or hrp.Position if(Vector3.new(_prevPt.X-_ap.X,0,_prevPt.Z-_ap.Z)).Magnitude>1 then table.insert(_route,#_route,_ap)end if _G.SXE_Mark then _G.SXE_Mark(("side TP: straight last %d studs"):format(tonumber(_G.SXE_SideStraightDist)or 5))end end end local _stepped={}_G.__SXE_StairLifted=nil if _opp then local startY=hrp.Position.Y local destY=destPos.Y local prev=hrp.Position local totalFlat=0 for _,wp in ipairs(_route)do totalFlat=totalFlat+Vector3.new(wp.X-prev.X,0,wp.Z-prev.Z).Magnitude prev=wp end if totalFlat<0.01 then totalFlat=0.01 end local _late=(destY-startY>6)and _G.SXE_LateClimb~=false local _cd=math.min(totalFlat,tonumber(_G.SXE_ClimbDist)or 80)local _c0=totalFlat-_cd local function _yAt(t)local elev=tonumber(_G.SXE_StairPathH)or 12 local frac=math.clamp(t/totalFlat,0,1)if _late then local base=startY+(destY-startY)*math.clamp((t-_c0)/math.max(_cd,0.01),0,1)return base+elev*0.35*math.sin(math.pi*math.clamp((t-_c0)/math.max(_cd,0.01),0,1))end local peak=math.max(startY,destY)+elev if totalFlat>120 then peak=peak+(tonumber(_G.SXE_StairPathHFar)or 4)end if frac<0.1 then return startY+(peak-startY)*(frac/0.1)elseif frac<0.85 then return peak else return peak+(destY-peak)*((frac-0.85)/0.15)end end prev=hrp.Position local travelled=0 local _ins=(not _late)or _c0<=0.5 for _,wp in ipairs(_route)do local _sg=Vector3.new(wp.X-prev.X,0,wp.Z-prev.Z).Magnitude if not _ins and travelled+_sg>=_c0 then local _f=_sg>0 and(_c0-travelled)/_sg or 0 local _q=prev:Lerp(wp,_f)_stepped[#_stepped+1]=Vector3.new(_q.X,startY,_q.Z)_ins=true end travelled=travelled+_sg _stepped[#_stepped+1]=Vector3.new(wp.X,_yAt(travelled),wp.Z)prev=wp end if#_stepped>0 then _stepped[#_stepped]=destPos end
_G.__SXE_StairLifted=nil
if _G.SXE_StairLift~=false and #_stepped>0 and Vector3.new(destPos.X-hrp.Position.X,0,destPos.Z-hrp.Position.Z).Magnitude<=(tonumber(_G.SXE_LiftMaxDist)or 120) then
	local _sp=hrp.Position
	local _surf=-math.huge
	if _G.SXE_StairFollow~=false then
		pcall(function()
			local _hiY=math.max(_sp.Y,destPos.Y)+(tonumber(_G.SXE_StairMaxRise) or 24)
			local _rp=RaycastParams.new()
			_rp.FilterType=Enum.RaycastFilterType.Exclude
			_rp.RespectCanCollide=true
			_rp.IgnoreWater=true
			local _ex={}
			for _,pl in ipairs(game:GetService("Players"):GetPlayers()) do if pl.Character then _ex[#_ex+1]=pl.Character end end
			for _,nm in ipairs({"AePickupPlatform","AeHubLandPlatform","AeAntiVoid"}) do local o=workspace:FindFirstChild(nm) if o then _ex[#_ex+1]=o end end
			_rp.FilterDescendantsInstances=_ex
			local _pp={_sp}
			for _k=1,#_stepped-1 do _pp[#_pp+1]=_stepped[_k] end
			_pp[#_pp+1]=destPos
			local _sl=math.max(1.5,tonumber(_G.SXE_StairSample) or 3)
			local _sd=math.clamp(tonumber(_G.SXE_StairWidth) or 6,0,12)
			local _rays=0
			for _k=2,#_pp do
				local a,b=_pp[_k-1],_pp[_k]
				local dx,dz=b.X-a.X,b.Z-a.Z
				local len=math.sqrt(dx*dx+dz*dz)
				local n=math.max(1,math.ceil(len/_sl))
				local ux,uz=0,1
				if len>0.01 then ux,uz=dx/len,dz/len end
				for j=0,n do
					local x,z=a.X+dx*(j/n),a.Z+dz*(j/n)
					for _,off in ipairs({0,_sd,-_sd}) do
						local r=(not _G.SXE_InPlot(x-uz*off,z+ux*off))and workspace:Raycast(Vector3.new(x-uz*off,_hiY,z+ux*off),Vector3.new(0,-(_hiY+80),0),_rp)or nil
						_rays+=1
						if r and r.Position.Y>_surf then _surf=r.Position.Y end
					end
				end
			end
			for _,_c in ipairs({_sp,destPos}) do
				for _ang=0,315,45 do
					local _ca,_sa=math.cos(math.rad(_ang)),math.sin(math.rad(_ang))
					for _,_rad in ipairs({5,10,16}) do
						local r=(not _G.SXE_InPlot(_c.X+_ca*_rad,_c.Z+_sa*_rad))and workspace:Raycast(Vector3.new(_c.X+_ca*_rad,_hiY,_c.Z+_sa*_rad),Vector3.new(0,-(_hiY+80),0),_rp)or nil
						_rays+=1
						if r and r.Position.Y>_surf then _surf=r.Position.Y end
					end
				end
			end
			_G.__SXE_StairRays=_rays
		end)
	end
	local _cy=math.max(math.max(_sp.Y,destPos.Y,tonumber(_G.SXE_StairTopY) or 0,_surf)+(tonumber(_G.SXE_StairClear) or 4),tonumber(_G.SXE_CruiseMin) or 0)
	local _L=_G.SXE_BuildLift(_sp,_stepped,destPos,_cy,facingDir)
	_stepped=_L
	_G.__SXE_StairLifted=true
	if _G.SXE_Mark then _G.SXE_Mark(("stairfix: flying at height %.0f (highest thing on the path %.1f from %d rays, start %.0f, base %.0f), dropping onto the base at the end"):format(_cy,_surf>-1e8 and _surf or -999,_G.__SXE_StairRays or 0,_sp.Y,destPos.Y)) end
end if _late and _G.SXE_Mark then _G.SXE_Mark(("2nd floor: flying low, climbing in the last %d studs"):format(math.floor(_cd+0.5)))end end local _cfMode=_over~=nil
local _hopped=false do local _hp=hrp.Position local _fd=Vector3.new(destPos.X-_hp.X,0,destPos.Z-_hp.Z).Magnitude local _same=not _opp and _G.SXE_SameSideHop~=false and math.abs(destPos.X-_hp.X)<=(tonumber(_G.SXE_SameSideDX)or 50)and _fd>=(tonumber(_G.SXE_SameSideMin)or 20)and _fd<=(tonumber(_G.SXE_SameSideMax)or(_G.SXE_FarFly~=false and 100 or 250))if _G.SXE_FarFly~=false and not _opp and not _same and _fd>100 and _G.SXE_Mark then _G.SXE_Mark(("far base %.0f studs: Andrey flight"):format(_fd))end if _over then
	_G.SXE_AdjStairHop(hrp,_over)
	local v0,vw=os.clock(),math.min(math.clamp(_ping()*2+0.1,0.14,0.22),tonumber(Config.TpSettings.CloneDelayVal)or 0.25)
	_hopped=LP.Character==char and hrp.Parent==char and(hrp.Position-destPos).Magnitude<4
	_G.__SXE_HopVerifyS=0 _G.__SXE_HopEndS=0
	while _hopped and os.clock()-v0<vw do
		RunService.Heartbeat:Wait()
		if LP.Character~=char or hrp.Parent~=char then _hopped=false break end
		vZero(hrp)_G.__SXE_HopVerifyS=os.clock()-v0
		if(hrp.Position-destPos).Magnitude>8 then _hopped=false _G.__SXE_HopMissSlow=true end
	end
	if _G.SXE_Mark then _G.SXE_Mark("adjacent base: 2 CFrame hops, "..(_hopped and"ok"or"pulled back"))end
elseif _G.SXE_HopTP~=false and _G.__SXE_HopOffJob~=game.JobId and(char:GetAttribute("SpeedAllowance")~=nil or(_G.__SXE_EarlyFly==true and _G.SXE_HighPingHop~=false and _G.__SXE_HPHopOffJob~=game.JobId))and _opp and(_opp or _same or((destPos.Y<=8.9 or _G.SXE_HopUpper==true)and _fd<=(tonumber(_G.SXE_HopDist)or 100)))and _hp.Y<=12 and#_stepped>0 and(_opp or not _G.__SXE_StairLifted)then local _pts={_hp}for _,q in ipairs(_stepped)do _pts[#_pts+1]=q end local _tot=0 for k=2,#_pts do _tot=_tot+(_pts[k]-_pts[k-1]).Magnitude end local function _at(fr)if _G.SXE_HopAlongRoute~=true and not _G.__SXE_StairLifted then return _hp:Lerp(destPos,fr)end local want,acc=_tot*fr,0 for k=2,#_pts do local seg=(_pts[k]-_pts[k-1]).Magnitude if acc+seg>=want then return _pts[k-1]:Lerp(_pts[k],seg>0 and(want-acc)/seg or 0)end acc=acc+seg end return destPos end _cfMode=true local _nJ=(tonumber(_G.SXE_HopSplit)and _tot>tonumber(_G.SXE_HopSplit))and 3 or 2 local _rot=hrp.CFrame-hrp.Position do local _lk=facingDir and Vector3.new(facingDir.X,0,facingDir.Z)if _G.SXE_HopFace~=false and _lk and _lk.Magnitude>0.1 then _rot=CFrame.lookAt(Vector3.zero,_lk.Unit)end end hrp.Anchored=false local _pgH=0.1 pcall(function()_pgH=LP:GetNetworkPing()end)local _hw=tonumber(_G.SXE_HopMidHold)or math.clamp(_pgH*0.7+0.03,0.07,0.22)local _fw=tonumber(_G.SXE_HopEndHold)or math.clamp(_pgH*0.4+0.02,0.04,0.12)local _held=0 local function _holdAt(pos,w)local h0=os.clock()repeat hrp.CFrame=CFrame.new(pos)*_rot vZero(hrp)RunService.Heartbeat:Wait()until os.clock()-h0>=w or LP.Character~=char or hrp.Parent~=char return os.clock()-h0 end local function _split(nOld)local L=(destPos-_hp).Magnitude local W=tonumber(_G.__SXE_HopWNow)or tonumber(_G.SXE_HopWindow)or 0.11 local cap=tonumber(_G.SXE_HopWindowStuds)or 46 local mx=tonumber(_G.SXE_HopWindowMaxJump)or 45 local mg=tonumber(_G.SXE_HopWindowMargin)or(_G.__SXE_HopWNow and 0)or math.clamp(_pgH*0.1,0.005,0.03)local bN,bK,bG,bT=nOld,0,_hw,nil if _G.SXE_HopWindowPlan~=false and L>0 then for n=2,12 do local s=L/n if s<=mx then local k=math.floor(cap/s)if k>=1 then local g=(k>=n)and 0.035 or(W/k+mg)local t=(n-1)*g if not bT or t<bT-0.001 then bN,bK,bG,bT=n,k,g,t end end end end end if not bT then bN,bK,bG=nOld,0,_hw end for j=1,bN-1 do if LP.Character~=char or hrp.Parent~=char then break end local _m=_hp:Lerp(destPos,j/bN)local _okM,_qM=pcall(_GH._fixHop,char,_m,destPos-_hp)if _okM and _qM then _m=_qM end _held=_held+_holdAt(_m,bG)end return bN,bG,bK end if _opp then local _oppStraight=math.abs(destPos.Z-_hp.Z)<=(tonumber(_G.SXE_OppStraightDZ)or 30)local _nO=math.max(2,math.floor(tonumber(_oppStraight and _G.SXE_OppHopJumps or _G.SXE_DiagHopJumps)or(_oppStraight and 3 or 4)))_G.__SXE_HopWNow=(_oppStraight and((tonumber(_G.SXE_FrontHopWindow)or 0.115)+(tonumber(_G.__SXE_FrontGapAdd)or 0))or(tonumber(_G.SXE_DiagHopWindow)or 0.115))+(tonumber(_G.__SXE_PwGapAdd)or 0) _G.__SXE_LastHopKind=_oppStraight and"front"or"diag" local _nS,_hsS,_kS=_split(_nO)_G.__SXE_HopWNow=nil _nJ=_nS if _G.SXE_Mark then local _sj=(destPos-_hp).Magnitude/_nS _G.SXE_Mark(("hop TP (%s, floor %d): %d jumps along the straight line, height rises evenly, %.0f studs each, %d ms apart, one server check sees at most %.0f studs"):format(_oppStraight and"opposite base"or"diagonal base",petPos.Y>25 and 3 or(petPos.Y>8.9 and 2 or 1),_nS,_sj,math.floor(_hsS*1000+0.5),(_kS>0 and math.min(_kS,_nS)or 2)*_sj))end elseif _same and _G.SXE_NearHop2~=false and(destPos.Y<=8.9 or _G.SXE_NearHop2Upper==true)and _fd<=(tonumber(_G.SXE_NearHop2Dist)or 100)then _G.__SXE_HopWNow=(tonumber(_G.SXE_NearHopWindow)or 0.115)+(tonumber(_G.__SXE_NearGapAdd)or 0)+(tonumber(_G.__SXE_PwGapAdd)or 0)_G.__SXE_LastHopKind="near" local _nS,_hsS,_kS=_split(math.max(2,math.floor(tonumber(_G.SXE_NearHopJumps)or 3)))_G.__SXE_HopWNow=nil _nJ=_nS if _G.SXE_Mark then local _sj=(destPos-_hp).Magnitude/_nS _G.SXE_Mark(("hop TP (near base): %d jumps along the straight line, %.0f studs each, %d ms apart, one server check sees at most %.0f studs"):format(_nS,_sj,math.floor(_hsS*1000+0.5),(_kS>0 and math.min(_kS,_nS)or 2)*_sj))end elseif _same then local _P={_hp}for _,q in ipairs(_stepped)do if(q-_P[#_P]).Magnitude>0.3 then _P[#_P+1]=q end end local _step=math.max(5,tonumber(_G.SXE_SideHopStep)or 20)local _hs=tonumber(_G.SXE_SideHopHold)or math.clamp(_hw*0.55,0.04,tonumber(_G.SXE_SideHopHoldMax)or 0.05)local _R=tonumber(_G.SXE_SideTurnR)or 6 local _cnt,_turns,_from=0,0,_hp local function _legTo(b,last)local L=(b-_from).Magnitude local n=math.max(1,math.ceil(L/_step))local upto=last and n-1 or n for j=1,upto do if LP.Character~=char or hrp.Parent~=char then return end local q=_from:Lerp(b,j/n)local okF,qF=pcall(_GH._fixHop,char,q,b-_from)if okF and qF then q=qF end _held=_held+_holdAt(q,_hs)_cnt=_cnt+1 end if last then _cnt=_cnt+1 end _from=b end for k=2,#_P-1 do local a,v,c2=_P[k-1],_P[k],_P[k+1]local d1,d2=v-a,c2-v local f1,f2=Vector3.new(d1.X,0,d1.Z),Vector3.new(d2.X,0,d2.Z)if f1.Magnitude>0.5 and f2.Magnitude>0.5 and f1.Unit:Dot(f2.Unit)<(tonumber(_G.SXE_SideTurnDot)or 0.985)then local e=v-d1.Unit*math.min(_R,d1.Magnitude*0.5)local x=v+d2.Unit*math.min(_R,d2.Magnitude*0.5)_legTo(e,false)if LP.Character~=char or hrp.Parent~=char then break end local _oS=_G.SXE_TPSpeed _G.SXE_TPSpeed=tonumber(_G.SXE_SideTurnSpeed)or tonumber(_G.SXE_NearVelSpeed)or _G.SXE_TPSpeed pcall(velMoveThrough,hrp,{v,x})_G.SXE_TPSpeed=_oS vZero(hrp)_from=x _turns=_turns+1 end end if LP.Character==char and hrp.Parent==char then _legTo(destPos,true)end _nJ=_cnt if _G.SXE_Mark then _G.SXE_Mark(("hop TP (same side): %d straight CFrame jumps of up to %d studs, %d turns by velocity"):format(_cnt,_step,_turns))end elseif destPos.Y>8.9 and _G.SXE_HopUpper~=false then local _want,_acc,_mid=_tot*0.5,0,nil for k=2,#_pts do local seg=(_pts[k]-_pts[k-1]).Magnitude if _acc+seg>=_want then _mid=_pts[k-1]:Lerp(_pts[k],seg>0 and(_want-_acc)/seg or 0)break end _acc=_acc+seg end _mid=_mid or _hp:Lerp(destPos,0.5)_mid=Vector3.new(_mid.X,_hp.Y+(destPos.Y-_hp.Y)*(tonumber(_G.SXE_HopUpperMidY)or 0.5),_mid.Z)local _okM,_qM=pcall(_GH._fixHop,char,_mid,destPos-_hp)if _okM and _qM then _mid=_qM end _nJ=2 if LP.Character==char and hrp.Parent==char then _held=_held+_holdAt(_mid,_hw)end if _G.SXE_Mark then _G.SXE_Mark(("hop TP (2nd floor): middle of path (%.0f,%.0f,%.0f), then clone spot"):format(_mid.X,_mid.Y,_mid.Z))end elseif _G.SXE_HopFast3~=false and _pgH<=(tonumber(_G.SXE_GoodPing)or 0.17)and(destPos-_hp).Magnitude>2*math.max(10,tonumber(_G.SXE_HopMaxJump)or 40)and(destPos-_hp).Magnitude<=3*math.max(10,tonumber(_G.SXE_HopMaxJump)or 40)then local _hs=tonumber(_G.SXE_Hop3Hold)or math.max(0.04,_hw*0.55)for j=1,2 do local _m=_hp:Lerp(destPos,j/3)local _okM,_qM=pcall(_GH._fixHop,char,_m,destPos-_hp)if _okM and _qM then _m=_qM end if LP.Character~=char or hrp.Parent~=char then break end _held=_held+_holdAt(_m,_hs)end _nJ=3 if _G.SXE_Mark then _G.SXE_Mark(("hop TP: low ping, 3 fast jumps (%.0f studs each, holds %d ms)"):format((destPos-_hp).Magnitude/3,math.floor(_hs*1000+0.5)))end elseif _G.SXE_HopFast2~=false and _pgH<=(tonumber(_G.SXE_GoodPing)or 0.17)and(destPos-_hp).Magnitude<=2*math.max(10,tonumber(_G.SXE_HopMaxJump)or 40)then local _m=_hp:Lerp(destPos,0.5)local _okM,_qM=pcall(_GH._fixHop,char,_m,destPos-_hp)if _okM and _qM then _m=_qM end _nJ=2 if LP.Character==char and hrp.Parent==char then _held=_held+_holdAt(_m,_hw)end if _G.SXE_Mark then _G.SXE_Mark("hop TP: low ping, 2 jumps (middle of the line, then clone spot)")end elseif _G.SXE_HopFwd10~=false then local _dir=Vector3.new(destPos.X-_hp.X,0,destPos.Z-_hp.Z)local _fdist=math.min(tonumber(_G.SXE_HopFwdDist)or 10,math.max(0,_fd-2))local _list={}if _dir.Magnitude>0.1 and _fdist>0.5 then local _p1=_hp+_dir.Unit*_fdist local _okF,_q1=pcall(_GH._fixHop,char,_p1,_dir)_list[1]=(_okF and _q1)or _p1 end local _from=_list[1]or _hp local _rest=Vector3.new(destPos.X-_from.X,0,destPos.Z-_from.Z).Magnitude local _mx=math.max(10,tonumber(_G.SXE_HopMaxJump)or 40)local _k=math.max(1,math.ceil(_rest/_mx))for j=1,_k-1 do _list[#_list+1]=_from:Lerp(destPos,j/_k)end _nJ=#_list+1 for _,q in ipairs(_list)do if LP.Character~=char or hrp.Parent~=char then break end _held=_held+_holdAt(q,_hw)end if _G.SXE_Mark then _G.SXE_Mark(("hop TP: straight %.0f studs forward first, then clone spot (%d jumps)"):format(_fdist,_nJ))end else for j=1,_nJ-1 do if LP.Character~=char or hrp.Parent~=char then break end _held=_held+_holdAt(_at(j/_nJ),_hw)end end _G.__SXE_HopHeldMs=math.floor(_held*1000+0.5)if LP.Character==char and hrp.Parent==char then local _apS=nil if _isSide and _G.SXE_SideStraight~=false and facingDir and _G.SXE_HopFwd10==false then local _fd2=Vector3.new(facingDir.X,0,facingDir.Z)if _fd2.Magnitude>0.1 then _apS=destPos-_fd2.Unit*(tonumber(_G.SXE_SideStraightDist)or 5)end end _G.__SXE_HopEndS=0 if _apS then _holdAt(_apS,_fw)local _oS=_G.SXE_TPSpeed _G.SXE_TPSpeed=tonumber(_G.SXE_NearVelSpeed)or _G.SXE_TPSpeed pcall(_G.SXE_VelLift,velMoveThrough,hrp,{destPos})_G.SXE_TPSpeed=_oS if _G.SXE_Mark then _G.SXE_Mark("hop TP: side, straight last 5 studs by velocity")end else _G.__SXE_HopEndS=_holdAt(destPos,_fw)end _XB.body(char,hrp)RunService.Heartbeat:Wait()vZero(hrp)_hopped=(hrp.Position-destPos).Magnitude<4 _G.__SXE_HopVerifyS=0 if _hopped and _G.SXE_HopVerify~=false then local _v0=os.clock()local _vw=tonumber(_G.SXE_HopVerifyTime)or math.clamp(_pgH*2+0.1,0.14,0.22)_vw=math.min(_vw,tonumber(Config.TpSettings.CloneDelayVal)or 0.25) while os.clock()-_v0<_vw and LP.Character==char and hrp.Parent==char do RunService.Heartbeat:Wait()vZero(hrp)_G.__SXE_HopVerifyS=os.clock()-_v0 if(hrp.Position-destPos).Magnitude>8 then _hopped=false _G.__SXE_HopMissSlow=true if _G.SXE_Mark then _G.SXE_Mark(("hop TP: pulled back %.0f studs in verify, flying instead"):format((hrp.Position-destPos).Magnitude))end if _G.SXE_HopGapRaise then pcall(_G.SXE_HopGapRaise,"pulled back after the jumps")end break end end end end if _G.SXE_Mark then _G.SXE_Mark(('hop TP: %d CFrame jumps, %d studs, holds %d ms, %s'):format(_nJ or 2,math.floor(_fd+0.5),_G.__SXE_HopHeldMs or 0,_hopped and'ok'or'missed, flying'))end end end 

if not _hopped then
	_G.__SXE_RouteKey=nil
	local _fOk,_fD,_fF
	if _cfMode then _XB.pulled()_fOk,_fD,_fF=_XB.recover(hrp,destPos,facingDir)else _fOk,_fD,_fF=_XB.far(hrp,destPos,facingDir)end
	destPos,facingDir=_fD or destPos,_fF or facingDir
	if not _fOk then
		_G.__SXE_TPRetries=(_G.__SXE_TPRetries or 0)+1
		if _G.SXE_Mark then _G.SXE_Mark(("TP retry %d: could not reach the clone spot, no clone used"):format(_G.__SXE_TPRetries))end
		if LP.Character==char and LP:GetAttribute("Stealing")~=true then _G.__SXE_TPRetry=true end
		isTeleporting=false _G.__SXE_TPStarted=nil return
	end
end
local function _saSeen()return char:GetAttribute("SpeedAllowance")~=nil or(tonumber(_G.__SXE_GrappleOkAt)or-99)>_tpStartedAt-1.4 end do local tw=os.clock()+math.clamp(_ping()*2+0.3,0.4,1.2)while not _saSeen()and os.clock()<tw and LP.Character==char and hrp.Parent==char do vZero(hrp)RunService.Heartbeat:Wait()end end if not _saSeen() then _G.__SXE_TPRetries=(_G.__SXE_TPRetries or 0)+1 _G.SXE_TPPenalty(65)if _G.SXE_Mark then _G.SXE_Mark("TP retry ".._G.__SXE_TPRetries..": no speed allowance at clone spot")end _G.__SXE_TPRetry=true isTeleporting=false _G.__SXE_TPStarted=nil return end local look=Vector3.new(0,0,-1)if facingDir and facingDir.Magnitude>0.1 then look=Vector3.new(facingDir.X,0,facingDir.Z)if look.Magnitude<0.1 then look=Vector3.new(0,0,-1)else look=look.Unit end end destPos=destPos+look*0.45 hrp.Anchored=false local function _faceLook()if look.Magnitude>0.1 and hrp and hrp.Parent then hrp.CFrame=CFrame.new(hrp.Position,hrp.Position+look)end end _GH._pinPos=Vector3.new(destPos.X,hrp.Position.Y,destPos.Z)if _G.SXE_ClonePin~=false and Vector3.new(hrp.Position.X-destPos.X,0,hrp.Position.Z-destPos.Z).Magnitude<12 then hrp.CFrame=CFrame.new(_GH._pinPos)end _faceLook()vZero(hrp)_tpTarget=pet local _stopFall=_antiFall(hrp,destPos)pcall(function()local h=char:FindFirstChildOfClass("Humanoid")local bp=LP:FindFirstChild("Backpack")local q=bp and bp:FindFirstChild("Quantum Cloner")if h and q then h:EquipTool(q)end end)local _cSet=math.max(0,tonumber(Config.TpSettings.CloneDelayVal)or 0.25)

local function _cNeed()
	local n=_ping()+(tonumber(_G.SXE_CloneSureAdd)or 0.19)
	if(tonumber(_G.__KXM_Pulls)or 0)>0 then return math.max(_cSet,_ping()+(tonumber(_G.SXE_CloneSureBack)or _GH._saLeft(char)-_ping()<0.3 and 0.28 or 0.24))end
	return math.max(_cSet,n)
end
local _cT=math.max(0,_cNeed()-(_hopped and(tonumber(_G.__SXE_HopVerifyS)or 0)or 0))
if _G.SXE_Mark then _G.SXE_Mark(("clone delay %.2fs%s (%.2fs left)"):format(_cNeed(),_cNeed()>_cSet and(", you set %.2fs but with ping %d ms a pull-back would show later than that"):format(_cSet,math.floor(_ping()*1000+0.5))or", as set",_cT))end
 pcall(function()hum.AutoRotate=false end)local _noFix=_G.SXE_CloneNoFix==true if _noFix then pcall(_GH._cloneClimb,hrp,look,_cT)end local _CR=math.max(6,tonumber(_G.SXE_CloneMoveRadius)or 6)local _pushed=false local _eqAt=0 local _pinOn,_pinFix,_pinMax,_pinT0=_G.SXE_ClonePin~=false,0,0,os.clock()local _faceBad,_faceMax=os.clock(),0
local function _faceErr()local l=hrp.CFrame.LookVector return math.deg(math.acos(math.clamp(l:Dot(look),-1,1)))end
_faceBad=(_hopped and os.clock()-(tonumber(_G.__SXE_HopVerifyS)or 0))or os.clock()
local function _pinNow()if not _pinOn or not hrp.Parent or hrp.Anchored or LP.Character~=char then return end do local e=_faceErr()if e>1.5 then _faceBad=os.clock()_XB.shaky=_faceBad _faceMax=math.max(_faceMax,e)end end local pp=_GH._pinPos or destPos local cur=hrp.Position local off=Vector3.new(cur.X-pp.X,0,cur.Z-pp.Z).Magnitude

	local c=_G.isCloning and _G.__KXM_ClonePos or nil
	if off>_CR or c and(cur-c).Magnitude<(cur-pp).Magnitude or _G.isCloning and not c and off>1.2 then return end
	if off>_pinMax then _pinMax=off end
	if off>0.3 then _pinFix+=1 end
	if off>4 then _XB.moved=os.clock()end
	if off>0.6 then _XB.shaky=os.clock()end
	hrp.CFrame=CFrame.new(pp,pp+look)
	hrp.AssemblyLinearVelocity=Vector3.zero hrp.AssemblyAngularVelocity=Vector3.zero pcall(function()hum:Move(Vector3.zero,false)end)end local _pinC=nil if _pinOn then pcall(function()_pinC=RunService.PreSimulation:Connect(_pinNow)end)if not _pinC then _pinC=RunService.Stepped:Connect(_pinNow)end end _G.__SXE_PinStop=function()if _G.__SXE_CloneAnch then _G.__SXE_CloneAnch=nil pcall(function()hrp.Anchored=false end)end if not _pinOn and not _pinC then return end _pinOn=false if _pinC then _pinC:Disconnect()_pinC=nil end _G.__SXE_PinStop=nil if _G.SXE_Mark and _G.SXE_ClonePin~=false then _G.SXE_Mark(("clone spot: held still %d ms, sideways drift max %.1f studs, fixed %d times"):format(math.floor((os.clock()-_pinT0)*1000+0.5),_pinMax,_pinFix))end end   for _try=1,4 do local _t0=os.clock()local _away=false repeat RunService.Heartbeat:Wait()if os.clock()-_eqAt>0.12 and not char:FindFirstChild("Quantum Cloner")then _eqAt=os.clock()pcall(function()local bp=LP:FindFirstChild("Backpack")local q=bp and bp:FindFirstChild("Quantum Cloner")if q then hum:EquipTool(q)end end)end _away=LP.Character~=char or not hrp.Parent or(hrp.Position-destPos).Magnitude>_CR or math.abs(hrp.Position.Y-destPos.Y)>(tonumber(_G.SXE_CloneMaxDY)or 4) if not _away then if not hrp.Anchored then if _pinOn then pcall(_pinNow)else hrp.AssemblyLinearVelocity=Vector3.zero hrp.CFrame=CFrame.new(hrp.Position,hrp.Position+look)end end hrp.AssemblyAngularVelocity=Vector3.zero end until _away or os.clock()-math.min(math.max(_t0,_XB.moved or 0),_t0+0.6)>=_cT and(os.clock()-(_XB.shaky or 0)>=0.1 or os.clock()-_t0>=_cT+0.3)if not _away then break end if _stopFall then pcall(_stopFall,true)_stopFall=nil end pcall(warn,("[AE] clone: pushed %.0f studs from the clone spot, try %d"):format(hrp.Parent and(hrp.Position-destPos).Magnitude or -1,_try))if _try==4 or LP.Character~=char or not hrp.Parent then _pushed=true break end local _pinWas=_pinOn _pinOn=false 
_XB.pulled()
if _G.SXE_Mark then _G.SXE_Mark(("pushed %.0f studs from the clone spot %d ms after arriving: flying back"):format((hrp.Position-destPos).Magnitude,math.floor((os.clock()-_t0)*1000+0.5)))end
if _G.SXE_Mark then _G.SXE_Mark("in that line: ".._XB.what(hrp.Position,destPos))end
if not _XB.recover(hrp,destPos,facingDir)then _pushed=true break end
_cT=_cNeed()
if _G.SXE_Mark then _G.SXE_Mark(("recover: back at the clone spot, cloning in %.2fs"):format(_cT))end
hrp.Anchored=false _GH._pinPos=Vector3.new(destPos.X,hrp.Position.Y,destPos.Z)_pinOn=_pinWas _faceLook()vZero(hrp)_stopFall=_antiFall(hrp,destPos)if _noFix then pcall(_GH._cloneClimb,hrp,look,_cT)end pcall(function()local bp=LP:FindFirstChild("Backpack")local q=bp and bp:FindFirstChild("Quantum Cloner")if q then hum:EquipTool(q)end end)end if _pushed and _G.__SXE_PinStop then pcall(_G.__SXE_PinStop)end if not _pushed and LP.Character==char and hrp.Parent==char then
	if _faceErr()>0.1 then hrp.CFrame=CFrame.new(hrp.Position,hrp.Position+look)end
	local o=hrp.Position-(_GH._pinPos or destPos)
	if _G.SXE_Mark then _G.SXE_Mark(("clone facing: %.1f deg off now, %.0f deg max fixed, steady %d ms, %.1f studs off the spot"):format(_faceErr(),_faceMax,math.floor((os.clock()-_faceBad)*1000+0.5),Vector3.new(o.X,0,o.Z).Magnitude))end
end
local _cloneOk=(not _pushed)and doClone(petPos,look)
if _pushed then _G.SXE_TPPenalty(65)_G.__SXE_BadClone={p=destPos,t=os.clock()}elseif _cloneOk then _G.SXE_TPPenalty(-15)_G.__SXE_BadClone=nil end if _G.__SXE_PinStop then pcall(_G.__SXE_PinStop)end if _G.SXE_Mark then _G.__SXE_CloneDoneAt=_cloneOk and os.clock()or nil _G.__SXE_SwapAt=_G.__SXE_CloneDoneAt _G.SXE_Mark(_cloneOk and"clone swap done"or("clone failed: "..tostring(_pushed and"pushed back"or _G.__SXE_CloneWhy)))end pcall(function()hum.AutoRotate=true end)if _stopFall then pcall(_stopFall,false)end if _cloneOk then
	if _G.SXE_Mark then _G.SXE_Mark(("TP summary: inside the base %.2fs after it started, pulled back %d times"):format(os.clock()-(tonumber(_G.__KXM_TPT0)or os.clock()),tonumber(_G.__KXM_Pulls)or 0))end
	_G.__SXE_PreHoldAt=nil
end
if not _cloneOk and _G.SXE_CloneFailRetry~=false and LP.Character==char and not _G.__SXE_TPRetry then _G.__SXE_TPRetries=(_G.__SXE_TPRetries or 0)+1 if _G.SXE_Mark then _G.SXE_Mark("TP retry ".._G.__SXE_TPRetries..": clone failed, trying TP again")end _G.__SXE_TPRetry=true return end if _cloneOk then _G.__SXE_Swapped=true _G.__SXE_ArrAt=nil goToBrainrotEls(pet,petPos)end end _G.SXE_ReleaseMove=function(why)local c=LP.Character local h=c and c:FindFirstChild("HumanoidRootPart")local hm=c and c:FindFirstChildOfClass("Humanoid")if not(h and hm)or hm.Health<=0 then return end if _G.__SXE_TPStarted or _G.isCloning then return end local fx={}if h.Anchored then h.Anchored=false fx[#fx+1]="anchored" end if hm.PlatformStand then hm.PlatformStand=false fx[#fx+1]="platform stand" end if hm.Sit then hm.Sit=false fx[#fx+1]="sitting" end if not hm.AutoRotate and not _G.ElsInvisActive then hm.AutoRotate=true fx[#fx+1]="auto-rotate off" end for _,st in ipairs({Enum.HumanoidStateType.Running,Enum.HumanoidStateType.Landed,Enum.HumanoidStateType.Freefall,Enum.HumanoidStateType.Jumping,Enum.HumanoidStateType.GettingUp})do local okE,en=pcall(function()return hm:GetStateEnabled(st)end)if okE and en==false then pcall(function()hm:SetStateEnabled(st,true)end)fx[#fx+1]=st.Name.." state off" end end local gs=tonumber(hm:GetAttribute("_speed"))or 16 if hm.WalkSpeed<1 and gs>1 then hm.WalkSpeed=gs fx[#fx+1]="walkspeed 0" end if _G.__SXE_PinStop then pcall(_G.__SXE_PinStop)fx[#fx+1]="clone pin still on" end if _G.__SXE_FlyPre or _G.__SXE_FlyHb then _G.__SXE_FlyPre=nil _G.__SXE_FlyHb=nil fx[#fx+1]="fly hooks still on" end _G.__SXE_VelFlying=false _G.__SXE_Holding=nil if#fx>0 and _G.SXE_Mark then _G.SXE_Mark("movement unlock after "..tostring(why)..": "..table.concat(fx,", "))end end function doVelocityTP(pre)if os.clock()<(_G.SXE_TPPauseUntil or 0)then return end local okI,errI=true,nil local _tpDone=false local _tpTh=task.spawn(function()okI,errI=pcall(_doVelocityTPImpl,pre)_tpDone=true end)_G.SXE_TPThread=_tpTh while not _tpDone and _G.SXE_TPThread==_tpTh do task.wait()end if _G.SXE_TPThread~=_tpTh then return end _G.SXE_TPThread=nil if not okI and _G.SXE_Mark then _G.SXE_Mark("TP error: "..tostring(errI))end pcall(_XB.pose) if not _G.__SXE_TPRetry then _G.__SXE_FirstTPDone=true end pcall(function()LP.Character:FindFirstChildOfClass("Humanoid").AutoRotate=true end)isTeleporting=false _G.__SXE_TPStarted=nil _G.__SXE_VelFlying=false _G.__SXE_FlyPre=nil _G.__SXE_FlyHb=nil local char=LP.Character local h=char and char:FindFirstChild("HumanoidRootPart")if h then h.AssemblyLinearVelocity=Vector3.zero;h.AssemblyAngularVelocity=Vector3.zero end pcall(_G.SXE_ReleaseMove,"TP")task.delay(0.4,function()if not isTeleporting then pcall(_G.SXE_ReleaseMove,"TP (+0.4s)")end end)local pet=_G.__SXE_TPReal _G.__SXE_TPReal=nil local nr=_G.__SXE_NoRedo _G.__SXE_NoRedo=nil if pet and not _G.__SXE_TPRetry then local ch=LP.Character local hm=ch and ch:FindFirstChildOfClass("Humanoid")if LP:GetAttribute("Stealing")then _G.__SXE_RedoN=0 elseif nr and nr~="lagback"then _G.__SXE_RedoN=0 elseif hm and hm.Health>0 then if _G.__SXE_RedoPet~=pet then _G.__SXE_RedoPet=pet _G.__SXE_RedoN=0 end local n=(_G.__SXE_RedoN or 0)+1 local mx=tonumber(_G.SXE_RedoMax)or 0 if n<=mx then _G.__SXE_RedoN=n if _G.SXE_Mark then _G.SXE_Mark(("redo %d/%d: no STOLEN on %s, trying again"):format(n,mx,tostring(pet.name)))end local _pgR=0.1 pcall(function()_pgR=LP:GetNetworkPing()end)task.delay(tonumber(_G.SXE_RedoDelay)or math.clamp(_pgR*2+0.3,0.4,0.9),function()if isTeleporting or LP:GetAttribute("Stealing")or _G.__SXE_RedoPet~=pet then return end local c2=LP.Character local h2=c2 and c2:FindFirstChild("HumanoidRootPart")pcall(_ensurePetPos,pet)local pp=pet.position or pet.plotHint if h2 and pp and(h2.Position-pp).Magnitude<=(tonumber(_G.SXE_RedoNear)or 45)and _G.SXE_GoToPet then if _G.SXE_Mark then _G.SXE_Mark(("redo at brainrot: walk + grab again, no TP/clone (%.0f studs)"):format((h2.Position-pp).Magnitude))end _G.SXE_GoToPet(pet) else _G.SXE_DoVelocityTP(pet)end end)else _G.__SXE_RedoN=0 if _G.SXE_Mark then _G.SXE_Mark("redo: gave up on "..tostring(pet.name).." after "..mx.." tries")end end end end end 

local function _tpCooldown(pre,again)
	local c,bp=LP.Character,LP:FindFirstChild("Backpack")
	local function tool(n)return(c and c:FindFirstChild(n))or(bp and bp:FindFirstChild(n))end
	local function attr(t)return t and tonumber(t:GetAttribute("CooldownTime"))or 0 end
	local p1=type(pre)=="table"and(pre[1]or pre)or nil
	local q=(p1 and p1.__noClone==true)and 0 or _cloneCd(tool("Quantum Cloner"))-(tonumber(_G.SXE_CloneCdLead)or 0.5)
	local g=0
	local on=_G.__SXE_SAOnAt
	if not(c and c:GetAttribute("SpeedAllowance")~=nil and on and not again and os.clock()-on<(tonumber(_G.SXE_SAMaxAge)or 0.7))then
		g=attr(tool("Grapple Hook"))
		local okAt=_G.__SXE_GrappleOkAt
		if okAt and _G.__KXM_GrappleCdAttr~=true then g=math.max(g,(tonumber(_G.SXE_GrappleCooldown)or 3.5)-(os.clock()-okAt))end
		g-=0.3
	end
	if q>=20 then q=0 end
	if g>=20 then g=0 end
	if q>g then return math.max(q,0),"Quantum Cloner"end
	return math.max(g,0),"Grapple Hook"
end

local _hgT=0
local function _holdGrapple()
	if os.clock()-_hgT<0.12 then return end
	_hgT=os.clock()
	local c,bp=LP.Character,LP:FindFirstChild("Backpack")
	local h=c and c:FindFirstChildOfClass("Humanoid")
	local g=bp and bp:FindFirstChild("Grapple Hook")
	if h and g and not c:FindFirstChild("Grapple Hook")then pcall(function()h:EquipTool(g)end)end
end
_G.SXE_DoVelocityTP=function(pre)
	if _G.SXE_TPThread then
		if not _G.__SXE_Holding then if _G.SXE_Mark then _G.SXE_Mark("TP already running: second start ignored")end return end
		_G.__SXE_NoRedo="new TP" _G.__SXE_AbortHold="new TP"
		local tw=os.clock()+1.5
		while _G.SXE_TPThread and os.clock()<tw do RunService.Heartbeat:Wait()end
		if _G.SXE_TPThread then return end
	end
	local tok={} _G.__KXM_TPTok=tok
	local gen,n=_G.__SXE_GtbGen,0
	local function live() return _G.__KXM_TPTok==tok and _G.__SXE_GtbGen==gen and os.clock()>=(_G.SXE_TPPauseUntil or 0)and LP:GetAttribute("Stealing")~=true end
	local function stop() if _G.__KXM_TPTok==tok then _G.__KXM_TPWait=nil _G.__KXM_RetryRun=nil end end
	_G.__SXE_TPRetry=nil _G.__KXM_TPT0,_G.__KXM_Pulls=os.clock(),0
	while true do
		_G.__KXM_TPWait=true
		local w,what=_tpCooldown(pre,n>0)
		if w>0.05 and _G.SXE_Mark then _G.SXE_Mark(("%s: %s is on game cooldown, starting in %.1fs"):format(n>0 and"recover"or"TP",what,w))end
		while w>0 do
			if not live()then return stop()end
			_holdGrapple()
			RunService.Heartbeat:Wait()
			w=_tpCooldown(pre,n>0)
		end
		if _G.SXE_TPThread or(n>0 and not live())then return stop()end
		_G.__KXM_TPWait=nil _G.__KXM_RetryRun=n>0 or nil
		if n>0 and _G.SXE_Mark then _G.SXE_Mark(("recover: retry %d"):format(n))end
		doVelocityTP(pre)
		if _G.__KXM_TPTok~=tok then return end
		_G.__KXM_RetryRun=nil
		if not _G.__SXE_TPRetry then return end
		_G.__SXE_TPRetry=nil _G.__SXE_NoRetryOnce=nil _G.__SXE_RetryWait=nil
		if n>=(tonumber(_G.SXE_TPRetryMax)or 5)then
			_G.__SXE_FirstTPDone=true
			if _G.SXE_Mark then _G.SXE_Mark("TP gave up after "..n.." retries")end
			return
		end
		n+=1
		_G.__KXM_TPWait=true
		local t1,why=os.clock(),nil
		while true do
			if not live()then return stop()end
			local c=LP.Character
			local h=c and c:FindFirstChildOfClass("Humanoid")
			why=not(h and h.Health>0 and c:FindFirstChild("HumanoidRootPart"))and"no character"or _G.__SXE_Placed~=true and"character not placed yet"or nil
			if not why and os.clock()-t1>=(tonumber(_G.SXE_RecoverPause)or 0.35)then break end
			if os.clock()-t1>(tonumber(_G.SXE_RetryWait)or 5)then
				if _G.SXE_Mark then _G.SXE_Mark("TP retry could not start: "..tostring(why))end
				return stop()
			end
			RunService.Heartbeat:Wait()
		end

		if type(pre)=="table"and#pre>0 then
			local ok,pets=pcall(_G.SXE_ScanPets)
			if ok and type(pets)=="table"and#pets>0 then

				local o=pre[1]
				for i,p in ipairs(pets)do
					if o and p.plot==o.plot and p.slot==o.slot then table.insert(pets,1,table.remove(pets,i))break end
				end
				pre=pets
			elseif _G.SXE_Mark then _G.SXE_Mark("recover: target list empty right now, keeping the same brainrot")end
			if _G.SXE_ArmPet then pcall(_G.SXE_ArmPet,pre[1])end
		end
	end
end
_G.SXE_StopTP=function()local function alive(t)return t and coroutine.status(t)~="dead"end local _tw=_G.__KXM_TPWait _G.__KXM_TPWait=nil _G.__KXM_RetryRun=nil if _tw then _G.__KXM_TPTok=nil end local running=_tw or alive(_G.SXE_TPThread)or isTeleporting or _G.__SXE_VelFlying or _G.__SXE_TPStarted if not running then return false end _G.SXE_TPPauseUntil=os.clock()+2.5 _G.__KXM_FlyWatch=nil local th=_G.SXE_TPThread _G.SXE_TPThread=nil if th then pcall(task.cancel,th)end pcall(function()local f=_G.__SXE_NoclipStop _G.__SXE_NoclipStop=nil if f then f()end end)_G.isCloning=false isTeleporting=false _G.__SXE_TPStarted=nil _G.__SXE_VelFlying=false _G.__SXE_FlyPre=nil _G.__SXE_FlyHb=nil _G.__SXE_TPRetry=nil _G.__SXE_TPReal=nil local char=LP.Character local hrp=char and char:FindFirstChild("HumanoidRootPart")local hum=char and char:FindFirstChildOfClass("Humanoid")if hrp then pcall(function()hrp.Anchored=false hrp.CanCollide=true hrp.AssemblyLinearVelocity=Vector3.zero hrp.AssemblyAngularVelocity=Vector3.zero end)end if hum then pcall(function()hum.PlatformStand=false hum.Sit=false for _,st in ipairs({Enum.HumanoidStateType.Landed,Enum.HumanoidStateType.Running,Enum.HumanoidStateType.Jumping,Enum.HumanoidStateType.Freefall,Enum.HumanoidStateType.FallingDown,Enum.HumanoidStateType.Ragdoll})do hum:SetStateEnabled(st,true)end hum:UnequipTools()hum:ChangeState(Enum.HumanoidStateType.Freefall)end)end for _,n in ipairs({"AePickupPlatform","AeHubLandPlatform"})do local o=workspace:FindFirstChild(n)if o then pcall(function()o:Destroy()end)end end pcall(_G.SXE_ReleaseMove,"TP")if _G.SXE_Mark then pcall(_G.SXE_Mark,"TP stopped by user")end return true end _G.SXE_ClickGo=function(pet)if not pet or _G.__SXE_TPStarted or LP:GetAttribute("Stealing")then return false end _tpTarget=pet pcall(_ensurePetPos,pet)local pos=pet.position or pet.plotHint if typeof(pos)~="Vector3"then return false end if _G.SXE_ClickFloorRule~=false then local c0=LP.Character local h0=c0 and c0:FindFirstChild("HumanoidRootPart")if h0 then local function fl(y,feet)if feet then return y<8 and 1 or(y<25 and 2 or 3)end return y<=8.9 and 1 or(y<=25 and 2 or 3)end local mf,pf=fl(h0.Position.Y,true),fl(pos.Y,false)if not(pf==mf or pf==mf+1)then if _G.SXE_Mark then _G.SXE_Mark(("Steal Target click: %s is on floor %d, you are on floor %d: not moving (only your floor or one floor up)"):format(tostring(pet.name),pf,mf))end return "floor" end end end local tok={}_G.__SXE_ClickGoTok=tok _G.__KXM_ClickKey=tostring(pet.plot)..":"..tostring(pet.slot)task.spawn(function()pcall(function()local char=LP.Character local hrp=char and char:FindFirstChild("HumanoidRootPart")if not hrp then return end if _G.SXE_Mark then _G.SXE_Mark(("Steal Target click: fast go to %s (%.0f studs, %s)"):format(tostring(pet.name),(hrp.Position-pos).Magnitude,pos.Y-hrp.Position.Y>6 and"above you"or"your floor"))end local need=tonumber(_G.SXE_ClickMinSA)or 0.45 local cdLeft=(tonumber(_G.SXE_GrappleCooldown)or 3.5)-(os.clock()-(tonumber(_G.__SXE_GrappleOkAt)or -99))if cdLeft>(tonumber(_G.SXE_ClickGrappleMaxWait)or 1)and(char:GetAttribute("SpeedAllowance")==nil or _GH._saLeft(char)<need)then if _G.SXE_Mark then _G.SXE_Mark(("click: grapple cooldown %.1fs left, going now without it"):format(cdLeft))end elseif _G.SXE_ClickGrapple~=false and(char:GetAttribute("SpeedAllowance")==nil or _GH._saLeft(char)<need)then local t0=os.clock()_G.__SXE_GrappleNoCloneWait=true local gEnd=nil task.spawn(function()pcall(_G.SXE_GrappleUse,true)_G.__SXE_GrappleNoCloneWait=nil gEnd=os.clock()end)local tw=os.clock()+(tonumber(_G.SXE_ClickSAWait)or 1.6)while os.clock()<tw and not(gEnd and os.clock()-gEnd>0.1)and LP.Character==char and _G.__SXE_ClickGoTok==tok and not _G.__SXE_TPStarted do if char:GetAttribute("SpeedAllowance")~=nil and _GH._saLeft(char)>=need then break end RunService.Heartbeat:Wait()end if _G.__SXE_ClickGoTok~=tok or _G.__SXE_TPStarted or LP.Character~=char then return end if _G.SXE_Mark then _G.SXE_Mark(char:GetAttribute("SpeedAllowance")~=nil and("click: speed allowance from the grapple after %d ms"):format(math.floor((os.clock()-t0)*1000+0.5))or"click: no speed allowance from the grapple, going the safe way")end end _tpTarget=pet _G.__SXE_Swapped=true _G.__SXE_ArrAt=nil _G.__SXE_ClickFast=os.clock()goToBrainrotEls(pet,pos)end)if _G.__SXE_ClickGoTok==tok then _G.__KXM_ClickKey=nil end pcall(_G.SXE_ReleaseMove,"walk to brainrot")end)return true end local _gtbBusy=false _G.SXE_GoToPet=function(pet,clicked)if not pet then return end

local key=tostring(pet.plot)..":"..tostring(pet.slot)
if clicked and _gtbBusy and _G.__KXM_GtbKey==key then return end
local my=(_G.__SXE_GtbGen or 0)+1 _G.__SXE_GtbGen=my if _G.__SXE_Holding then _G.__SXE_NoRedo="new target" _G.__SXE_AbortHold=true end task.spawn(function()local t0=os.clock()while(_gtbBusy or _G.__SXE_TPStarted)and os.clock()-t0<12 do RunService.Heartbeat:Wait()if _G.__SXE_GtbGen~=my then return end end if _G.__SXE_GtbGen~=my then return end _gtbBusy=true _G.__KXM_GtbBusy=true _G.__KXM_GtbKey=key _G.__SXE_Swapped=true _G.__SXE_ArrAt=nil _tpTarget=pet if _G.SXE_PaintTargets then pcall(_G.SXE_PaintTargets)end local pos local t1=os.clock()repeat pcall(_ensurePetPos,pet)pos=pet.position or pet.plotHint if not pos then RunService.Heartbeat:Wait()end until pos or os.clock()-t1>2 if pos and _G.__SXE_GtbGen==my then _G.__SXE_ClickFast=clicked==true and os.clock()or nil pcall(goToBrainrotEls,pet,pos) end pcall(_G.SXE_ReleaseMove,"walk to brainrot")_gtbBusy=false _G.__KXM_GtbBusy=nil end)end end local __sxePanel=[[local LocalPlayer,Config,RunService,instantClone=...local UIS=game:GetService('UserInputService')local pg=LocalPlayer:FindFirstChild('PlayerGui')or LocalPlayer:WaitForChild('PlayerGui',8)if not pg then return end if _G.__SXE_MainUICleanup then pcall(_G.__SXE_MainUICleanup)end local HS=game:GetService('HttpService')local owned={}local function hook(signal,fn)local c=signal:Connect(fn)owned[#owned+1]=c return c end local kxmRunService=RunService local heartbeatProxy={}function heartbeatProxy:Connect(fn)return hook(kxmRunService.Heartbeat,fn)end function heartbeatProxy:Wait()return kxmRunService.Heartbeat:Wait()end RunService=setmetatable({Heartbeat=heartbeatProxy},{__index=function(_,key)return kxmRunService[key]end})Config.TpSettings=Config.TpSettings or{}if tonumber(Config.TpSettings.GtbSpeed)==nil then Config.TpSettings.GtbSpeed=500 end if tonumber(Config.TpSettings.CloneDelayVal)==nil then Config.TpSettings.CloneDelayVal=0.24 end pcall(function()if isfile and readfile and isfile('Kxm_cfg.json')then local d=HS:JSONDecode(readfile('Kxm_cfg.json'))if type(d)=='table'and tonumber(d.GtbV2)then Config.TpSettings.GtbOnly=math.clamp(tonumber(d.GtbV2),30,750)end end end)if tonumber(Config.TpSettings.GtbOnly)==nil then Config.TpSettings.GtbOnly=150 end pcall(function()if not(isfile and readfile and isfile('Kxm_cfg.json'))then return end local saved=HS:JSONDecode(readfile('Kxm_cfg.json'))if type(saved)~='table'then return end if tonumber(saved.Wave)then Config.WaveriderSpeed=math.clamp(tonumber(saved.Wave),60,250)end if tonumber(saved.CloneDelay)then Config.TpSettings.CloneDelayVal=math.clamp(tonumber(saved.CloneDelay),0.05,0.6)end end)local function saveCfg()pcall(function()if writefile then writefile('Kxm_cfg.json',HS:JSONEncode({GtbSpeed=Config.TpSettings.GtbSpeed,GtbV2=Config.TpSettings.GtbOnly,CloneDelay=Config.TpSettings.CloneDelayVal,Wave=Config.WaveriderSpeed,InvisH=_G.ElsInvisHeight and _G.ElsInvisHeight()or 8.5}))end end)end local old=pg:FindFirstChild('SXENearest')if old then old:Destroy()end local g=Instance.new('ScreenGui')g.Name='SXENearest'g.ResetOnSpawn=false g.IgnoreGuiInset=true g.Parent=pg _G.__SXE_MainUICleanup=function()for _,c in ipairs(owned)do pcall(function()c:Disconnect()end)end table.clear(owned)if g.Parent then g:Destroy()end end local panel=Instance.new('Frame')panel.Name='Panel'panel.Size=UDim2.fromOffset(168,228)panel.Position=UDim2.new(1,-180,0,72)panel.BackgroundColor3=Color3.fromRGB(18,18,18)panel.BackgroundTransparency=0.12 panel.BorderSizePixel=0 panel.Parent=g local pc=Instance.new('UICorner')pc.CornerRadius=UDim.new(0,8)pc.Parent=panel local lay=Instance.new('UIListLayout')lay.Padding=UDim.new(0,6)lay.SortOrder=Enum.SortOrder.LayoutOrder lay.Parent=panel local pad=Instance.new('UIPadding')pad.PaddingTop=UDim.new(0,8)pad.PaddingBottom=UDim.new(0,8)pad.PaddingLeft=UDim.new(0,8)pad.PaddingRight=UDim.new(0,8)pad.Parent=panel local OFF=Color3.fromRGB(28,28,28)local ON=Color3.fromRGB(122,199,255)local function mkBtn(text)local b=Instance.new('TextButton')b.Size=UDim2.new(1,0,0,30)b.BackgroundColor3=OFF b.TextColor3=Color3.fromRGB(255,255,255)b.Text=text b.Font=Enum.Font.GothamBold b.TextSize=11 b.AutoButtonColor=true b.Parent=panel local c=Instance.new('UICorner')c.CornerRadius=UDim.new(0,6)c.Parent=b return b end local function paint(b,label,on)b.BackgroundColor3=on and ON or OFF b.Text=label..'  '..(on and'ON'or'OFF')end local bKick=mkBtn('AUTO KICK')local bJump=mkBtn('INFINITE JUMP')local bWave=mkBtn("WITCH'S BROOM SPEED")local bClone=mkBtn('AUTO CLONE (V)')local bInv=mkBtn('INV STEAL')local bPrio=mkBtn('PRIO ONLY')bKick.LayoutOrder=0 bJump.LayoutOrder=1 bWave.LayoutOrder=2 bClone.LayoutOrder=3 bInv.LayoutOrder=4 bPrio.LayoutOrder=5 panel.Size=UDim2.fromOffset(panel.Size.X.Offset,panel.Size.Y.Offset+36) do local W=_G.SXE_Walk local function saveW()pcall(function()if writefile then writefile('SXE_Walk.json',game:GetService('HttpService'):JSONEncode(W))end end)end local bWalk=mkBtn('WALKSPEED')bWalk.LayoutOrder=6 local row=Instance.new('Frame')row.Size=UDim2.new(1,0,0,26)row.BackgroundTransparency=1 row.LayoutOrder=-30 row.Parent=panel local function mkV(txt,x)local v=Instance.new('TextButton')v.Size=UDim2.new(0.5,-3,1,0)v.Position=UDim2.new(x,x>0 and 3 or 0,0,0)v.TextColor3=Color3.fromRGB(255,255,255)v.Font=Enum.Font.GothamBold v.TextSize=12 v.Text=txt v.Parent=row local c=Instance.new('UICorner')c.CornerRadius=UDim.new(0,6)c.Parent=v return v end local b16,b27=mkV('22',0),mkV('27',0.5)local function paintW()paint(bWalk,'WALKSPEED',W.on)b16.BackgroundColor3=(W.v<=22)and ON or OFF b27.BackgroundColor3=(W.v>=27)and ON or OFF end paintW()_G.SXE_PaintWalk=paintW hook(bWalk.MouseButton1Click,function()W.on=not W.on saveW()paintW()end)hook(b16.MouseButton1Click,function()W.v=22 saveW()paintW()end)hook(b27.MouseButton1Click,function()W.v=27 saveW()paintW()end)panel.Size=UDim2.fromOffset(panel.Size.X.Offset,panel.Size.Y.Offset+68)end(function()local bG=mkBtn('SKY')bG.LayoutOrder=7 local function paintSky()paint(bG,'SKY ('..((_G.SXE_Keys and _G.SXE_Keys.Sky)or'R')..')',_G.SXE_SkyActive==true)end _G.SXE_PaintSky=paintSky hook(bG.MouseButton1Click,function()if _G.SXE_SkyToggle then task.spawn(_G.SXE_SkyToggle)end end)paintSky()panel.Size=UDim2.fromOffset(panel.Size.X.Offset,panel.Size.Y.Offset+36)end)();(function()local bP=mkBtn('PRIORITY')bP.LayoutOrder=8 local HS=game:GetService('HttpService')local win,listF,sugF,box,cnt local function lst()local l=_G.SXE_PrioListRef or(Config and Config.PriorityList)if type(l)~='table'then l={}_G.SXE_PrioListRef=l end return l end local function apply()if _G.SXE_SetPrio then local ok,err=pcall(_G.SXE_SetPrio,lst())if not ok then warn('[NEW] priority: '..tostring(err))end end end local names local function allNames()if names and#names>0 then return names end names={}pcall(function()local d=game:GetService('ReplicatedStorage'):FindFirstChild('Datas')local m=d and d:FindFirstChild('Animals')if m then local ok,t=pcall(require,m)if not(ok and type(t)=='table')and getrenv then ok,t=pcall(getrenv().require,m)end if ok and type(t)=='table'then for k in pairs(t)do if type(k)=='string'then names[#names+1]=k end end end end end)table.sort(names)return names end local function mk(c,p,par)local o=Instance.new(c)for k,v in pairs(p)do o[k]=v end o.Parent=par return o end local function corner(o,r)mk('UICorner',{CornerRadius=UDim.new(0,r or 6)},o)end local function inList(n)local s=string.lower(n)for i,x in ipairs(lst())do if string.lower(x)==s then return i end end return nil end local redraw local function add(n)if not n or n==''or inList(n)then return end local l=lst()l[#l+1]=n apply()redraw()end redraw=function()if not listF then return end for _,c in ipairs(listF:GetChildren())do if c:IsA('Frame')then c:Destroy()end end local l=lst()for i,n in ipairs(l)do local row=mk('Frame',{Size=UDim2.new(1,-6,0,24),BackgroundColor3=Color3.fromRGB(30,30,30),BorderSizePixel=0,LayoutOrder=i},listF)corner(row,5)mk('TextLabel',{Size=UDim2.new(1,-90,1,0),Position=UDim2.fromOffset(6,0),BackgroundTransparency=1,Text=i..'. '..n,TextColor3=Color3.fromRGB(235,235,235),Font=Enum.Font.GothamMedium,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd},row)local function sb(txt,px,fn)local b=mk('TextButton',{Size=UDim2.fromOffset(24,20),Position=UDim2.new(1,px,0,2),BackgroundColor3=Color3.fromRGB(48,48,48),Text=txt,TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=12,AutoButtonColor=true},row)corner(b,4)hook(b.MouseButton1Click,fn)end sb('^',-82,function()if i>1 then l[i],l[i-1]=l[i-1],l[i]apply()redraw()end end)sb('v',-55,function()if i<#l then l[i],l[i+1]=l[i+1],l[i]apply()redraw()end end)sb('x',-28,function()table.remove(l,i)apply()redraw()end)end listF.CanvasSize=UDim2.fromOffset(0,#l*27+4)if cnt then cnt.Text=#l..' brainrots'end end local function showSug()if not sugF then return end for _,c in ipairs(sugF:GetChildren())do if c:IsA('TextButton')then c:Destroy()end end local q=string.lower(box.Text or'')if q==''then sugF.Visible=false return end local n=0 for _,nm in ipairs(allNames())do if n>=8 then break end if string.find(string.lower(nm),q,1,true)and not inList(nm)then n+=1 local b=mk('TextButton',{Size=UDim2.new(1,-6,0,22),BackgroundColor3=Color3.fromRGB(42,42,42),Text='  + '..nm,TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamMedium,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=n,ZIndex=6,AutoButtonColor=true},sugF)corner(b,4)hook(b.MouseButton1Click,function()add(nm)box.Text=''end)end end sugF.Size=UDim2.new(1,-16,0,n*24+6)sugF.Visible=n>0 end local function build()win=mk('Frame',{Name='SXE_Prio',Size=UDim2.fromOffset(270,380),Position=UDim2.new(0.5,-135,0.5,-190),BackgroundColor3=Color3.fromRGB(18,18,18),BackgroundTransparency=0.05,BorderSizePixel=0,Active=true,Visible=false},g)corner(win,8)local title=mk('TextLabel',{Size=UDim2.new(1,-40,0,28),Position=UDim2.fromOffset(10,2),BackgroundTransparency=1,Text='PRIORITY',TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,Active=true},win)local cl=mk('TextButton',{Size=UDim2.fromOffset(24,22),Position=UDim2.new(1,-30,0,4),BackgroundColor3=Color3.fromRGB(48,48,48),Text='X',TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=11},win)corner(cl,4)hook(cl.MouseButton1Click,function()win.Visible=false bP.BackgroundColor3=OFF end)box=mk('TextBox',{Size=UDim2.new(1,-16,0,26),Position=UDim2.fromOffset(8,32),BackgroundColor3=Color3.fromRGB(32,32,32),Text='',PlaceholderText='add brainrot (type name)...',PlaceholderColor3=Color3.fromRGB(140,140,140),TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamMedium,TextSize=11,ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.Left},win)corner(box,5)mk('UIPadding',{PaddingLeft=UDim.new(0,6)},box)listF=mk('ScrollingFrame',{Size=UDim2.new(1,-16,1,-104),Position=UDim2.fromOffset(8,64),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,CanvasSize=UDim2.new(),ScrollingDirection=Enum.ScrollingDirection.Y},win)mk('UIListLayout',{Padding=UDim.new(0,3),SortOrder=Enum.SortOrder.LayoutOrder},listF)sugF=mk('Frame',{Size=UDim2.new(1,-16,0,0),Position=UDim2.fromOffset(8,60),BackgroundColor3=Color3.fromRGB(24,24,24),BorderSizePixel=0,ZIndex=5,Visible=false},win)corner(sugF,5)mk('UIListLayout',{Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder},sugF)mk('UIPadding',{PaddingTop=UDim.new(0,3),PaddingLeft=UDim.new(0,3)},sugF)cnt=mk('TextLabel',{Size=UDim2.new(0.5,0,0,24),Position=UDim2.new(0,10,1,-32),BackgroundTransparency=1,Text='',TextColor3=Color3.fromRGB(170,170,170),Font=Enum.Font.GothamMedium,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left},win)local rs=mk('TextButton',{Size=UDim2.fromOffset(70,24),Position=UDim2.new(1,-78,1,-32),BackgroundColor3=Color3.fromRGB(48,48,48),Text='RESET',TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=11},win)corner(rs,5)hook(rs.MouseButton1Click,function()local d=_G.SXE_PrioDefault if type(d)~='table'then return end local l=lst()for i=#l,1,-1 do l[i]=nil end for _,n in ipairs(d)do l[#l+1]=n end apply()redraw()end)hook(box:GetPropertyChangedSignal('Text'),showSug)hook(box.FocusLost,function(enter)if not enter then return end local q=box.Text or''if q==''then return end local ex for _,nm in ipairs(allNames())do if string.lower(nm)==string.lower(q)then ex=nm break end end if ex then add(ex)box.Text=''elseif#allNames()==0 then add(q)box.Text=''end end)local dragging,ds,sp=false,nil,nil hook(title.InputBegan,function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=true ds=i.Position sp=win.Position hook(i.Changed,function()if i.UserInputState==Enum.UserInputState.End then dragging=false end end)end end)hook(UIS.InputChanged,function(i)if dragging and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local d=i.Position-ds win.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y)end end)end hook(bP.MouseButton1Click,function()if not win then build()end win.Visible=not win.Visible bP.BackgroundColor3=win.Visible and ON or OFF if win.Visible then redraw()end end)panel.Size=UDim2.fromOffset(panel.Size.X.Offset,panel.Size.Y.Offset+36)end)()local spdHold=Instance.new('Frame')spdHold.Size=UDim2.new(1,0,0,36)spdHold.BackgroundTransparency=1 spdHold.LayoutOrder=-20 spdHold.Parent=panel local spdLab=Instance.new('TextLabel')spdLab.Size=UDim2.new(1,0,0,14)spdLab.BackgroundTransparency=1 spdLab.TextColor3=Color3.fromRGB(220,220,220)spdLab.Font=Enum.Font.GothamMedium spdLab.TextSize=10 spdLab.TextXAlignment=Enum.TextXAlignment.Left spdLab.Parent=spdHold local bar=Instance.new('Frame')bar.Size=UDim2.new(1,0,0,8)bar.Position=UDim2.fromOffset(0,20)bar.BackgroundColor3=Color3.fromRGB(50,50,50)bar.BorderSizePixel=0 bar.Parent=spdHold local bc=Instance.new('UICorner')bc.CornerRadius=UDim.new(0,4)bc.Parent=bar local fill=Instance.new('Frame')fill.Size=UDim2.new(0.5,0,1,0)fill.BackgroundColor3=Color3.fromRGB(255,255,255)fill.BorderSizePixel=0 fill.Parent=bar local fc=Instance.new('UICorner')fc.CornerRadius=UDim.new(0,4)fc.Parent=fill local SPD_MIN,SPD_MAX=60,250 local function setSpdUi(v)v=math.clamp(tonumber(v)or 140,SPD_MIN,SPD_MAX)Config.WaveriderSpeed=v local rel=(v-SPD_MIN)/(SPD_MAX-SPD_MIN)fill.Size=UDim2.new(rel,0,1,0)spdLab.Text='Broom speed: '..tostring(math.floor(v+0.5))end setSpdUi(Config.WaveriderSpeed)local drag=false local function fromX(x)local rel=math.clamp((x-bar.AbsolutePosition.X)/math.max(1,bar.AbsoluteSize.X),0,1)setSpdUi(SPD_MIN+(SPD_MAX-SPD_MIN)*rel)end hook(bar.InputBegan,function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=true fromX(i.Position.X)end end)hook(UIS.InputEnded,function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then if drag then saveCfg()end drag=false end end)hook(UIS.InputChanged,function(i)if not(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then return end if drag then fromX(i.Position.X)end end)do local cdHold=Instance.new('Frame')cdHold.Size=UDim2.new(1,0,0,36)cdHold.BackgroundTransparency=1 cdHold.LayoutOrder=-10 cdHold.Parent=panel local cdLab=Instance.new('TextLabel')cdLab.Size=UDim2.new(1,0,0,14)cdLab.BackgroundTransparency=1 cdLab.TextColor3=Color3.fromRGB(220,220,220)cdLab.Font=Enum.Font.GothamMedium cdLab.TextSize=10 cdLab.TextXAlignment=Enum.TextXAlignment.Left cdLab.Parent=cdHold local cdBar=Instance.new('Frame')cdBar.Size=UDim2.new(1,0,0,8)cdBar.Position=UDim2.fromOffset(0,20)cdBar.BackgroundColor3=Color3.fromRGB(50,50,50)cdBar.BorderSizePixel=0 cdBar.Parent=cdHold local cbc=Instance.new('UICorner')cbc.CornerRadius=UDim.new(0,4)cbc.Parent=cdBar local cdFill=Instance.new('Frame')cdFill.Size=UDim2.new(0,0,1,0)cdFill.BackgroundColor3=Color3.fromRGB(255,255,255)cdFill.BorderSizePixel=0 cdFill.Parent=cdBar local cfc=Instance.new('UICorner')cfc.CornerRadius=UDim.new(0,4)cfc.Parent=cdFill local CD_MIN,CD_MAX=0.05,0.6 local function saveCD()saveCfg()end local function setCD(v)v=math.clamp(tonumber(v)or 0.25,CD_MIN,CD_MAX)v=math.floor(v*100+0.5)/100 Config.TpSettings.CloneDelayVal=v cdFill.Size=UDim2.new((v-CD_MIN)/(CD_MAX-CD_MIN),0,1,0)cdLab.Text=string.format('Clone delay: %.2f (lag %.2f)',v,v)end setCD(Config.TpSettings.CloneDelayVal)local cdDrag=false local function cdFromX(x)local rel=math.clamp((x-cdBar.AbsolutePosition.X)/math.max(1,cdBar.AbsoluteSize.X),0,1)setCD(CD_MIN+(CD_MAX-CD_MIN)*rel)end hook(cdBar.InputBegan,function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then cdDrag=true cdFromX(i.Position.X)end end)hook(UIS.InputEnded,function(i)if(i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch)and cdDrag then cdDrag=false saveCD()end end)hook(UIS.InputChanged,function(i)if not(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then return end if cdDrag then cdFromX(i.Position.X)end end)panel.Size=UDim2.fromOffset(panel.Size.X.Offset,panel.Size.Y.Offset+42)end local function stealNearest()local c=LocalPlayer.Character local hrp=c and c:FindFirstChild('HumanoidRootPart')local L=(getgenv and getgenv().Lobby)or _G.Lobby local Plots=workspace:FindFirstChild('Plots')if not(hrp and Plots and type(L)=='table')then return false end local best,bd=nil,math.huge for _,plot in ipairs(Plots:GetChildren())do local d=plot.Name~=tostring(_G.__SXE_MyPlot)and L[plot.Name]local list=type(d)=='table'and d.Owner~=nil and d.Owner~=LocalPlayer and d.AnimalList local pods=type(list)=='table'and plot:FindFirstChild('AnimalPodiums')if pods then for _,pod in ipairs(pods:GetChildren())do local ad=list[tonumber(pod.Name)]or list[pod.Name]local base=pod:FindFirstChild('Base')local sp=base and base:FindFirstChild('Spawn')if sp and sp:IsA('BasePart')and type(ad)=='table'and type(ad.Index)=='string'and not ad.Steal and not(type(ad.Machine)=='table'and ad.Machine.Active)then local dist=(sp.Position-hrp.Position).Magnitude if dist<bd then local mu=ad.Mutation or ad.mutation or ad.Mut if type(mu)=='table'then mu=mu.Name or mu.Index or mu[1]end bd=dist best={name=ad.Index,index=ad.Index,mutation=type(mu)=='string'and mu or'',traits=ad.Traits or ad.traits,plot=plot.Name,slot=pod.Name}end end end end end if not best then return false end if _G.SXE_ArmPet then pcall(_G.SXE_ArmPet,best)end if _G.SXE_GoToPet then _G.SXE_GoToPet(best)end return true end local function glide()if _G.SXE_FloatToBase then pcall(_G.SXE_FloatToBase)end end local flashBusy=false local function findFlasher()local char=LocalPlayer.Character local bp=LocalPlayer:FindFirstChildOfClass('Backpack')for _,c in ipairs({char,bp})do if c then for _,t in ipairs(c:GetChildren())do if t:IsA('Tool')and(t.Name=='Flash Teleport'or string.find(string.lower(t.Name),'flash',1,true))then return t end end end end return nil end local function flash()if flashBusy then return end local tool=findFlasher()if not tool then return end local char=LocalPlayer.Character local hum=char and char:FindFirstChildOfClass('Humanoid')if not hum then return end flashBusy=true if tool.Parent~=char then pcall(function()hum:EquipTool(tool)end)local t0=os.clock()while tool.Parent~=char and os.clock()-t0<0.5 do RunService.Heartbeat:Wait()end end pcall(function()tool:Activate()end)flashBusy=false end _G.__Kxm_Flash=flash local waveConn,wavePulse local function setWave(enabled)Config.WaveriderSpeedEnabled=enabled if waveConn then waveConn:Disconnect()waveConn=nil end if not enabled then return end local lastTick=0 waveConn=RunService.Heartbeat:Connect(function()if _G.__SXE_VelFlying or _G.__SXE_TPStarted or _G.isCloning or _G.ElsInvisActive or wavePulse or _G.SXE_Floating then return end local now=tick()if now-lastTick<0.066 then return end lastTick=now local c=LocalPlayer.Character if not c then return end local hum=c:FindFirstChildOfClass('Humanoid')local hrp=c:FindFirstChild('HumanoidRootPart')if not hum or not hrp then return end if not c:FindFirstChild("Witch's Broom")then local tb=LocalPlayer.Backpack:FindFirstChild("Witch's Broom")if tb then pcall(function()hum:EquipTool(tb)end)end end if not c:FindFirstChild("Witch's Broom")then return end for _,o in ipairs(hrp:GetChildren())do if o.Name=='FlightHold'or o.Name=='FlightPower'or o.Name=='FlightSpin'then pcall(o.Destroy,o)end end if hum.PlatformStand then hum.PlatformStand=false end pcall(function()local an=hum:FindFirstChildOfClass('Animator')for _,tr in ipairs((an or hum):GetPlayingAnimationTracks())do if string.find(string.lower(tr.Name),'sit',1,true)then tr:Stop()end end end)local spd=tonumber(Config.WaveriderSpeed)or 140 local md=hum.MoveDirection if md.Magnitude>0 then hrp.AssemblyLinearVelocity=Vector3.new(md.X*spd,hrp.AssemblyLinearVelocity.Y,md.Z*spd)else hrp.AssemblyLinearVelocity=Vector3.new(0,hrp.AssemblyLinearVelocity.Y,0)end end)end local function toggleWave()setWave(not Config.WaveriderSpeedEnabled)if Config.WaveriderSpeedEnabled then task.spawn(function()local c=LocalPlayer.Character local hum=c and c:FindFirstChildOfClass('Humanoid')local hrp=c and c:FindFirstChild('HumanoidRootPart')local tb=c and(c:FindFirstChild("Witch's Broom")or LocalPlayer.Backpack:FindFirstChild("Witch's Broom"))if not(hum and hrp and tb)then return end wavePulse=true local t0,lastAct=os.clock(),-math.huge while os.clock()-t0<2 and LocalPlayer.Character==c and Config.WaveriderSpeedEnabled and not _G.__SXE_TPStarted do if hum.PlatformStand or hrp:FindFirstChild('FlightHold')or hrp:FindFirstChild('FlightPower')or hrp:FindFirstChild('FlightSpin')then break end if tb.Parent~=c then pcall(function()hum:EquipTool(tb)end)end if tb.Parent==c and os.clock()-lastAct>0.05 then pcall(function()tb:Activate()end)lastAct=os.clock()end RunService.Heartbeat:Wait()end wavePulse=nil end)end end if Config.WaveriderSpeedEnabled then setWave(true)end do local lastJump=0 RunService.Heartbeat:Connect(function()if not Config.InfiniteJump or _G.__SXE_VelFlying or _G.__SXE_TPStarted or _G.SXE_Floating then return end if not UIS:IsKeyDown(Enum.KeyCode.Space)or UIS:GetFocusedTextBox()then return end local now=tick()if now-lastJump<0.1 then return end local c=LocalPlayer.Character if not c then return end local hrp=c:FindFirstChild('HumanoidRootPart')local hum=c:FindFirstChildOfClass('Humanoid')if not hrp or not hum or hum.Health<=0 then return end lastJump=now hrp.AssemblyLinearVelocity=Vector3.new(hrp.AssemblyLinearVelocity.X,55,hrp.AssemblyLinearVelocity.Z)end)end local KEYFILE='Kxm_keys.json'local ACTIONS={{id='ui',name='Open Menu',def='RightShift'},{id='steal',name='Steal Nearest',def='NONE'},{id='glide',name='Glide To Base',def='NONE'},{id='flash',name='Flash',def='F'},{id='wave',name='Wave Speed',def='Q'},{id='clone',name='Clone',def='V'},{id='invis',name='Invisible Steal',def='NONE'}}local KB={}for _,a in ipairs(ACTIONS)do KB[a.id]=a.def end pcall(function()if isfile and readfile and isfile(KEYFILE)then local d=HS:JSONDecode(readfile(KEYFILE))if type(d)=='table'then for k,v in pairs(d)do if KB[k]~=nil and type(v)=='string'then KB[k]=(v==''and'NONE'or v)end end end end end)local function saveKeys()pcall(function()if writefile then writefile(KEYFILE,HS:JSONEncode(KB))end end)end local function paintAll()paint(bKick,'AUTO KICK',_G.SXE_AutoKick==true)paint(bJump,'INFINITE JUMP',Config.InfiniteJump==true)paint(bWave,"WITCH'S BROOM SPEED ("..(KB.wave or'Q')..')',Config.WaveriderSpeedEnabled==true)paint(bClone,'AUTO CLONE ('..(KB.clone or'V')..')',Config.AutoClone~=false)paint(bInv,'INV STEAL',_G.ElsInvisAuto~=false)paint(bPrio,'PRIO ONLY',_G.SXE_PrioOnly~=false)if _G.SXE_PaintWalk then _G.SXE_PaintWalk()end if _G.SXE_PaintSky then _G.SXE_PaintSky()end end hook(bKick.MouseButton1Click,function()_G.SXE_AutoKick=not _G.SXE_AutoKick if _G.SXE_SaveAutoKick then _G.SXE_SaveAutoKick()end paintAll()end)hook(bJump.MouseButton1Click,function()Config.InfiniteJump=not Config.InfiniteJump paintAll()end)hook(bWave.MouseButton1Click,function()toggleWave()paintAll()end)hook(bClone.MouseButton1Click,function()Config.AutoClone=not(Config.AutoClone~=false)paintAll()end)hook(bInv.MouseButton1Click,function()if _G.ElsInvisSet then pcall(_G.ElsInvisSet,not(_G.ElsInvisAuto~=false))end paintAll()end)hook(bPrio.MouseButton1Click,function()if _G.SXE_PrioOnly~=false then _G.SXE_PrioOnly=false else _G.SXE_PrioOnly=true end if _G.SXE_Mark then pcall(_G.SXE_Mark,'PRIO ONLY '..(_G.SXE_PrioOnly and 'ON (only priority brainrots)' or 'OFF (any brainrot allowed)')) end if _G.SXE_ScanPets then pcall(_G.SXE_ScanPets) end paintAll()end)local ACT={ui=function()g.Enabled=not g.Enabled local targets=pg:FindFirstChild('SXEStealTarget')if targets then targets.Enabled=g.Enabled end end,steal=function()task.spawn(stealNearest)end,glide=glide,flash=function()task.spawn(flash)end,wave=function()toggleWave()paintAll()end,clone=function()if Config.AutoClone~=false then task.spawn(instantClone)end end,invis=function()if _G.ElsInvisToggle then pcall(_G.ElsInvisToggle)end paintAll()end}_G.SXE_ExtraActions={Broom=ACT.wave,Clone=ACT.clone}_G.SXE_GetLegacyKeybinds=function()return{Broom=KB.wave,Clone=KB.clone}end _G.SXE_ApplyKeybinds=function(keys)local reserved={}for _,key in pairs(keys)do if key~='None'and key~='NONE'then reserved[key]=true end end KB.wave=keys.Broom=='None'and'NONE'or keys.Broom KB.clone=keys.Clone=='None'and'NONE'or keys.Clone for _,action in ipairs(ACTIONS)do if action.id~='wave'and action.id~='clone'and reserved[KB[action.id] ]then KB[action.id]='NONE'end end Config.WaveriderSpeedKey=keys.Broom if _G.ElsKeys then _G.ElsKeys.Broom=keys.Broom _G.ElsKeys.Clone=keys.Clone end saveKeys()paintAll()end if type(_G.SXE_Keys)=='table'then _G.SXE_ApplyKeybinds(_G.SXE_Keys)end hook(UIS.InputBegan,function(input,processed)if processed or _G.__SXE_Binding or UIS:GetFocusedTextBox()then return end if input.UserInputType~=Enum.UserInputType.Keyboard then return end for _,action in ipairs(ACTIONS)do if _G.__SXE_ExtrasReady and(action.id=='wave'or action.id=='clone')then continue end local key=KB[action.id]if key and key~='NONE'and key~=''and input.KeyCode.Name==key then if ACT[action.id]then pcall(ACT[action.id])end end end end)paintAll()task.spawn(function()while g.Parent do paintAll()task.wait(0.15)end end)_G.__SXE_MainUIReadyAt=os.clock()]]task.spawn(function()local f=loadstring([[local LocalPlayer=...local pg=LocalPlayer:FindFirstChild('PlayerGui')or LocalPlayer:WaitForChild('PlayerGui',8)if not pg then return end local old=pg:FindFirstChild('SXEStealTarget')if old then old:Destroy()end local g=Instance.new('ScreenGui')g.Name='SXEStealTarget'g.ResetOnSpawn=false g.IgnoreGuiInset=true g.Parent=pg local GD={}local function _rq(m)if not m then return nil end local ok,r=pcall(require,m)if ok and type(r)=='table'then return r end if getrenv then local o2,r2=pcall(getrenv().require,m)if o2 and type(r2)=='table'then return r2 end end return nil end local function genOf(p)if type(_G.Kxm_Gen)=='function'then local ok,v=pcall(_G.Kxm_Gen,p.index,p.mutation,p.traits)if ok and tonumber(v)and v>0 then return v end end if not GD.AD then pcall(function()local d=game:GetService('ReplicatedStorage'):FindFirstChild('Datas')if not d then return end GD.AD=_rq(d:FindFirstChild('Animals'))GD.MD=_rq(d:FindFirstChild('Mutations'))GD.TD=_rq(d:FindFirstChild('Traits'))end)end local a=type(GD.AD)=='table'and GD.AD[p.index]if type(a)~='table'or not tonumber(a.Generation)then return nil end local m=1 local mu=p.mutation if mu and mu~=''and mu~='None'and type(GD.MD)=='table'then local x=GD.MD[mu]if type(x)=='table'and tonumber(x.Modifier)then m=m+x.Modifier end end if type(p.traits)=='table'and type(GD.TD)=='table'then for k,v in pairs(p.traits)do local nm=(type(v)=='string'and v)or(type(v)=='table'and(v.Name or v.name or v.Trait or v.Id))or(type(k)=='string'and v and k)or nil local x=type(nm)=='string'and GD.TD[nm]if type(x)=='table'and tonumber(x.MultiplierModifier)then m=m+x.MultiplierModifier end end end return a.Generation*m end local function fmtGen(v)v=tonumber(v)if not v then return''end for _,u in ipairs({{1e12,'T'},{1e9,'B'},{1e6,'M'},{1e3,'K'}})do if v>=u[1]then return string.format('$%.1f%s/s',v/u[1],u[2])end end return'$'..math.floor(v)..'/s'end _G.SXE_GenOf=genOf _G.SXE_FmtGen=fmtGen _G.SXE_PetInfo=function(plot,slot)local L=(getgenv and getgenv().Lobby)or _G.Lobby local d=type(L)=='table'and L[tostring(plot)]local list=type(d)=='table'and d.AnimalList if type(list)~='table'then return nil end local ad=list[tonumber(slot)]or list[tostring(slot)]if type(ad)~='table'or type(ad.Index)~='string'then return nil end local m=ad.Mutation or ad.mutation or ad.Mut if type(m)=='table'then m=m.Name or m.Index or m.Type or m[1]end if type(m)~='string'or m==''or m=='None'then m=nil end local gv=genOf({index=ad.Index,mutation=m or'',traits=ad.Traits or ad.traits or ad.TraitList or ad.traitList})return ad.Index,m,gv and fmtGen(gv)or nil end local OFF=Color3.fromRGB(30,30,36)local ON=Color3.fromRGB(40,30,66)local PUR=Color3.fromRGB(122,199,255)do local LW,RH,MAXI,ISZ=300,42,12,14 local function mk(c,pr,par)local o=Instance.new(c)for k,v in pairs(pr)do o[k]=v end o.Parent=par return o end local box=mk('Frame',{Name='StealTarget',Size=UDim2.fromOffset(LW,330),Position=UDim2.new(1,-188-LW,0,72),BackgroundColor3=Color3.fromRGB(17,17,21),BackgroundTransparency=0.02,BorderSizePixel=0,Active=true,Draggable=true,Visible=true},g)mk('UICorner',{CornerRadius=UDim.new(0,8)},box)mk('UIStroke',{Color=Color3.fromRGB(48,48,58),Thickness=1,Transparency=0.2},box)mk('TextLabel',{BackgroundTransparency=1,Position=UDim2.fromOffset(0,6),Size=UDim2.new(1,0,0,18),Font=Enum.Font.GothamBold,TextSize=15,TextColor3=Color3.fromRGB(255,255,255),Text='Pingisreal Hub'},box)mk('TextLabel',{BackgroundTransparency=1,Position=UDim2.fromOffset(0,24),Size=UDim2.new(1,0,0,14),Font=Enum.Font.Gotham,TextSize=11,TextColor3=Color3.fromRGB(150,150,162),Text='Steal Target'},box)do local bd=mk('TextLabel',{Name='ModeBadge',Position=UDim2.fromOffset(10,10),Size=UDim2.fromOffset(44,20),BackgroundColor3=PUR,BorderSizePixel=0,Font=Enum.Font.GothamBold,TextSize=11,TextColor3=Color3.fromRGB(255,255,255),Text='PRIO',ZIndex=3},box)mk('UICorner',{CornerRadius=UDim.new(0,5)},bd)local NEARC=Color3.fromRGB(255,150,40)task.spawn(function()local last while bd.Parent do local m=_G.SXE_GrabMode=='NEAR'and'NEAR'or'PRIO'if m~=last then last=m bd.Text=m bd.BackgroundColor3=(m=='NEAR')and NEARC or PUR end task.wait(0.15)end end)end local dv=mk('Frame',{BorderSizePixel=0,BackgroundColor3=PUR,Position=UDim2.fromOffset(12,42),Size=UDim2.new(1,-24,0,2)},box)mk('UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,1)})},dv)local sf=mk('ScrollingFrame',{Size=UDim2.new(1,-12,1,-56),Position=UDim2.fromOffset(6,50),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=PUR,CanvasSize=UDim2.fromOffset(0,0)},box)local empty=mk('TextLabel',{Size=UDim2.new(1,0,0,RH),BackgroundTransparency=1,TextColor3=Color3.fromRGB(150,150,150),Font=Enum.Font.GothamMedium,TextSize=11,Text='',Visible=false},sf)local function icons(p)if not GD.TD then pcall(function()local d=game:GetService('ReplicatedStorage'):FindFirstChild('Datas')if not d then return end GD.AD=GD.AD or _rq(d:FindFirstChild('Animals'))GD.MD=GD.MD or _rq(d:FindFirstChild('Mutations'))GD.TD=_rq(d:FindFirstChild('Traits'))end)end local out={}local function add(t,nm)if type(t)~='table'or type(nm)~='string'then return end local x=t[nm]if type(x)~='table'then local l=string.lower(nm)for k,v in pairs(t)do if type(k)=='string'and string.lower(k)==l then x=v break end end end if type(x)=='table'and x.Icon then local s=tostring(x.Icon)if s:match('^%d+$')then s='rbxassetid://'..s end out[#out+1]=s end end local mu=p.mutation if type(mu)=='string'and mu~=''and mu~='None'and mu~='Normal'then add(GD.MD,mu)end if type(p.traits)=='table'then for k,v in pairs(p.traits)do local nm=(type(v)=='string'and v)or(type(v)=='table'and(v.Name or v.name or v.Trait or v.Id))or(type(k)=='string'and v and k)or nil add(GD.TD,nm)end end return out end _G.SXE_PetIcons=icons local function esc(s)return(tostring(s):gsub('&','&amp;'):gsub('<','&lt;'):gsub('>','&gt;'))end local rows,data={},{}local function rowAt(i)if rows[i]then return rows[i]end local b=mk('TextButton',{Size=UDim2.new(1,-4,0,RH-4),Position=UDim2.fromOffset(0,(i-1)*RH),BackgroundColor3=OFF,BorderSizePixel=0,AutoButtonColor=false,Text=''},sf)mk('UICorner',{CornerRadius=UDim.new(0,6)},b)local st=mk('UIStroke',{Color=PUR,Thickness=1,Transparency=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},b)local t=mk('TextLabel',{BackgroundTransparency=1,Position=UDim2.fromOffset(8,4),Size=UDim2.new(1,-16,0,16),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,RichText=true,TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=13,Text=''},b)local l2=mk('Frame',{BackgroundTransparency=1,Position=UDim2.fromOffset(8,22),Size=UDim2.new(1,-16,0,15),ClipsDescendants=true},b)mk('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,4)},l2)local sl=mk('Frame',{BackgroundColor3=Color3.fromRGB(52,52,60),BorderSizePixel=0,Size=UDim2.fromOffset(0,14),AutomaticSize=Enum.AutomaticSize.X,LayoutOrder=0},l2)mk('UICorner',{CornerRadius=UDim.new(0,4)},sl)mk('UIPadding',{PaddingLeft=UDim.new(0,5),PaddingRight=UDim.new(0,5)},sl)local slt=mk('TextLabel',{BackgroundTransparency=1,Size=UDim2.fromOffset(0,14),AutomaticSize=Enum.AutomaticSize.X,Font=Enum.Font.GothamMedium,TextSize=10,TextColor3=Color3.fromRGB(200,200,210),Text=''},sl)local ic={}for k=1,MAXI do ic[k]=mk('ImageLabel',{Name='I'..k,LayoutOrder=k,Size=UDim2.fromOffset(ISZ,ISZ),BackgroundTransparency=1,BorderSizePixel=0,ScaleType=Enum.ScaleType.Fit,Visible=false},l2)end local h=mk('TextLabel',{BackgroundTransparency=1,Position=UDim2.fromOffset(8,RH-4),Size=UDim2.new(1,-16,0,13),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,TextColor3=Color3.fromRGB(255,150,60),Font=Enum.Font.GothamMedium,TextSize=10,Visible=false},b)b.MouseButton1Click:Connect(function()local p=data[i]if not p or LocalPlayer:GetAttribute("Stealing")then return end local key=tostring(p.plot)..":"..tostring(p.slot)if _G.__KXM_ClickKey==key then return end if _G.SXE_ClickSwitch~=false and(_G.__SXE_TPStarted or _G.__SXE_Holding or _G.__KXM_ClickKey)and not LocalPlayer:GetAttribute("Stealing")then local cur=_G.SXE_GetTarget and _G.SXE_GetTarget()if cur and tostring(cur.plot)==tostring(p.plot)and tostring(cur.slot)==tostring(p.slot)then return end if _G.SXE_Mark then _G.SXE_Mark("Steal Target click: switching the grab to "..tostring(p.name))end if _G.SXE_ArmPet then pcall(_G.SXE_ArmPet,p)end _G.__SXE_GtbGen=(_G.__SXE_GtbGen or 0)+1 _G.__SXE_NoRedo="switched target"_G.__SXE_AbortHold=true _G.__SXE_ClickSwitchTo=p task.spawn(function()local t0=os.clock()while(_G.__SXE_TPStarted or _G.__SXE_Holding or _G.__KXM_ClickKey)and os.clock()-t0<(tonumber(_G.SXE_ClickSwitchWait)or 6)do if _G.__SXE_ClickSwitchTo~=p then return end _G.__SXE_AbortHold=true task.wait()end if _G.__SXE_ClickSwitchTo~=p then return end _G.__SXE_ClickSwitchTo=nil _G.__SXE_AbortHold=nil if LocalPlayer:GetAttribute("Stealing")then return end local far2=true pcall(function()local c=LocalPlayer.Character local h=c and c:FindFirstChild("HumanoidRootPart")local pos=p.position or p.plotHint if h and typeof(pos)=="Vector3"then far2=(h.Position-pos).Magnitude>(tonumber(_G.SXE_ClickTPMin)or 35)end end)if _G.SXE_ArmPet then pcall(_G.SXE_ArmPet,p)end local d2=0 pcall(function()local c=LocalPlayer.Character local h=c and c:FindFirstChild("HumanoidRootPart")local pos=p.position or p.plotHint if h and typeof(pos)=="Vector3"then d2=(h.Position-pos).Magnitude end end)local r2=nil if _G.SXE_ClickFastGo~=false and _G.SXE_ClickGo and d2<=(tonumber(_G.SXE_ClickFastMax)or 100)then r2=_G.SXE_ClickGo(p)end if r2==true or r2=="floor"then elseif far2 and _G.SXE_ClickTP~=false and _G.SXE_DoVelocityTP then p.__noClone=(_G.SXE_ClickNoClone~=false)or nil pcall(_G.SXE_DoVelocityTP,p)elseif _G.SXE_GoToPet then _G.SXE_GoToPet(p)end end)return end _G.__SXE_GtbGen=(_G.__SXE_GtbGen or 0)+1 if _G.SXE_ArmPet then pcall(_G.SXE_ArmPet,p)end local far=true pcall(function()local c=LocalPlayer.Character local h=c and c:FindFirstChild("HumanoidRootPart")local pos=p.position or p.plotHint if h and typeof(pos)=="Vector3"then far=(h.Position-pos).Magnitude>(tonumber(_G.SXE_ClickTPMin)or 35)end end)local fastOk=false if _G.SXE_ClickFastGo~=false and _G.SXE_ClickGo and not _G.__SXE_TPStarted then local d=0 pcall(function()local c=LocalPlayer.Character local h=c and c:FindFirstChild("HumanoidRootPart")local pos=p.position or p.plotHint if h and typeof(pos)=="Vector3"then d=(h.Position-pos).Magnitude end end)if d<=(tonumber(_G.SXE_ClickFastMax)or 100)then local r=_G.SXE_ClickGo(p)fastOk=r==true or r=="floor" end end if fastOk then elseif far and _G.SXE_ClickTP~=false and _G.SXE_DoVelocityTP and not _G.__SXE_TPStarted then if _G.SXE_Mark then _G.SXE_Mark("Steal Target click: TP to "..tostring(p.name))end p.__noClone=(_G.SXE_ClickNoClone~=false)or nil task.spawn(pcall,_G.SXE_DoVelocityTP,p)elseif _G.SXE_GoToPet then _G.SXE_GoToPet(p)end end)rows[i]={b=b,t=t,slt=slt,ic=ic,h=h,st=st}return rows[i]end local function paintRows()local tg=_G.SXE_GetTarget and _G.SXE_GetTarget()for i,p in ipairs(data)do local r=rows[i]if r then local on=tg~=nil and tostring(tg.plot)==p.plot and tostring(tg.slot)==p.slot r.b.BackgroundColor3=on and ON or OFF r.st.Transparency=on and 0.15 or 1 end end end _G.SXE_PaintTargets=paintRows _G.SXE_ShowTargets=function(list)data=type(list)=='table'and list or{}local held=type(_G.SXE_HeldBy)=='table'and _G.SXE_HeldBy or{}local y=0 for i,p in ipairs(data)do local r=rowAt(i)local gt=fmtGen(genOf(p))local tx='<font color="#9B6BFF">#'..i..'</font>  '..(gt~=''and('<font color="#4FDC78">'..gt..'</font>  ')or'')..esc(p.name)..(function()if not GD.AD then pcall(function()local d=game:GetService('ReplicatedStorage'):FindFirstChild('Datas')if d then GD.AD=_rq(d:FindFirstChild('Animals'))end end)end local a=type(GD.AD)=='table'and GD.AD[p.index or p.name]local rar=type(a)=='table'and tostring(a.Rarity or a.rarity or'')or''local mu=tostring(p.mutation or'')if string.upper(rar)=='OG'or string.upper(mu)=='OG'then return'  <font color="#FFD23C">OG</font>'end return''end)()if r.t.Text~=tx then r.t.Text=tx end local sx='Slot '..tostring(p.slot)if r.slt.Text~=sx then r.slt.Text=sx end local ok,list2=pcall(icons,p)list2=ok and list2 or{}for k=1,MAXI do local im,v=r.ic[k],list2[k]if v then if im.Image~=v then im.Image=v end im.Visible=true else im.Visible=false end end local who=held[tostring(p.plot)..':'..tostring(p.slot)]local hgt=who and(RH+12)or RH r.b.Position=UDim2.fromOffset(0,y)r.b.Size=UDim2.new(1,-4,0,hgt-4)r.h.Visible=who~=nil if who then r.h.Text='Held by: '..tostring(who)end r.b.Visible=true y=y+hgt end for i=#data+1,#rows do rows[i].b.Visible=false end empty.Visible=false sf.CanvasSize=UDim2.fromOffset(0,y)paintRows()end _G.SXE_RefreshHeld=function()pcall(_G.SXE_ShowTargets,data)end LocalPlayer:GetAttributeChangedSignal('Stealing'):Connect(function()task.defer(paintRows)end)if _G.__SXE_LastTargets then pcall(_G.SXE_ShowTargets,_G.__SXE_LastTargets)end _G.ElsInvisActive=_G.ElsInvisActive or false _G.ElsInvisAuto=_G.ElsInvisAuto or false _G.ElsInvisSet=_G.ElsInvisSet or function()end _G.ElsInvisToggle=_G.ElsInvisToggle or function()end _G.ElsInvisHeight=_G.ElsInvisHeight or function(v)return v or 4 end _G.SXE_GetPrio=_G.SXE_GetPrio or function()return Config.PriorityList or{}end _G.SXE_SetPrio=_G.SXE_SetPrio or function(list)if type(list)~='table'then return end Config.PriorityList=list pcall(function()if writefile then writefile('SXE_prio.json',game:GetService('HttpService'):JSONEncode(list))end end)if _G.SXE_ScanPets then pcall(_G.SXE_ScanPets)end end _G.SXE_Walk=_G.SXE_Walk or{on=false,v=22}task.spawn(function()task.wait(2)while g.Parent do if not(_G.__SXE_TPStarted or _G.__SXE_VelFlying or _G.isCloning)and type(_G.SXE_ScanPets)=='function'then pcall(_G.SXE_ScanPets)end if _G.SXE_RefreshHeld then pcall(_G.SXE_RefreshHeld)end task.wait(1)end end)end]])if f then f(LocalPlayer)end end)_G.SXE_At8(function()local f=loadstring(__sxePanel)if f then f(LocalPlayer,Config,RunService,instantClone)end end)do local source=[=[local LP,Config,RunService,instantClone=...local UIS=game:GetService('UserInputService')local HS=game:GetService('HttpService')local pg=LP:FindFirstChild('PlayerGui')or LP:WaitForChild('PlayerGui',8)if not pg then return end if _G.__SXE_ExtrasCleanup then pcall(_G.__SXE_ExtrasCleanup)end for _,name in ipairs({'KxmHUD','KxmLeft'})do local old=pg:FindFirstChild(name)if old then old:Destroy()end end _G.KXM_LeftPanel=nil _G.KXM_AutoKickPS=false local alive,owned,roots=true,{},{}local function hook(signal,fn)local c=signal:Connect(fn)owned[#owned+1]=c return c end local function mark(text)if _G.SXE_Mark then pcall(_G.SXE_Mark,text)end end local function loadFile(name)local ok,value=pcall(function()if isfile and readfile and isfile(name)then return HS:JSONDecode(readfile(name))end end)return ok and type(value)=='table'and value or nil end local function store(name,value)pcall(function()if writefile then writefile(name,HS:JSONEncode(value))end end)end local function mk(c,properties,parent)local o=Instance.new(c)for k,v in pairs(properties)do o[k]=v end o.Parent=parent return o end local function cleanup()if not alive then return end alive=false _G.__SXE_ExtrasReady=false _G.__SXE_Binding=false for _,c in ipairs(owned)do pcall(function()c:Disconnect()end)end for _,gui in ipairs(roots)do pcall(function()gui:Destroy()end)end end _G.__SXE_ExtrasCleanup=cleanup local order={'ManualTP','Nearest','Broom','Clone','Walk','Reset','Sky'}local DEF={ManualTP='T',Nearest='N',Broom='Q',Clone='V',Walk='Z',Reset='X',Sky='S'}local function validKey(value)if value=='None'or value=='NONE'or value==''then return'None'end if type(value)~='string'then return nil end local ok,key=pcall(function()return Enum.KeyCode[value]end)return ok and key and key.Value~=0 and value or nil end local saved=loadFile('SXE_Keys.json')local legacy=_G.SXE_GetLegacyKeybinds and _G.SXE_GetLegacyKeybinds()or{}local K={}local used={}for _,id in ipairs(order)do local value=saved and saved[id]or(_G.SXE_Keys and _G.SXE_Keys[id])or legacy[id]or DEF[id]value=validKey(value)or DEF[id]if value~='None'and used[value]then value='None'end if value~='None'then used[value]=true end K[id]=value end _G.SXE_Keys=K local function saveK()if _G.SXE_ApplyKeybinds then _G.SXE_ApplyKeybinds(K)end store('SXE_Keys.json',K)end saveK()local kickSaved=loadFile('SXE_AutoKick.json')if kickSaved and type(kickSaved.on)=='boolean'then _G.SXE_AutoKick=kickSaved.on end _G.SXE_SaveAutoKick=function()store('SXE_AutoKick.json',{on=_G.SXE_AutoKick==true})end local psSaved=loadFile('Els_PSCode.json')_G.SXE_PSCode=psSaved and type(psSaved.code)=='string'and psSaved.code or _G.SXE_PSCode or''local psToggle=loadFile('SXE_KickToPS.json')if psToggle and type(psToggle.on)=='boolean'then _G.SXE_KickToPS=psToggle.on end _G.SXE_ParsePS=function(value)value=tostring(value or''):gsub('%s','')return value:match('privateServerLinkCode=([%w%-_]+)')or value:match('[?&]code=([%w%-_]+)')or value end _G.SXE_SavePS=function(value)_G.SXE_PSCode=_G.SXE_ParsePS(value)store('Els_PSCode.json',{code=_G.SXE_PSCode})end _G.SXE_SaveKickToPS=function()store('SXE_KickToPS.json',{on=_G.SXE_KickToPS==true})end local function joinPS()local code=_G.SXE_PSCode or''if code==''then mark('kick to PS: no PS code set')return false end local ok,why=pcall(function()game:GetService('ExperienceService'):LaunchExperience({placeId=game.PlaceId,linkCode=code})end)if not ok then mark('join PS failed: '..tostring(why))end return ok end _G.Els_JoinPS=joinPS local function myCount()local L=(getgenv and getgenv().Lobby)or _G.Lobby local data=type(L)=='table'and _G.__SXE_MyPlot and L[tostring(_G.__SXE_MyPlot)]local list=type(data)=='table'and data.AnimalList if type(list)~='table'then return nil end local count=0 for _,value in pairs(list)do if type(value)=='table'then count+=1 end end return count end local function carrying()local value=LP:GetAttribute('Stealing')if value==nil or value==false then local c=LP.Character value=c and c:GetAttribute('Stealing')end return value~=nil and value~=false end local wasCarrying=carrying()local before=wasCarrying and myCount()or nil local deliveryGeneration=0 local function watchDelivery()local nowCarrying=carrying()if nowCarrying==wasCarrying then return end wasCarrying=nowCarrying deliveryGeneration+=1 local generation=deliveryGeneration if nowCarrying then before=myCount()return end local baseline=before before=nil if baseline==nil or not(_G.SXE_AutoKick or _G.SXE_KickToPS)then return end task.spawn(function()local deadline=os.clock()+3 while alive and generation==deliveryGeneration and os.clock()<deadline do if not(_G.SXE_AutoKick or _G.SXE_KickToPS)then return end local count=myCount()if count and count>baseline then if _G.SXE_KickToPS then if(_G.SXE_PSCode or'')==''then mark('kick to PS: set a private-server code first')return end pcall(function()LP:Kick('Brainrot stolen')end)task.spawn(joinPS)else pcall(function()LP:Kick('Brainrot stolen')end)end return end task.wait(0.1)end end)end hook(LP:GetAttributeChangedSignal('Stealing'),watchDelivery)local characterConnection local function watchCharacter(character)if characterConnection then characterConnection:Disconnect()end if character then characterConnection=hook(character:GetAttributeChangedSignal('Stealing'),watchDelivery)end task.defer(watchDelivery)end hook(LP.CharacterAdded,watchCharacter)watchCharacter(LP.Character)local function podPos(pet)local ok,pos=pcall(function()local plots=workspace:FindFirstChild('Plots')local plot=plots and plots:FindFirstChild(tostring(pet.plot))local pods=plot and plot:FindFirstChild('AnimalPodiums')local pod=pods and pods:FindFirstChild(tostring(pet.slot))local base=pod and pod:FindFirstChild('Base')local spawn=base and base:FindFirstChild('Spawn')local attachment=spawn and spawn:FindFirstChild('PromptAttachment')return attachment and attachment.WorldPosition or spawn and spawn.Position end)return ok and pos or nil end local function nearest(pets)local c=LP.Character local root=c and c:FindFirstChild('HumanoidRootPart')if not root then return nil end local best,distance for _,pet in ipairs(pets or{})do local pos=podPos(pet)or pet.position if pos then local d=(pos-root.Position).Magnitude if not distance or d<distance then best,distance=pet,d end end end return best,distance end local function busy()return _G.__SXE_TPStarted or _G.__SXE_VelFlying or _G.isCloning or _G.__SXE_Hopping end local function manualTP()if busy()or not(_G.SXE_ScanPets and _G.SXE_DoVelocityTP)then return end local ok,pets=pcall(_G.SXE_ScanPets)if not(ok and type(pets)=='table'and#pets>0)then return end if _G.SXE_GrabMode=='NEAR'then local pet=nearest(pets)if pet then pets={pet}end end if _G.SXE_ArmPet then pcall(_G.SXE_ArmPet,pets[1])end task.spawn(function()pcall(_G.SXE_DoVelocityTP,pets)end)end local function nearestGrab()if busy()or carrying()or not _G.SXE_ScanPets then return end pcall(_G.SXE_ScanPets)local pet,distance=nearest(_G.__SXE_LastTargets)if pet and distance<=(tonumber(_G.SXE_NearestRange)or 10)and _G.SXE_ArmPet then pcall(_G.SXE_ArmPet,pet)end end local function toggleWalk()local W=_G.SXE_Walk if not W then return end W.on=not W.on store('SXE_Walk.json',W)if _G.SXE_PaintWalk then pcall(_G.SXE_PaintWalk)end end local function reset()local c=LP.Character local h=c and c:FindFirstChildOfClass('Humanoid')if not h or h.Health<=0 then return end _G.__SXE_GtbGen=(_G.__SXE_GtbGen or 0)+1 _G.__SXE_TPStarted=nil _G.__SXE_VelFlying=nil _G.__SXE_FlyPre=nil _G.__SXE_FlyHb=nil local root=c:FindFirstChild('HumanoidRootPart')if root then pcall(function()root.Anchored=false end)end pcall(function()h:SetStateEnabled(Enum.HumanoidStateType.Dead,true)end)pcall(function()h:ChangeState(Enum.HumanoidStateType.Dead)end)pcall(function()h.Health=0 end)end local actions={ManualTP=manualTP,Nearest=function()_G.SXE_GrabMode=_G.SXE_GrabMode=='NEAR'and'PRIO'or'NEAR'if _G.SXE_GrabMode=='NEAR'then nearestGrab()end end,Walk=toggleWalk,Reset=reset,Sky=function()if _G.SXE_SkyToggle then pcall(_G.SXE_SkyToggle)end end,Broom=function()local a=_G.SXE_ExtraActions if a and a.Broom then a.Broom()end end,Clone=function()local a=_G.SXE_ExtraActions if a and a.Clone then a.Clone()end end}hook(UIS.InputBegan,function(input,processed)if processed or _G.__SXE_Binding or UIS:GetFocusedTextBox()or input.UserInputType~=Enum.UserInputType.Keyboard then return end for _,id in ipairs(order)do if K[id]~='None'and input.KeyCode.Name==K[id]then pcall(actions[id])break end end end)local function mountLeft()task.spawn(function()if not alive then return end local pg=LP:FindFirstChild('PlayerGui')or LP:WaitForChild('PlayerGui',8)if not pg then return end local old=pg:FindFirstChild('SXEKeybinds')if old then old:Destroy()end local g=Instance.new('ScreenGui')g.Name='SXEKeybinds'g.ResetOnSpawn=false g.IgnoreGuiInset=true g.Parent=pg roots[#roots+1]=g local function mk(c,pr,par)local o=Instance.new(c)for k,v in pairs(pr)do o[k]=v end o.Parent=par return o end local OFF=Color3.fromRGB(30,30,36)local ON=Color3.fromRGB(40,30,66)local PUR=Color3.fromRGB(150,100,255)local KEYBG=Color3.fromRGB(52,52,60)local rows={{'ManualTP','Manual TP'},{'Nearest','PRIO / NEAR'},{'Broom','Witch Broom Speed'},{'Clone','Clone In'},{'Walk','Walkspeed'},{'Reset','Reset'},{'Sky','Sky'}}local RH=36 local f=mk('Frame',{Name='Panel',Size=UDim2.fromOffset(220,56+#rows*RH+6),Position=UDim2.new(0,12,0.5,-140),BackgroundColor3=Color3.fromRGB(17,17,21),BackgroundTransparency=0.02,BorderSizePixel=0,Active=true},g)mk('UICorner',{CornerRadius=UDim.new(0,8)},f)mk('UIStroke',{Color=Color3.fromRGB(48,48,58),Thickness=1,Transparency=0.2},f)mk('TextLabel',{BackgroundTransparency=1,Position=UDim2.fromOffset(0,6),Size=UDim2.new(1,0,0,18),Font=Enum.Font.GothamBold,TextSize=15,TextColor3=Color3.fromRGB(255,255,255),Text='Pingisreal Hub'},f)mk('TextLabel',{BackgroundTransparency=1,Position=UDim2.fromOffset(0,24),Size=UDim2.new(1,0,0,14),Font=Enum.Font.Gotham,TextSize=11,TextColor3=Color3.fromRGB(150,150,162),Text='Keybinds'},f)local dv=mk('Frame',{BorderSizePixel=0,BackgroundColor3=PUR,Position=UDim2.fromOffset(12,42),Size=UDim2.new(1,-24,0,2)},f)mk('UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,1)})},dv)local EX=3*RH f.Size=UDim2.fromOffset(220,56+#rows*RH+6+EX)do local row=mk('Frame',{Name='AutoKick',Size=UDim2.new(1,-12,0,RH-6),Position=UDim2.fromOffset(6,52),BackgroundColor3=OFF,BorderSizePixel=0},f)mk('UICorner',{CornerRadius=UDim.new(0,6)},row)local stroke=mk('UIStroke',{Color=PUR,Thickness=1,Transparency=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},row)mk('TextLabel',{BackgroundTransparency=1,Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-80,1,0),TextXAlignment=Enum.TextXAlignment.Left,TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=12,Text='Auto Kick'},row)local button=mk('TextButton',{Size=UDim2.fromOffset(54,20),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-6,0.5,0),BackgroundColor3=KEYBG,BorderSizePixel=0,AutoButtonColor=false,Font=Enum.Font.GothamBold,TextSize=11,TextColor3=Color3.fromRGB(255,255,255),Text=''},row)mk('UICorner',{CornerRadius=UDim.new(0,4)},button)local function paintKick()local on=_G.SXE_AutoKick==true button.Text=on and'ON'or'OFF'button.BackgroundColor3=on and ON or KEYBG button.TextColor3=on and PUR or Color3.fromRGB(255,255,255)row.BackgroundColor3=on and ON or OFF stroke.Transparency=on and 0 or 1 end button.MouseButton1Click:Connect(function()_G.SXE_AutoKick=not _G.SXE_AutoKick store('SXE_AutoKick.json',{on=_G.SXE_AutoKick})paintKick()end)paintKick()task.spawn(function()while alive and g.Parent do paintKick()task.wait(0.2)end end)end do local WH=Color3.fromRGB(255,255,255)local r1=mk('Frame',{Size=UDim2.new(1,-12,0,RH-6),Position=UDim2.fromOffset(6,52+RH),BackgroundColor3=OFF,BorderSizePixel=0},f)mk('UICorner',{CornerRadius=UDim.new(0,6)},r1)local st=mk('UIStroke',{Color=PUR,Thickness=1,Transparency=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},r1)mk('TextLabel',{BackgroundTransparency=1,Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-80,1,0),TextXAlignment=Enum.TextXAlignment.Left,TextColor3=WH,Font=Enum.Font.GothamBold,TextSize=12,Text='Kick to PS'},r1)local tb=mk('TextButton',{Size=UDim2.fromOffset(54,20),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-6,0.5,0),BackgroundColor3=KEYBG,BorderSizePixel=0,AutoButtonColor=false,Font=Enum.Font.GothamBold,TextSize=11,TextColor3=WH,Text='OFF'},r1)mk('UICorner',{CornerRadius=UDim.new(0,4)},tb)local function paint()local on=_G.SXE_KickToPS==true tb.Text=on and'ON'or'OFF'tb.BackgroundColor3=on and ON or KEYBG tb.TextColor3=on and PUR or WH r1.BackgroundColor3=on and ON or OFF st.Transparency=on and 0 or 1 end paint()tb.MouseButton1Click:Connect(function()_G.SXE_KickToPS=not _G.SXE_KickToPS if _G.SXE_SaveKickToPS then _G.SXE_SaveKickToPS()end paint()mark('kick to PS '..(_G.SXE_KickToPS and'ON'or'OFF'))end)local r2=mk('Frame',{Size=UDim2.new(1,-12,0,RH-6),Position=UDim2.fromOffset(6,52+2*RH),BackgroundColor3=OFF,BorderSizePixel=0},f)mk('UICorner',{CornerRadius=UDim.new(0,6)},r2)local box=mk('TextBox',{Size=UDim2.new(1,-106,0,20),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,6,0.5,0),BackgroundColor3=KEYBG,BorderSizePixel=0,ClearTextOnFocus=false,ClipsDescendants=true,Font=Enum.Font.GothamMedium,TextSize=11,TextColor3=WH,PlaceholderText='PS link / code',PlaceholderColor3=Color3.fromRGB(120,120,120),TextXAlignment=Enum.TextXAlignment.Left,Text=''},r2)mk('UICorner',{CornerRadius=UDim.new(0,4)},box)mk('UIPadding',{PaddingLeft=UDim.new(0,6)},box)local sb=mk('TextButton',{Size=UDim2.fromOffset(44,20),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-54,0.5,0),BackgroundColor3=KEYBG,BorderSizePixel=0,AutoButtonColor=true,Font=Enum.Font.GothamBold,TextSize=11,TextColor3=WH,Text='Set'},r2)mk('UICorner',{CornerRadius=UDim.new(0,4)},sb)local jb=mk('TextButton',{Size=UDim2.fromOffset(44,20),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-6,0.5,0),BackgroundColor3=ON,BorderSizePixel=0,AutoButtonColor=true,Font=Enum.Font.GothamBold,TextSize=10,TextColor3=PUR,Text='JOIN'},r2)mk('UICorner',{CornerRadius=UDim.new(0,4)},jb)local pending local function mask()local d=_G.SXE_PSCode or''box.Text=(#d>0)and string.rep('\u{2022}',math.min(#d,14))or''end mask()box.Focused:Connect(function()box.Text=_G.SXE_PSCode or''pending=box.Text end)box:GetPropertyChangedSignal('Text'):Connect(function()if box:IsFocused()then pending=box.Text end end)local function commit()if pending and _G.SXE_SavePS then _G.SXE_SavePS(pending)end pending=nil mask()sb.Text='OK'task.delay(1,function()sb.Text='Set'end)mark('PS code saved')end box.FocusLost:Connect(function(enter)if enter then commit()else mask()end end)sb.MouseButton1Click:Connect(commit)jb.MouseButton1Click:Connect(function()if(_G.SXE_PSCode or'')==''then jb.Text='NO CODE'task.delay(1.5,function()jb.Text='JOIN'end)return end jb.Text='...'if _G.Els_JoinPS then pcall(_G.Els_JoinPS)end task.delay(3,function()jb.Text='JOIN'end)end)end local btns,strokes={},{}local waiting=nil local function show(id)local b=btns[id]if not b then return end local st=strokes[id]if waiting==id then b.Text='...'b.BackgroundColor3=ON b.TextColor3=PUR if st then st.Transparency=0 end else b.Text=(K[id]=='None'and'-'or K[id])b.BackgroundColor3=KEYBG b.TextColor3=Color3.fromRGB(255,255,255)if st then st.Transparency=1 end end end for i,r in ipairs(rows)do local id,label=r[1],r[2]local row=mk('Frame',{Size=UDim2.new(1,-12,0,RH-6),Position=UDim2.fromOffset(6,52+EX+(i-1)*RH),BackgroundColor3=OFF,BorderSizePixel=0},f)mk('UICorner',{CornerRadius=UDim.new(0,6)},row)strokes[id]=mk('UIStroke',{Color=PUR,Thickness=1,Transparency=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},row)mk('TextLabel',{BackgroundTransparency=1,Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-80,1,0),TextXAlignment=Enum.TextXAlignment.Left,TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=12,Text=label},row)local b=mk('TextButton',{Size=UDim2.fromOffset(54,20),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-6,0.5,0),BackgroundColor3=KEYBG,BorderSizePixel=0,AutoButtonColor=false,Font=Enum.Font.GothamBold,TextSize=11,TextColor3=Color3.fromRGB(255,255,255),Text=''},row)mk('UICorner',{CornerRadius=UDim.new(0,4)},b)b.MouseEnter:Connect(function()if waiting~=id then b.BackgroundColor3=Color3.fromRGB(66,62,80)end end)b.MouseLeave:Connect(function()show(id)end)btns[id]=b show(id)b.MouseButton1Click:Connect(function()local prev=waiting waiting=(waiting~=id)and id or nil _G.__SXE_Binding=waiting~=nil if prev then show(prev)end show(id)end)end hook(UIS.InputBegan,function(inp)if not waiting then return end if inp.UserInputType~=Enum.UserInputType.Keyboard then return end local id=waiting local nm=inp.KeyCode.Name if nm=='Escape'or nm=='Backspace'then nm='None'end if nm~='None'then for k,v in pairs(K)do if k~=id and v==nm then K[k]='None'show(k)end end end K[id]=nm if id=='Broom'then Config.WaveriderSpeedKey=nm end saveK()waiting=nil show(id)task.defer(function()_G.__SXE_Binding=false end)mark(('keybind %s = %s'):format(id,nm))end)if Config then Config.WaveriderSpeedKey=K.Broom end local drag,ds,sp=false f.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=true ds=i.Position sp=f.Position end end)hook(UIS.InputEnded,function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=false end end)hook(UIS.InputChanged,function(i)if drag and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local d=i.Position-ds f.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y)end end)end)end mountLeft()local old=pg:FindFirstChild('SXE_Hud')if old then old:Destroy()end local hud=mk('ScreenGui',{Name='SXE_Hud',ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=60,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},pg)roots[#roots+1]=hud local root=mk('Frame',{Name='Root',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,8),Size=UDim2.fromOffset(250,30),BackgroundTransparency=1},hud)local bar=mk('Frame',{Name='StatsBar',Size=UDim2.fromOffset(250,30),BackgroundColor3=Color3.fromRGB(22,22,30),BackgroundTransparency=0.08,BorderSizePixel=0},root)mk('UICorner',{CornerRadius=UDim.new(0,4)},bar)mk('UIStroke',{Color=Color3.fromRGB(72,72,92),Thickness=1,Transparency=0.3},bar)local label=mk('TextLabel',{Name='Values',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,RichText=true,Font=Enum.Font.GothamBold,TextSize=14,TextColor3=Color3.fromRGB(255,255,255),Text=''},bar)local frames,elapsed,fps=0,0,0 hook(RunService.RenderStepped,function(dt)frames+=1 elapsed+=dt if elapsed>=0.5 then fps=math.floor(frames/elapsed+0.5)frames,elapsed=0,0 end end)local Stats=game:GetService('Stats')task.spawn(function()while alive and hud.Parent do local ping,net=0,0 pcall(function()ping=Stats.Network.ServerStatsItem['Data Ping']:GetValue()end)pcall(function()net=LP:GetNetworkPing()*1000 end)label.Text=string.format([[<font color="#7AC7FF">FPS</font> %d   <font color="#7AC7FF">PING</font> %dms   <font color="#7AC7FF">NET</font> %dms]],fps,math.floor(ping+0.5),math.floor(net+0.5))task.wait(0.2)end end)_G.__SXE_ExtrasReady=true]=]local epoch=_G.__SXE_ExtrasEpoch task.spawn(function()local function busy()return _G.__SXE_TPStarted or _G.__SXE_VelFlying or _G.isCloning or _G.__SXE_Hopping end repeat if epoch~=_G.__SXE_ExtrasEpoch then return end task.wait(0.25)until _G.__SXE_MainUIReadyAt and os.clock()>=math.max((_G.__SXE_T0 or 0)+12,_G.__SXE_MainUIReadyAt+4)and not busy()local fn,why=loadstring(source)if fn then local ok,err=pcall(fn,LocalPlayer,Config,RunService,instantClone)if not ok then if _G.__SXE_ExtrasCleanup then pcall(_G.__SXE_ExtrasCleanup)end warn('[NEW extras] '..tostring(err))end else warn('[NEW extras] '..tostring(why))end end)end task.spawn(function()local function placed()return _G.__SXE_Placed==true end local fired=false local function try()if fired or _G.__SXE_TPStarted or _G.__SXE_VelFlying then return end local ok,pets=pcall(_G.SXE_ScanPets)if not(ok and type(pets)=='table'and#pets>0)then return end local char=LocalPlayer.Character local hrp=char and char:FindFirstChild('HumanoidRootPart')if not(hrp and placed()and _G.SXE_DoVelocityTP)then return end fired=true if _G.SXE_ArmPet then pcall(_G.SXE_ArmPet,pets[1])end pcall(_G.SXE_DoVelocityTP,pets)end _G.SXE_TryTP=try task.spawn(function()local t0=os.clock()local lim=tonumber(_G.SXE_JoinTPWait)or 20 while not fired and os.clock()-t0<lim do task.wait(0.2)if not fired and not LocalPlayer:GetAttribute('Stealing')then pcall(try)end end end)local L=getgenv and getgenv().LobbyListen if type(L)=='function'then pcall(L,function()task.defer(try)end)end end)do local LP=LocalPlayer local hard=false local humRef=nil local n=0 local stealing=LP:GetAttribute('Stealing')==true LP:GetAttributeChangedSignal('Stealing'):Connect(function()stealing=LP:GetAttribute('Stealing')==true end)local function want()return _G.__SXE_VelFlying or _G.__SXE_TPStarted or _G.isCloning or stealing end local function protect()if not want()then if hard then hard=false local hum=humRef if hum and hum.Parent then pcall(function()hum:SetStateEnabled(Enum.HumanoidStateType.Dead,true)hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,true)hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown,true)end)end humRef=nil end return end n+=1 local hum=humRef if not(hum and hum.Parent)then local char=LP.Character hum=char and char:FindFirstChildOfClass('Humanoid')if not hum then return end humRef=hum end if not hard then hard=true pcall(function()hum.BreakJointsOnDeath=false hum.RequiresNeck=false hum:SetStateEnabled(Enum.HumanoidStateType.Dead,false)hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,false)hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown,false)end)end if n%3~=0 then return end if hum.Health<hum.MaxHealth then hum.Health=hum.MaxHealth end end RunService.PreSimulation:Connect(protect)LP.CharacterAdded:Connect(function()hard=false humRef=nil end)end task.delay(10,function()local XWorkspace=Workspace local orig=setmetatable({},{__mode='k'})local conns={}local loopId=0 local ALPHA=0.5 local FOLDERS={'Base','PlotSign','FriendPanel','Cash','Laser','Decorations','Skin','Unlock','Purchases'}local function setTransparency(instance,alpha,id)if not instance then return end if id~=loopId then return end local function apply(obj)if obj:IsA('BasePart')then if orig[obj]==nil then if obj.Transparency==alpha then orig[obj]=0 else orig[obj]=obj.Transparency end end local o=orig[obj]if o<1 then local target=o+(1-o)*alpha if math.abs(obj.Transparency-target)>0.01 then obj.Transparency=target end end end end apply(instance)for i,child in ipairs(instance:GetDescendants())do apply(child)if i%20==0 then task.wait()if id~=loopId then return end end end end local function trackSubtree(root,alpha,id)if not root or id~=loopId then return end setTransparency(root,alpha,id)if id~=loopId then return end conns[#conns+1]=root.DescendantAdded:Connect(function(obj)if id~=loopId then return end setTransparency(obj,alpha,id)end)end local function processPlot(plot,alpha,id)if not plot or id~=loopId then return end for _,fname in ipairs(FOLDERS)do if id~=loopId then return end trackSubtree(plot:FindFirstChild(fname),alpha,id)end if id~=loopId then return end conns[#conns+1]=plot.ChildAdded:Connect(function(child)if id~=loopId then return end for _,fname in ipairs(FOLDERS)do if child.Name==fname then trackSubtree(child,alpha,id)break end end end)local podiums=plot:FindFirstChild('AnimalPodiums')if podiums then local function processPodium(podium)for _,child in ipairs(podium:GetChildren())do if child.Name=='Claim'then trackSubtree(child,alpha,id)elseif child.Name=='Base'then trackSubtree(child:FindFirstChild('Decorations'),alpha,id)elseif child:IsA('Model')and child.Name~='Decorations'then trackSubtree(child,alpha,id)end end end for _,podium in ipairs(podiums:GetChildren())do processPodium(podium)end conns[#conns+1]=podiums.ChildAdded:Connect(function(podium)if id~=loopId then return end task.wait(0.1)if id~=loopId then return end processPodium(podium)end)end end local function applyAllPlots(alpha,id)local plotsFolder=XWorkspace:FindFirstChild('Plots')if not plotsFolder then return end for _,plot in ipairs(plotsFolder:GetChildren())do if id~=loopId then return end processPlot(plot,alpha,id)task.wait()end conns[#conns+1]=plotsFolder.ChildAdded:Connect(function(plot)if id~=loopId then return end task.wait(0.2)processPlot(plot,alpha,id)end)end local function enable()for _,c in ipairs(conns)do if typeof(c)=='RBXScriptConnection'then c:Disconnect()end end conns={}loopId=loopId+1 local id=loopId task.spawn(function()while id==loopId and not XWorkspace:FindFirstChild('Plots')do task.wait(0.2)end if id~=loopId then return end pcall(applyAllPlots,ALPHA,id)end)end enable()end)]==]if not _G.XenSyncGet then do local _LobbyWrap={}local function _lobby()local g=getgenv and getgenv()return(g and g.Lobby)or _G.Lobby end local function _wrap(name,d)local w=_LobbyWrap[name]if not w then w={}_LobbyWrap[name]=w end w.CacheTable=d return w end _G.XenSyncAll=function()local L=_lobby()local out={}if type(L)=='table'then for name,d in next,L do out[tostring(name)]=_wrap(tostring(name),d)end end return out end _G.XenSyncGet=function(idx)if idx==nil then return nil end local L=_lobby()local d=type(L)=='table'and L[tostring(idx)]if not d then return nil end return _wrap(tostring(idx),d)end _G.SXE_IsPlotChanKey=function(k)return type(k)=='string'and#k>=32 and string.find(k,'-',1,true)~=nil end _G.sProp=function(ch,key)if type(ch)~='table'or key==nil then return nil end local ct=rawget(ch,'CacheTable')if type(ct)~='table'then local okC,c2=pcall(function()return ch.CacheTable end)if okC and type(c2)=='table'then ct=c2 end end if type(ct)~='table'then return nil end local v=rawget(ct,key)if v~=nil then return v end local okV,v2=pcall(function()return ct[key]end)if okV then return v2 end return nil end end end do local fn=loadstring(SRC)if fn then pcall(fn)end end]===]if not _G.ElsKeys then local ac={Clone='V',Broom='Q',Lift='E',Glide='G'}pcall(function()local ad=game:GetService'HttpService'if isfile and readfile and isfile'Els_Keybinds.json'then local ae=ad:JSONDecode(readfile'Els_Keybinds.json')if type(ae)=='table'then for af,ag in pairs(ae)do if ac[af]~=nil and type(ag)=='string'and pcall(function()return Enum.KeyCode[ag]end)then ac[af]=ag end end end end end)_G.ElsKeys=ac end do local W=_G.SXE_Walk or{on=false,v=27}pcall(function()if isfile and readfile and isfile('SXE_Walk.json')then local d=game:GetService('HttpService'):JSONDecode(readfile('SXE_Walk.json'))if type(d)=='table'then if type(d.on)=='boolean'then W.on=d.on end if tonumber(d.v)then W.v=tonumber(d.v)end end end end)W.v=math.clamp(tonumber(W.v)or 27,22,27)_G.SXE_Walk=W end _G.SXE_AutoKick=true local ac=[=[if not game:IsLoaded()then game.Loaded:Wait()end if _G.ElsInvisCleanup then pcall(_G.ElsInvisCleanup)end local Players=game:GetService('Players')local RunService=game:GetService('RunService')local UIS=game:GetService('UserInputService')local HS=game:GetService('HttpService')local LP=Players.LocalPlayer or Players.PlayerAdded:Wait()local globalConns={}local function keep(c)globalConns[#globalConns+1]=c return c end local FILE='Els_Invis.json'local cfg={auto=true,depth=5,angle=180,autoRotate=false,recover=true,cycle=1.8,gap=0,mode='reapply',swapAngle=0,place='floor',skyHeight=4}pcall(function()if isfile and readfile and isfile(FILE)then local d=HS:JSONDecode(readfile(FILE))if type(d)=='table'then if type(d.auto)=='boolean'then cfg.auto=d.auto end if type(d.depth)=='number'then cfg.depth=math.clamp(d.depth,0.5,10)end if type(d.angle)=='number'then cfg.angle=math.clamp(d.angle,180,360)end if type(d.autoRotate)=='boolean'then cfg.autoRotate=d.autoRotate end if type(d.recover)=='boolean'then cfg.recover=d.recover end if type(d.cycle)=='number'then cfg.cycle=math.clamp(d.cycle,0,10)end if type(d.gap)=='number'then cfg.gap=math.clamp(d.gap,0,1)end if d.mode=='reapply'or d.mode=='rotate'or d.mode=='off'then cfg.mode=d.mode end if d.place=='floor'or d.place=='sky'or d.place=='auto'then cfg.place=d.place end if type(d.skyHeight)=='number'then cfg.skyHeight=math.clamp(d.skyHeight,0,30)end if type(d.swapAngle)=='number'then cfg.swapAngle=math.clamp(d.swapAngle,0,360)end end end end)cfg.place='sky'cfg.skyHeight=7.5 cfg.auto=true local function save()pcall(function()if writefile then writefile(FILE,HS:JSONEncode(cfg))end end)end _G.ElsInvisDepth=cfg.depth _G.ElsInvisAngle=cfg.angle _G.ElsInvisAutoDelay=0.1 _G.ElsInvisActive=false _G.ElsInvisAuto=cfg.auto do local active,conns=false,{}local realHRP,cloneHRP,hip local restarting=false local start,stop _G.ElsInvisCycle=cfg.cycle _G.ElsInvisCycleGap=cfg.gap local wanted,since=false,0 local swapUntil=0 local function textHasMe(s)if type(s)~='string'or s==''then return false end s=string.lower(s)return s:find(string.lower(LP.DisplayName),1,true)~=nil or s:find(string.lower(LP.Name),1,true)~=nil end local mineCache=setmetatable({},{__mode='k'})local function isMine(plot)local c=mineCache[plot]if c and os.clock()-c.t<5 then return c.v end local v=false local sign=plot:FindFirstChild('PlotSign')if sign then local yb=sign:FindFirstChild('YourBase',true)if yb and(yb:IsA('BillboardGui')or yb:IsA('SurfaceGui'))and yb.Enabled then v=true end if not v then for _,d in ipairs(sign:GetDescendants())do if d:IsA('TextLabel')and textHasMe(d.Text)then v=true break end end end end mineCache[plot]={v=v,t=os.clock()}return v end local STRUCT={Base=true,Floor=true,Wall=true,Roof=true,SecondFloor=true,ThirdFloor=true,MainRoot=true,Spawn=true,AnimalPodiums=true,['structure base home']=true,Skin=true}local boxes=setmetatable({},{__mode='k'})local function plotBox(plot)local b=boxes[plot]if b and os.clock()-b.t<15 then return b end local ref=plot:GetPivot()local mn,mx=Vector3.new(math.huge,math.huge,math.huge),Vector3.new(-math.huge,-math.huge,-math.huge)local n=0 local function addPart(p)local cf,s=ref:ToObjectSpace(p.CFrame),p.Size/2 for _,sx in ipairs({-1,1})do for _,sy in ipairs({-1,1})do for _,sz in ipairs({-1,1})do local v=cf*Vector3.new(s.X*sx,s.Y*sy,s.Z*sz)mn=Vector3.new(math.min(mn.X,v.X),math.min(mn.Y,v.Y),math.min(mn.Z,v.Z))mx=Vector3.new(math.max(mx.X,v.X),math.max(mx.Y,v.Y),math.max(mx.Z,v.Z))end end end n=n+1 end for _,ch in ipairs(plot:GetChildren())do if STRUCT[ch.Name]then if ch:IsA('BasePart')then addPart(ch)end for _,d in ipairs(ch:GetDescendants())do if n>600 then break end if d:IsA('BasePart')then addPart(d)end end end end if n==0 then local ok,cf,size=pcall(function()return plot:GetBoundingBox()end)if not ok then return nil end ref,mn,mx=cf,-size/2,size/2 end b={ref=ref,mn=mn,mx=mx,t=os.clock()}boxes[plot]=b return b end local function inPlot(plot,pos,pad)local b=plotBox(plot)if not b then return false end local lp=b.ref:PointToObjectSpace(pos)return lp.X>=b.mn.X-pad and lp.X<=b.mx.X+pad and lp.Z>=b.mn.Z-pad and lp.Z<=b.mx.Z+pad and lp.Y>=b.mn.Y-8 and lp.Y<=b.mx.Y+15 end local victimPlot=nil local function plotAt(pos,pad)local plots=workspace:FindFirstChild('Plots')if not plots then return nil end for _,p in ipairs(plots:GetChildren())do if p:IsA('Model')or p:IsA('Folder')then if not isMine(p)and inPlot(p,pos,pad)then return p end end end return nil end local function rootPos()local c=LP.Character local r=c and(c.PrimaryPart or c:FindFirstChild('HumanoidRootPart'))return r and r.Position end keep(LP:GetAttributeChangedSignal('Stealing'):Connect(function()if LP:GetAttribute('Stealing')==true then local pos=rootPos()victimPlot=pos and plotAt(pos,4)or nil else victimPlot=nil end end))local inBaseCache,inBaseAt=false,0 local function inVictimBase(pos)local now=os.clock()if now-inBaseAt<0.1 then return inBaseCache end inBaseAt=now if not pos then inBaseCache=false return false end local pad=inBaseCache and 3 or 0 local ok,res=pcall(function()if victimPlot and victimPlot.Parent then return inPlot(victimPlot,pos,pad)end local p=plotAt(pos,pad)if p and LP:GetAttribute('Stealing')==true then victimPlot=p end return p~=nil end)inBaseCache=ok and res==true return inBaseCache end local function curPlace(pos)if cfg.place=='auto'then return inVictimBase(pos)and'sky'or'floor'end return cfg.place=='sky'and'sky'or'floor'end local lastPlace=nil local POSE_ID=[[http=52E4B792-A760-4861-A2F1-E8D025DA910F&12334BC0-59C9-4397-A418-E6F6B91918B3&DBBB80B3-B171-42AF-9183-2D7E986CB6DF&9D62FD73-2CD4-4432-AD1F-7B0621F60FDE&F57F8527-8E86-4A90-8F8C-A99C8D78C57C&824365C2-3AD4-40D7-B01C-560A55E94D53&id=99304685759272]]local POSE_TIME=0.8 local charHeight=0 local oldBreak,deadOff=nil,false local poseAnim,poseTrack,poseAnimator,poseConn local shadowWM,shadowAnimator,realAnimator local shadowPairs,shadowConns,shadowTracks,shadowSeen,shadowTick={},{},{},{},0 local stealChangedAt=-math.huge local function add(c)conns[#conns+1]=c end local function clearConns()for _,c in ipairs(conns)do pcall(function()c:Disconnect()end)end conns={}end local function hui()local ok,h=pcall(function()return gethui and gethui()end)if ok and h then return h end return game:GetService('CoreGui')end local function depthStuds()return math.clamp(tonumber(_G.ElsInvisDepth)or 5,0.5,10)*0.5 end local function measureHeight(char)local lo,hi=math.huge,-math.huge for _,p in ipairs(char:GetDescendants())do if p:IsA('BasePart')and p~=cloneHRP then lo=math.min(lo,p.Position.Y-p.Size.Y/2)hi=math.max(hi,p.Position.Y+p.Size.Y/2)end end charHeight=math.max(hi-lo,0)end local function angle()if os.clock()<swapUntil then return math.clamp(tonumber(cfg.swapAngle)or 0,0,360)end if cfg.autoRotate then local d=depthStuds()if charHeight<=0 or charHeight<=d then return 180 end return math.clamp(180+math.deg(math.asin(1-d/charHeight))+15,180,270)end return math.clamp(tonumber(_G.ElsInvisAngle)or 180,0,360)end local function offsetFor(place)if place=='sky'then return Vector3.new(0,math.clamp(tonumber(cfg.skyHeight)or 4,0,30),0)end return Vector3.new(0,-depthStuds(),0)end local function rotFor(place)if place=='sky'and os.clock()>=swapUntil then return 0 end return angle()end local function dropShadow()for _,c in ipairs(shadowConns)do pcall(function()c:Disconnect()end)end table.clear(shadowConns)if shadowWM then pcall(function()shadowWM:Destroy()end)end shadowWM,shadowAnimator,realAnimator=nil,nil,nil table.clear(shadowPairs)table.clear(shadowTracks)table.clear(shadowSeen)end local function stopPose()dropShadow()if poseConn then poseConn:Disconnect()poseConn=nil end if poseTrack then pcall(function()poseTrack:Stop(0)poseTrack:Destroy()end)poseTrack=nil end if poseAnim then pcall(function()poseAnim:Destroy()end)poseAnim=nil end poseAnimator=nil end local function antiDie(hum)oldBreak=hum.BreakJointsOnDeath deadOff=true hum.BreakJointsOnDeath=false hum:SetStateEnabled(Enum.HumanoidStateType.Dead,false)add(hum:GetPropertyChangedSignal('Health'):Connect(function()if hum.Health<=0 then hum.Health=hum.MaxHealth end end))end local function removeDoubleRig(char)for _,holder in ipairs({char,workspace:FindFirstChild(LP.Name)})do if holder then for _,n in ipairs({'DoubleRig','Constraints'})do local x=holder:FindFirstChild(n)if x then x:Destroy()end end add(holder.ChildAdded:Connect(function(c)if c.Name=='DoubleRig'or c.Name=='Constraints'then task.defer(c.Destroy,c)end end))end end end local function swap(char,fn)local tmp=Instance.new('Model')char.Parent=tmp local ok=pcall(fn)char.Parent=workspace tmp:Destroy()return ok end local function rebind(char,from,to)if not from then return end for _,v in ipairs(char:GetDescendants())do if v:IsA('Motor6D')or v:IsA('Weld')then if v.Part0==from then v.Part0=to end if v.Part1==from then v.Part1=to end elseif v:IsA('Constraint')then local a0,a1=v.Attachment0,v.Attachment1 local n0=(a0 and a0.Parent==from)and to:FindFirstChild(a0.Name)or nil local n1=(a1 and a1.Parent==from)and to:FindFirstChild(a1.Name)or nil if n0 and n0:IsA('Attachment')then v.Attachment0=n0 end if n1 and n1:IsA('Attachment')then v.Attachment1=n1 end end end end local function doClone(char,hum)local root=char:FindFirstChild('HumanoidRootPart')if not root then return false end hip=hum.HipHeight realHRP=root local vel=root.AssemblyLinearVelocity local ok=swap(char,function()local c=root:Clone()for _,d in ipairs(c:GetDescendants())do if d:IsA('WeldConstraint')or d:IsA('JointInstance')then d:Destroy()end end c.Parent=char root.Parent=workspace.CurrentCamera c.CFrame=root.CFrame char.PrimaryPart=c rebind(char,root,c)cloneHRP=c end)if cloneHRP then cloneHRP.AssemblyLinearVelocity=vel end return ok and cloneHRP~=nil and root.Parent~=nil end local function revertClone()local char=LP.Character local real,clone=realHRP,cloneHRP realHRP,cloneHRP=nil,nil if not char then if clone then clone:Destroy()end return end if not real or not real.Parent then if clone then clone:Destroy()end if char.Parent~=workspace then char.Parent=workspace end return end local at=(clone and clone.Parent)and clone.CFrame or real.CFrame local vel=(clone and clone.Parent)and clone.AssemblyLinearVelocity or Vector3.zero swap(char,function()real.Parent=char char.PrimaryPart=real rebind(char,clone,real)real.CFrame=at real.CanCollide=true end)real.AssemblyLinearVelocity=vel if clone then clone:Destroy()end local hum=char:FindFirstChildOfClass('Humanoid')if hum then if hip then hum.HipHeight=hip end if oldBreak~=nil then hum.BreakJointsOnDeath=oldBreak end if deadOff then hum:SetStateEnabled(Enum.HumanoidStateType.Dead,true)end end oldBreak,deadOff=nil,false end local function hold(tr)if tr.Length>0 then tr.TimePosition=POSE_TIME end tr:Play(0,1,0)task.spawn(function()local t0=os.clock()while tr.Length<=0 and os.clock()-t0<5 do task.wait()end if tr==poseTrack then tr.TimePosition=POSE_TIME tr:AdjustSpeed(0)end end)end local function playPose(hum)local animator=hum:FindFirstChildOfClass('Animator')if not animator then return end if poseAnimator~=animator then stopPose()local a=Instance.new('Animation')a.AnimationId=POSE_ID local tr=animator:LoadAnimation(a)tr.Priority=Enum.AnimationPriority.Action4 tr.Looped=true poseAnim,poseTrack,poseAnimator=a,tr,animator poseConn=tr.Stopped:Connect(function()if tr==poseTrack then hold(tr)end end)end if not poseTrack.IsPlaying then hold(poseTrack)end end local function buildShadow(char,hum)local model=Instance.new('Model')local parts={}local function partFor(src)local p=parts[src.Name]if p then return p end p=Instance.new('Part')p.Name=src.Name p.Size=src.Size p.CFrame=src.CFrame p.Transparency=1 p.CanCollide=false p.CanQuery=false p.CanTouch=false p.Massless=true p.Anchored=src.Name=='HumanoidRootPart'p.Parent=model parts[src.Name]=p return p end local function attFor(src)local p=partFor(src.Parent)local a=p:FindFirstChild(src.Name)if a and a:IsA('Attachment')then return a end a=Instance.new('Attachment')a.Name=src.Name a.CFrame=src.CFrame a.Parent=p return a end for _,d in ipairs(char:GetDescendants())do local copy if d:IsA('AnimationConstraint')and d.IsKinematic and d.Attachment0 and d.Attachment1 and d.Attachment1.Parent and d.Attachment1.Parent.Parent==char then copy=Instance.new('AnimationConstraint')copy.Attachment0=attFor(d.Attachment0)copy.Attachment1=attFor(d.Attachment1)copy.IsKinematic=true copy.Parent=copy.Attachment1.Parent elseif d:IsA('Motor6D')and d.Part0 and d.Part1 and d.Part1.Parent==char then copy=Instance.new('Motor6D')copy.Part0=partFor(d.Part0)copy.Part1=partFor(d.Part1)copy.C0,copy.C1=d.C0,d.C1 copy.Parent=copy.Part1 end if copy then copy.Name=d.Name shadowPairs[#shadowPairs+1]={d,copy}end end local ac=Instance.new('AnimationController')ac.Parent=model local an=Instance.new('Animator')an.Parent=ac model.PrimaryPart=parts.HumanoidRootPart local wm=Instance.new('WorldModel')model.Parent=wm wm.Parent=hui()shadowWM,shadowAnimator=wm,an realAnimator=hum:FindFirstChildOfClass('Animator')end local function syncShadow()local sa,ra=shadowAnimator,realAnimator if not sa or not ra then return end shadowTick=shadowTick+1 for _,tr in ipairs(ra:GetPlayingAnimationTracks())do local anim=tr.Animation if tr~=poseTrack and anim and anim.AnimationId~=''then local st=shadowTracks[tr]if not st then local a=Instance.new('Animation')a.AnimationId=anim.AnimationId st=sa:LoadAnimation(a)a:Destroy()st.Priority=tr.Priority st.Looped=tr.Looped st:Play(0,tr.WeightCurrent,tr.Speed)shadowTracks[tr]=st end shadowSeen[tr]=shadowTick st:AdjustWeight(tr.WeightCurrent,0)st:AdjustSpeed(tr.Speed)st.TimePosition=tr.TimePosition end end for tr,st in pairs(shadowTracks)do if shadowSeen[tr]~=shadowTick then st:Stop(0)st:Destroy()shadowTracks[tr]=nil shadowSeen[tr]=nil end end end local function copyShadow()for _,pr in ipairs(shadowPairs)do pr[1].Transform=pr[2].Transform end end local function startLoop(char,hum)local holding=false add(UIS.InputBegan:Connect(function(i,gp)if not gp and i.KeyCode==Enum.KeyCode.Space then holding=true end end))add(UIS.InputEnded:Connect(function(i)if i.KeyCode==Enum.KeyCode.Space then holding=false end end))add(RunService.Heartbeat:Connect(function()if not holding then return end local c=LP.Character local h=c and c:FindFirstChildOfClass('Humanoid')local r=c and c.PrimaryPart if h and r and h.Health>0 then local v=r.AssemblyLinearVelocity r.AssemblyLinearVelocity=Vector3.new(v.X,h.JumpPower,v.Z)end end))local skip,last,lastPos=5,os.clock(),nil add(RunService.PreSimulation:Connect(function()local c=LP.Character local h=c and c:FindFirstChildOfClass('Humanoid')local real,base=realHRP,c and c.PrimaryPart if not h or h.Health<=0 or not real or not base then return end local now=os.clock()local dt=now-last last=now local place=curPlace(base.Position)if place~=lastPlace then lastPlace=place skip=5 since=os.clock()end local off=offsetFor(place)if skip>0 then skip=skip-1 lastPos=nil elseif dt>0.15 or now-stealChangedAt<1 then lastPos=nil elseif lastPos and cfg.recover then local maxMove=3+real.AssemblyLinearVelocity.Magnitude*dt+98.1*dt*dt if(real.Position-lastPos).Magnitude>maxMove then base.CFrame=base.CFrame.Rotation+real.Position-off base.AssemblyLinearVelocity=Vector3.zero real.AssemblyLinearVelocity=Vector3.zero skip=5 end end if cloneHRP then cloneHRP.CanCollide=false end real.CFrame=(base.CFrame+off)*CFrame.Angles(math.rad(rotFor(place)),0,0)real.AssemblyLinearVelocity=base.AssemblyLinearVelocity real.CanCollide=false lastPos=real.Position end))end start=function()if active then return false end local char=LP.Character local hum=char and char:FindFirstChildOfClass('Humanoid')if not char or not hum or hum.Health<=0 then return false end active=true clearConns()antiDie(hum)removeDoubleRig(char)measureHeight(char)if not doClone(char,hum)then active=false clearConns()revertClone()return false end local place=curPlace(cloneHRP.Position)lastPlace=place realHRP.CFrame=(cloneHRP.CFrame+offsetFor(place))*CFrame.Angles(math.rad(rotFor(place)),0,0)realHRP.AssemblyLinearVelocity=cloneHRP.AssemblyLinearVelocity realHRP.CanCollide=false playPose(hum)startLoop(char,hum)_G.ElsInvisActive=true since=os.clock()task.delay(0.05,function()if not active then return end if not shadowWM or realAnimator~=hum:FindFirstChildOfClass('Animator')then dropShadow()pcall(buildShadow,char,hum)shadowConns[#shadowConns+1]=RunService.PreAnimation:Connect(syncShadow)shadowConns[#shadowConns+1]=RunService.PreSimulation:Connect(copyShadow)end end)return true end stop=function(full)local was=active or realHRP~=nil or cloneHRP~=nil active=false clearConns()if was then revertClone()local char=LP.Character if char and char.Parent~=workspace then char.Parent=workspace end for _,p in ipairs(workspace.CurrentCamera:GetChildren())do if p:IsA('BasePart')and p.Name=='HumanoidRootPart'then if char and not char:FindFirstChild('HumanoidRootPart')then p.Parent=char char.PrimaryPart=p p.CanCollide=true else p:Destroy()end end end local hum=char and char:FindFirstChildOfClass('Humanoid')if hum then hum:ChangeState(Enum.HumanoidStateType.GettingUp)end end if full~=false then stopPose()end _G.ElsInvisActive=false end keep(LP.CharacterAdded:Connect(function()clearConns()stopPose()for _,p in ipairs(workspace.CurrentCamera:GetChildren())do if p:IsA('BasePart')and p.Name=='HumanoidRootPart'then p:Destroy()end end if realHRP then pcall(function()realHRP:Destroy()end)end if cloneHRP then pcall(function()cloneHRP:Destroy()end)end realHRP,cloneHRP,active,wanted=nil,nil,false,false _G.ElsInvisActive=false end))keep(LP.CharacterRemoving:Connect(function(old)if not(active or realHRP or cloneHRP)then return end stopPose()clearConns()if realHRP then realHRP.Parent=old end if cloneHRP then cloneHRP:Destroy()end realHRP,cloneHRP,active=nil,nil,false end))keep(LP:GetAttributeChangedSignal('Stealing'):Connect(function()stealChangedAt=os.clock()end))local resumeAt=nil keep(RunService.Heartbeat:Connect(function()local every=tonumber(_G.ElsInvisCycle)or 0 if resumeAt then if not wanted then resumeAt=nil return end if os.clock()>=resumeAt then resumeAt=nil if not active then pcall(start)end end return end if cfg.mode=='off'or every<=0 or not(active and wanted)or restarting then return end if lastPlace=='sky'then since=os.clock()return end if os.clock()-since<every then return end local gap=tonumber(_G.ElsInvisCycleGap)or 0 if cfg.mode=='rotate'then since=os.clock()swapUntil=os.clock()+math.max(gap,1/60)return end pcall(stop,false)if gap>0 then resumeAt=os.clock()+gap else pcall(start)if not active then resumeAt=os.clock()end end end))local armed,autoOn=false,false local function syncAuto()local want=(_G.ElsInvisAuto==true)and(LP:GetAttribute('Stealing')==true)if not want then armed=false if autoOn then autoOn=false wanted=false pcall(stop)end return end if active or armed then return end armed=true task.delay(tonumber(_G.ElsInvisAutoDelay)or 1.5,function()armed=false if _G.ElsInvisAuto==true and not active and LP:GetAttribute('Stealing')==true then autoOn=true wanted=true pcall(start)end end)end _G.ElsInvisSync=syncAuto keep(LP:GetAttributeChangedSignal('Stealing'):Connect(syncAuto))_G.ElsInvisCleanup=function()wanted,autoOn=false,false pcall(stop)for _,c in ipairs(globalConns)do pcall(function()c:Disconnect()end)end globalConns={}end end _G.ElsInvisSet=function(on)cfg.auto=on and true or false _G.ElsInvisAuto=cfg.auto save()if _G.ElsInvisSync then pcall(_G.ElsInvisSync)end end _G.KXM_PoseOff=function()if not active then stopPose()end end _G.ElsInvisToggle=function()if active then wanted=false autoOn=false pcall(stop)else wanted=true pcall(start)end return active end _G.ElsInvisHeight=function(v)if v then cfg.skyHeight=v save()end return cfg.skyHeight end]=]task.spawn(function()local ad=loadstring(ac)if ad then pcall(ad)end end)local ad=loadstring(ab)if ad then ad()end local ae=game:GetService'Players'local af=game:GetService'RunService'local ag=game:GetService'TweenService'local ah=game:GetService'UserInputService'local ai=ae.LocalPlayer while not ai do ae:GetPropertyChangedSignal'LocalPlayer':Wait()ai=ae.LocalPlayer end do _G.__SXE_WalkGen=(_G.__SXE_WalkGen or 0)+1 local walkGen=_G.__SXE_WalkGen local P=ai local air={[Enum.HumanoidStateType.Physics]=true,[Enum.HumanoidStateType.Ragdoll]=true,[Enum.HumanoidStateType.FallingDown]=true,[Enum.HumanoidStateType.Freefall]=true,[Enum.HumanoidStateType.Jumping]=true}local wasMove,stopUntil,lastCh=false,0,nil task.spawn(function()while _G.__SXE_WalkGen==walkGen do task.wait(0.03)if _G.__SXE_WalkGen~=walkGen then break end pcall(function()local W=_G.SXE_Walk local ch=P.Character if ch~=lastCh then lastCh=ch wasMove,stopUntil=false,0 end if not(W and W.on)then return end if _G.__SXE_VelFlying or _G.__SXE_TPStarted or _G.isCloning then return end local hrp=ch and ch:FindFirstChild('HumanoidRootPart')local hum=ch and ch:FindFirstChildOfClass('Humanoid')if not(hrp and hum)or hum.Health<=0 or hrp.Anchored then return end local now=os.clock()local md=hum.MoveDirection local moving=md.Magnitude>=0.05 if wasMove and not moving then stopUntil=now+0.08 end wasMove=moving local vy=hrp.AssemblyLinearVelocity.Y if now<stopUntil then hrp.AssemblyLinearVelocity=Vector3.new(0,vy,0)return end local st=hum:GetState()if not moving then if not air[st]then hrp.AssemblyLinearVelocity=Vector3.new(0,vy,0)end return end local sp=math.clamp(tonumber(W.v)or 27,22,27)local u=md.Unit hrp.AssemblyLinearVelocity=Vector3.new(u.X*sp,vy,u.Z*sp)end)end end)end do local Players,RunService,TS,UIS,LP=game:GetService("Players"),af,ag,ah,ai if _G.SXE_Retarget==nil then _G.SXE_Retarget=false end

if _G.SXE_GrabHoldBack==nil then _G.SXE_GrabHoldBack=0.5 end
if _G.SXE_GrabFillDelay==nil then _G.SXE_GrabFillDelay=0.1 end
if _G.SXE_ArriveGrabDelay==nil then _G.SXE_ArriveGrabDelay=0.1 end
if _G.SXE_HoldBackArr==nil then _G.SXE_HoldBackArr=false end local function __grabCtx(prompt)local s="prompt "..((prompt.Parent and prompt.Enabled)and"on"or"OFF")local par=prompt.Parent local pos=par and((par:IsA("Attachment")and par.WorldPosition)or(par:IsA("BasePart")and par.Position))or nil if pos then local bn,bd=nil,1e9 for _,pl in ipairs(Players:GetPlayers())do if pl~=LP then local c=pl.Character local r=c and c:FindFirstChild("HumanoidRootPart")if r then local d=(r.Position-pos).Magnitude if d<bd then bn,bd=pl,d end end end end if bn and bd<40 then s=s..(", %s %.0f studs from the brainrot%s"):format(bn.DisplayName,bd,bn:GetAttribute("Stealing")==true and" (stealing)"or"")else s=s..", no other player within 40 studs"end end return s end 
if _G.SXE_HoldOnArrive == nil then _G.SXE_HoldOnArrive = false end
if _G.SXE_ReHold == nil then _G.SXE_ReHold = false end
if _G.SXE_ReHoldFull == nil then _G.SXE_ReHoldFull = false end
if _G.SXE_VioletteStopEnabled == nil then _G.SXE_VioletteStopEnabled = false end
if _G.SXE_PreSpamReset == nil then _G.SXE_PreSpamReset = false end
local Wint={AutoStealEnabled=false,HalfHoldMin=tonumber(_G.SXE_HalfHoldMin) or 1.0,HoldAfterArrive=tonumber(_G.SXE_HoldAfterArrive) or 0,SpamFrom=tonumber(_G.SXE_GrabSpamFrom) or 0.86,SpamTo=tonumber(_G.SXE_GrabSpamTo) or 1.0,SpamEvery=tonumber(_G.SXE_SpamEvery) or 0.05,Backdate=tonumber(_G.SXE_Backdate) or 0,TrigEvery=tonumber(_G.SXE_TrigEvery) or 1/60,StealHold=tonumber(_G.SXE_StealHold) or 0.7,StealDwell=tonumber(_G.SXE_StealDwell) or 0.05,StealReach=tonumber(_G.SXE_StealReach) or 10,StealLead=tonumber(_G.SXE_StealLead) or 0.05,StealHoldDist=tonumber(_G.SXE_StealHoldDist) or 9,StealHoldFar=tonumber(_G.SXE_StealHoldFar) or 5,StealOnDist=tonumber(_G.SXE_StealOnDist) or 3,Way=tostring(_G.SXE_Way or "auto"),Skew=tonumber(_G.SXE_Skew) or 0.6,PickupHold=tonumber(_G.SXE_PickupHold) or 0.7,Data={},} pcall(function()_G.SXE_GrabBarTime=tonumber(_G.SXE_GrabBarTime) or 0.85 end)local isStealing=false local stealStartTime=nil local autoConn=nil local Theme={FillDark=Color3.fromRGB(120,180,255),FillMid=Color3.fromRGB(120,180,255),FillLight=Color3.fromRGB(120,180,255),Bg=Color3.fromRGB(12,12,15),Text=Color3.fromRGB(236,236,241),Ready=Color3.fromRGB(88,146,255),Stroke=Color3.fromRGB(38,38,46)}local function promptPos(p)local pp=p.Parent if not pp then return nil end return pp:IsA("BasePart")and pp.Position or pp:IsA("Attachment")and pp.WorldPosition or nil end local function promptDist(p)local char=LP.Character local hrp=char and char:FindFirstChild("HumanoidRootPart")local ppos=promptPos(p)if not(hrp and ppos)then return nil end return(ppos-hrp.Position).Magnitude end local function underOk(p)local c=LP.Character local r=c and c:FindFirstChild("HumanoidRootPart")local pp=promptPos(p)if not(r and pp)then return false end local up=pp.Y-r.Position.Y return up>1.5 and up<=(tonumber(_G.SXE_UnderGrabUp)or 18)and Vector3.new(pp.X-r.Position.X,0,pp.Z-r.Position.Z).Magnitude<=(tonumber(_G.SXE_UnderGrabFlat)or 6)end local function findNearestPrompt()local f=_G.SXE_TargetPrompt if not f then return nil end if not _G.__SXE_Swapped then return nil end local ok,p=pcall(f)if not(ok and p and p.Parent)then return nil end if not _G.__SXE_ArrAt or tick()-_G.__SXE_ArrAt<Wint.HoldAfterArrive then return nil end local d=promptDist(p)if not d then return nil end if d>9 then local c=LP.Character local r=c and c:FindFirstChild("HumanoidRootPart")local pp=promptPos(p)local up=(r and pp)and(pp.Y-r.Position.Y)or 0 local flat=(r and pp)and Vector3.new(pp.X-r.Position.X,0,pp.Z-r.Position.Z).Magnitude or 99 if not(up>1.5 and flat<=(tonumber(_G.SXE_UnderGrabFlat)or 6)and up<=(tonumber(_G.SXE_UnderGrabUp)or 18))then if _G.SXE_Mark and _G.__SXE_FnpWhyAt~=_G.__SXE_ArrAt then _G.__SXE_FnpWhyAt=_G.__SXE_ArrAt _G.SXE_Mark(("grab waiting: brainrot %.1f studs away (%.1f up, %.1f flat)"):format(d,up,flat))end return nil end if _G.SXE_Mark and _G.__SXE_FnpUnderAt~=_G.__SXE_ArrAt then _G.__SXE_FnpUnderAt=_G.__SXE_ArrAt _G.SXE_Mark(("grab from under: %.1f up, %.1f flat"):format(up,flat))end end return p end local function __sxeGrabPos(pr)local a=pr.Parent local sp=a and a.Parent local base=sp and sp.Parent local pod=base and base.Parent local pods=pod and pod.Parent local plot=pods and pods.Parent if not(pods and pods.Name=='AnimalPodiums'and plot)then local tg=_G.SXE_GetTarget and _G.SXE_GetTarget()if tg and tg.plot and tg.slot then return tostring(tg.plot),tonumber(tg.slot)end return nil end return plot.Name,tonumber(pod.Name)end local function __sxeHold()local f=_G.SXE_GrabHold return type(f)=='function'and f()==true end local function __sxeTrig(pl,sl)local f=_G.SXE_GrabTrig return pl~=nil and sl~=nil and type(f)=='function'and f(pl,sl)==true end local __sxeBad,__sxeFails,__sxeOffAt={},{},{}local function __sxeKey(pl,sl)return tostring(pl)..":"..tostring(sl)end local function __sxeRetarget(pl,sl,why)if LP:GetAttribute("Stealing")then return end local key=__sxeKey(pl,sl)local b=__sxeBad[key]if b and os.clock()-b<30 then return end __sxeBad[key]=os.clock()if not _G.SXE_Retarget then if _G.SXE_Mark then _G.SXE_Mark("grab: "..why.." on "..key..", staying on it (auto-switch off)")end return end local L=_G.__SXE_LastTargets local same,other if type(L)=="table"then for _,q in ipairs(L)do local k=__sxeKey(q.plot,q.slot)local bq=__sxeBad[k]if k~=key and not(bq and os.clock()-bq<30)then if tostring(q.plot)==tostring(pl)then same=same or q else other=other or q end end end end local nx=same or other if not nx then if _G.SXE_Mark then _G.SXE_Mark("grab: "..why.." on "..key..", no other target")end return end if _G.SXE_Mark then _G.SXE_Mark("grab: "..why.." on "..key..", switching to "..tostring(nx.name).." ("..(nx==same and"same base"or"other base")..")")end _G.__SXE_AbortHold=true task.spawn(function()local t0=os.clock()while _G.__SXE_TPStarted and os.clock()-t0<2 do task.wait()end _G.__SXE_AbortHold=nil if LP:GetAttribute("Stealing")then return end if nx==same and _G.SXE_GoToPet then pcall(_G.SXE_GoToPet,nx)elseif _G.SXE_DoVelocityTP then if _G.SXE_ArmPet then pcall(_G.SXE_ArmPet,nx)end pcall(_G.SXE_DoVelocityTP,nx)end end)end local function executeSteal(prompt)if isStealing then return end if LP:GetAttribute("Stealing")then return end if prompt.Enabled==false then local pl,sl=__sxeGrabPos(prompt)local k=__sxeKey(pl,sl)__sxeOffAt[k]=__sxeOffAt[k]or os.clock()if os.clock()-__sxeOffAt[k]>=0.5 then __sxeRetarget(pl,sl,"brainrot not stealable (someone has it; "..tostring(select(2,pcall(__grabCtx,prompt)))..")")end return end do local pl,sl=__sxeGrabPos(prompt)__sxeOffAt[__sxeKey(pl,sl)]=nil end if not Wint.Data[prompt]then Wint.Data[prompt]={hold={},trigger={},holdEnd={},ready=true}if getconnections then for _,c in ipairs(getconnections(prompt.PromptButtonHoldBegan))do if c.Function then table.insert(Wint.Data[prompt].hold,c.Function)end end for _,c in ipairs(getconnections(prompt.Triggered))do if c.Function then table.insert(Wint.Data[prompt].trigger,c.Function)end end for _,c in ipairs(getconnections(prompt.PromptButtonHoldEnded))do if c.Function then table.insert(Wint.Data[prompt].holdEnd,c.Function)end end end end local data=Wint.Data[prompt]if not data.ready then return end data.ready=false isStealing=true stealStartTime=tick()pcall(function()local tg=_G.SXE_GetTarget and _G.SXE_GetTarget()if not tg then return end local tr=tg.traits if tr==nil and type(_G.__SXE_LastTargets)=="table"then for _,q in ipairs(_G.__SXE_LastTargets)do if q.plot==tostring(tg.plot)and q.slot==tostring(tg.slot)then tr=q.traits break end end end local mu=tg.mutation or""local q={index=tg.index or tg.name,mutation=mu,traits=tr}local g=_G.SXE_GenOf and _G.SXE_GenOf(q)local s=tostring(tg.name or tg.index or"?").."  •  "..((mu~=""and mu~="None")and mu or"Normal")if g and _G.SXE_FmtGen then s=s.."  •  ".._G.SXE_FmtGen(g)end _G.__SXE_GrabInfo=s _G.__SXE_GrabInfoT=tg end)task.spawn(function()local _agd=tonumber(_G.SXE_ArriveGrabDelay)or 0.1 if _agd>0 then if _G.SXE_Mark then _G.SXE_Mark(("grab: just arrived at brainrot, waiting %d ms before starting hold"):format(math.floor(_agd*1000+0.5))) end task.wait(_agd) end local oldMax=prompt.MaxActivationDistance pcall(function()prompt.MaxActivationDistance=math.huge prompt.HoldDuration=Wint.HalfHoldMin end)local gPl,gSl=__sxeGrabPos(prompt)local trigSent=false do local a0=_G.__SXE_ArrAt if _G.SXE_PreSpamReset~=false and type(a0)=="number"then local okP,pg=pcall(LP.GetNetworkPing,LP) local pg0=okP and tonumber(pg) or 0.1 local dl=math.clamp(pg0+0.06,0.08,0.25) local w=a0+dl-tick() if w>0 and w<0.4 then task.wait(w) stealStartTime=tick() end end end local _phAt=_G.__SXE_PreHoldAt _G.__SXE_PreHoldAt=nil local _phUsed=_G.SXE_PreHold==true and type(_phAt)=="number"and tick()-_phAt<1.3 local viaRemote if _phUsed then viaRemote=true stealStartTime=_phAt if _G.SXE_Mark then _G.SXE_Mark(("grab: using the pre-hold from %d ms ago, no new hold"):format(math.floor((tick()-_phAt)*1000+0.5)))end else viaRemote=__sxeHold()end if _G.SXE_Mark then local a=_G.__SXE_ArrAt local tp=_G.__SXE_TPStarted _G.SXE_Mark((type(a)=="number"and tick()-a<8)and("grab try start %d ms after arrival (%s)"):format(math.floor((tick()-a)*1000+0.5),__grabCtx(prompt))or("grab try start, not arrived yet"..(tp and" (TP running)"or"")))end do local _pc _pc=prompt:GetPropertyChangedSignal("Enabled"):Connect(function()if _G.SXE_Mark then pcall(function()_G.SXE_Mark("grab: prompt switched "..(prompt.Enabled and"ON"or"OFF").." ("..__grabCtx(prompt)..")")end)end end)task.delay(8,function()pcall(function()_pc:Disconnect()end)end)end  if viaRemote then  else  for _,fn in ipairs(data.hold)do pcall(fn,LP)end end local remain=Wint.SpamFrom-(tick()-stealStartTime)if remain>0 then task.wait(remain)end local lastTrig=-1 local spamTo=tonumber(_G.SXE_GrabSpamTo) or Wint.SpamTo local lastHold=stealStartTime local nHold=1 local __vStopAt=math.max(0.1,tonumber(_G.SXE_VioletteStopTime)or 0.96) local __vDelayRadius=math.max(1,tonumber(_G.SXE_VioletteDelayRadius)or 9) local __vWaitTimeout=math.max(0.05,2.99-__vStopAt-math.max(1.3-__vStopAt,0)) local __vWaitStart=nil local _tgChk,_switched=0,false while prompt.Parent do if LP:GetAttribute("Stealing")==true then break end local now=tick()if _G.SXE_GrabSwitchStop~=false and now-_tgChk>=0.05 then _tgChk=now local tf=_G.SXE_TargetPrompt local okq,cp=pcall(function()return tf and tf()end)if okq and typeof(cp)=="Instance"and cp~=prompt then _switched=true if _G.SXE_Mark then _G.SXE_Mark("grab: target changed, ended the old hold (back to 0%), grabbing the new one")end break end end local __vDist=promptDist(prompt) if _G.SXE_VioletteStopEnabled~=false and now-stealStartTime>=__vStopAt and __vDist and __vDist>__vDelayRadius and not underOk(prompt) then __vWaitStart=__vWaitStart or now if now-__vWaitStart>=__vWaitTimeout then break end RunService.Heartbeat:Wait() continue elseif __vWaitStart then local __vPaused=now-__vWaitStart stealStartTime+=__vPaused lastHold+=__vPaused __vWaitStart=nil end local over=now-stealStartTime>=spamTo local _arr=_G.__SXE_ArrAt if viaRemote and not over and not _phUsed and _G.SXE_HoldOnArrive~=false and type(_arr)=="number"and _arr>lastHold+0.02 and now>=_arr+(tonumber(_G.SXE_ArriveHoldDelay)or 0.22)then lastHold=now stealStartTime=now nHold+=1 for _,fn in ipairs(data.holdEnd)do pcall(fn,LP)end task.wait(0.03)if LP:GetAttribute("Stealing")~=true then pcall(__sxeHold)end if _G.SXE_Mark then _G.SXE_Mark("grab: try began before arriving, fresh hold now")end elseif viaRemote and not over and(_G.SXE_ReHold==true or(_G.SXE_ReHoldFull~=false and nHold==1 and now-lastHold>=(tonumber(_G.SXE_ReHoldFullAt)or math.clamp(1.25+0.5*(function()local o,v=pcall(LP.GetNetworkPing,LP)return o and tonumber(v)or 0.1 end)(),1.3,1.6))))and now-lastHold>=(tonumber(_G.SXE_ReHoldEvery)or math.clamp(1.25+1.5*(function()local o,v=pcall(LP.GetNetworkPing,LP)return o and tonumber(v)or 0.1 end)(),1.3,1.6))then lastHold=now nHold+=1 if _G.SXE_ReHold~=true then spamTo=math.max(spamTo,now-stealStartTime+(tonumber(_G.SXE_ReHoldFullWait)or 1.6))if _G.SXE_Mark then _G.SXE_Mark("grab: bar full but no STOLEN, sending the HOLD once more")end end if _G.SXE_ReHoldEnd~=false then for _,fn in ipairs(data.holdEnd)do pcall(fn,LP)end task.wait(0.03)end if _G.SXE_GrabHoldBack==nil and _G.__SXE_HoldBackNow==nil then _G.__SXE_BackMiss=(tonumber(_G.__SXE_BackMiss)or 0)+1 if _G.__SXE_BackMiss>=2 then _G.__SXE_HoldBackNow=0.5 if _G.SXE_Mark then _G.SXE_Mark("grab: needed a re-hold twice on this server (hold backdate 0.5 s)")end end end if LP:GetAttribute("Stealing")~=true then pcall(__sxeHold)end if _G.SXE_Mark then _G.SXE_Mark(("grab: no STOLEN after %.1fs, hold again (#%d) (%s)"):format(now-stealStartTime,nHold,__grabCtx(prompt)))end end if over or now-lastTrig>=Wint.TrigEvery then if over then local _gfd=tonumber(_G.SXE_GrabFillDelay)or 0.1 if _gfd>0 then if _G.SXE_Mark then _G.SXE_Mark(("grab: bar full, waiting %d ms before firing trigger"):format(math.floor(_gfd*1000+0.5))) end local _tend=tick()+_gfd while tick()<_tend do if LP:GetAttribute("Stealing")==true then break end RunService.Heartbeat:Wait() end now=tick() end end lastTrig=now local okT=viaRemote and __sxeTrig(gPl,gSl)if okT then trigSent=true else for _,fn in ipairs(data.trigger)do pcall(fn,LP)end end end if over then break end RunService.Heartbeat:Wait()if LP:GetAttribute("Stealing")then break end end if prompt.Parent then for _,fn in ipairs(data.holdEnd)do pcall(fn,LP)end end pcall(function()if oldMax~=nil then prompt.MaxActivationDistance=oldMax end end)if _switched then data.ready=true isStealing=false return end if not LP:GetAttribute("Stealing")then task.wait(0.25)end if not LP:GetAttribute("Stealing")then local k=__sxeKey(gPl,gSl)__sxeFails[k]=(__sxeFails[k]or 0)+1 local n=__sxeFails[k]local en=prompt.Parent~=nil and prompt.Enabled if _G.SXE_Mark then _G.SXE_Mark("grab try "..n.." on "..k.." got no STOLEN (prompt "..(prompt.Parent and(en and"on"or"OFF")or"gone")..", trig "..(trigSent and"sent"or(viaRemote and"NOT sent"or"via prompt"))..")")end if n>=2 and en then __sxeFails[k]=0 _G.__SXE_AbortHold=true  end if not en or n>=2 then __sxeRetarget(gPl,gSl,n>=2 and"2 grab tries failed"or"brainrot not stealable")end end task.wait(0.05)data.ready=true isStealing=false end)end local function startAutoSteal()if autoConn then return end autoConn=RunService.Heartbeat:Connect(function()if not Wint.AutoStealEnabled or isStealing then return end local p=findNearestPrompt()if p then executeSteal(p)end end)_G.__KXM_GrabConn=autoConn end local function stopAutoSteal()if autoConn then autoConn:Disconnect()autoConn=nil end isStealing=false end do local old=LP:WaitForChild("PlayerGui"):FindFirstChild("WintStealProgressGui")if old then old:Destroy()end local screen=Instance.new("ScreenGui")screen.Name="WintStealProgressGui"screen.ResetOnSpawn=false screen.DisplayOrder=200 screen.IgnoreGuiInset=true screen.ZIndexBehavior=Enum.ZIndexBehavior.Sibling screen.Enabled=true screen.Parent=LP.PlayerGui local bar=Instance.new("Frame")bar.Name="WintProgressBar"bar.Size=UDim2.new(0,320,0,26)bar.Position=UDim2.new(0.5,0,1,-115)bar.AnchorPoint=Vector2.new(0.5,1)bar.BackgroundColor3=Theme.Bg bar.BackgroundTransparency=0.15 bar.BorderSizePixel=0 bar.Active=true bar.Visible=true bar.ZIndex=300 bar.ClipsDescendants=true bar.Parent=screen Instance.new("UICorner",bar).CornerRadius=UDim.new(0,0)local stroke=Instance.new("UIStroke",bar)stroke.Color=Theme.Stroke stroke.Thickness=1.5 stroke.Transparency=0.25 local fill=Instance.new("Frame")fill.Name="ProgressFill"fill.Size=UDim2.new(0,0,1,-6)fill.Position=UDim2.new(0,3,0,3)fill.BackgroundColor3=Theme.FillMid fill.BorderSizePixel=0 fill.ZIndex=301 fill.ClipsDescendants=true fill.Parent=bar Instance.new("UICorner",fill).CornerRadius=UDim.new(0,0)local gradient=Instance.new("UIGradient",fill)gradient.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Theme.FillDark),ColorSequenceKeypoint.new(0.5,Theme.FillMid),ColorSequenceKeypoint.new(1,Theme.FillLight),})gradient.Rotation=90 local label=Instance.new("TextLabel")label.Size=UDim2.new(1,-16,1,0)label.Position=UDim2.new(0,8,0,0)label.BackgroundTransparency=1 label.Text="UNREADY"label.TextColor3=Theme.Text label.Font=Enum.Font.GothamBold label.TextSize=13 label.TextStrokeTransparency=0.5 label.TextStrokeColor3=Color3.fromRGB(0,0,0)label.TextXAlignment=Enum.TextXAlignment.Center label.ZIndex=304 label.Parent=bar local info=Instance.new("TextLabel")info.Name="GrabInfo"info.AnchorPoint=Vector2.new(0.5,1)info.Position=UDim2.new(0.5,0,1,-145)info.Size=UDim2.new(0,0,0,22)info.AutomaticSize=Enum.AutomaticSize.X info.BackgroundColor3=Theme.Bg info.BackgroundTransparency=0.15 info.BorderSizePixel=0 info.TextColor3=Theme.Text info.Font=Enum.Font.GothamBold info.TextSize=13 info.TextStrokeTransparency=0.5 info.Text=""info.Visible=false info.ZIndex=300 info.Parent=screen local ip=Instance.new("UIPadding",info)ip.PaddingLeft=UDim.new(0,10)ip.PaddingRight=UDim.new(0,10)local is=Instance.new("UIStroke",info)is.Color=Theme.Stroke is.Thickness=1.5 is.Transparency=0.25 is.ApplyStrokeMode=Enum.ApplyStrokeMode.Border local toggleBtn=Instance.new("TextButton")toggleBtn.Name="ToggleBtn"toggleBtn.Size=UDim2.new(1,0,1,0)toggleBtn.BackgroundTransparency=1 toggleBtn.Text=""toggleBtn.AutoButtonColor=false toggleBtn.ZIndex=310 toggleBtn.Parent=bar local wasDragged=false toggleBtn.Activated:Connect(function()if wasDragged then return end Wint.AutoStealEnabled=not Wint.AutoStealEnabled if Wint.AutoStealEnabled then startAutoSteal()else stopAutoSteal()end local base=bar.Size TS:Create(bar,TweenInfo.new(0.08),{Size=UDim2.new(base.X.Scale,base.X.Offset*0.95,base.Y.Scale,base.Y.Offset*0.9),}):Play()task.delay(0.1,function()TS:Create(bar,TweenInfo.new(0.16,Enum.EasingStyle.Back),{Size=base}):Play()end)end)RunService.RenderStepped:Connect(function()if not bar.Visible then return end local pct=0 if isStealing and stealStartTime then pct=math.clamp((tick()-stealStartTime)/(tonumber(_G.SXE_GrabBarTime)or 1.0),0,1)end fill.Size=UDim2.new(pct,-6*pct,1,-6)local tg0=_G.SXE_GetTarget and _G.SXE_GetTarget()local gi=(tg0~=nil and tg0==_G.__SXE_GrabInfoT and LP:GetAttribute("Stealing")~=true)and _G.__SXE_GrabInfo or nil info.Visible=gi~=nil and gi~=false if gi and info.Text~=gi then info.Text=gi end if not Wint.AutoStealEnabled then label.Text="OFF"label.TextColor3=Color3.fromRGB(160,170,190)elseif isStealing and _G.__SXE_RagdollLeft then label.Text=string.format("RAGDOLL  •  %.1fs",_G.__SXE_RagdollLeft)label.TextColor3=Color3.fromRGB(255,90,90)elseif isStealing then label.Text=string.format("%d%%  •  %.2fs",math.floor(pct*100),math.max(0,(tonumber(_G.SXE_GrabBarTime)or 1.0)-(tick()-stealStartTime)))label.TextColor3=pct>=1 and Theme.Ready or Theme.Text else label.Text=gi and"RETRYING..."or"READY"label.TextColor3=Theme.Ready end end)local dragging,dragStart,startPos=false,nil,nil toggleBtn.InputBegan:Connect(function(inp)if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then dragging=false wasDragged=false dragStart=inp.Position startPos=bar.Position inp.Changed:Connect(function()if inp.UserInputState==Enum.UserInputState.End then dragging=false end end)end end)UIS.InputChanged:Connect(function(inp)if not dragging then return end if inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch then local dx=inp.Position.X-dragStart.X local dy=inp.Position.Y-dragStart.Y if math.abs(dx)>5 or math.abs(dy)>5 then wasDragged=true end local cam=workspace.CurrentCamera local vp=cam and cam.ViewportSize or Vector2.new(1000,1000)local sz=bar.AbsoluteSize local newXScalePx=startPos.X.Scale*vp.X local newX=math.clamp(newXScalePx+startPos.X.Offset+dx,sz.X/2,vp.X-sz.X/2)local newY=math.clamp(startPos.Y.Scale*vp.Y+startPos.Y.Offset+dy,sz.Y,vp.Y)bar.Position=UDim2.new(startPos.X.Scale,newX-newXScalePx,startPos.Y.Scale,newY-startPos.Y.Scale*vp.Y)end end)end RunService.Heartbeat:Connect(function()_G.__SXE_GrabOn=isStealing==true _G.__SXE_GrabT0=stealStartTime _G.__SXE_AutoOn=Wint.AutoStealEnabled if isStealing then local re=tonumber(LP:GetAttribute("RagdollEndTime"))local rl=re and(re-workspace:GetServerTimeNow())or 0 _G.__SXE_RagdollLeft=rl>0 and rl or nil elseif _G.__SXE_RagdollLeft then _G.__SXE_RagdollLeft=nil end end)Wint.AutoStealEnabled=true pcall(startAutoSteal) end local at=[[local LP=...local Plots=workspace:FindFirstChild('Plots')or workspace:WaitForChild('Plots',15)if not Plots then return end local FLOORS={'BlockEndTimeFirstFloor','BlockEndTimeSecondFloor','BlockEndTimeThirdFloor'}local tags={}local names={}local function blockSeconds(d,floor,now)local v=d[FLOORS[floor] ]if v==nil then local any=false for _,k in ipairs(FLOORS)do any=any or d[k]~=nil end if not any then v=d.BlockEndTime end end return type(v)=='number'and math.max(v-now,0)or 0 end local function tagFor(plot)local t=tags[plot]if t and t.Parent and t.Adornee and t.Adornee.Parent then return t end if t then t:Destroy()end local root=plot:FindFirstChild('MainRoot')if not root then return nil end t=Instance.new('BillboardGui')t.Size=UDim2.fromOffset(120,44)t.StudsOffsetWorldSpace=Vector3.new(0,30,0)t.AlwaysOnTop=true t.LightInfluence=0 t.MaxDistance=600 t.Adornee=root local l=Instance.new('TextLabel')l.Name='L'l.Size=UDim2.fromScale(1,1)l.BackgroundTransparency=1 l.TextStrokeTransparency=0.4 l.TextColor3=Color3.fromRGB(255,255,255)l.Font=Enum.Font.GothamBold l.TextSize=30 l.Parent=t t.ResetOnSpawn=false t.Parent=LP:FindFirstChildOfClass('PlayerGui')tags[plot]=t return t end task.spawn(function()local BB={}local hb,hl local function box(plot)local c=BB[plot]if c and os.clock()-c[3]<10 then return c end local ok,cf,sz=pcall(function()return plot:GetBoundingBox()end)if ok and cf then c={cf,sz,os.clock()}BB[plot]=c end return c end while true do task.wait(0.2)local ch=LP.Character local hrp=ch and ch:FindFirstChild('HumanoidRootPart')local head=ch and ch:FindFirstChild('Head')local cur=nil if hrp then for _,plot in ipairs(Plots:GetChildren())do local b=box(plot)if b then local o=b[1]:PointToObjectSpace(hrp.Position)if math.abs(o.X)<=b[2].X/2 and math.abs(o.Z)<=b[2].Z/2 and o.Y<=b[2].Y/2+20 and o.Y>=-b[2].Y/2-10 then cur=plot break end end end end local txt,col=nil,nil if cur then local L=(getgenv and getgenv().Lobby)or _G.Lobby local d=type(L)=='table'and L[cur.Name]if type(d)=='table'and d.Owner~=nil then local now=workspace:GetServerTimeNow()local s=0 for f=1,3 do s=math.max(s,blockSeconds(d,f,now))end if s>0 then txt=math.ceil(s)..'s'col=Color3.fromRGB(255,255,255)end end end if txt then if not(hb and hb.Parent)then hb=Instance.new('ScreenGui')hb.Name='SXE_MyBaseTimer'hb.ResetOnSpawn=false hb.IgnoreGuiInset=true hb.DisplayOrder=50 hl=Instance.new('TextLabel')hl.AnchorPoint=Vector2.new(0.5,0)hl.Position=UDim2.new(0.5,0,0,50)hl.Size=UDim2.fromOffset(120,36)hl.BackgroundTransparency=1 hl.TextStrokeTransparency=0.4 hl.Font=Enum.Font.GothamBold hl.TextSize=30 hl.Parent=hb hb.Parent=LP:FindFirstChildOfClass('PlayerGui')end hl.Text=txt hl.TextColor3=col hb.Enabled=true elseif hb then hb.Enabled=false end end end)task.wait(math.max(0,8-(os.clock()-(_G.__SXE_T0 or os.clock()))))while true do local L=(getgenv and getgenv().Lobby)or _G.Lobby local now=workspace:GetServerTimeNow()for _,plot in ipairs(Plots:GetChildren())do local d=type(L)=='table'and L[plot.Name]local txt=''if type(d)=='table'and plot.Name~=_G.__SXE_MyPlot and d.Owner~=nil then local s=0 for f=1,3 do s=math.max(s,blockSeconds(d,f,now))end if s>0 then txt=math.ceil(s)..'s'end end local t=(txt~=''or tags[plot])and tagFor(plot)if t then t.Enabled=txt~=''if txt~=''then t.L.Text=txt end end local pods=plot:FindFirstChild('AnimalPodiums')local list=(pods and type(d)=='table'and plot.Name~=_G.__SXE_MyPlot and d.Owner~=nil)and d.AnimalList or nil if pods then local rank=_G.SXE_PrioRank for _,podium in ipairs(pods:GetChildren())do local base=podium:FindFirstChild('Base')local sp=base and base:FindFirstChild('Spawn')local att=sp and sp:FindFirstChild('PromptAttachment')if att then local ad=type(list)=='table'and(list[tonumber(podium.Name)]or list[podium.Name])or nil local isP=type(ad)=='table'and type(ad.Index)=='string'and type(rank)=='table'and rank[string.lower(ad.Index)]~=nil local g=att:FindFirstChild('SXE_Prio')if isP then local mu=ad.Mutation or ad.mutation or ad.Mut if type(mu)=='table'then mu=mu.Name or mu.Index or mu.Type or mu[1]end if type(mu)~='string'or mu==''or mu=='None'then mu='Base'end local function esc(x)return(tostring(x):gsub('&','&amp;'):gsub('<','&lt;'):gsub('>','&gt;'))end local mtag='  <font color="rgb(190,170,255)">['..esc(mu)..']</font>'local txt=esc(ad.Index)..mtag if _G.SXE_PetInfo then local o2,a,mu2,gt=pcall(_G.SXE_PetInfo,plot.Name,podium.Name)if o2 and a then txt=esc(a)..mtag..(gt and('  \u{2022}  <font color="#5ADC6E">'..gt..'</font>')or'')end end if not g then g=Instance.new('BillboardGui')g.Name='SXE_Prio'g.Size=UDim2.fromOffset(360,26)g.StudsOffset=Vector3.new(0,1,0)g.AlwaysOnTop=true g.LightInfluence=0 g.MaxDistance=400 g.ResetOnSpawn=false g.Adornee=att local l=Instance.new('TextLabel')l.Name='L'l.Size=UDim2.fromScale(1,1)l.BackgroundTransparency=1 l.TextStrokeTransparency=0.4 l.TextColor3=Color3.fromRGB(160,110,255)l.Font=Enum.Font.GothamBold l.TextSize=18 l.RichText=true l.Parent=g g.Parent=att end if g.L.Text~=txt then g.L.Text=txt end elseif g then g:Destroy()end end end end end task.wait(1)end]]task.delay(math.max(0,3-(os.clock()-(_G.__SXE_T0 or os.clock()))),function()local au=loadstring(at)if au then au(ai)end end)local au=[[local function svc(b)local c=game:FindFirstChildOfClass(b)while not c do task.wait()c=game:FindFirstChildOfClass(b)end return c end local m1=(function()local b=svc local c=Color3.fromRGB local d={Window=c(23,20,25),Slot=c(36,34,39),Edge=c(43,40,45),Accent=c(178,156,255),Text=c(240,238,244),Sub=c(150,146,156)}local e='rbxasset://fonts/families/BuilderSans.json'local f=Font.new(e,Enum.FontWeight.Medium)local g=Font.new(e,Enum.FontWeight.SemiBold)local h,i,j=58,6,9 local k=j*h+(j-1)*i local l=14 local m={[Enum.KeyCode.One]=1,[Enum.KeyCode.Two]=2,[Enum.KeyCode.Three]=3,[Enum.KeyCode.Four]=4,[Enum.KeyCode.Five]=5,[Enum.KeyCode.Six]=6,[Enum.KeyCode.Seven]=7,[Enum.KeyCode.Eight]=8,[Enum.KeyCode.Nine]=9}local function Spring(n,o,p)return{D=p,K=o,V=0,T=n,X=n}end local function Step(n,o)n.V=math.exp(-n.D*o)*((n.T-n.X)*n.K*o+n.V)n.X+=n.V*o end local function Ease(n,o,p,q)return n+(o-n)*(1-math.exp(-p*q))end local function Make(n,o,p)local q=Instance.new(n)for r,s in o do q[r]=s end if p then q.Parent=p end return q end local function Round(n,o)Make('UICorner',{CornerRadius=UDim.new(0,o)},n)end local function NewCell(n,o)local p=Make('Frame',{Size=UDim2.fromOffset(h,h),BackgroundTransparency=1,LayoutOrder=o or 0},n)local q=Make('TextButton',{AnchorPoint=Vector2.new(0.500000000993,0.500000000799),Position=UDim2.fromScale(0.500000000476,0.500000000769),Size=UDim2.fromScale(1,1),BackgroundColor3=d.Slot,BackgroundTransparency=0.100000000765,BorderSizePixel=0,AutoButtonColor=false,Text=''},p)Round(q,8)local r=Make('UIScale',{},q)local s=Make('UIStroke',{Color=d.Edge,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},q)local t=Make('ImageLabel',{AnchorPoint=Vector2.new(0.500000000892,0.500000000928),Position=UDim2.fromScale(0.500000000534,0.500000000202),Size=UDim2.fromOffset(36,36),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit},q)local u=Make('TextLabel',{Position=UDim2.fromOffset(4,12),Size=UDim2.new(1,-8,1,-16),BackgroundTransparency=1,FontFace=f,TextSize=12,TextColor3=d.Text,TextWrapped=true,TextTruncate=Enum.TextTruncate.AtEnd,Text=''},q)local v=Make('Frame',{AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.fromScale(1,0),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=0.450000000215,BorderSizePixel=0,Visible=false,ZIndex=3},q)Round(v,8)local w=Make('TextLabel',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,FontFace=g,TextSize=16,TextColor3=d.Text,TextStrokeTransparency=0.600000000401,Text='',Visible=false,ZIndex=4},q)if o then Make('TextLabel',{Position=UDim2.fromOffset(6,3),Size=UDim2.fromOffset(12,12),BackgroundTransparency=1,FontFace=g,TextSize=11,TextColor3=d.Sub,TextXAlignment=Enum.TextXAlignment.Left,Text=tostring(o),ZIndex=2},q)end return{Holder=p,Button=q,Scale=r,Stroke=s,Icon=t,Label=u,Press=Spring(1,600,30),Lift=Spring(0,450,24),Pop=Spring(1,380,16),Glow=0,Delay=0,Held=false,Worn=false,Aimed=false,Tool=nil,Slot=o,Shade=v,Timer=w,Total=0}end local function Held(n,o)if not n or not o or n.Name=='Heatseeker'then return false end if n.Name=='Taser Gun'and o:FindFirstChild'Heatseeker'~=nil then return true end return n.Parent==o end local function Show(n,o)if n.Tool~=o then n.Total=0 end n.Tool=o local p=if o then o.TextureId else''n.Icon.Image=p n.Icon.Visible=p~=''n.Label.Text=if o and p==''then o.Name else''n.Button.BackgroundTransparency=if o then 0.100000000176 else 0.600000000828 end local function Cooldown(n)if not n or n.Name=='Heatseeker'then return 0 end local o=n:GetAttribute'CooldownTime'if type(o)=='number'and 0<o then return o end local p=n:GetAttribute'CooldownUntil'return if type(p)=='number'then math.max(p-workspace:GetServerTimeNow(),0)else 0 end local function Cool(n)local o=Cooldown(n.Tool)if o<=0 then n.Total=0 n.Shade.Visible=false n.Timer.Visible=false return end n.Total=math.max(n.Total,o)n.Shade.Size=UDim2.fromScale(1,o/n.Total)n.Shade.Visible=true n.Timer.Text=if o<10 then string.format('%.1f',o)else tostring(math.ceil(o))n.Timer.Visible=true end local function Animate(n,o,p,q)if p and not n.Worn then n.Press.V+=3 end n.Worn=p n.Press.T=if n.Held then 0.900000000113 else 1 n.Lift.T=if n.Aimed then-7 elseif p and n.Slot then-5 else 0 if q>=n.Delay then n.Pop.T=1 end Step(n.Press,o)Step(n.Lift,o)Step(n.Pop,o)n.Glow=Ease(n.Glow,if p or n.Aimed then 1 else 0,14,o)n.Scale.Scale=n.Press.X*n.Pop.X n.Button.Position=UDim2.new(0.500000000512,0,0.500000000198,n.Lift.X)n.Stroke.Color=d.Edge:Lerp(d.Accent,n.Glow)n.Stroke.Thickness=1+n.Glow*0.600000000392 n.Button.BackgroundColor3=d.Slot:Lerp(d.Accent,n.Glow*0.120000000199)Cool(n)end return function()task.spawn(function()local n=b'Players'local o=b'UserInputService'local p=b'RunService'while not n.LocalPlayer do task.wait()end local q=n.LocalPlayer task.spawn(function()local r=b'StarterGui'for s=1,100 do if pcall(r.SetCoreGuiEnabled,r,Enum.CoreGuiType.Backpack,false)and not r:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack)then break end task.wait(0.200000000992)end end)local r=Make('ScreenGui',{DisplayOrder=50,IgnoreGuiInset=true,ResetOnSpawn=false,Name='Hotbar'})local s=Make('Frame',{AnchorPoint=Vector2.new(0.500000000823,1),Position=UDim2.new(0.500000000681,0,1,-l),Size=UDim2.fromOffset(k,h),BackgroundTransparency=1},r)Make('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,i)},s)local t=Make('TextButton',{AnchorPoint=Vector2.new(0.500000000576,1),Position=UDim2.new(0.500000000203,0,1,-(l+h+10)),Size=UDim2.fromOffset(124,28),BackgroundColor3=d.Window,BackgroundTransparency=0.100000000686,BorderSizePixel=0,AutoButtonColor=false,FontFace=g,TextSize=14,TextColor3=d.Text,RichText=true,Text='Backpack'},r)Round(t,8)Make('UIStroke',{Color=d.Edge,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},t)local u=Make('UIScale',{},t)local v=Spring(1,600,32)local w=false local x=4 local y=l+h+10+28+10 local z=Make('CanvasGroup',{AnchorPoint=Vector2.new(0.500000000897,1),Position=UDim2.new(0.500000000462,0,1,-y),Size=UDim2.fromOffset(k+24,x*h+(x-1)*i+24),BackgroundColor3=d.Window,BackgroundTransparency=0.080000000284,BorderSizePixel=0,GroupTransparency=1,Visible=false},r)Round(z,10)Make('UIStroke',{Color=d.Edge,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},z)local A=Make('UIScale',{Scale=0.900000000453},z)local B=Make('ScrollingFrame',{Position=UDim2.fromOffset(12,12),Size=UDim2.new(1,-18,1,-24),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=d.Sub,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y},z)Make('UIGridLayout',{CellSize=UDim2.fromOffset(h,h),CellPadding=UDim2.fromOffset(i,i),SortOrder=Enum.SortOrder.LayoutOrder},B)local C=Spring(0,350,22)local D=Make('Frame',{AnchorPoint=Vector2.new(0.500000000757,0.500000000251),Size=UDim2.fromOffset(h,h),BackgroundColor3=d.Slot,BorderSizePixel=0,Visible=false,ZIndex=10},r)Round(D,8)Make('UIStroke',{Color=d.Accent,Thickness=1.600000000601,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},D)local E=Make('ImageLabel',{AnchorPoint=Vector2.new(0.500000000195,0.500000000556),Position=UDim2.fromScale(0.500000000703,0.500000000222),Size=UDim2.fromOffset(36,36),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,ZIndex=11},D)local F=Make('TextLabel',{Position=UDim2.fromOffset(4,12),Size=UDim2.new(1,-8,1,-16),BackgroundTransparency=1,FontFace=f,TextSize=12,TextColor3=d.Text,TextWrapped=true,TextTruncate=Enum.TextTruncate.AtEnd,Text='',ZIndex=11},D)r.Parent=q:WaitForChild'PlayerGui'local H=table.create(j)local I={}for J=1,j do I[J]=NewCell(s,J)end local J={}local K={}local L={}local M=b'HttpService'local N='hub/hotbar.json'local O={}local P=0 local Q=false if isfile and isfile(N)then local R,S=pcall(M.JSONDecode,M,readfile(N))if R and type(S)=='table'then for T=1,j do local U=if type(S.Slots)=='table'then S.Slots[T]else nil if type(U)=='string'and''~=U then H[T]=U end end if type(S.Order)=='table'then for T,U in S.Order do if type(U)=='string'and not O[U]then P+=1 O[U]=P end end end end end local function Save()if not Q then return end Q=false local R={}for S in O do R[#R+1]=S end table.sort(R,function(S,T)return O[S]<O[T]end)local S=table.create(j)for T=1,j do S[T]=H[T]or''end if not isfolder'hub'then makefolder'hub'end writefile(N,M:JSONEncode{Slots=S,Order=R})end local function Body()local R=q.Character return R and R:FindFirstChildOfClass'Humanoid'end local function Use(R)local S=Body()if not(R and S)then return end if R.Parent==q.Character then S:UnequipTools()else S:EquipTool(R)end end local function Find(R)for S=1,j do if H[S]==R then return S end end return nil end local function Shown(R)if R and C.T==0 then local S=os.clock()for T,U in J do U.Pop.X,U.Pop.T,U.Pop.V=0.750000000961,0.750000000549,0 U.Delay=S+math.min(T-1,14)*0.020000000292 end end C.T=if R then 1 else 0 end local function Sync()table.clear(L)local R={}local S={}for T,U in{q:FindFirstChildOfClass'Backpack',q.Character}do if U then for V,W in U:GetChildren()do if W:IsA'Tool'then R[W]=true L[W.Name]=W end end end end for T in R do S[#S+1]=T if not O[T.Name]then P+=1 O[T.Name]=P Q=true if not Find(T.Name)then for U=1,j do if H[U]==nil then H[U]=T.Name break end end end end end table.sort(S,function(T,U)return O[T.Name]<O[U.Name]end)K=S for T,U in I do local V=H[T]local W=if V then L[V]else nil if U.Tool~=W then Show(U,W)end end for T,U in K do local V=J[T]if not V then local W=NewCell(B,nil)J[T]=W V=W end local W=V W.Holder.LayoutOrder=T W.Holder.Visible=true if W.Tool~=U then Show(W,U)end end for T=#K+1,#J do J[T].Holder.Visible=false Show(J[T],nil)end t.Text=string.format('Backpack <font color="#%s">%d</font>',d.Sub:ToHex(),#K)Save()end local R local S=Vector2.zero local T local U=Vector2.zero local V=0 local function Under(W,X,Y)local Z=Y or 0 local _,aa=X.AbsolutePosition,X.AbsoluteSize return W.X>=_.X-Z and W.Y>=_.Y-Z and W.X<=_.X+aa.X+Z and W.Y<=_.Y+aa.Y+Z end local function Snap(aa)local W,X=h for Y,Z in I do local _=Z.Holder.AbsolutePosition+Z.Holder.AbsoluteSize*0.500000000498 local ab=(aa-_).Magnitude if W>ab then X,W=Y,ab end end return X end local function Drop(aa)local ab=T local W=(R).Slot local X=Snap(aa)if X then local Y=Find(ab.Name)if Y then H[Y]=H[X]end H[X]=ab.Name Q=true I[X].Press.V+=3 elseif W and z.Visible then H[W]=nil Q=true end end local function Bind(aa)aa.Button.InputBegan:Connect(function(ab)if ab.UserInputType==Enum.UserInputType.MouseButton1 then aa.Held=true R=aa S=o:GetMouseLocation()end end)end for aa,ab in I do Bind(ab)end local aa={}t.InputBegan:Connect(function(ab)if ab.UserInputType==Enum.UserInputType.MouseButton1 then w=true end end)t.Activated:Connect(function()Shown(C.T==0)end)o.InputBegan:Connect(function(ab,W)if ab.UserInputType==Enum.UserInputType.MouseButton1 and C.T>0 then local X=o:GetMouseLocation()if not(Under(X,z)or Under(X,t)or Under(X,s,12))then Shown(false)end end if W then return end local X=m[ab.KeyCode]if X then local Y=H[X]Use(if Y then L[Y]else nil)elseif ab.KeyCode==Enum.KeyCode.Backquote then Shown(C.T==0)end end)o.InputChanged:Connect(function(ab)if ab.UserInputType~=Enum.UserInputType.MouseMovement or not R or T then return end local W=R local X=o:GetMouseLocation()if W.Tool and(X-S).Magnitude>4 then T=W.Tool local Y=(W.Tool).TextureId E.Image=Y E.Visible=Y~=''F.Text=if Y==''then(W.Tool).Name else''U=X V=0 D.Visible=true end end)o.InputEnded:Connect(function(ab)if ab.UserInputType~=Enum.UserInputType.MouseButton1 then return end w=false local W=R if not W then return end W.Held=false if T then Drop(o:GetMouseLocation())else Use(W.Tool)end R,T=nil,nil D.Visible=false for X,Y in I do Y.Aimed=false end end)p.RenderStepped:Connect(function(ab)local W=os.clock()local X=q.Character local Y=if T then Snap(o:GetMouseLocation())else nil for Z,_ in I do _.Aimed=Z==Y Animate(_,ab,Held(_.Tool,X),W)end for Z,_ in J do if not aa[_]then aa[_]=true Bind(_)end if _.Holder.Visible then Animate(_,ab,Held(_.Tool,X),W)end end Step(C,ab)local Z=math.clamp(C.X,0,1)z.Visible=C.X>0.010000000811 or C.T>0 z.GroupTransparency=1-Z A.Scale=0.900000000961+0.100000000394*C.X z.Position=UDim2.new(0.500000000364,0,1,-y+(1-Z)*10)v.T=if w then 0.950000000813 else 1 Step(v,ab)u.Scale=v.X if T then local _=o:GetMouseLocation()local ac=U U=U:Lerp(_,1-math.exp(-35*ab))local ad=if ab>0 then(U.X-ac.X)/ab else 0 V=Ease(V,math.clamp(0.015000000984*ad,-10,10),16,ab)D.Position=UDim2.fromOffset(U.X,U.Y)D.Rotation=V end end)while true do Sync()task.wait(0.150000000521)end end)end end)()m1()local m2=(function()local aa=svc local ab=Color3.fromRGB local ac={Window=ab(23,20,25),Row=ab(36,34,39),Edge=ab(43,40,45),Text=ab(240,238,244),Bad=ab(255,120,130)}local ad=Font.new('rbxasset://fonts/families/BuilderSans.json',Enum.FontWeight.SemiBold)local function Make(b,c,d)local e=Instance.new(b)for f,g in c do e[f]=g end if d then e.Parent=d end return e end local function Round(b,c)Make('UICorner',{CornerRadius=UDim.new(0,c)},b)end return function()task.spawn(function()local b=aa'Players'local c=aa'UserInputService'while not b.LocalPlayer do task.wait()end local d=b.LocalPlayer local e=Make('ScreenGui',{Name='Menu',ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=60})local f=Make('TextButton',{Position=UDim2.fromOffset(12,12),Size=UDim2.fromOffset(40,40),BackgroundColor3=ac.Window,BackgroundTransparency=0.050000000994,BorderSizePixel=0,AutoButtonColor=false,Text=''},e)Round(f,8)Make('UIStroke',{Color=ac.Edge,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},f)for g=-1,1 do local h=Make('Frame',{AnchorPoint=Vector2.new(0.500000000664,0.500000000883),Position=UDim2.new(0.500000000461,0,0.500000000826,6*g),Size=UDim2.fromOffset(16,2),BackgroundColor3=ac.Text,BorderSizePixel=0},f)Round(h,1)end local g=Make('Frame',{Position=UDim2.fromOffset(12,60),Size=UDim2.fromOffset(180,88),BackgroundColor3=ac.Window,BackgroundTransparency=0.050000000806,BorderSizePixel=0,Visible=false},e)Round(g,10)Make('UIStroke',{Color=ac.Edge,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},g)Make('UIPadding',{PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,8),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)},g)Make('UIListLayout',{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder},g)local h={}local function Paint(i)i.Button.BackgroundTransparency=if i.Hovered then 0 else 1 end local function Show(i)g.Visible=i end local function Add(i,j,k,l,m)local n=Make('TextButton',{LayoutOrder=i,Size=UDim2.new(1,0,0,34),BackgroundColor3=ac.Row,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,FontFace=ad,TextSize=15,TextColor3=l,TextXAlignment=Enum.TextXAlignment.Left,Text=k},g)Round(n,6)Make('UIPadding',{PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12)},n)Make('TextLabel',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,FontFace=ad,TextSize=13,TextColor3=ac.Edge:Lerp(ac.Text,0.450000000836),TextXAlignment=Enum.TextXAlignment.Right,Text=string.sub(j.Name,1,1)},n)local o={Button=n,Action=m,Hovered=false}n.MouseEnter:Connect(function()o.Hovered=true Paint(o)end)n.MouseLeave:Connect(function()o.Hovered=false Paint(o)end)n.Activated:Connect(function()Show(false)m()end)h[j]=o end Add(1,Enum.KeyCode.R,'Reset',ac.Text,function()local i=d.Character local j=i and i:FindFirstChildOfClass'Humanoid'if j then j.Health=0 end end)Add(2,Enum.KeyCode.L,'Leave',ac.Bad,function()game:Shutdown()end)f.Activated:Connect(function()Show(not g.Visible)end)c.InputBegan:Connect(function(i)local j=i.KeyCode if j==Enum.KeyCode.Escape then Show(not g.Visible)elseif g.Visible and h[j]then Show(false)h[j].Action()end end)e.Parent=d:WaitForChild'PlayerGui'end)end end)()m2()local m3=(function()local aa=svc local ab=Color3.fromRGB local ac={Window=ab(23,20,25),Slot=ab(36,34,39),Edge=ab(43,40,45),Accent=ab(178,156,255),Text=ab(240,238,244),Sub=ab(150,146,156)}local ad='rbxasset://fonts/families/BuilderSans.json'local b=Font.new(ad,Enum.FontWeight.Medium)local c=Font.new(ad,Enum.FontWeight.SemiBold)local function Make(d,e,f)local g=Instance.new(d)for h,i in e do g[h]=i end if f then g.Parent=f end return g end local function Key(d)local e=d.KeyboardKeyCode.Name return if#e>3 then string.sub(e,1,3)else e end return function()task.spawn(function()local d=aa'ProximityPromptService'local e=aa'TweenService'local f={}local function Hide(g)local h=f[g]if h then f[g]=nil h.Board:Destroy()end end local function Show(g)Hide(g)if g.Style~=Enum.ProximityPromptStyle.Custom then g.Style=Enum.ProximityPromptStyle.Custom end local h=g.Parent if not h or not(h:IsA'Attachment'or h:IsA'BasePart')then return end local i=Make('BillboardGui',{Name='Hint',Size=UDim2.fromOffset(tonumber(g:GetAttribute'KXM_W')or 150,40),SizeOffset=Vector2.new(0,0.600000000301),AlwaysOnTop=true,Active=true,LightInfluence=0,Adornee=h,ResetOnSpawn=false})local j=Make('TextButton',{Size=UDim2.fromScale(1,1),BackgroundColor3=ac.Window,BackgroundTransparency=0.100000000372,AutoButtonColor=false,Text=''},i)Make('UICorner',{CornerRadius=UDim.new(0,8)},j)Make('UIStroke',{Color=ac.Edge,Thickness=1},j)local k=Make('Frame',{Position=UDim2.fromOffset(6,6),Size=UDim2.fromOffset(28,28),BackgroundColor3=ac.Slot},j)Make('UICorner',{CornerRadius=UDim.new(0,6)},k)Make('TextLabel',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,FontFace=c,TextSize=15,TextColor3=ac.Accent,Text=Key(g)},k)Make('TextLabel',{Position=UDim2.fromOffset(40,5),Size=UDim2.new(1,-46,0,16),BackgroundTransparency=1,FontFace=c,TextSize=15,TextColor3=ac.Text,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Text=g.ActionText},j)Make('TextLabel',{Position=UDim2.fromOffset(40,20),Size=UDim2.new(1,-46,0,14),BackgroundTransparency=1,FontFace=b,TextSize=12,TextColor3=ac.Sub,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Text=g.ObjectText},j)local l=Make('Frame',{AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,6,1,-2),Size=UDim2.new(0,0,0,2),BackgroundColor3=ac.Accent,BorderSizePixel=0},j)j.MouseButton1Down:Connect(function()g:InputHoldBegin()end)j.MouseButton1Up:Connect(function()g:InputHoldEnd()end)j.MouseLeave:Connect(function()g:InputHoldEnd()end)i.Parent=h f[g]={Board=i,Fill=l}end local function Hold(g,h)local i=f[g]if not i then return end if i.Tween then i.Tween:Cancel()end local j=if h then UDim2.new(1,-12,0,2)else UDim2.new(0,0,0,2)local k=if h then g.HoldDuration else 0.150000000417 local l=e:Create(i.Fill,TweenInfo.new(k,Enum.EasingStyle.Linear),{Size=j})i.Tween=l l:Play()end d.PromptShown:Connect(Show)d.PromptHidden:Connect(Hide)d.PromptButtonHoldBegan:Connect(function(g)Hold(g,true)end)d.PromptButtonHoldEnded:Connect(function(g)Hold(g,false)end)d.PromptTriggered:Connect(function(g)Hold(g,false)end)end)end end)()m3()do local Players=game:GetService('Players')local UIS=game:GetService('UserInputService')local RunService=game:GetService('RunService')local LP=Players.LocalPlayer or Players.PlayerAdded:Wait()local KEY=Enum.KeyCode.R local plat local function lift()local c=LP.Character local hrp=c and c:FindFirstChild('HumanoidRootPart')local hum=c and c:FindFirstChildOfClass('Humanoid')if not(hrp and hum)then return end if plat then plat:Destroy()plat=nil end local hip=hum.HipHeight+hrp.Size.Y*0.5 local p=Instance.new('Part')p.Name='SXE_Lift'p.Size=Vector3.new(6,1,6)p.Anchored=true p.CanCollide=true p.CanTouch=false p.CanQuery=false p.Transparency=0.6 p.Color=Color3.fromRGB(120,180,255)p.Material=Enum.Material.SmoothPlastic p.Position=Vector3.new(hrp.Position.X,hrp.Position.Y-hip-0.5,hrp.Position.Z)p.Parent=workspace plat=p local y0=p.Position.Y local t0=os.clock()local D=0.25 while plat==p and os.clock()-t0<D do RunService.Heartbeat:Wait()if LP.Character~=c or not hrp.Parent then break end local k=math.min((os.clock()-t0)/D,1)k=k*k*(3-2*k)local y=y0+2*k p.Position=Vector3.new(p.Position.X,y,p.Position.Z)hrp.CFrame=CFrame.new(hrp.Position.X,y+0.5+hip,hrp.Position.Z)*hrp.CFrame.Rotation hrp.AssemblyLinearVelocity=Vector3.new(hrp.AssemblyLinearVelocity.X,0,hrp.AssemblyLinearVelocity.Z)end if plat==p then p.Position=Vector3.new(p.Position.X,y0+2,p.Position.Z)end end if _G.__SXE_SkyCleanup then pcall(_G.__SXE_SkyCleanup)end local function stopSky()if plat then plat:Destroy()plat=nil end _G.SXE_SkyActive=false if _G.SXE_PaintSky then pcall(_G.SXE_PaintSky)end end _G.__SXE_SkyCleanup=function()stopSky()if _G.__SXE_SkyInput then _G.__SXE_SkyInput:Disconnect()end if _G.__SXE_SkyCharConn then _G.__SXE_SkyCharConn:Disconnect()end end _G.SXE_SkyActive=false _G.SXE_SkyToggle=function()if plat and plat.Parent then stopSky()return end lift()_G.SXE_SkyActive=plat~=nil and plat.Parent~=nil if _G.SXE_PaintSky then pcall(_G.SXE_PaintSky)end end _G.__SXE_SkyInput=UIS.InputBegan:Connect(function(i,g)if g or _G.__SXE_ExtrasReady or _G.__SXE_Binding or UIS:GetFocusedTextBox()then return end if i.KeyCode==KEY then task.spawn(_G.SXE_SkyToggle)end end)_G.__SXE_SkyCharConn=LP.CharacterAdded:Connect(stopSky)end]]_G.SXE_At8(function()local av=loadstring(au)if av then av()end end)task.spawn(function()local av=game:GetService'Players'.LocalPlayer local function b()local aw=av:GetAttribute'Stealing'if aw==nil or aw==false then local ax=av.Character aw=ax and ax:GetAttribute'Stealing'end return aw~=nil and aw~=false end local function c(aw,ax)local ay=aw and aw:FindFirstChild'HumanoidRootPart'local az=(getgenv and getgenv().Lobby)or _G.Lobby local aA=workspace:FindFirstChild'Plots'if not(ay and aA and type(az)=='table')then return nil end local aB,aC,aD,aE=35 for aF,aG in ipairs(aA:GetChildren())do local aH=aG.Name~=ax and az[aG.Name]local aI=type(aH)=='table'and aH.AnimalList local aJ=type(aI)=='table'and aG:FindFirstChild'AnimalPodiums'if aJ then for aK,m in ipairs(aJ:GetChildren())do local q=m:FindFirstChild'Base'local t=q and q:FindFirstChild'Spawn'local u=aI[tonumber(m.Name)]or aI[m.Name]if t and t:IsA'BasePart'and type(u)=='table'and type(u.Index)=='string'then local H=(t.Position-ay.Position).Magnitude if H<aB then aB,aC,aD,aE=H,u.Index,aG.Name,m.Name end end end end end return aC,aD,aE end _G.SXE_HeldBy=_G.SXE_HeldBy or{}local aw={}local function e(ax,ay)local az=aw[ax]if az==ay then return end if az and _G.SXE_HeldBy[az]==ax.Name then _G.SXE_HeldBy[az]=nil end aw[ax]=ay if ay then _G.SXE_HeldBy[ay]=ax.Name end if _G.SXE_RefreshHeld then pcall(_G.SXE_RefreshHeld)end end local function f(ax)if ax==av then return end local function a()local ay=ax:GetAttribute'Stealing'if ay==nil or ay==false then local az=ax.Character ay=az and az:GetAttribute'Stealing'end return ay~=nil and ay~=false end local function f()if not a()then e(ax,nil)return end if aw[ax]then return end local ay,az,aA=c(ax.Character,nil)if az then e(ax,az..':'..aA)end end ax:GetAttributeChangedSignal'Stealing':Connect(f)local function a(ay)if ay then ay:GetAttributeChangedSignal'Stealing':Connect(f)task.defer(f)end end a(ax.Character)ax.CharacterAdded:Connect(a)task.defer(f)end for ax,ay in ipairs(game:GetService'Players':GetPlayers())do f(ay)end game:GetService'Players'.PlayerAdded:Connect(f)game:GetService'Players'.PlayerRemoving:Connect(function(ax)e(ax,nil)aw[ax]=nil end)local ax,ay local function f()if ax and ax.Parent then return end ax=Instance.new'BillboardGui'ax.Name='BorzHolding'ax.Size=UDim2.fromOffset(440,30)ax.StudsOffset=Vector3.new(0,2.6,0)ax.AlwaysOnTop=true ax.LightInfluence=0 ax.ResetOnSpawn=false ax.Enabled=false ay=Instance.new'TextLabel'ay.Size=UDim2.fromScale(1,1)ay.BackgroundTransparency=1 ay.TextColor3=Color3.fromRGB(255,255,255)ay.TextStrokeTransparency=0.3 ay.Font=Enum.Font.GothamBold ay.TextSize=18 ay.RichText=true ay.Parent=ax ax.Parent=av:FindFirstChildOfClass'PlayerGui'or av:WaitForChild('PlayerGui',8)end local az=false local function h()local aA=b()if aA==az then return end az=aA f()if not aA then ax.Enabled=false return end local aB=av.Character ax.Adornee=aB and(aB:FindFirstChild'Head'or aB:FindFirstChild'HumanoidRootPart')or nil local aC,aD,aE=c(av.Character,tostring(_G.__SXE_MyPlot))aC=aC or'Brainrot'local aF=''if aD and _G.SXE_PetInfo then local aG,aH,aI,aJ=pcall(_G.SXE_PetInfo,aD,aE)if aG and aH then aC=aH aF=aJ and('  \u{2022}  <font color="#5ADC6E">'..aJ..'</font>')or''end end ay.Text='<font color="#6EA0FF">Holding:</font> '..(aC:gsub('&','&amp;'):gsub('<','&lt;'):gsub('>','&gt;'))..aF ax.Enabled=ax.Adornee~=nil end av:GetAttributeChangedSignal'Stealing':Connect(h)local function b(aA)if not aA then return end aA:GetAttributeChangedSignal'Stealing':Connect(h)task.defer(h)end b(av.Character)av.CharacterAdded:Connect(b)end)

task.spawn(function()
local RS,CS,Players=game:GetService("ReplicatedStorage"),game:GetService("CollectionService"),game:GetService("Players")
while not Players.LocalPlayer do task.wait()end local LP=Players.LocalPlayer
local function mark(s)if _G.SXE_Mark then pcall(_G.SXE_Mark,s)end end
if not game:IsLoaded()then game.Loaded:Wait()end
local okS,errS=pcall(function()local sh=RS:WaitForChild("Shared",20)local m=sh and sh:WaitForChild("Snapshot",20)
 if not m then error("Shared.Snapshot not found")end require(m)end)
mark(okS and"carpet: started the game's Snapshot mover"or("carpet: Snapshot mover FAILED: "..tostring(errS)))
local BUY,buyWhy=nil,"not looked up"
local KNOWN_REM,KNOWN_OFF,KNOWN_TOKS="80bc8386-112f-4ac0-bb21-2a643b3af7a5",189,{"c676c02f-1c1f-44ef-82c2-5901e3ebe3c7","5c580d0a-77af-4c51-8b54-d0a98fe10072"}
local GP='^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$'
local GPf='%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x'
local function findBuy()
 local ctl=RS:FindFirstChild("Controllers")or RS:WaitForChild("Controllers",10)local mod=ctl and(ctl:FindFirstChild("AnimalController")or ctl:WaitForChild("AnimalController",10))
 if not mod then buyWhy="AnimalController not found" return end
 local gsc=getscriptclosure or(getgenv and getgenv().getscriptclosure)
 local gk=(debug and debug.getconstants)or getconstants local gp=(debug and debug.getprotos)or getprotos
 local name,off,toks,how=nil,nil,nil,nil local nFn,nG=0,0
 if type(gsc)=="function"and type(gk)=="function"then pcall(function()
  local function consts(f)local ok,k=pcall(gk,f)local o={}if ok and type(k)=="table"then local ks={}for i in pairs(k)do if type(i)=="number"then ks[#ks+1]=i end end table.sort(ks)for _,i in ipairs(ks)do o[#o+1]=k[i]end end return o end
  local main=gsc(mod)
  for _,v in ipairs(consts(main))do if type(v)=="string"and v:match(GP)then name=v break end end
  local function walk(f,dp)if toks or dp>14 then return end nFn=nFn+1
   if dp>0 then local last,tt,seen,o=nil,{},{},nil for _,v in ipairs(consts(f))do if type(v)=="number"and v==math.floor(v)and v>=1 and v<=100000 then last=v elseif type(v)=="string"and v:match(GP)and v~=name and not seen[v]then nG=nG+1 if#tt==0 then o=last end seen[v]=true tt[#tt+1]=v end end
    if o and#tt>=1 then off,toks,how=o,tt,"game code" return end end
   if type(gp)=="function"then local okp,ps=pcall(gp,f)if okp and type(ps)=="table"then for _,q in pairs(ps)do if type(q)=="function"then walk(q,dp+1)end end end end end
  walk(main,0)end)end
 if not toks and type(decompile)=="function"then pcall(function()local ok,src=pcall(decompile,mod)if not ok or type(src)~="string"then return end
  name=name or src:match('RemoteEvent%(%s*"('..GPf..')"')
  local tt,o={},nil for n,g in src:gmatch('GetServerTimeNow%(%)%s*%+%s*(%d+)%s*,%s*"('..GPf..')"')do o=o or tonumber(n)tt[#tt+1]=g end
  if o and#tt>=1 then off,toks,how=o,tt,"decompiled code"end end)end
 if not toks and name==KNOWN_REM then off,toks,how=KNOWN_OFF,KNOWN_TOKS,"known ids (remote name matches)"end
 if not(name and toks)then buyWhy=("ids not found (remote %s, %d functions read, %d ids seen)"):format(name and name:sub(1,8)or"missing",nFn,nG)return end
 local ev pcall(function()local an=getgenv and getgenv().ElsNet if an and an.Event then ev=an.Event(name)end end)
 if not ev then pcall(function()ev=require(RS.Packages.Net):RemoteEvent(name)end)end
 if not ev then buyWhy="remote "..name:sub(1,8).." not found in Net" return end
 BUY={ev=ev,off=off,toks=toks}buyWhy=("ok from %s (remote %s, %d tokens, +%ss, %d functions read)"):format(how,name:sub(1,8),#toks,tostring(off),nFn)end
for _=1,8 do pcall(findBuy)if BUY then break end task.wait(1.5)end mark("carpet: buy remote "..buyWhy)
local function fireRemote(uid)if not(BUY and BUY.ev and BUY.ev.Parent)then BUY=nil pcall(findBuy)end if not(BUY and BUY.ev)then return false,"no remote ("..buyWhy..")"end
 return pcall(function()for _,tk in ipairs(BUY.toks)do BUY.ev:FireServer(workspace:GetServerTimeNow()+BUY.off,tk,uid)end end),"remote"end

local HS=game:GetService("HttpService")local ID,AD
pcall(function()local d=RS:FindFirstChild("Datas")AD=d and d:FindFirstChild("Animals")and require(d.Animals)end)
local function identity()if ID==nil then pcall(function()ID=require(RS.Packages.ReplicatorClient).get("AnimalIdentity")end)end return ID end
local infoC={}
local function info(uid,m)local c=infoC[uid]if c and c.idx and os.clock()-c.at<3 then return c end
 local d local I=identity()if I then pcall(function()d=I:TryIndex({"animals",uid})end)end if type(d)~="table"then d=nil end
 local idx=(d and d.Index)or(m and m:GetAttribute("Index"))local mut=(d and d.Mutation)or(m and m:GetAttribute("Mutation"))
 local tr=d and d.Traits if tr==nil and m then local t=m:GetAttribute("Traits")if type(t)=="string"and t~=""then pcall(function()tr=HS:JSONDecode(t)end)end end if type(tr)~="table"then tr=nil end
 if type(mut)~="string"or mut==""or mut=="None"or mut=="Normal"then mut=nil end
 local a=type(AD)=="table"and idx and AD[idx]or nil local gen if idx and _G.SXE_GenOf then local ok,g=pcall(_G.SXE_GenOf,{index=idx,mutation=mut,traits=tr})gen=ok and tonumber(g)or nil end
 c={at=os.clock(),idx=idx,name=idx and((type(a)=="table"and a.DisplayName)or tostring(idx))or nil,mut=mut,gen=gen}infoC[uid]=c return c end
local function uidOf(p)local u=p:GetAttribute("UID")if u~=nil then return tostring(u)end local m=p:FindFirstAncestorOfClass("Model")return m and m.Name end
local function scan()local animals,prompts={},{}local plots=workspace:FindFirstChild("Plots")
 for _,m in ipairs(CS:GetTagged("Animal"))do if m:IsA("Model")and m:IsDescendantOf(workspace)and not(plots and m:IsDescendantOf(plots))then animals[m.Name]=m end end
 for _,p in ipairs(CS:GetTagged("AnimalPurchasePrompt"))do if p:IsA("ProximityPrompt")and p.Parent then local u=uidOf(p)if u then prompts[u]=p end end end return animals,prompts end
local function label(p,uid,m)local n=info(uid,m or p:FindFirstAncestorOfClass("Model")).name if n and p.ObjectText~=n then p:SetAttribute("KXM_W",math.clamp(56+#n*7,150,280))p.ObjectText=n end end
local hooked=setmetatable({},{__mode="k"})
local function hookPrompt(p)if hooked[p]or not p:IsA("ProximityPrompt")then return end hooked[p]=true pcall(function()local u=uidOf(p)if u then label(p,u)end end)
 local function vis()pcall(function()p.Enabled=tostring(p:GetAttribute("TargetPlayer"))~=tostring(LP.UserId)and not p:GetAttribute("Disabled")end)end
 vis()p:GetAttributeChangedSignal("TargetPlayer"):Connect(vis)p:GetAttributeChangedSignal("Disabled"):Connect(vis)
 p.Triggered:Connect(function()local m=p:FindFirstAncestorOfClass("Model")local uid=uidOf(p)if not uid then return end
  local nm=info(uid,m).name or uid
  local ok,how=fireRemote(uid)
  mark(("carpet: you pressed buy on %s: %s%s"):format(nm,tostring(how),ok and""or" FAILED"))
  task.delay(1.5,function()if p.Parent then local tp=p:GetAttribute("TargetPlayer")
   mark(tostring(tp)==tostring(LP.UserId)and("carpet: bought "..nm)or("carpet: %s not bought 1.5 s after pressing (owner %s)"):format(nm,tostring(tp)))end end)end)end
for _,p in ipairs(CS:GetTagged("AnimalPurchasePrompt"))do pcall(hookPrompt,p)end
CS:GetInstanceAddedSignal("AnimalPurchasePrompt"):Connect(function(p)pcall(hookPrompt,p)end)

task.spawn(function()
 local bb=Instance.new("BillboardGui")bb.Name="KxmBestCarpet"bb.AlwaysOnTop=true bb.LightInfluence=0 bb.ResetOnSpawn=false bb.Size=UDim2.fromOffset(320,50)bb.StudsOffsetWorldSpace=Vector3.new(0,5,0)bb.Enabled=false
 local t=Instance.new("TextLabel")t.BackgroundTransparency=1 t.Size=UDim2.fromScale(1,1)t.Font=Enum.Font.GothamBold t.TextSize=20 t.TextStrokeTransparency=0.2 t.TextColor3=Color3.fromRGB(255,210,74)t.Text=""t.Parent=bb
 if not pcall(function()bb.Parent=(gethui and gethui())or game:GetService("CoreGui")end)or not bb.Parent then bb.Parent=LP:WaitForChild("PlayerGui")end
 local errAt=-99
 while true do local ok,err=pcall(function()local animals,prompts=scan()local best,bi
  for uid,m in pairs(animals)do local p=prompts[uid]local i=info(uid,m)if p then label(p,uid,m)end
   local mine=p and tostring(p:GetAttribute("TargetPlayer"))==tostring(LP.UserId)
   if i.name and not mine and(not bi or(i.gen or 0)>(bi.gen or 0)or((i.gen or 0)==(bi.gen or 0)and uid<best))then best,bi=uid,i end end
  for uid in pairs(infoC)do if not animals[uid]and not prompts[uid]then infoC[uid]=nil end end
  local ad=best and(animals[best].PrimaryPart or animals[best]:FindFirstChildWhichIsA("BasePart",true))
  if ad then if bb.Adornee~=ad then bb.Adornee=ad end local g=bi.gen and _G.SXE_FmtGen and _G.SXE_FmtGen(bi.gen)local x=(bi.mut and bi.mut.." "or"")..bi.name..(g and"\n"..g or"")if t.Text~=x then t.Text=x end end
  bb.Enabled=ad~=nil end)
  if not ok and os.clock()-errAt>30 then errAt=os.clock()mark("carpet esp error: "..tostring(err))end task.wait(0.3)end
end)

local AB={buy=false,grief=false}
do
 local RunS=game:GetService("RunService")local FILE="KXM_AutoBuy.json"
 pcall(function()if isfile(FILE)then local d=HS:JSONDecode(readfile(FILE))AB.buy=d.buy==true AB.grief=d.grief==true end end)
 local function save()pcall(function()writefile(FILE,HS:JSONEncode({buy=AB.buy,grief=AB.grief}))end)end
 local HOVER,RANGE=5,17
 local ckSeen,ckAt=nil,-99

 local function hubBusy()local ck=_G.__KXM_ClickKey if ck~=ckSeen then ckSeen=ck ckAt=os.clock()end
  return _G.__SXE_TPStarted or _G.isCloning or _G.__SXE_Holding or _G.__KXM_GtbBusy or(ck~=nil and os.clock()-ckAt<8)or LP:GetAttribute("Stealing")==true end
 local function on()return AB.buy and not hubBusy()end
 local lock,suspend,bp=nil,false,nil
 local function alive()return lock and lock.part.Parent and lock.model.Parent and lock.p.Parent end
 local function dropBp()if bp then pcall(bp.Destroy,bp)bp=nil end end
 local function me()local c=LP.Character return c,c and c:FindFirstChild("HumanoidRootPart"),c and c:FindFirstChildOfClass("Humanoid")end
 local function findTool(n)local c,b=LP.Character,LP:FindFirstChild("Backpack")return(c and c:FindFirstChild(n))or(b and b:FindFirstChild(n))end
 local function flyer()for _,n in ipairs(_G.SXE_CarpetNames or{"Witch's Broom"})do local t=findTool(n)if t then return t end end return findTool("Flying Carpet")end
 local function pick(hrp)local best,bd=nil,RANGE local animals,prompts=scan()
  for uid,p in pairs(prompts)do local pr=p.Parent local part=pr and(pr:IsA("Attachment")and pr.Parent or pr)
   if p.Enabled and part and part:IsA("BasePart")then local d=(hrp.Position-part.Position).Magnitude if d<=bd then best,bd={uid=uid,p=p,part=part,model=animals[uid]or part.Parent},d end end end return best end
 local nextFind,fired,lastUid=0,0,nil
 RunS.Heartbeat:Connect(function()
  if not on()then lock=nil dropBp()return end
  local c,hrp,hum=me()if not hrp or not hum then dropBp()return end
  if lock and not alive()then lock=nil dropBp()end
  if not lock then lock=pick(hrp)if not lock then return end mark(("auto buy: locked on %s"):format(info(lock.uid,lock.model).name or lock.uid))end
  if not suspend then local t=flyer()if t and t.Parent~=c then pcall(hum.EquipTool,hum,t)end end
  if not(bp and bp.Parent==hrp)then dropBp()bp=Instance.new("BodyPosition")bp.MaxForce=Vector3.new(math.huge,math.huge,math.huge)bp.P=20000 bp.D=1000 bp.Parent=hrp end
  bp.Position=lock.part.Position+Vector3.new(0,HOVER,0)
  if lock.p.Enabled then
   if BUY and BUY.ev and BUY.ev.Parent then if lastUid~=lock.uid then lastUid=lock.uid fired=0 end fired+=1
    local ok,e=fireRemote(lock.uid)if fired==1 then mark(("auto buy: buying every frame%s"):format(ok and""or" FAILED "..tostring(e)))end
   elseif os.clock()>nextFind then nextFind=os.clock()+2 task.spawn(pcall,findBuy)mark("auto buy: no buy remote yet ("..buyWhy..")")end end
 end)

 local lastMed,lastGum,medR=-1e9,0,nil
 local function medusaRange()if medR then return medR end local ok,r=pcall(function()local x=RS:WaitForChild("Models",5):WaitForChild("ToolsExtras",5):FindFirstChild("Ring")local s=x:GetExtentsSize()return math.max(s.X,s.Z)/2*0.6 end)medR=ok and type(r)=="number"and r or 17 return medR end
 task.spawn(function()while true do task.wait(0.1)pcall(function()
  if not(AB.grief and on())then suspend=false return end
  local c,hrp,hum=me()if not hrp or not hum then suspend=false return end
  local med,gum=findTool("Medusa's Head"),findTool("Gummy Bear")if not med and not gum then suspend=false return end
  local mr,dist=medusaRange(),math.huge
  for _,p in ipairs(Players:GetPlayers())do local h=p~=LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart")if h then dist=math.min(dist,(h.Position-hrp.Position).Magnitude)end end
  if dist>math.max(med and mr or 0,gum and 15 or 0)then suspend=false return end
  suspend=true local now=tick()
  if med and dist<=mr and now-lastMed>=25 and(tonumber(med:GetAttribute("CooldownTime"))or 0)<=0.25 then
   if med.Parent==c then med:Activate()lastMed=now mark("auto grief: Medusa's Head")else hum:EquipTool(med)end
  elseif gum and dist<=15 then
   if gum.Parent==c then if now-lastGum>=0.7 then gum:Activate()lastGum=now end else hum:EquipTool(gum)end
  else suspend=false end end)end end)

 local function mk(k,pr,par)local o=Instance.new(k)for a,v in pairs(pr)do o[a]=v end o.Parent=par return o end
 local OFF,ON,PUR,WH=Color3.fromRGB(30,30,36),Color3.fromRGB(40,30,66),Color3.fromRGB(150,100,255),Color3.fromRGB(255,255,255)
 local function mount(panel)
  local f=mk("Frame",{Name="KxmAutoBuy",Position=UDim2.new(1,8,0,0),Size=UDim2.fromOffset(150,78),BackgroundColor3=Color3.fromRGB(17,17,21),BackgroundTransparency=0.02,BorderSizePixel=0,Active=true},panel)
  mk("UICorner",{CornerRadius=UDim.new(0,8)},f)mk("UIStroke",{Color=Color3.fromRGB(48,48,58),Thickness=1,Transparency=0.2},f)
  for i,r in ipairs({{"buy","Auto buy"},{"grief","Auto Grief"}})do
   local b=mk("TextButton",{Position=UDim2.fromOffset(6,6+(i-1)*36),Size=UDim2.new(1,-12,0,30),BorderSizePixel=0,AutoButtonColor=false,Font=Enum.Font.GothamBold,TextSize=13},f)
   mk("UICorner",{CornerRadius=UDim.new(0,6)},b)local st=mk("UIStroke",{Color=PUR,Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},b)
   local function paint()local v=AB[r[1]]b.Text=r[2]..": "..(v and"On"or"Off")b.BackgroundColor3=v and ON or OFF b.TextColor3=v and PUR or WH st.Transparency=v and 0 or 1 end paint()
   b.MouseButton1Click:Connect(function()AB[r[1]]=not AB[r[1]]paint()save()mark(r[2]..(AB[r[1]]and" ON"or" OFF"))end)end return f end
 task.spawn(function()local ui while true do pcall(function()local pg=LP:FindFirstChild("PlayerGui")local g=pg and pg:FindFirstChild("SXEKeybinds")local panel=g and g:FindFirstChild("Panel")
  if panel and not(ui and ui.Parent==panel)then ui=mount(panel)end end)task.wait(0.5)end end)
end
local first={}
for _=1,4 do local n,moved,np=0,0,0 local plots=workspace:FindFirstChild("Plots")
 for _,m in ipairs(CS:GetTagged("Animal"))do if m:IsA("Model")and m:IsDescendantOf(workspace)and not(plots and m:IsDescendantOf(plots))then n+=1 local pos=m:GetPivot().Position if first[m]and(pos-first[m]).Magnitude>2 then moved+=1 end first[m]=first[m]or pos end end
 for _,p in ipairs(CS:GetTagged("AnimalPurchasePrompt"))do if p.Parent then np+=1 end end
 mark(("carpet check: %d brainrots, %d moved since last seen, %d buy prompts"):format(n,moved,np))task.wait(8)end
end)

if _G.SXE_TPPose == nil then _G.SXE_TPPose = false end

task.spawn(function()
	local Players = game:GetService("Players")
	local UIS = game:GetService("UserInputService")
	local lastTry, lastMove, key, tries = 0, 0, nil, 0
	while true do
		task.wait(0.3)
		if _G.SXE_GtbHook ~= true then continue end
		local now = os.clock()
		local lp = Players.LocalPlayer
		local char = lp and lp.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not (hrp and hum) then continue end

		if hum.MoveDirection.Magnitude > 0.05 or (UIS:IsKeyDown(Enum.KeyCode.Space) and not UIS:GetFocusedTextBox()) then lastMove = now end

		if _G.__SXE_TPStarted then key = nil continue end
		if lp:GetAttribute("Stealing") then continue end

		if _G.__SXE_Holding or _G.__KXM_GtbBusy then continue end
		local moveWait = tonumber(_G.SXE_GtbHookMoveWait) or 3
		local retry = tonumber(_G.SXE_GtbHookRetry) or 1.5
		if now - lastMove < moveWait or now - lastTry < retry then continue end
		local okT, target = pcall(function() return _G.SXE_GetTarget and _G.SXE_GetTarget() end)
		if not okT or type(target) ~= "table" then continue end
		local pos = target.position or target.plotHint
		local range = tonumber(_G.SXE_GtbHookRange) or 45
		if typeof(pos) ~= "Vector3" or (pos - hrp.Position).Magnitude > range then continue end
		local k = tostring(target.plot) .. ":" .. tostring(target.slot)
		if k ~= key then key, tries = k, 0 end
		local maxTries = tonumber(_G.SXE_GtbHookMaxTries) or 2
		if tries >= maxTries then continue end

		local okP, prompt = pcall(function() return _G.SXE_TargetPrompt and _G.SXE_TargetPrompt() end)
		if not okP or typeof(prompt) ~= "Instance" or not prompt.Enabled then continue end

		local plots = workspace:FindFirstChild("Plots")
		local plot = plots and plots:FindFirstChild(tostring(target.plot))
		if not plot then continue end
		local okB, cf, size = pcall(function() return plot:GetBoundingBox() end)
		if not okB or typeof(cf) ~= "CFrame" or typeof(size) ~= "Vector3" then continue end
		local at = cf:PointToObjectSpace(hrp.Position)
		if math.abs(at.X) > size.X / 2 + 5 or math.abs(at.Z) > size.Z / 2 + 5 then continue end
		lastTry = now
		tries += 1
		if _G.SXE_Mark then pcall(_G.SXE_Mark, ("GTB hook: go to %s (you are in its base, try %d of %d)"):format(tostring(target.name), tries, maxTries)) end
		if type(_G.SXE_GoToPet) == "function" then pcall(_G.SXE_GoToPet, target) end
	end
end)

task.spawn(function()
    local Players = game:GetService('Players')
    local LP = Players.LocalPlayer or Players.PlayerAdded:Wait()
    local t0 = os.clock()
    while not _G.SXE_ScanPets and os.clock()-t0 < 60 do task.wait(0.5) end
    if type(_G.SXE_ScanPets) ~= 'function' then return end
    if _G.__SXE_ScanWrapped then return end
    _G.__SXE_ScanWrapped = true
    local _origScan = _G.SXE_ScanPets
    _G.SXE_ScanPets = function()
        local okP, pets = pcall(_origScan)
        if not okP or type(pets) ~= 'table' then pets = {} end
        if #pets > 0 then return pets end
        if _G.SXE_PrioOnly ~= false then return pets end
        local char = LP.Character
        local hrp = char and char:FindFirstChild('HumanoidRootPart')
        local plots = workspace:FindFirstChild('Plots')
        local L = (getgenv and getgenv().Lobby) or _G.Lobby
        if not (plots and type(L) == 'table') then return pets end
        local myPlot = tostring(_G.__SXE_MyPlot)
        local best, bd = nil, math.huge
        for _, plot in ipairs(plots:GetChildren()) do
            if plot.Name == myPlot then continue end
            local d = L[plot.Name]
            if type(d) ~= 'table' or d.Owner == nil then continue end
            local list = d.AnimalList
            if type(list) ~= 'table' then continue end
            local pods = plot:FindFirstChild('AnimalPodiums')
            if not pods then continue end
            for slot, ad in pairs(list) do
                if type(ad) ~= 'table' then continue end
                if type(ad.Index) ~= 'string' then continue end
                if ad.Steal then continue end
                if type(ad.Machine) == 'table' and ad.Machine.Active then continue end
                local pod = pods:FindFirstChild(tostring(slot))
                local base = pod and pod:FindFirstChild('Base')
                local sp = base and base:FindFirstChild('Spawn')
                if not (sp and sp:IsA('BasePart')) then continue end
                local dd = hrp and (sp.Position - hrp.Position).Magnitude or 0
                if dd < bd then
                    bd = dd
                    local mu = ad.Mutation or ad.mutation or ad.Mut
                    if type(mu) == 'table' then mu = mu.Name or mu.Index or mu[1] end
                    best = {
                        name = ad.Index, index = ad.Index,
                        mutation = (type(mu) == 'string') and mu or '',
                        traits = ad.Traits or ad.traits,
                        plot = plot.Name, slot = tostring(slot),
                    }
                end
            end
        end
        if best then
            pets[1] = best
            _G.__SXE_LastTargets = {best}
            if _G.SXE_ShowTargets then pcall(_G.SXE_ShowTargets, {best}) end
        end
        return pets
    end
    if _G.SXE_Mark then pcall(_G.SXE_Mark, 'SXE_ScanPets wrapped: with PRIO ONLY off, falls back to the nearest non-priority brainrot') end
end)

task.spawn(function()
    local Players = game:GetService("Players")
    local LP = Players.LocalPlayer or Players.PlayerAdded:Wait()
    local function mount()
        local pg = LP:FindFirstChildOfClass("PlayerGui") or LP:WaitForChild("PlayerGui", 10)
        if not pg then return end
        local old = pg:FindFirstChild("PinghubDiscordTag")
        if old then old:Destroy() end
        local g = Instance.new("ScreenGui")
        g.Name = "PinghubDiscordTag"
        g.ResetOnSpawn = false
        g.IgnoreGuiInset = true
        g.DisplayOrder = 400
        g.Parent = pg
        local frame = Instance.new("Frame")
        frame.AnchorPoint = Vector2.new(0.5, 0)
        frame.Position = UDim2.new(0.5, 0, 0, 44)
        frame.Size = UDim2.fromOffset(190, 24)
        frame.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
        frame.BackgroundTransparency = 0.18
        frame.BorderSizePixel = 0
        frame.Parent = g
        local corner = Instance.new("UICorner", frame)
        corner.CornerRadius = UDim.new(0, 6)
        local stroke = Instance.new("UIStroke", frame)
        stroke.Color = Color3.fromRGB(88, 101, 242)
        stroke.Thickness = 1.5
        stroke.Transparency = 0.2
        local label = Instance.new("TextLabel")
        label.Size = UDim2.fromScale(1, 1)
        label.BackgroundTransparency = 1
        label.Text = "discord.gg/pinghub"
        label.TextColor3 = Color3.fromRGB(235, 235, 245)
        label.Font = Enum.Font.GothamBold
        label.TextSize = 13
        label.TextStrokeTransparency = 0.6
        label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        label.Parent = frame
    end
    pcall(mount)
    LP.CharacterAdded:Connect(function() task.wait(0.5) pcall(mount) end)
end)