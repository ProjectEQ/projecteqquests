# items: 13403, 17004
# Wista: Wolf Meat for Wista (two Wolf Meat for a Large Bag). Reconstructed from the 2013 quest page.

sub EVENT_SAY {
  if ($text=~/hail/i) {
    quest::say("Hi, do ya likes eatin', or puhaps Hukulk sent ya? I makes many gud eats. Doh, sum I can'ts make cause sum tings I ain't gots. I cud makes some berry tastie stuff wid only [sum wolf meat].");
  }
  if ($text=~/wolf meat/i) {
    quest::say("Gets me two wolf meats sos I cans makes me foods. I gib ya sumting.");
  }
}

sub EVENT_ITEM {
  if (plugin::check_handin(\%itemcount, 13403 => 2)) {
    quest::say("Deez berry gud. Makes berry good suff. Me berry happy. Yous gets more bring dem ta mees. Yous takes dis and tanks fer da meats.");
    quest::summonitem(17004); # Large Bag
    quest::faction(376, 1);   # Grobb Merchants
    quest::exp(200);
  }
  plugin::return_items(\%itemcount);
}
