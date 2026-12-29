-- items: 8257, 8258, 8261, 8265, 8266, 8267, 8268, 8071
-- Oracle Jaarl: Paying Oracle Jaarl Respect (Bear, Wolf and Panther Fang Necklaces from Snarla the Fang), then for a necromancer or
-- shaman the Rod of Ulceration from a Treant Finger, Griffon Down, a Griffon Skull and a Diseased Bear Liver.
-- Reconstructed from the 2013 quest page.

function event_say(e)
	if e.message:findi("hail") then
		e.self:Emote("shakes his body and his countless necklaces cause a loud rattle to echo off the stone walls. 'Hello " .. e.other:GetCleanName() .. ". Have you come to [worship] or have you just come for a visit to view our wonderful architecture and to [pay your respects]?'")
	elseif e.message:findi("worship") then
		e.self:Say("Very well. You worship quietly then. May Brell Serilis bless you.")
	elseif e.message:findi("respects") then
		e.self:Say("You have, well then! You can pay your respects by bringing me a [present].")
	elseif e.message:findi("present") then
		e.self:Say("I like necklaces. I wear necklaces made from every kind of beast. The power of the beast is contained within each necklace. The more necklaces I wear, the greater my power! Bring me a Bear Fang Necklace, a Wolf Fang Necklace and a Panther Fang Necklace. This will show your devotion to the temple. Then perhaps I can do you a [favor].")
	elseif e.message:findi("favor") then
		e.self:Say("I see that you truly respect our temple and more importantly, myself. Since I have great power and you have given me many gifts, I am willing to give you a gift if you are skilled in the ways of the [mystic] or the [heretic].")
	elseif e.message:findi("mystic") or e.message:findi("heretic") then
		e.self:Say("I can make a weapon for you, one that you may use to curse your enemies with terrible illness. I require several items. The shaft of the weapon will be made from a Treant Finger. I shall cover the shaft in Griffon Down and affix a Griffon Skull to the top. Finally, I shall need a Diseased Bear Liver with which to imbue the staff with its terrible magic.")
	end
end

function event_trade(e)
	local mystic_or_heretic = e.other:GetClass() == Class.SHAMAN or e.other:GetClass() == Class.NECROMANCER

	if eq.handin({[8261] = 1, [8258] = 1, [8257] = 1}) then -- Bear, Wolf and Panther Fang Necklaces
		e.self:Say("Such fine necklaces! Your devotion to the temple is plain to see. Perhaps now I can do you a [favor].")
		e.other:QuestReward(e.self, {exp = 1000})
	elseif mystic_or_heretic and eq.handin({[8268] = 1, [8266] = 1, [8267] = 1, [8265] = 1}) then -- Treant Finger, Griffon Down, Griffon Skull, Diseased Bear Liver
		e.self:Say("The finger, the down, the skull and the liver. Watch closely as the illness takes hold of the wood. Use it well.")
		e.other:QuestReward(e.self, {itemid = 8071, exp = 5000}) -- Rod of Ulceration
	end
end
