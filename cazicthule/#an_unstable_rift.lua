-- RoF Event

local avatar_of_fear_spell_id = 2128
local avatar_of_fear_id = 48238

-- npcId = 48253
function event_spawn(e)
	-- Restored from saved zone state, this NPC is a leftover of an event nobody is fighting:
	-- depop it, or the event opens again (and its adds pile up) on every zone boot.
	if e.self:IsResumedFromZoneSuspend() then
		e.self:Depop()
		return
	end
	-- spawn Avatar of Fear
	eq.spawn2(avatar_of_fear_id, 86, 0, 587, 1090, -94, 360)
	e.self:Emote("glows, and then dissipates")

	e.self:CastSpell(avatar_of_fear_spell_id, 48253)

	eq.zone_emote(MT.Default, "You struggle with the desire to flee in terror!")
	eq.zone_emote(MT.Default, "A piercing, disembodied scream echos from deep within the temple. Your body begins to tremble uncontrollably with fear.")

	eq.depop()
end
