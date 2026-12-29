-- Coldain ring #7: Commander Bahreck ambushes the escaping Corbin Blackwell; his death sends Corbin on.

function event_spawn(e)
	local x = e.self:GetX()
	local y = e.self:GetY()
	local z = e.self:GetZ()
	local h = e.self:GetHeading()

	e.self:Shout("For the honor of Rallos Zek! Attack!")
	eq.spawn2(116553, 0, 0, x + 150, y + 15, z, h) -- NPC: Ry`Gorr_Basher
	eq.spawn2(116553, 0, 0, x + 100, y + 75, z, h) -- NPC: Ry`Gorr_Basher
	eq.spawn2(116553, 0, 0, x + 150, y - 15, z, h) -- NPC: Ry`Gorr_Basher
	eq.spawn2(116553, 0, 0, x + 100, y - 75, z, h) -- NPC: Ry`Gorr_Basher
	eq.spawn2(116553, 0, 0, x - 10, y, z, h) -- NPC: Ry`Gorr_Basher
end

function event_death_complete(e)
	eq.signal(118171, 0) -- NPC: Corbin_Blackwell (the escaping walker)
end
