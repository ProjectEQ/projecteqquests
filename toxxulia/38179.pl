# #wall_echo (38179): druid epic 1.5, Animating Heads. tox/#wall_echo.pl, unchanged, for the singing spot beside the
# revamped forest's mine skeletons: the druid sings "Yo ho. No sun!!" then "A skeleton's day is never done." within
# 25 units, and the heretic pet (38139) hears it.
my $partone = 0;

sub EVENT_SPAWN {
  quest::set_proximity($x-25,$x+25,$y-25,$y+25, -999999, 999999, 1);
  quest::enable_proximity_say();
}

sub EVENT_PROXIMITY_SAY {
  if ($text=~/yo ho. no sun!!/i) {
    $partone = 1;
  }
  elsif ($text=~/a skeleton's day is never done./i && $partone == 1) {
    $client->Message(1,"Your voice echoes nicely from the walls.");
    $start = $entity_list->GetMobByNpcTypeID(38139);
    if ($start) {
      $moving = $start->CastToNPC();
      $moving->SignalNPC(1);
      $partone = 0;
    }
  }
  else {
    $partone = 0;
  }
}
