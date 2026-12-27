-- Coldain ring #7: Corbin Blackwell, the prisoner (116119) and the escaping walker (118171).
-- items: 1046, 30162

function event_spawn(e)
	if e.self:GetNPCTypeID() == 116119 then
		eq.set_timer("down", 1000)
	end
end

function event_hp(e)
	if e.inc_hp_event == 50 then
		e.self:Emote(" sits up with a groan of effort.")
		e.self:SetAppearance(1)
		eq.set_next_inc_hp_event(75)
	elseif e.inc_hp_event == 75 then
		e.self:Emote(" heaves himself heavily to his feet.")
		e.self:SetAppearance(0)
		eq.set_timer("down", 5000)
	end
end

function event_say(e)
	if e.message:findi("hail") and e.self:GetGrid() == 0 then
		e.self:Say("Hurry! There's not much time. Give me the key and show me proof that you are a friend sent to rescue me...")
	end
end

function event_trade(e)
	local item_lib = require("items")

	if item_lib.check_turn_in(e.trade, {item1 = 1046, item2 = 30162}) then -- Shackle key, Mithril Coldain Insignia Ring
		e.self:Say("I thought I was a dwarfskin rug there for a minute! Thank Brell for your help stranger! Now cover me while I make good my escape. I am weakened and cannot endure much more.")
		e.other:QuestReward(e.self, {itemid = 30162}) -- Mithril Coldain Insignia Ring
		local corbin = eq.spawn2(118171, 234, 0, e.self:GetX(), e.self:GetY(), e.self:GetZ(), e.self:GetHeading()) -- NPC: Corbin_Blackwell (the walker)
		if corbin.valid then
			corbin:SetHP(math.floor(corbin:GetMaxHP() * 0.84))
		end
		eq.depop_with_timer()
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

function event_waypoint_depart(e)
	if e.wp == 39 then
		e.self:Say("Uh oh, looks like they were tipped off somehow... I hope you can handle them.")
		eq.spawn2(116569, 0, 0, -2139, 168, 150, 114) -- NPC: Commander_Bahreck
		eq.set_timer("depop", 1200 * 1000)
	end
end

function event_waypoint_arrive(e)
	if e.self:GetGrid() == 235 and e.wp == 18 then
		e.self:Say("I have escaped! With the help of our friends here I was saved from certain death. We are in their debt.")
		eq.signal(116118, 1, 1000) -- NPC: Dobbin_Crossaxe
		eq.set_timer("depop", 30 * 1000)
	end
end

function event_timer(e)
	if e.timer == "depop" then
		eq.stop_timer("depop")
		eq.depop()
	elseif e.timer == "down" then
		eq.stop_timer("down")

		-- Makes guards emote flavor text
		eq.signal(116114, 116119, 500) -- NPC: a_Ry`Gorr_prison_guard
		eq.signal(116527, 116119, 500) -- NPC: a_Ry`Gorr_prison_guard
		eq.signal(116102, 116119, 500) -- NPC: a_Ry`Gorr_prison_guard

		eq.set_timer("resethp", 1000)
	elseif e.timer == "resethp" then
		eq.stop_timer("resethp")

		e.self:SetHP(math.floor(e.self:GetMaxHP() * 0.30))
		eq.set_next_inc_hp_event(50)

		e.self:SetAppearance(3)
	end
end

function event_signal(e)
	eq.stop_timer("depop")
	eq.spawn2(118171, 235, 0, e.self:GetX(), e.self:GetY(), e.self:GetZ(), e.self:GetHeading()) -- NPC: Corbin_Blackwell (the walker, on to Dobbin)
	eq.depop()
end

function event_death_complete(e)
	eq.stop_timer("depop")
end

-- END of FILE Zone:eastwastes  ID:116119 ID:118171 -- Corbin_Blackwell
