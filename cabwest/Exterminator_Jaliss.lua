-- Exterminator Jaliss (82000) - Exterminate the Vermin for Jaliss
-- items: 12466

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Can you not see I am busy here, fool? I am devising a plan to get rid of all these young chokidai that have infested our town. You could be of some use to me however. Go kill as many of the young chokidai as you can and bring me four loose scales and I will give you some spare change. Now run along, young one.");
	end
end

function event_trade(e)
	local item_lib = require("items");
	if(item_lib.check_turn_in(e.trade, {item1 = 12466, item2 = 12466, item3 = 12466, item4 = 12466})) then -- 4x Loose Scales
		e.self:Say("Perhapss you are not as uselesss as I thought you were. Here is your money.");
		e.other:Faction(441, 1); -- Legion of Cabilis
		e.other:Faction(440, 1); -- Cabilis Residents
		e.other:Faction(445, 1); -- Scaled Mystics
		e.other:Faction(442, 1); -- Crusaders of Greenmist
		e.other:Faction(444, 1); -- Swift Tails
		e.other:QuestReward(e.self, 1, 1, 1, 0, 0, 50); -- 1cp 1sp 1gp, experience
	end
	item_lib.return_items(e.self, e.other, e.trade);
end
