# items: 14799, 14805
# Trooper Scale Pauldron: a froglok slave given the Grayish Liquid leaves Froglok Goo for Prime Hierophant Vek

sub EVENT_ITEM {
  if (plugin::check_handin(\%itemcount, 14799 => 1)) {
    quest::emote("gulps down the grayish liquid, shudders, and collapses into a puddle of goo.");
    quest::summonitem(14805); # Froglok Goo
    quest::depop_withtimer();
  }
  plugin::return_items(\%itemcount);
}
