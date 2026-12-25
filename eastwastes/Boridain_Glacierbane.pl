# Coldain Ring: Quest 2
# items: 30265, 30266, 30267
#
# The hunt used to walk grid 271, which the Eastern Wastes do not have. The hunter now walks the same stops
# (the ones the old waypoint comments gave) with MoveTo, each arrival read by a timer.

my @stops = (
  [1760, -2468, 192, "Hmmm, fresh prints. They're HUGE! This must be it! This hunting stuff is easier than I thought.", 0],
  [2902, -1770, 146, "Hmm, that wasn't him. Let's see now, if I were a rabid tundra beast where would I go? This way!", 5],
  [973, -1131, 212, "Boy, all this hunting sure does make ya hungry! Time for a snack.", 20],
  [277, -6, -5, "Where did that vile beast go now? Wait, what's that over there? Could it be? Only one way to find out!", 5],
  [1286, -1786, 175, "All this tracking is makin me mighty sleepy. Time for a little nap. You keep a lookout.", 30],
  [424, -3464, 145, "I just don't get it. I thought that was him for sure. I don't see any sign of him now.", 5],
  [1530, -2491, 306, "Who am I kidding, I'm no hunter. I'll never be a hunter. I may as well give up and become a miner like dad.", 0],
);
my $stop = -1;
my $rest = 0;
my $ks = 0;

sub EVENT_SAY {
  if ($text=~/hail/i) {
    quest::say("Hello stranger, I am Boridain, master hunter of the Coldain. Glad to meet you.");
  }
}

sub EVENT_ITEM {
  if (plugin::check_handin(\%itemcount, 30265 => 1)) {
    quest::say("Say! This looks just like the axe my uncle uses. With this I can kill the beast for sure! Now please, be very quiet, I must track my prey. I won't return to Thurgadin without the hide of the rabid tundra kodiak!");
    $mobid = quest::spawn2(116191, 0, 0, 1547, -2459, 306.5, 0); # NPC: Boridain_Glacierbane
    $mob = $entity_list->GetMobID($mobid);
    if ($mob) {
      $mob->CastToNPC()->SignalNPC(1);
    }
    quest::depop_withtimer();
  }
  elsif (plugin::check_handin(\%itemcount, 30266 => 1)) {
    quest::say("Yes! I've done it! The vile beast is finally dead. I will at last be revered as the mighty hunter I am. Here is your axe back, I broke it on the killing blow. Take it as proof that you are a friend of the greatest hunter in the history of the Coldain!");
    quest::summonitem(30267); # Item: Broken Axe
    quest::exp(5000);
  }
  plugin::return_items(\%itemcount);
}

sub walk_to {
  my $s = $stops[$stop];
  quest::moveto($s->[0], $s->[1], $s->[2], 0, 1);
}

sub EVENT_SIGNAL {
  # The hunt begins three seconds after the axe; players may heal the hunter from here on.
  $npc->SetAllowBeneficial(1);
  quest::settimer(1, 3);
}

sub EVENT_TIMER {
  if ($timer == 1) {
    quest::stoptimer(1);
    $stop = 0;
    $ks = 0;
    walk_to();
    quest::settimer("walk", 2);
  }
  elsif ($timer eq "walk") {
    return if ($stop < 0 || $stop > $#stops);
    if ($rest > 0) {
      $rest -= 2;
      if ($rest <= 0) {
        $npc->SetAppearance(0);
        $npc->SetHP($npc->GetMaxHP()) if ($stop == 4);
        quest::say($stop == 4 ? "Ahh, refreshing! Back to work... I think I smell the beast! This way." : "Ahh, that's better. Back to the hunt... I think I hear something over yonder. Stay low.");
        $stop++;
        walk_to();
      }
      return;
    }
    my $s = $stops[$stop];
    my $dx = $npc->GetX() - $s->[0];
    my $dy = $npc->GetY() - $s->[1];
    return if (sqrt($dx * $dx + $dy * $dy) > 15);
    quest::say($s->[3]);
    if ($stop == $#stops) {
      quest::stoptimer("walk");
      $stop = -1;
      if ($ks == 0) {
        $ks = 1;
        $npc->SetAppearance(1);
        my $kodiak = quest::spawn2(116545, 0, 0, 1559, -2304, 313, 251); # NPC: Rabid_Tundra_Kodiak
        my $k = $entity_list->GetMobID($kodiak);
        $k->CastToNPC()->MoveTo(1530, -2491, 306) if ($k);
        quest::settimer(2, 300);
      }
      return;
    }
    if ($stop == 2 || $stop == 4) {
      # His snack sitting, his nap lying down.
      $npc->SetAppearance($stop == 4 ? 3 : 1);
      quest::emote("yawns.") if ($stop == 4);
      $rest = $s->[4];
      return;
    }
    $stop++;
    walk_to();
  }
  elsif ($timer == 2) {
    quest::stoptimer(2);
    quest::depop_withtimer();
  }
}

sub EVENT_AGGRO {
  $npc->SetAppearance(0);
}

# Quest by mystic414
