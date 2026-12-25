-- a Spinechill Spider: an add of the Avatar of Fear event (no spawn point of its own).
-- Restored from saved zone state, it is a leftover of an event nobody is fighting: depop it.

function event_spawn(e)
    if e.self:IsResumedFromZoneSuspend() then
        e.self:Depop();
    end
end
