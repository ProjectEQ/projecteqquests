# items: 8257, 8258, 8261, 8265, 8266, 8267, 8268, 8071
# Oracle Jaarl: Paying Oracle Jaarl Respect (Bear, Wolf and Panther Fang Necklaces from Snarla the Fang), then for a necromancer or
# shaman the Rod of Ulceration from a Treant Finger, Griffon Down, a Griffon Skull and a Diseased Bear Liver.
# Reconstructed from the 2013 quest page.

sub EVENT_SAY {
  if ($text=~/hail/i) {
    quest::emote("shakes his body and his countless necklaces cause a loud rattle to echo off the stone walls. 'Hello $name. Have you come to [worship] or have you just come for a visit to view our wonderful architecture and to [pay your respects]?'");
  }
  elsif ($text=~/worship/i) {
    quest::say("Very well. You worship quietly then. May Brell Serilis bless you.");
  }
  elsif ($text=~/respects/i) {
    quest::say("You have, well then! You can pay your respects by bringing me a [present].");
  }
  elsif ($text=~/present/i) {
    quest::say("I like necklaces. I wear necklaces made from every kind of beast. The power of the beast is contained within each necklace. The more necklaces I wear, the greater my power! Bring me a Bear Fang Necklace, a Wolf Fang Necklace and a Panther Fang Necklace. This will show your devotion to the temple. Then perhaps I can do you a [favor].");
  }
  elsif ($text=~/favor/i) {
    quest::say("I see that you truly respect our temple and more importantly, myself. Since I have great power and you have given me many gifts, I am willing to give you a gift if you are skilled in the ways of the [mystic] or the [heretic].");
  }
  elsif ($text=~/mystic|heretic/i) {
    quest::say("I can make a weapon for you, one that you may use to curse your enemies with terrible illness. I require several items. The shaft of the weapon will be made from a Treant Finger. I shall cover the shaft in Griffon Down and affix a Griffon Skull to the top. Finally, I shall need a Diseased Bear Liver with which to imbue the staff with its terrible magic.");
  }
}

sub EVENT_ITEM {
  if (plugin::check_handin(\%itemcount, 8261 => 1, 8258 => 1, 8257 => 1)) {
    quest::say("Such fine necklaces! Your devotion to the temple is plain to see. Perhaps now I can do you a [favor].");
    quest::exp(1000);
  }
  elsif (($class eq "Necromancer" || $class eq "Shaman") && plugin::check_handin(\%itemcount, 8268 => 1, 8266 => 1, 8267 => 1, 8265 => 1)) {
    quest::say("The finger, the down, the skull and the liver. Watch closely as the illness takes hold of the wood. Use it well.");
    quest::summonitem(8071); # Rod of Ulceration
    quest::exp(5000);
  }
  plugin::return_items(\%itemcount);
}
