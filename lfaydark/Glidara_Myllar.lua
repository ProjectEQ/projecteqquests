-- items: 20635, 20640, 20637, 20638
-- The Orc Impaler: Glidara Myllar's steps (Bryn Fynndel, Morin Shadowbane in Kithicor)

function event_say(e)
	if e.message:findi("hail") then
		e.self:Say("Quietly, friend. The dead walk near this marker, and something commands them.")
	end
end

function event_trade(e)
	local item_lib = require("items")

	if item_lib.check_turn_in(e.trade, {item1 = 20635}) then -- Warning to Glidara
		e.self:Say("Bryn's hand... so the shadowmen and the dead move together. The ghoul boss here keeps a log of their dealings. Bring it to me with this ring, so I know the one who returns is the one I sent.")
		e.other:QuestReward(e.self, {itemid = 20640}) -- Glidara's Ring
	elseif item_lib.check_turn_in(e.trade, {item1 = 20640, item2 = 20637}) then -- Glidara's Ring, Ghoul Boss' Log Book
		e.self:Say("The log! I have sealed it. Take it to Morin Shadowbane in Kithicor; he will know what to make of it.")
		e.other:QuestReward(e.self, {itemid = 20638, exp = 2000}) -- Sealed Ghoul Boss' Log Book
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
