-- items: 1567, 30385, 1747, 1500, 30164, 30369, 1465, 30516, 30502, 1199, 8895, 8896, 8886, 8898, 8897

function event_signal(e)
	if e.signal == 1 then
		e.self:MoveTo(6, 777, 66, 256, true)
	end
	if e.signal == 2 then
		e.self:MoveTo(4, 690, 69, 256, true)
	end
end

function event_say(e)
	local faction = e.other:GetFaction(e.self)
	local name = e.other:GetCleanName()

	if e.message:findi("hail") then
		-- Signal Chamberlain
	end
	if e.message:findi("Greetings and good fortune to you, honored Dain Frostreaver IV") then
		if faction >= 5 then
			e.self:Emote("seems to stare right into your soul with his one good eye. A chill runs down your spine.")
			-- Signal Chamberlain
		elseif faction < 5 and faction >= 3 then
			e.self:Emote("smiles at you and nods his head indicating he has been pleased with your progress.")
			-- Signal Chamberlain
		else
			e.self:Say("Greetin's and good fortune to yerself, " .. e.other:Race() .. ". Chamberlain Krystorf speaks highly of the deeds you have performed for our people and so I welcome you to my Keep. I ask you now to take up a most dangerous duty for our people. Would you accept such a challenge from the King of a people not your own?")
		end
	end
	if e.message:findi("accept") then
		if faction < 3 then
			e.self:Emote("smiles at you with pride and says, 'Something told me you would, " .. name .. ". For years upon years the plagues of King Tormax have been unleashed upon my people. And indeed it was also by Tormax's hand that me own father, Dain Frostreaver the Third was slain. My attempts at assassinating him have only met with failure, and our forces, while strong, are not yet mighty enough to assault Kael Drakkel. Therefore I have ye and yer companions as my last hope, " .. name .. ". Kill that bastard who calls himself King Tormax... and bring me his head!")
		end
	end
	if e.message:findi("mission") and e.other:HasItem(8898) then -- Approved Issue Kit
		e.self:Say("After General Bragmur has equipped the armor you have created for him, give him these orders. He is a skilled diplomat and will need to reach the pirate Gnomes. We must enter into a pact with them. We will supply them the velium that they need to build their silly gadgets, and they will take their ship back to Antonica and call for reinforcements from out ancestors. We hope they will acceppt this pact, after all Brell has been known to align himself with Bristlebane whom the Gnomes of Iceclad follow. You may be an important [factor] in their success.")
	end
	if e.message:findi("factor") and e.other:HasItem(8898) then -- Approved Issue Kit
		e.self:Say("I fear that spies lurk in every corner. You may need to help the General reach the gnomish camp if the Kromrif have gotten word of our efforts. You should call on any allies that you have to assist in case they ambush you. Brell bless you " .. name .. ", good luck.")
	end
	if e.message:findi("count") and e.other:HasItem(1465) then -- Dirk of the Dain
		if faction <= 5 or faction >= 8 then
			e.self:Say("Several of our greatest officers, including a few veterans from the war of Yesterwinter are assembling just outside our city. Gather your army at once and give this parchment and the ninth ring to Sentry Badian. I will remain inside the city with a few of my troops to defend it against any who might penetrate your defense. May Brell be with you, " .. name .. ".")
			e.other:SummonItem(1567) -- Declaration of War
		end
	end
end

function event_trade(e)
	local item_lib = require("items")
	local faction = e.other:GetFaction(e.self)
	local name = e.other:GetCleanName()

	-- Handin for the 9th ring
	if faction == 1 and item_lib.check_turn_in(e.trade, {item1 = 1500, item2 = 30164}) then
		e.self:Say("The people of Thurgadin are in your debt, " .. name .. ". Please accept the Coldain Hero's Ring as a token of our gratitude. The curse has been removed from the blade as well. I hope you find it useful against our common foes. When you are interested in assisting me further please show me the blade. Until that day, may Brell bless and protect you.")
		e.other:Faction(406, 50) -- Coldain
		e.other:Faction(405, 50) -- Dain Frostreaver IV
		e.other:Faction(419, -50) -- Kromrif
		e.other:Faction(448, -50) -- Kromzek
		e.other:QuestReward(e.self, {items = {30369, 1465}, exp = 4000000}) -- 9th ring, Dirk of the Dain
	-- Tormax's head
	elseif faction == 1 and item_lib.check_turn_in(e.trade, {item1 = 30516}) then
		e.self:Say("You have done what no Coldain could do, " .. name .. "! This is indeed a glorious say in our people's history. In return for your invaluable service I present you with the Tri-plated Golden Hackle Hammer. Its magic is powerful and I am sure it will serve you well.")
		eq.zone_emote(2, "Let it be know from this day forth that " .. name .. " and their companions are Heros of the Coldain Kingdom. King Tormax has been slain, it is a time for celebration. Let no tankard go unfilled!")
		e.other:Faction(406, 100) -- Coldain
		e.other:Faction(405, 100) -- Dain Frostreaver IV
		e.other:Faction(429, -100) -- King Tormax
		e.other:QuestReward(e.self, {itemid = 30502}) -- Tri-Plated Golden Hackle Hammer
	-- the 10th ring shown to the Dain: Protection of the Dain for an ally
	elseif item_lib.check_turn_in(e.trade, {item1 = 30385}) then
		if faction == 1 then
			e.self:Say(name .. ", your deeds have changed the fate of my people forever. Not since the sacrifice of Colin Dain himself has anyone so selflessly risked so much for our well being. Accept this blessing as a token of my gratitude.")
			e.other:QuestReward(e.self, {items = {30385, 1747}}) -- Ring of Dain Frostreaver IV, Protection of the Dain
		else
			e.self:Say("Ye carry my ring, " .. name .. ", but ye've not yet earned my full trust. Come back when ye have.")
			e.other:QuestReward(e.self, {itemid = 30385}) -- Ring of Dain Frostreaver IV
		end
	-- Dirk handin for the 10th ring
	elseif faction == 1 and item_lib.check_turn_in(e.trade, {item1 = 1465}) then
		e.self:Say("My good " .. name .. ", you have served me well. You have flushed out all who sought to oppose me and my people. I am afraid I need to call upon you and your friends one final time. The dissention and treason ran deeper than I had anticipated. Our population has been cleansed, but we lost a full third of our army to the poisonous words of those rebels. In retaliation for your deeds, the Kromrif have made plans to attack us in this, our weakest hour. Can I count on your help outlander?")
		e.other:QuestReward(e.self, {itemid = 1465}) -- Dirk of the Dain
	-- Runed Coldain Prayer Shawl (7th shawl)
	elseif item_lib.check_turn_in(e.trade, {item1 = 1199}) then
		e.self:Say("Ah " .. name .. ". I was hoping to see you. We require your skilled hand. The Armory is overtaxed preparing armor for the war we are preparing to wage on the Kromzek. We need you to help by creating some Field Plate for a mission that is near to execution. Go see Loremaster Solstrin in the Hall of Ancestors, give him these orders. He holds the lore recorded on how to make the field plate. Return to me when you have completed a Standard Issue Kit.")
		e.other:QuestReward(e.self, {items = {8895, 8896}}) -- Runed Coldain Prayer Shawl (Dain approved), Royal Coldain Orders
	elseif item_lib.check_turn_in(e.trade, {item1 = 8895}) then
		e.self:Say("Ah " .. name .. ". I was hoping to see you. We require your skilled hand. The Armory is overtaxed preparing armor for the war we are preparing to wage on the Kromzek. We need you to help by creating some Field Plate for a mission that is near to execution. Go see Loremaster Solstrin in the Hall of Ancestors, give him these orders. He holds the lore recorded on how to make the field plate. Return to me when you have completed a Standard Issue Kit.")
		e.other:QuestReward(e.self, {items = {8895, 8896}}) -- Runed Coldain Prayer Shawl (Dain approved), Royal Coldain Orders
	-- Coldain Standard Issue Kit
	elseif item_lib.check_turn_in(e.trade, {item1 = 8886}) then
		e.self:Say("Excellent work " .. name .. ". If I didn't know I would assume this was made by our most skilled artisans.  You must hurry, General Bragmur has formed camp in Iceclad. Take the kit to the General, he had to drudge forward without any armor. His [mission] must be a success if we hope to successfully defend Thurgadin against the Giants.")
		e.other:QuestReward(e.self, {items = {8898, 8897}}) -- Approved Issue Kit, Expedition Orders
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
