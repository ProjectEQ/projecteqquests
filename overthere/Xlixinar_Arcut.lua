-- items: 14789, 14788, 14790, 14795, 14783, 3053, 4976, 14786, 3060, 4979, 3056, 4977, 14787, 3057, 4978

function event_say(e)
	if e.message:findi("hail") then
		e.self:Say("Begone unless you seek the armor of the [trooper]")
	end
	if e.message:findi("trooper") then
		e.self:Say("I can provide [breastplate], [pauldrons], [helm], or [vambraces]")
	end
	if e.message:findi("breastplate") then
		e.self:Say("The monk is the master of focus, the shaman of sacrifice and the shadowknight of righteousness. Lastly, our brothers of the dark know confidence. It is then our duty to know perseverance more than any other. When others fall from spear and sword, we must stand. When others are washed away by fire and ice, we must stand. When others are frustrated and confused, we must continue on. There is a warrior in the swamp near the city. He is an exile, like my brother and I. He knows more about than I.")
		e.other:SummonItem(14789) -- Illegible Note: Breastplate
	end
	if e.message:findi("helm") then
		e.self:Say("You must first learn focus before being awarded the legionnaire scale helm. The Swifttails are the masters of focus and as such you will learn from the Grand Master of the Court. It has been so long, I do not know who is Grand Master now. Whoever it is, give him this note and follow his instruction. Once you have learned, return to us and the helm will be yours.")
		e.other:SummonItem(14788) -- Illegible Note: Helm
	end
	if e.message:findi("pauldron") then
		e.self:Say("A Legionnaire must bear the weight of the Empire's enemies upon his shoulders, and not break. The Prime Hierophant in Cabilis will test what your shoulders can bear. Give him this note, do as he asks, and bring me his reference with a banded mantle.")
		e.other:SummonItem(14795) -- Illegible Note: Pauldron
	end
	if e.message:findi("vambraces") then
		e.self:Say("Our arms carry more than the weapons of war and the hands that make use of them. We sacrifice the strength in our arms to carry our duties and obligations. Unless we can sacrifice our own bodies and abilities to carry these ideals, we will never be fit to protect the Chosen. Take this note to the master of the mystics in Cabilis, he will teach you a lesson in sacrifice.")
		e.other:SummonItem(14790) -- Illegible Note: Vambraces
	end
end

function event_trade(e)
	local item_lib = require("items")

	if item_lib.check_turn_in(e.trade, {item1 = 14783, item2 = 3053}) then
		e.self:Say("Well done")
		e.other:Ding()
		e.other:QuestReward(e.self, {itemid = 4976, exp = 10000}) -- Trooper Scale Helm
	end
	if item_lib.check_turn_in(e.trade, {item1 = 14786, item2 = 3060}) then -- Vek's Reference: Vambraces
		e.self:Say("Well done")
		e.other:Ding()
		e.other:QuestReward(e.self, {itemid = 4979, exp = 10000}) -- Trooper Scale Vambraces
	end
	if item_lib.check_turn_in(e.trade, {item1 = 14783, item2 = 3056}) then
		e.self:Say("Well done")
		e.other:Ding()
		e.other:QuestReward(e.self, {itemid = 4977, exp = 10000}) -- Trooper Scale Breastplate
	end
	if item_lib.check_turn_in(e.trade, {item1 = 14787, item2 = 3057}) then -- Vek's Reference: Pauldrons, Banded Mantle
		e.self:Say("Well done")
		e.other:Ding()
		e.other:QuestReward(e.self, {itemid = 4978, exp = 10000}) -- Trooper Scale Pauldron
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
