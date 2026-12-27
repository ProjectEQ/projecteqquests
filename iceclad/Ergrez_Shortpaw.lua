-- Animal Skin Armor
-- Cougarskin sleeves
-- Cougarskin Boots
-- Cougarskin Mask
-- Direwolf Fur Cloak
-- Direwolf Fur Mask
-- Created by Gonner
-- items: 30028, 30064, 30065, 30020, 30030, 13407, 30027, 30031, 30097, 30025, 30062, 30018, 30023, 30063, 30029

function event_say(e)
	if e.message:findi("hail") then
		e.self:Emote("works at skinning and cleaning the raw furs around him.")
	end
	if e.message:findi("what armor") then
		e.self:Say("Many armors.  All of animal hides from the islands.  If you wanting armor then I can make for you.  All I ask is you do me favor.")
	end
	if e.message:findi("what favor") then
		e.self:Say("Snowfangs in need of much help lately.  Once we mighty but now weak.  You help us get stronger.  If you want armor of wolves or cougar then I need you bring twice as many materials.  For each thing you wanting I need thing.  Just tell me what furs you have and I tell you what I need.")
	end
	if e.message:findi("medium quality dire wolf fur") then
		e.self:Say("Good wolf fur I make you cloak.  All it take for cloak is fur and skinning rock.  I need two skinning rock though.  I very low on rocks.")
	end
	if e.message:findi("low quality dire wolf fur") then
		e.self:Say("Bad fur I make into cap for head.  Keep your small furless skull warm.  You bring me two bark bindings for that.  Bindings for sewing.")
	end
	if e.message:findi("low quality cougarskin") then -- Cougarskin Sleeves
		e.self:Say("More cat skin. You bring more meat but this time bring fatty walrus meat.  Many gnolls need for winter fat.  Keeps gnolls healthy.")
	end
	if e.message:findi("medium quality cougarskin") then
		e.self:Say("Grrrrr.  More cat.  All I need for this is cutting shells.  We not get them much but I need.")
	end
	if e.message:findi("high quality cougarskin") then
		e.self:Say("I not like making things of cat fur.  Smells bad, hurts nose.  You want me to work with that you bring food, lots of food.  You bring me mammoth meats.")
	end
end

function event_trade(e)
	local item_lib = require("items")

	if item_lib.check_turn_in(e.trade, {item1 = 30064, item2 = 30065, item3 = 30065}) then -- Medium Quality Cougarskin, 2x Cutting Shells
		e.self:Emote("works with the fur for awhile by skinning it and sewing it")
		e.other:QuestReward(e.self, {itemid = 30020}) -- Cougarskin Boots
	end
	if item_lib.check_turn_in(e.trade, {item1 = 30030, item2 = 13407, item3 = 13407}) then -- High Quality Cougarskin, 2x Mammoth Meat
		e.self:Emote("works with the fur for awhile by skinning it and sewing it")
		e.other:QuestReward(e.self, {itemid = 30027}) -- Cougarskin Mask
	end
	if item_lib.check_turn_in(e.trade, {item1 = 30031, item2 = 30097}) then -- Low Quality Cougarskin, Fatty Walrus Meat
		e.self:Emote("works with the fur for awhile by skinning it and sewing it")
		e.other:QuestReward(e.self, {itemid = 30028}) -- Cougarskin Sleeves
	end
	if item_lib.check_turn_in(e.trade, {item1 = 30025, item2 = 30062, item3 = 30062}) then -- Medium Quality Dire Wolf Fur, 2x Skinning Rock
		e.self:Emote("works with the fur for awhile by skinning it and sewing it")
		e.other:QuestReward(e.self, {itemid = 30018}) -- Direwolf Fur Cloak
	end
	if item_lib.check_turn_in(e.trade, {item1 = 30023, item2 = 30063, item3 = 30063}) then -- High Quality Dire Wolf Fur, 2x Bark Bindings
		e.self:Emote("works with the fur for awhile by skinning it and sewing it")
		e.other:QuestReward(e.self, {itemid = 30029}) -- Dire Wolf-Hide Hood
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

-- END of FILE zone:iceclad ID:110010 -- Ergrez_Shortpaw
