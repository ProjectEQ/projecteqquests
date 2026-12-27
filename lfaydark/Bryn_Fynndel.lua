-- items: 20636, 20635, 20639, 7330
-- The Orc Impaler: Bryn Fynndel's steps (Morin Shadowbane in Kithicor, Glidara Myllar)

function event_say(e)
	if e.message:findi("hail") then
		e.self:Say("Keep your voice down, " .. e.other:GetCleanName() .. ". These woods have ears, and not all of them are friendly.")
	end
	if e.message:findi("morin sent me") then
		e.self:Say("Morin sent you? Then hear this. The shadowmen are pushing into these woods from the north, and their leader keeps their plans in a code book. He walks the north wall. Cut him down and bring me that book.")
	end
end

function event_trade(e)
	local item_lib = require("items")

	if item_lib.check_turn_in(e.trade, {item1 = 20636}) then -- Shadowed Code Book
		e.self:Say("Their code book! This is worse than I feared. Glidara Myllar keeps watch by the undead marker. Take her this warning, quickly.")
		e.other:QuestReward(e.self, {itemid = 20635, exp = 2000}) -- Warning to Glidara
	elseif item_lib.check_turn_in(e.trade, {item1 = 20639}) then -- Orders for Bryn
		e.self:Say("Orders from Morin himself. You have done more for these woods than any of my scouts. Take our finest weapon, the Orc Impaler, and use it well.")
		e.other:QuestReward(e.self, {itemid = 7330, exp = 10000}) -- Orc Impaler
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
