-- Khati Sha Event
-- Created by Gonner
-- Converted to .lua by Speedz

local minions = {
	{972.00, -556.00, 370}, {970.00, -602.00, 450}, {910.00, -602.00, 60}, {905.00, -556.00, 120}
}

local function spawn_minions()
	for _, at in ipairs(minions) do
		eq.spawn2(154054, 0, 0, at[1], at[2], -41.00, at[3]) -- NPC: Defiled_Minion
	end
end

local function send_minions_away()
	eq.stop_timer("2")
	eq.signal(154054, 1) -- NPC: Defiled_Minion
end

function event_spawn(e)
	eq.set_timer("1", 1000)
	eq.set_timer("3", 2 * 60 * 60 * 1000) -- two hours to kill him
end

function event_combat(e)
	if e.joined then
		spawn_minions()
		eq.set_timer("2", 120 * 1000)
	else
		send_minions_away()
	end
end

function event_timer(e)
	if e.timer == "1" and e.self:GetY() > -545 then
		e.self:Shout("You will never remove me from my chamber!")
		send_minions_away()
		eq.depop()
		eq.spawn2(154145, 0, 0, 940.00, -610.00, -41.00, 0) -- NPC: Khati_Sha_the_Twisted
	elseif e.timer == "2" then
		spawn_minions()
	elseif e.timer == "3" then
		send_minions_away()
		eq.stop_all_timers()
		eq.depop()
	end
end

function event_signal(e)
	e.self:Emote("Who dares break the seals and defile the inner sanctum? Come forth so that I may crush you!")
	e.self:Say("With the seals broken the grimlings come to help solidify the door, to make sure no one enters.")
	eq.spawn2(154129, 0, 0, 684.93, -380.15, -23.94, 260) -- NPC: a_diseased_grimling
	eq.spawn2(154129, 0, 0, 684.93, -368.50, -23.94, 260) -- NPC: a_diseased_grimling
	eq.spawn2(154129, 0, 0, 670.74, -358.34, -23.94, 260) -- NPC: a_diseased_grimling
	eq.spawn2(154129, 0, 0, 670.74, -391.97, -23.94, 260) -- NPC: a_diseased_grimling
end

function event_death_complete(e)
	eq.stop_all_timers()
end
