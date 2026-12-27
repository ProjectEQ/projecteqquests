-- #wall_echo (38179): druid epic 1.5, Animating Heads. tox/#wall_echo.pl, unchanged, for the singing spot beside the
-- revamped forest's mine skeletons: the druid sings "Yo ho. No sun!!" then "A skeleton's day is never done." within
-- 25 units, and the heretic pet (38139) hears it.

local part_one = false

function event_spawn(e)
	local x = e.self:GetX()
	local y = e.self:GetY()
	eq.set_proximity(x - 25, x + 25, y - 25, y + 25, -999999, 999999, true)
	eq.enable_proximity_say()
end

function event_proximity_say(e)
	if e.message:findi("yo ho. no sun!!") then
		part_one = true
	elseif e.message:findi("a skeleton's day is never done.") and part_one then
		e.other:Message(MT.Default, "Your voice echoes nicely from the walls.")
		local pet = eq.get_entity_list():GetMobByNpcTypeID(38139) -- abandoned heretic pet
		if pet.valid then
			pet:CastToNPC():Signal(1)
			part_one = false
		end
	else
		part_one = false
	end
end
