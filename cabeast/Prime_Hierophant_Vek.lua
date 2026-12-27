-- items: 51121, 51122, 18206, 5140, 18462, 22917, 7881, 18359, 22916, 14790, 14784, 14785, 10034, 10030, 14786, 14795, 14805, 10033, 14787

function event_spawn(e)
	local x = e.self:GetX()
	local y = e.self:GetY()
	eq.set_proximity(x - 50, x + 50, y - 50, y + 50)
end

function event_enter(e)
	if e.other:HasItem(18206) then
		e.other:Message(MT.Yellow, "As your reptilian eyes adjust to the darkness of the room, an imposing Iksar turns towards you, addressing you with a sharp hiss. 'I am Prime Hierophant Vek. The time has come young one. You have chosen the path of the Shaman. Open your inventory and read the note within. Once you are ready to begin your training, hand the note to me and we will continue.'")
	end
end

function event_say(e)
	if e.message:findi("hail") then
		e.self:Say("Praise to the ancients, my friend! There is much suffering to be given unto the world. I am the Prime Hierophant of the Temple of Terror.  Through me and my fellow priests flows the wisdom of our ancestors.")
	end
	if e.message:findi("trades") then
		e.self:Say("I thought you might be one who was interested in the various different trades, but which one would suit you? Ahh, alas, it would be better to let you decide for yourself, perhaps you would even like to master them all! That would be quite a feat. Well, lets not get ahead of ourselves, here, take this book. When you have finished reading it, ask me for the [second book], and I shall give it to you. Inside them you will find the most basic recipes for each trade. These recipes are typically used as a base for more advanced crafting, for instance, if you wished to be a smith, one would need to find some ore and smelt it into something usable. Good luck!")
		e.other:SummonItem(51121) -- Tradeskill Basics : Volume I
	end
	if e.message:findi("second book") then
		e.self:Say("Here is the second volume of the book you requested, may it serve you well!")
		e.other:SummonItem(51122) -- Tradeskill Basics : Volume II
	end
end

function event_trade(e)
	local item_lib = require("items")

	if item_lib.check_turn_in(e.trade, {item1 = 18206}) then -- guild summons
		e.self:Say("Welcome, young petitioner. You have been summoned to this temple to join with the Scaled Mystics. Ours is the way of pain and suffering. Here is the weapon of a petitioner. Through you the power of our ancestors shall flow. As your wisdom grows, so shall your power. Someday you may be a vessel for the supreme might of the ancients. Seek knowldege with Oxyn, he is here to help you. Return to me when you have become more experienced in our art, I will be able to further instruct you on how to progress through your early ranks, as well as in some of the various [trades] you will have available to you.")
		e.other:Ding()
		e.other:Faction(445, 100) -- Scaled Mystics
		e.other:Faction(441, 25) -- Legion of Cabilis
		e.other:QuestReward(e.self, {itemid = 5140, exp = 500}) -- Iron Cudgel of the Petitioner
	elseif item_lib.check_turn_in(e.trade, {item1 = 18462, item2 = 22917}) then
		e.self:Emote("smiles at your dedication to Cazic Thule and hands you a small gem.")
		e.other:Ding()
		e.other:Faction(444, 20) -- Swift Tails
		e.other:Faction(441, 10) -- Legion of Cabilis
		e.other:QuestReward(e.self, {itemid = 7881, exp = 20000}) -- Mark of Clarity
	elseif item_lib.check_turn_in(e.trade, {item1 = 18359, item2 = 22916}) then
		e.self:Emote("smiles at your dedication to Cazic Thule and hands you a small gem.")
		e.other:Ding()
		e.other:Faction(444, 20) -- Swift Tails
		e.other:Faction(441, 10) -- Legion of Cabilis
		e.other:QuestReward(e.self, {itemid = 7881, exp = 20000}) -- Mark of Clarity
	elseif item_lib.check_turn_in(e.trade, {item1 = 14790}) then -- Illegible Note: Vambraces
		e.self:Emote("stares down at the note, confused, until he recognizes the writing and gasps in shock!")
		e.self:Say("You spoke to the Brothers? You, a simple Legionnaire? Well, no matter, you are here to test your virtue of sacrifice and we will take pleasure in it as we have for generations even before the Fallen Brothers. One of our greatest allies in pain is disease. In the woods outside our fair city is a small tribe of goblins. There is a certain goblin famed for his [unique weapon]. Take this knife and use it to cut this from the goblin. Then return his weapon, the knife, a sapphire, and an opal to me.")
		e.other:QuestReward(e.self, {itemid = 14784}) -- Hierophant's Knife
	elseif item_lib.check_turn_in(e.trade, {item1 = 14784, item2 = 14785, item3 = 10034, item4 = 10030}) then
		e.self:Say("Well done")
		e.other:Ding()
		e.other:QuestReward(e.self, {itemid = 14786, exp = 10000}) -- Vek's Reference: Vambraces
	elseif item_lib.check_turn_in(e.trade, {item1 = 14795}) then -- Illegible Note: Pauldron (Xlixinar Arcut)
		e.self:Emote("reads the note and smiles thinly.")
		e.self:Say("The Brothers send me another. Your shoulders must bear the weight of our enemies, then. Brew me a spine poison extract: gray colored ice from the high peak of the Frontier Mountains, two pondfish spines and a pot, baked. Brew it with hopeless willow moss, a water flask and a bottle into a grayish liquid, and feed that to one of the froglok slaves. Bring me what is left of it, with two fire emeralds.")
	elseif item_lib.check_turn_in(e.trade, {item1 = 14805, item2 = 10033, item3 = 10033}) then -- Froglok Goo, two Fire Emeralds
		e.self:Say("Well done")
		e.other:Ding()
		e.other:QuestReward(e.self, {itemid = 14787, exp = 10000}) -- Vek's Reference: Pauldrons
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

-- Submitted by Jim Mills, with thanks to BWStripes
