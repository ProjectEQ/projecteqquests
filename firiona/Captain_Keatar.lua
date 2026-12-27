-- items: 12922, 12923, 12924, 12925, 12926, 12927, 12928, 12929, 12930, 12931, 12932, 12933
-- Captain Keatar: Goblin Raiders (four Red Headbands) and Goblin Battlemasters (four Goblin Bracers, for a random piece of Faydark Ringmail)
-- Reconstructed from the 2013 quest pages. Raiders gave a "minor item" that is not recorded: faction and exp only here.
-- Faction values follow the outpost's other bounties (Captain Nealith, Luminare Pasinia).

function event_say(e)
	if e.message:findi("hail") then
		e.self:Say("Keep your blade close, " .. e.other:GetCleanName() .. ". The goblin [raiders] have been harrying my trackers in the jungle for weeks.")
	end
	if e.message:findi("raiders") then
		e.self:Say("They strike at our scouts and vanish into the trees. Bring me proof that you have put down four of them, their red headbands will do, and this outpost will know your name. Prove yourself there and I may have work against their [battlemasters].")
	end
	if e.message:findi("battlemasters") then
		e.self:Say("The battlemasters lead the raids. Cut them down and bring me four of their bracers. The outpost's armorers have a piece of Faydark ringmail set aside for whoever does.")
	end
end

local function outpost_faction(client)
	client:Faction(248, 10) -- Inhabitants of Firiona Vie
	client:Faction(312, 10) -- Storm Guard
	client:Faction(326, 10) -- Emerald Warriors
end

function event_trade(e)
	local item_lib = require("items")

	if item_lib.check_turn_in(e.trade, {item1 = 12922, item2 = 12922, item3 = 12922, item4 = 12922}) then -- 4x Red Headband
		e.self:Say("Four raiders fewer to hunt my trackers. Well done, " .. e.other:GetCleanName() .. ". Now, if you want real work, ask me about the [battlemasters].")
		outpost_faction(e.other)
		e.other:QuestReward(e.self, {exp = 5000})
	elseif item_lib.check_turn_in(e.trade, {item1 = 12923, item2 = 12923, item3 = 12923, item4 = 12923}) then -- 4x Goblin Bracers
		e.self:Say("Battlemaster bracers! Their raids will falter without them. Take this, with the outpost's thanks.")
		outpost_faction(e.other)
		-- a random piece of Faydark Ringmail
		e.other:QuestReward(e.self, {itemid = eq.ChooseRandom(12924, 12925, 12926, 12927, 12928, 12929, 12930, 12931, 12932, 12933), exp = 10000})
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
