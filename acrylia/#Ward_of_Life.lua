-- Khati Sha Event
-- Created by Gonner
-- Converted to .lua by Speedz

local prisoners = {
	{356.00, -250.00}, {328.00, -250.00}, {356.00, -219.00}, {328.00, -219.00}, -- Room A
	{356.00, -337.00}, {329.00, -337.00}, {329.00, -305.00}, {356.00, -305.00}  -- Room B
}

local function wave()
	for _, at in ipairs(prisoners) do
		eq.spawn2(154157, 0, 0, at[1], at[2], -7.00, 260) -- NPC: Reanimated_Prisoner
	end
end

function event_spawn(e)
	eq.set_timer("9", 60 * 1000)
	eq.set_timer("10", 35 * 60 * 1000)
	wave()
end

function event_timer(e)
	if e.timer == "9" then
		wave()
	elseif e.timer == "10" then
		eq.stop_timer("9")
		eq.stop_timer("10")
		eq.signal(154130, 5, 10) -- NPC: WDTrpMn
		eq.depop()
	end
end

function event_death_complete(e)
	eq.stop_timer("9")
	eq.stop_timer("10")
	eq.signal(154130, 1, 10) -- NPC: WDTrpMn
end
