#right skeleton
# items: 62829, 62828, 13894, 9304, 12195, 13073, 13074
# Druid epic 1.5: Animating Heads (62828). The event from tox/38016.pl, moved onto the revamped forest's mine skeletons
# (414103 here, 414104 the other), for servers where the old Toxxulia (tox) is closed. The walk is re-mapped onto this mine:
# (-232, -1935) in the tunnel, (-234, -1885) its mouth, (-330, -1790) out in the valley. Guards added: a second
# "i will do it" while the event runs, a missing heretic pet, and the druid gone when the scroll is given.
# Needs the abandoned heretic pet (38139) and #wall_echo (38179) spawned in toxxulia (see 38139.pl).
my $success;
my $running;

sub EVENT_SAY {
  if ($class eq "Druid") {
    if ($text=~/animated heads/i) {
      quest::say("Heh, so you've heard of that, have you. Too funny if you ask me. Who would [" . quest::saylink("i want to animate a skull",false,"want") . "] to animate a skull? Darn things can't do any useful work. They can't even talk!");
      quest::settimer("d1",2);
    }
    if ($text=~/animate a skull/i) {
      quest::say("That's rich!");
      quest::settimer("d2",2);
    }
    if ($text=~/song/i) {
      quest::say("Yo ho. No sun!!");
      quest::say("A skeleton's day is never done.");
    }
    if ($text=~/i will do it/i && !$running) {
      my $start = $entity_list->GetMobByNpcTypeID(38139);
      if (!$start) {
        quest::say("That heretic pet isn't around to fool right now. Come back when it is.");
        return;
      }
      quest::say("Ya better hold this.");
      $client->SummonItem(62829); # Item: Worthless Mining Pick
      quest::settimer("pathback",1200);
      quest::moveto(-232,-1935,47.5,0,1);
      quest::depop_withtimer(414104);
      quest::settimer("movetwo",12);
      $questclient = $name;
      $success = 0;
      $running = 1;
      #tell heretic pet i've started
      $start->CastToNPC()->SignalNPC(5);
    }
  }
}

sub EVENT_TIMER {
  if ($timer eq "pathback") {
    quest::stoptimer("pathback");
    quest::stoptimer("movetwo");
    quest::stoptimer("movethree");
    quest::moveto(-234,-1885,48,0,1);
    quest::settimer("pathbacktwo",25);
  }
  if ($timer eq "pathbacktwo") {
    quest::stoptimer("pathbacktwo");
    quest::moveto(-232,-1935,47.5,0,1);
    quest::settimer("pathbackthree",18);
  }
  if ($timer eq "pathbackthree") {
    quest::stoptimer("pathbackthree");
    quest::moveto(-236,-1972,47.5,0,1);
    $running = 0;
    if ($success) {
      quest::settimer("giveitem",12);
      $success=0;
    }
  }
  if ($timer eq "giveitem") {
    quest::stoptimer("giveitem");
    my $druid = $entity_list->GetClientByName("$questclient");
    if ($druid) {
      quest::say("Well, you somehow managed to not piss off the heretic pet and you sang the song often enough, though I don't think your heart was in it. Here's the scroll you wanted. Of course an animated head just moves around. Without a soul in it, it's pretty worthless.");
      $druid->SummonItem(62828); #Animating Heads
    }
  }
  if ($timer eq "movetwo") {
    quest::stoptimer("movetwo");
    quest::moveto(-234,-1885,48,0,1);
    quest::settimer("movethree",20);
  }
  if ($timer eq "movethree") {
    quest::stoptimer("movethree");
    quest::moveto(-330,-1790,46.5,0,1);
  }
  if ($timer eq "d1") {
    quest::stoptimer("d1");
    quest::say("Don't you have some living person you can annoy?");
  }
  if ($timer eq "d2") {
    quest::stoptimer("d2");
    quest::say("You actually WANT that spell? You do know that, so far anyway, only Elia has been able to cast it, right? Not that anyone's trying all that hard. Besides, what could you possibly offer us to get you a copy of the scroll? Nothing, that's what.");
    quest::settimer("d3",2);
  }
  if ($timer eq "d3") {
    quest::stoptimer("d3");
    quest::say("Hold on there, pal. There's bound to be something that we can get from this. . . druid. Let me think about it for a minute.");
    quest::settimer("d4",2);
  }
  if ($timer eq "d4") {
    quest::stoptimer("d4");
    quest::say("Hah!");
    quest::settimer("d5",2);
  }
  if ($timer eq "d5") {
    quest::stoptimer("d5");
    quest::say("Friend, your mind was devoured by maggots years ago. You couldn't think you way out of this tunnel if your unlife depended on it.");
    quest::settimer("d6",2);
  }
  if ($timer eq "d6") {
    quest::stoptimer("d6");
    quest::say("Shut your trap already. After the centuries that we've been working here, side by side, you'd think that by now you'd have run out of stupid things to say.");
    quest::settimer("d7",2);
  }
  if ($timer eq "d7") {
    quest::stoptimer("d7");
    quest::say("Hang on, that's it! Look around you, this place is spotless and yet they make us pretend to clean up and poke at the rocks like we're doing something useful. We just want to take a break for a few hours, wander down to the beach, scare someone, maybe even feast on someone's bones or something. That's not askin' too much, is it? All you gotta do is stand here with a pick and tell that idiot heretic pet that you are on the job.");
    quest::settimer("d8",2);
  }
  if ($timer eq "d8") {
    quest::stoptimer("d8");
    quest::say("Oh, and ya gotta sing the song.");
    quest::settimer("d9",2);
  }
  if ($timer eq "d9") {
    quest::stoptimer("d9");
    quest::say("Yah, ya gotta sing the [" . quest::saylink("song") . "]. Stand right were I am and sing it a lot. If you do that, we'll get a copy of that stupid spell for ya, for all the good it will do. So [" . quest::saylink("i will do it", false, "will you do it") . "]? We don't have all day to wait for... oh, well, yeah, I guess we do.");
  }
  if ($timer eq "d10") {
    quest::stoptimer("d10");
    quest::say("We will speed up when you return our mining caps. There are falling rocks all over this place!! We could get killed!!");
  }
}

sub EVENT_SIGNAL {
  if ($signal == 1) {
    quest::settimer("pathback",1);
    $success = 1;
  }
  if ($signal == 9) {
    quest::say("We are not your pets!!");
    quest::settimer("d10",2);
  }
}

sub EVENT_ITEM {
  if (plugin::check_handin(\%itemcount, 13894 => 1)) {
    quest::say("Aye.. You cut out the middleman..  I shall reward you.. hmm..  I have not found anything. how about..  <CRACK!! SNAP!! RIPP!!>  How about something off meself?");
    quest::summonitem(quest::ChooseRandom(9304,12195,13073,13074)); # Item(s): Bone Shield (9304), Fractured Femur (12195), Bone Chips (13073), Zombie Skin (13074)
  }
  plugin::return_items(\%itemcount);
}
#END of FILE Zone:toxxulia  ID:414103 -- a_skeleton (ported from tox/38016.pl)
