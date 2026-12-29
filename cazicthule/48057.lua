-- RoF Event

local a_tae_ew_justicar_id = 48029
local tahia_felwah_2_id = 48030

-- npcId = 48057
function event_spawn(e)
	-- Restored from saved zone state, this NPC is a leftover of an event nobody is fighting:
	-- depop it, or the event opens again (and its adds pile up) on every zone boot.
	if e.self:IsResumedFromZoneSuspend() then
		e.self:Depop()
		return
	end
	eq.set_timer("FD", 1 * 1000)
end

function event_signal(e)
	-- signal 1 = Wake Tahia Up
	if e.signal == 1 then
		eq.set_timer("1", 15 * 1000)

		e.self:Say("Brave adventurers, I am Tahia Felwah, and I owe you my life. I was to be a sacrifice to the faceless. Listen to my words carefully, there isn't much time now.")
		e.self:Say("You have interrupted a complicated ritual and soon the rift to the Faceless will become unstable. I must collect three runes of the Faceless for my research. I have been appointed to uncover the source of these lizards' newfound power. If I fail, their kind will surely spread across the land and threaten the balance of Norrath.")

		e.self:SetAppearance(0) -- stand
		e.self:MoveTo(573, 1005, -94, 0, true)
	end
end

function event_timer(e)
	if e.timer == "1" then
		-- signal Justicar
		eq.signal(a_tae_ew_justicar_id, 1, 0)

		e.self:Say("This failed ritual presents a unique opportunity to gather the runes I desperately need. Recover the runes from the fallen minions of the faceless. When your need is greatest, hand me a rune and I will replenish you and your companions.")
		e.self:Say("Prepare youselves! You must repel the denizens of Fear itself! Good luck brave souls, I will remain here until my task is fulfilled.")

		eq.zone_emote(MT.Default, "The walls of the temple begin to crack as the ground beneath your feet shakes violently.")

		-- spawn the 2nd version of Tahia Felwah
		eq.spawn2(tahia_felwah_2_id, 0, 0, 573, 1005, -94, 0)
		eq.stop_timer("1")
		-- Tahia has walked to waypoint 1 (start Justicars)
		-- depop version 1 of Tahia Felwah
		eq.depop()
	elseif e.timer == "FD" then
		eq.stop_timer("FD")
		e.self:SetAppearance(3) -- dead
	end
end
