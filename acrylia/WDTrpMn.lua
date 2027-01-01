-- Khati Sha Event
-- Created by Gonner
-- Converted to .lua by Speedz

local event_counter = 0

local jammers = {
	{356.00, -250.00}, {328.00, -250.00}, {356.00, -219.00}, {328.00, -219.00}, -- Room A
	{356.00, -337.00}, {329.00, -337.00}, {329.00, -305.00}, {356.00, -305.00}  -- Room B
}

local leftovers = {
	154052, 154053, 154156, -- the Spiritists
	154147, 154157, -- spell jammers, reanimated prisoners
	154148, 154149, 154150, -- sacrifices
	154154, 154155, -- Ward of Life, Ward of Death
	154129, 154151, 154152 -- grimlings, the two arcanists
}

local function clear_event()
	for _, id in ipairs(leftovers) do
		eq.depop_all(id)
	end
end

local function spawn_jammers()
	for _, at in ipairs(jammers) do
		eq.spawn2(154147, 0, 0, at[1], at[2], -7.00, 260) -- NPC: A_Spell_Jammer
	end
end

local function begin()
	clear_event()
	eq.depop_all(154153) -- the raid arcanist of a round lost
	eq.depop_all(154054) -- Defiled Minions left by a Khati Sha who is gone
	event_counter = 0
	eq.spawn2(154053, 0, 0, 344.07, -323.49, -7.94, 374) -- NPC: Spiritist_Andro_Shimi
	eq.spawn2(154052, 0, 0, 342.75, -232.48, -7.94, 374) -- NPC: Spiritist_Kama_Resan
end

function event_spawn(e)
	begin()
	eq.set_timer("begun", 15000)
end

-- The zone back from its saved state brings the controller but nobody a script spawned (Zone:StateSaveDynamicNPCs off), and skips a resumed
-- NPC's spawns for its first 10 s: the Spiritists were missing in every zone but the first after a restart. Looked for once those are over.
function event_timer(e)
	if e.timer == "begun" then
		eq.stop_timer("begun")
		local list = eq.get_entity_list()
		if event_counter == 0 and not list:GetNPCByNPCTypeID(154052).valid and not list:GetNPCByNPCTypeID(154156).valid then
			begin()
		end
	end
end

function event_signal(e)
	if e.signal == 1 then
		event_counter = event_counter + 1

		if event_counter == 1 then
			spawn_jammers()
		elseif event_counter == 9 then
			spawn_jammers()
			eq.spawn2(154155, 0, 0, 403.10, -239.98, 37.06, 260) -- NPC: #Ward_of_Death
		elseif event_counter == 17 then
			eq.spawn2(154154, 0, 0, 345.00, -277.00, -6.00, 260) -- NPC: #Ward_of_Life
		elseif event_counter == 19 then
			eq.spawn2(eq.ChooseRandom(154095, 154122), 0, 0, 614.00, -345.00, -23.00, 374) -- NPC: #EvInvis or #RaidMan
		end
	elseif e.signal == 3 then -- the third seal broken
		clear_event()
		eq.spawn2(154145, 0, 0, 940.00, -610.00, -41.00, 0) -- NPC: Khati_Sha_the_Twisted
		eq.signal(154145, 100) -- he shouts, and his door's grimlings come
		e.self:Say("Fare well, warriors, and may you possess the strength to vanquish the evil beyond this doorway.")
		e.self:Say("The caverns rumble and shake violently as the third protective seals is broken")
		eq.depop_with_timer()
	elseif e.signal == 4 then -- an arcanist slain: the round is lost
		clear_event()
		eq.spawn2(154153, 0, 0, 539.10, -374.98, -24.44, 0) -- NPC: A_Spiritual_Arcanist (raid)
		eq.depop_with_timer()
	elseif e.signal == 5 then -- a Spiritist dead, or a ward's time run out
		clear_event()
		eq.depop_with_timer()
	end
end
