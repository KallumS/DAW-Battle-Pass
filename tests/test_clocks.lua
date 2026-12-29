--[[ The days the clocks change (decision 0021). A computer's time zone can't be
     changed from Lua, so this suite wants the UK's, however the machine is set:

       TZ=GMT0BST,M3.5.0/1,M10.5.0 lua5.4 tests/test_clocks.lua
]]

local HERE = (arg and arg[0] or ""):match("^(.*)[/\\]") or "."
local C = dofile(HERE .. "/check.lua")
local ok, eq = C.ok, C.eq
local T = dofile(C.SCRIPTS .. "bp_theory.lua")
local L = dofile(C.SCRIPTS .. "bp_loot.lua").init(T)
local G = dofile(C.SCRIPTS .. "bp_game.lua").init(L)

local function at(y, m, d, h, min) return os.time({ year = y, month = m, day = d, hour = h, min = min or 0 }) end

if not ok(at(2026, 3, 30, 0) - at(2026, 3, 29, 0) == 23 * 3600, "run with the UK's time zone: see the top of this file") then C.done() end

-- Clocks forward, Sunday 29 March 2026; back, Sunday 25 October 2026.
eq(G.dayKey(at(2026, 3, 29, 3, 45)), "2026-03-28", "forward: 03:45 is still Saturday's")
eq(G.dayKey(at(2026, 3, 29, 4, 15)), "2026-03-29", "forward: 04:15 is Sunday's")
eq(G.dayKey(at(2026, 10, 25, 3, 15)), "2026-10-24", "back: 03:15 is still Saturday's")
eq(G.dayKey(at(2026, 10, 25, 4, 15)), "2026-10-25", "back: 04:15 is Sunday's")
eq(G.weekKey(at(2026, 10, 26, 3, 30)), "2026-10-19", "back: 03:30 on Monday is still last week")
eq(G.weekKey(at(2026, 10, 26, 4, 0)), "2026-10-26", "and 4am starts the new one")

-- Every quarter hour of both weeks: the day turns at 4am by the clock on the
-- wall and at no other time, a week is always a Monday, and the countdowns
-- end where the day, the week and the season do.
local bad
for _, from in ipairs({ at(2026, 3, 23, 12), at(2026, 10, 19, 12) }) do
  for t = from, from + 10 * 86400, 900 do
    local a, b = G.dayKey(t - 900), G.dayKey(t)
    local clock = os.date("%H:%M", t)
    if (a ~= b) ~= (clock == "04:00") then bad = "day turned at " .. os.date("%c", t) end
    local w = G.weekKey(t)
    local y, m, d = w:match("(%d+)-(%d+)-(%d+)")
    if os.date("%a", at(tonumber(y), tonumber(m), tonumber(d), 12)) ~= "Mon" then bad = "week named " .. w end
    if (G.weekKey(t - 900) ~= w) and os.date("%a %H:%M", t) ~= "Mon 04:00" then bad = "week turned at " .. os.date("%c", t) end
    if G.dayKey(t + G.secsToNextDay(t)) == b or G.dayKey(t + G.secsToNextDay(t) - 1) ~= b then bad = "day countdown at " .. os.date("%c", t) end
    if G.weekKey(t + G.secsToNextWeek(t)) == w or G.weekKey(t + G.secsToNextWeek(t) - 1) ~= w then bad = "week countdown at " .. os.date("%c", t) end
    local s = G.seasonOf(t)
    if G.seasonOf(t + G.secsToNextSeason(t)) ~= s + 1 or G.seasonOf(t + G.secsToNextSeason(t) - 1) ~= s then bad = "season countdown at " .. os.date("%c", t) end
  end
end
eq(bad, nil, "through both changes, everything turns at 4am")

-- Weekly quests under way survive the extra hour.
do
  local sunday = at(2026, 10, 25, 20)
  local st = G.newState(sunday)
  local ss = G.newSession(st, 0, sunday)
  G.refresh(st, ss, sunday, {})
  local quests = st.weekly.quests
  G.refresh(st, ss, at(2026, 10, 26, 3, 30), {})
  ok(st.weekly.quests == quests, "weekly quests are not swapped early the night after the clocks go back")
end

C.done()
