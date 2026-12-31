-- Khati Sha Event
-- Created by Gonner
-- Converted to .lua by Speedz

function event_waypoint_arrive(e)
	if e.wp == 1 then
		local ward = eq.get_entity_list():GetNPCByNPCTypeID(154155) -- NPC: #Ward_of_Death
		if ward.valid then
			e.self:CastSpell(6974, ward:GetID()) -- Spell: Health Infusion
		end
		eq.depop()
	end
end
