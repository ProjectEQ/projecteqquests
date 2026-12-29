-- warrior Twilight armor
-- items: 4491, 5496, 5497, 3939, 4490, 5494, 5495, 3938, 4493, 5483, 5484, 5485, 3934, 4488, 5489, 5490, 5491, 3936, 4492, 5480, 5481, 5482, 3937, 4489, 5492, 5493, 3933, 4494, 5486, 5487, 5488, 3935

function event_say(e)
	if e.message:findi("hail") then
		e.self:Say("Another traveler to our fair city of Katta Castellum, you be careful now.")
	end
	if e.message:findi("what armor") then
		e.self:Say("Yes I am one of the keepers of the soldier's armor. The pieces I have are the helm, breastplate, vambraces, greaves, pauldrons, bracer, and boots. Eandalion keeps the other pieces just ask him about armor.")
	end
	if e.message:findi("what boots") then
		e.self:Say("For the boots you will have to bring to me a cloud jewel, a mark of the martial, and a hope ruby.")
	end
	if e.message:findi("what bracer") then
		e.self:Say("For the bracer you will have to bring to me a star jewel, a mark of the siege, and a blue egg.")
	end
	if e.message:findi("what breastplate") then
		e.self:Say("For the breastplate you will have to bring to me a meteor jewel, a mark of war, a weathered yew wand, and some dew of dawn.")
	end
	if e.message:findi("what greaves") then
		e.self:Say("For the greaves you will have to bring to me a sun jewel, a mark of archery, a golden torch, and a small meteor fragment.")
	end
	if e.message:findi("what helm") then
		e.self:Say("For the helm you will have to bring to me a sky jewel, a mark of battle, some petrified toes, and a fire blossom.")
	end
	if e.message:findi("what pauldrons") then
		e.self:Say("For the pauldrons you will have to bring to me a moon jewel, a mark of swordsmanship, and a water blossom.")
	end
	if e.message:findi("vambraces") then
		e.self:Say("For the vambraces you will have to bring to me an astral jewel, a mark of arms, a small sponge, and a scorched rock.")
	end
end

function event_trade(e)
	if eq.handin({[4491] = 1, [5496] = 1, [5497] = 1}) then -- cloud jewel, a mark of the martial, and a hope ruby
		e.other:QuestReward(e.self, {itemid = 3939}) -- Soldier's Boots
	elseif eq.handin({[4490] = 1, [5494] = 1, [5495] = 1}) then -- star jewel, a mark of the siege, and a blue egg
		e.other:QuestReward(e.self, {itemid = 3938}) -- Soldier's Bracer
	elseif eq.handin({[4493] = 1, [5483] = 1, [5484] = 1, [5485] = 1}) then -- meteor jewel, a mark of war, a weathered yew wand, and some dew of dawn
		e.other:QuestReward(e.self, {itemid = 3934}) -- Soldier's Breastplate
	elseif eq.handin({[4488] = 1, [5489] = 1, [5490] = 1, [5491] = 1}) then -- sun jewel, a mark of archery, a golden torch, and a small meteor fragment
		e.other:QuestReward(e.self, {itemid = 3936}) -- Soldier's Greaves
	elseif eq.handin({[4492] = 1, [5480] = 1, [5481] = 1, [5482] = 1}) then -- sky jewel, a mark of battle, some petrified toes, and a fire blossom
		e.other:QuestReward(e.self, {itemid = 3933}) -- Soldier's Helm
	elseif eq.handin({[4489] = 1, [5492] = 1, [5493] = 1}) then -- moon jewel, a mark of swordsmanship, and a water blossom
		e.other:QuestReward(e.self, {itemid = 3937}) -- Soldier's Pauldrons
	elseif eq.handin({[4494] = 1, [5486] = 1, [5487] = 1, [5488] = 1}) then -- astral jewel, a mark of arms, a small sponge, and a scorched rock
		e.other:QuestReward(e.self, {itemid = 3935}) -- Soldier's Vambraces
	end
end

-- END of FILE zone:twilight ID:170136 -- Legionnaire_Frankulus
