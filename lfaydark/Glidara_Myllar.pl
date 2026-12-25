# items: 20635, 20640, 20637, 20638
# The Orc Impaler: Glidara Myllar's steps (Bryn Fynndel, Morin Shadowbane in Kithicor)

sub EVENT_SAY {
  if ($text=~/hail/i) {
    quest::say("Quietly, friend. The dead walk near this marker, and something commands them.");
  }
}

sub EVENT_ITEM {
  if (plugin::check_handin(\%itemcount, 20635 => 1)) {
    quest::say("Bryn's hand... so the shadowmen and the dead move together. The ghoul boss here keeps a log of their dealings. Bring it to me with this ring, so I know the one who returns is the one I sent.");
    quest::summonitem(20640); # Glidara's Ring
  }
  elsif (plugin::check_handin(\%itemcount, 20640 => 1, 20637 => 1)) {
    quest::say("The log! I have sealed it. Take it to Morin Shadowbane in Kithicor; he will know what to make of it.");
    quest::summonitem(20638); # Sealed Ghoul Boss' Log Book
    quest::exp(2000);
  }
  plugin::return_items(\%itemcount);
}
