-- abandoned heretic pet
-- items: 13894, 10015, 10016, 10017, 10018
-- Druid epic 1.5: Animating Heads. tox/38139.pl, for the abandoned heretic pet spawned in the revamped forest's mine:
-- it walks in from the valley through the mine's mouth to the skeletons (414103, 414104), waypoint 5 just short of the
-- singing spot (#wall_echo 38179), as in tox. Signals the right skeleton, 414103 (tox's 38016).

local job_response = 0
local num_response = 0
local ask_response = 0
local been_on_job = false
local event_start = 0

function event_say(e)
	if e.other:GetClass() == Class.DRUID then
		if e.message:findi("i am on the job") and ask_response == 1 and been_on_job then
			if e.other:GetItemIDAt(Slot.Primary) == 62829 then -- Worthless Mining Pick
				e.self:Say("Well I'll be, a druid that wants to be a miner! Alright then, you keep at it. Don't break a nail or strain your delicate sensibilities!")
				job_response = 1
			end
		end
	end
end

function event_trade(e)
	local item_lib = require("items")

	if item_lib.check_turn_in(e.trade, {item1 = 13894}) then -- Useless Cloth Cap
		e.self:Say("Good work, you should be running this operation instead of that Talrigar fellow. Have a small reward. A little bit of the gems I found while tunneling through this rock.")
		-- Malachite (10015), Lapis Lazuli (10016), Turquoise (10017), Hematite (10018)
		e.other:QuestReward(e.self, {itemid = eq.ChooseRandom(10015, 10016, 10017, 10018)})
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

function event_waypoint_arrive(e)
	if e.wp == 5 then
		if event_start == 0 then
			e.self:Say("Speed up the digging my pets!!")
			local skeleton = eq.get_entity_list():GetMobByNpcTypeID(414103)
			if skeleton.valid then
				skeleton:CastToNPC():Signal(9)
			end
		else
			e.self:Say("Who on Bertoxxulous' blistered backside are you? Where did those fools go off to?")
			eq.set_timer("1", 5 * 1000)
			job_response = 0
			ask_response = 1
		end
	end
end

function event_timer(e)
	if e.timer == "1" then
		eq.stop_timer("1")
		ask_response = 0
		if job_response == 1 then
			num_response = num_response + 1
			job_response = 0
		else
			num_response = 0
		end
		if num_response >= 3 then
			local skeleton = eq.get_entity_list():GetMobByNpcTypeID(414103)
			if skeleton.valid then
				skeleton:CastToNPC():Signal(1)
				event_start = 0
			end
		end
	elseif e.timer == "2" then
		event_start = 0
	elseif e.timer == "wallecho" then
		been_on_job = false
	end
end

function event_signal(e)
	if e.signal == 1 then -- from #wall_echo: the song was sung
		been_on_job = true
		eq.set_timer("wallecho", 5 * 1000)
	elseif e.signal == 5 then -- from the right skeleton: the event has started
		job_response = 0
		been_on_job = false
		num_response = 0
		ask_response = 0
		event_start = 1
		eq.set_timer("2", 1200 * 1000)
	end
end
