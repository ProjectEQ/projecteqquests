-- RoF Event

-- npcId = 48239
function event_spawn(e)
	-- Restored from saved zone state, this NPC is a leftover of an event nobody is fighting:
	-- depop it, or the event opens again (and its adds pile up) on every zone boot.
	if e.self:IsResumedFromZoneSuspend() then
		e.self:Depop()
		return
	end
end

function event_signal(e)
	-- signal 1 = Come to Life
	if e.signal == 1 then
		e.self:SetSpecialAbility(24, 0)
		e.self:SetSpecialAbility(25, 0)
		e.self:SetSpecialAbility(35, 0)
	end
end
