-- Coldain Ring: Quest 2
-- items: 30265, 30266, 30267
--
-- The hunt used to walk grid 271, which the Eastern Wastes do not have. The hunter now walks the same stops
-- (the ones the old waypoint comments gave) with MoveTo, each arrival read by a timer.

-- x, y, z, his line on arriving, seconds he rests there
local stops = {
	{1760, -2468, 192, "Hmmm, fresh prints. They're HUGE! This must be it! This hunting stuff is easier than I thought.", 0},
	{2902, -1770, 146, "Hmm, that wasn't him. Let's see now, if I were a rabid tundra beast where would I go? This way!", 5},
	{973, -1131, 212, "Boy, all this hunting sure does make ya hungry! Time for a snack.", 20},
	{277, -6, -5, "Where did that vile beast go now? Wait, what's that over there? Could it be? Only one way to find out!", 5},
	{1286, -1786, 175, "All this tracking is makin me mighty sleepy. Time for a little nap. You keep a lookout.", 30},
	{424, -3464, 145, "I just don't get it. I thought that was him for sure. I don't see any sign of him now.", 5},
	{1530, -2491, 306, "Who am I kidding, I'm no hunter. I'll never be a hunter. I may as well give up and become a miner like dad.", 0},
}
local SNACK = 3
local NAP = 5
local stop = 0 -- the stop he is walking to (1..#stops), 0 when not hunting
local rest = 0
local kodiak_spawned = false

function event_say(e)
	if e.message:findi("hail") then
		e.self:Say("Hello stranger, I am Boridain, master hunter of the Coldain. Glad to meet you.")
	end
end

function event_trade(e)
	local item_lib = require("items")

	if item_lib.check_turn_in(e.trade, {item1 = 30265}) then -- Dull Bladed Axe
		e.self:Say("Say! This looks just like the axe my uncle uses. With this I can kill the beast for sure! Now please, be very quiet, I must track my prey. I won't return to Thurgadin without the hide of the rabid tundra kodiak!")
		local hunter = eq.spawn2(116191, 0, 0, 1547, -2459, 306.5, 0) -- NPC: Boridain_Glacierbane (the hunter)
		if hunter.valid then
			hunter:Signal(1)
		end
		eq.depop_with_timer()
	elseif item_lib.check_turn_in(e.trade, {item1 = 30266}) then -- Rabid Kodiak Skin
		e.self:Say("Yes! I've done it! The vile beast is finally dead. I will at last be revered as the mighty hunter I am. Here is your axe back, I broke it on the killing blow. Take it as proof that you are a friend of the greatest hunter in the history of the Coldain!")
		e.other:QuestReward(e.self, {itemid = 30267, exp = 5000}) -- Broken Axe
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

local function walk_to(npc)
	local s = stops[stop]
	npc:MoveTo(s[1], s[2], s[3], 0, true)
end

function event_signal(e)
	-- The hunt begins three seconds after the axe; players may heal the hunter from here on.
	e.self:SetAllowBeneficial(true)
	eq.set_timer("1", 3 * 1000)
end

function event_timer(e)
	if e.timer == "1" then
		eq.stop_timer("1")
		stop = 1
		kodiak_spawned = false
		walk_to(e.self)
		eq.set_timer("walk", 2 * 1000)
	elseif e.timer == "walk" then
		if stop < 1 or stop > #stops then
			return
		end
		if rest > 0 then
			rest = rest - 2
			if rest <= 0 then
				e.self:SetAppearance(0)
				if stop == NAP then
					e.self:SetHP(e.self:GetMaxHP())
					e.self:Say("Ahh, refreshing! Back to work... I think I smell the beast! This way.")
				else
					e.self:Say("Ahh, that's better. Back to the hunt... I think I hear something over yonder. Stay low.")
				end
				stop = stop + 1
				walk_to(e.self)
			end
			return
		end
		local s = stops[stop]
		local dx = e.self:GetX() - s[1]
		local dy = e.self:GetY() - s[2]
		if math.sqrt(dx * dx + dy * dy) > 15 then
			return
		end
		e.self:Say(s[4])
		if stop == #stops then
			eq.stop_timer("walk")
			stop = 0
			if not kodiak_spawned then
				kodiak_spawned = true
				e.self:SetAppearance(1)
				local kodiak = eq.spawn2(116545, 0, 0, 1559, -2304, 313, 251) -- NPC: Rabid_Tundra_Kodiak
				if kodiak.valid then
					kodiak:CastToNPC():MoveTo(1530, -2491, 306, 0, false)
				end
				eq.set_timer("2", 300 * 1000)
			end
			return
		end
		if stop == SNACK or stop == NAP then
			-- His snack sitting, his nap lying down.
			if stop == NAP then
				e.self:SetAppearance(3)
				e.self:Emote("yawns.")
			else
				e.self:SetAppearance(1)
			end
			rest = s[5]
			return
		end
		stop = stop + 1
		walk_to(e.self)
	elseif e.timer == "2" then
		eq.stop_timer("2")
		eq.depop_with_timer()
	end
end

function event_aggro(e)
	e.self:SetAppearance(0)
end

-- Quest by mystic414
