-- RoF Event

local unstable_rift_id = 48253
local greater_rejuv_spell_id = 2093
local rune_of_faceless_id = 8234

-- npcId = 48030
function event_spawn(e)
	-- Restored from saved zone state, this NPC is a leftover of an event nobody is fighting:
	-- depop it, or the event opens again (and its adds pile up) on every zone boot.
	if e.self:IsResumedFromZoneSuspend() then
		e.self:Depop()
		return
	end
	eq.set_timer("1", 12 * 1000)
end

function event_trade(e)
	local item_lib = require("items")

	if item_lib.check_turn_in(e.trade, {item1 = rune_of_faceless_id}) then
		e.self:Say("Wonderful! This Is precisely what I am seeking. May my magic heal your mind and body.")
		e.self:CastSpell(greater_rejuv_spell_id, 48030)
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

function event_signal(e)
	-- signal 1 = RoF Won
	if e.signal == 1 then
		e.self:Say("My rescuers, you have recovered the runes I need and my magic has been depleted. I shall take my leave now. May your forces stand against the corruption of the temple.")
		eq.depop_all(48030)
		eq.depop_all(48045) -- depop warders
		eq.depop_all(48099) -- depop warders
	end
end

function event_timer(e)
	if e.timer == "1" then
		eq.stop_timer("1")
		eq.spawn2(unstable_rift_id, 0, 0, 587, 1090, -98, 360)
		e.self:SetAppearance(1) -- sit
	end
end
