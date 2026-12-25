# items: 20636, 20635, 20639, 7330
# The Orc Impaler: Bryn Fynndel's steps (Morin Shadowbane in Kithicor, Glidara Myllar)

sub EVENT_SAY {
  if ($text=~/hail/i) {
    quest::say("Keep your voice down, $name. These woods have ears, and not all of them are friendly.");
  }
  if ($text=~/morin sent me/i) {
    quest::say("Morin sent you? Then hear this. The shadowmen are pushing into these woods from the north, and their leader keeps their plans in a code book. He walks the north wall. Cut him down and bring me that book.");
  }
}

sub EVENT_ITEM {
  if (plugin::check_handin(\%itemcount, 20636 => 1)) {
    quest::say("Their code book! This is worse than I feared. Glidara Myllar keeps watch by the undead marker. Take her this warning, quickly.");
    quest::summonitem(20635); # Warning to Glidara
    quest::exp(2000);
  }
  elsif (plugin::check_handin(\%itemcount, 20639 => 1)) {
    quest::say("Orders from Morin himself. You have done more for these woods than any of my scouts. Take our finest weapon, the Orc Impaler, and use it well.");
    quest::summonitem(7330); # Orc Impaler
    quest::exp(10000);
  }
  plugin::return_items(\%itemcount);
}
