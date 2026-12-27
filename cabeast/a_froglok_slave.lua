-- items: 14799, 14805
-- Trooper Scale Pauldron: a froglok slave given the Grayish Liquid leaves Froglok Goo for Prime Hierophant Vek

function event_trade(e)
	local item_lib = require("items")

	if item_lib.check_turn_in(e.trade, {item1 = 14799}) then -- Grayish Liquid
		e.self:Emote("gulps down the grayish liquid, shudders, and collapses into a puddle of goo.")
		e.other:QuestReward(e.self, {itemid = 14805}) -- Froglok Goo
		eq.depop_with_timer()
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
