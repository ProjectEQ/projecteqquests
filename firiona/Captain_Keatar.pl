# items: 12922, 12923, 12924, 12925, 12926, 12927, 12928, 12929, 12930, 12931, 12932, 12933
# Captain Keatar: Goblin Raiders (four Red Headbands) and Goblin Battlemasters (four Goblin Bracers, for a random piece of Faydark Ringmail)
# Reconstructed from the 2013 quest pages. Raiders gave a "minor item" that is not recorded: faction and exp only here.
# Faction values follow the outpost's other bounties (Captain Nealith, Luminare Pasinia).

sub EVENT_SAY {
  if ($text=~/hail/i) {
    quest::say("Keep your blade close, $name. The goblin [raiders] have been harrying my trackers in the jungle for weeks.");
  }
  if ($text=~/raiders/i) {
    quest::say("They strike at our scouts and vanish into the trees. Bring me proof that you have put down four of them, their red headbands will do, and this outpost will know your name. Prove yourself there and I may have work against their [battlemasters].");
  }
  if ($text=~/battlemasters/i) {
    quest::say("The battlemasters lead the raids. Cut them down and bring me four of their bracers. The outpost's armorers have a piece of Faydark ringmail set aside for whoever does.");
  }
}

sub EVENT_ITEM {
  if (plugin::check_handin(\%itemcount, 12922 => 4)) {
    quest::say("Four raiders fewer to hunt my trackers. Well done, $name. Now, if you want real work, ask me about the [battlemasters].");
    quest::faction(248, 10); # Inhabitants of Firiona Vie
    quest::faction(312, 10); # Storm Guard
    quest::faction(326, 10); # Emerald Warriors
    quest::exp(5000);
  }
  elsif (plugin::check_handin(\%itemcount, 12923 => 4)) {
    quest::say("Battlemaster bracers! Their raids will falter without them. Take this, with the outpost's thanks.");
    quest::summonitem(quest::ChooseRandom(12924, 12925, 12926, 12927, 12928, 12929, 12930, 12931, 12932, 12933)); # Faydark Ringmail
    quest::faction(248, 10); # Inhabitants of Firiona Vie
    quest::faction(312, 10); # Storm Guard
    quest::faction(326, 10); # Emerald Warriors
    quest::exp(10000);
  }
  plugin::return_items(\%itemcount);
}
