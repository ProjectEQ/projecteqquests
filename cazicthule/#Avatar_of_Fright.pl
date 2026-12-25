# RoF Event

# npcId = 48239
sub EVENT_SPAWN {
    # Restored from saved zone state, this NPC is a leftover of an event nobody is fighting:
    # depop it, or the event opens again (and its adds pile up) on every zone boot.
    if ($npc->IsResumedFromZoneSuspend()) {
        $npc->Depop();
        return;
    }
    
}

sub EVENT_SIGNAL {
    # signal 1 = Come to Life
    if ($signal == 1) {
        $npc->SetSpecialAbility(24,0);
        $npc->SetSpecialAbility(25,0);
        $npc->SetSpecialAbility(35,0);
    }
}
