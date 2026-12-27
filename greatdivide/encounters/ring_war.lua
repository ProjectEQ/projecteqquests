-- 10th Ring War
-- Great Divide
-- 118173 ringtenmaster (the controller, always up), 118067 Sentry Badain, 118166 Seneschal Aldikar, 118167 Zrelik the Scout
--
-- Coldain Ring #10: Ring of Dain Frostreaver IV.
--
--   1. Dain Frostreaver IV (thurgadinb) takes the Dirk of the Dain, gives it back and asks "Can I count on your help?"; "count" gives the
--      Declaration of War (1567) (his own script).
--   2. Sentry Badain (his tower, 141, -1086) takes the Coldain Hero's Insignia Ring (30369) and the Declaration: he blows his horn, gives
--      the ring back, and walks the player to the Seneschal, who is now up by the Thurgadin zone line with his commanders (Garadain, Churn,
--      Kargin, Corbin, Dobbin) and Zrelik the Scout sitting around him; then Badain walks off towards Thurgadin and goes back to his post.
--   3. The Seneschal takes the ninth ring, gives it back with the Orders of Engagement (18511).
--   4. Zrelik takes the Orders: the war. The zone's own spawns go (condition 1 off), the Seneschal's line comes up (condition 2: the
--      Seneschal, his Royal Soldiers, the Kromrif Spearmen on the passes), the Seneschal's speech, and the waves.
--   5. 18 waves (waves 1-7 mostly level 48, 8-13 mostly 53, 14-18 mostly 58; 4-8 minutes apart, 10 before waves 8 and 14 and before
--      Narandi). The database has 13 wave conditions (3-15), each with one wave master (a Kromrif Captain, General or Warlord) and giants
--      that walk one-way grids (59, 60, 61) from the east, the south and the west to the Thurgadin zone line; the 18 waves reuse them
--      (WAVES below; a condition reused is turned off first, which depops what is left of its earlier wave). The next wave's timer starts
--      once the wave's masters are dead (or BACKSTOP after it came, so a master lost somewhere can't stall the war).
--      After wave 18: Narandi the Wretched (condition 16, south of Thurgadin).
--   6. Narandi dead: the Seneschal shouts for his head; the ninth ring and Narandi's head (1739) to the Seneschal give the Ring of Dain
--      Frostreaver IV (30385) and the Shorn Head of Narandi (1741); the Shorn Head to each commander gives one item each and the head back.
--      The tenth ring shown to the Dain gives Protection of the Dain (thurgadinb/#Dain_Frostreaver_IV.pl).
--
-- Fail: any giant arriving at the end of its walk (the Thurgadin zone line), or the Seneschal's death. The waves go, the zone comes back.
-- Reset: a failure, a GM's "end", the staging left 30 minutes without the war started, the aftermath an hour after Narandi's death, the
-- controller's spawn (every zone boot: a war cut by a reboot starts clean; its spawn conditions are saved with the zone, so they are set
-- back here) and the encounter's unload or a #reload quest. A war won and rebooted before the hand-in: the Seneschal takes Narandi's head
-- whenever he is up, so Badain's hand-in again (staging) brings him back for it.
--
-- GM (status 80+, GM flag on) to Zrelik: "start" (the war without the hand-ins), "end", "next" (the next wave now), "fast" (every
-- wait between waves 15 s), "status"; to Sentry Badain: "start" (Zrelik and the Seneschal staged and the war begun).
--
-- items: 1567, 30369, 18511, 1739, 1741, 30385, 1742, 1743, 1744, 1745, 1746

local MASTER    = 118173;
local BADAIN    = 118067;
local SENESCHAL = 118166;
local ZRELIK    = 118167;
local GARADAIN  = 118168;
local CHURN     = 118169;
local DOBBIN    = 118170;
local CORBIN    = 118171;
local KARGIN    = 118172;
local NARANDI   = 118145;

local COMMANDERS  = { GARADAIN, CHURN, DOBBIN, CORBIN, KARGIN };
local WAVE_MASTERS = { 118130, 118120, 118158 };  -- Kromrif Captain, General, Warlord
local GIANTS = { 118160, 118130, 118150, 118209, 118120, 118156, 118210, 118158 };  -- the waves' walkers (and their masters)

-- the Thurgadin zone line (zone_points greatdivide 2: -142, 59, 100); the grids end 30 from it
local GATE_X, GATE_Y, GATE_R = -125, 50, 80;

-- 18 waves from the database's 13 wave conditions (3-8 level 48 recruits and a captain, 9-12 level 53 warriors and priests and a
-- general, 13-15 level 58 veterans and high priests and a warlord). Waves 1, 8 and 14 from the south (the page), 7 the double one.
local WAVES = {
  {4}, {3}, {5}, {6}, {8}, {3, 5}, {7},
  {11}, {9}, {12}, {10}, {9}, {11},
  {13}, {15}, {14}, {13}, {15},
};
local NARANDI_CONDITION = 16;
local LAST_CONDITION    = 21;

local MINUTE    = 60 * 1000;
local FIRST     = 1 * MINUTE;    -- from the Seneschal's "TROOPS, TAKE YOUR POSITIONS!!" to wave 1
local BACKSTOP  = 15 * MINUTE;   -- the next wave comes this long after the last one at the latest
local STAGING   = 30 * MINUTE;   -- Badain's horn to Zrelik's orders
local AFTERMATH = 60 * MINUTE;   -- Narandi's death to the reset (the hand-ins)
local FAST      = 15 * 1000;     -- every wait between waves, once a GM says "fast"

local state = "idle";            -- idle | staging | war | won
local wave = 0;                  -- the waves spawned so far (19: Narandi)
local masters_left = 0;
local fast = false;
local leader = "";               -- who started it (Badain's hand-in)
local badain_leg = 0;            -- 1: walking to the Seneschal, 2: walking off to Thurgadin

local function master()
  return eq.get_entity_list():GetMobByNpcTypeID(MASTER);
end

local function master_timer(name, ms)
  local m = master();
  if (m.valid) then
    eq.stop_timer(name, m);
    eq.set_timer(name, (fast and name == "wave") and FAST or ms, m);
  end
end

local function master_stop(name)
  local m = master();
  if (m.valid) then
    eq.stop_timer(name, m);
  end
end

local function seneschal()
  return eq.get_entity_list():GetMobByNpcTypeID(SENESCHAL);
end

-- the wait before wave n (n = 19: Narandi)
local function delay(n)
  if (n == 8 or n == 14 or n == #WAVES + 1) then
    return 10 * MINUTE;
  elseif (n <= 7) then
    return math.random(4 * 60, 6 * 60) * 1000;
  end
  return math.random(5 * 60, 8 * 60) * 1000;
end

-- (every spawn condition is set on this zone's own instance, eq.get_zone_instance_id(): with 0, a war in an instance of the Great Divide
-- would turn the conditions of the open zone on and off)
-- every condition back as the zone has it outside the war: its own spawns up, the war's down
function Stop_Event()
  eq.spawn_condition("greatdivide", eq.get_zone_instance_id(), 1, 1);
  for c = 2, LAST_CONDITION do
    eq.spawn_condition("greatdivide", eq.get_zone_instance_id(), c, 0);
  end
end

local function depop_staged()
  eq.depop_all(ZRELIK);
  eq.depop_all(SENESCHAL);
  for _, id in ipairs(COMMANDERS) do
    eq.depop_all(id);
  end
end

local function reset(why)
  for _, t in ipairs({ "wave", "backstop", "staging", "aftermath" }) do
    master_stop(t);
  end
  Stop_Event();
  depop_staged();
  eq.debug("ring_war: reset (" .. why .. ") from " .. state .. " at wave " .. wave, 1);
  state = "idle";
  wave = 0;
  masters_left = 0;
  fast = false;
  leader = "";
end

local function fail(why)
  if (state ~= "war") then
    return;
  end
  eq.zone_emote(MT.Red, "The forces defending the Grand Citadel of Thurgadin have failed, the Kromrif have overrun the first and oldest race.  The age of the dwarf has come to an end...");
  reset("failed: " .. why);
end

-- the Seneschal (not yet the war's: Seneschal_Spawn says nothing while staging), his commanders sitting around him, Zrelik beside him
local function stage()
  eq.unique_spawn(SENESCHAL, 0, 0, -111, 1, 99, 253);
  eq.unique_spawn(GARADAIN, 0, 0, -122, -14, 99, 40);
  eq.unique_spawn(CHURN,    0, 0, -100, -14, 99, 470);
  eq.unique_spawn(KARGIN,   0, 0, -126, -28, 99, 100);
  eq.unique_spawn(CORBIN,   0, 0, -96,  -28, 99, 412);
  eq.unique_spawn(DOBBIN,   0, 0, -111, -36, 99, 0);
  eq.unique_spawn(ZRELIK,   0, 0, -98,  6,   99, 253);
  for _, id in ipairs(COMMANDERS) do
    local c = eq.get_entity_list():GetMobByNpcTypeID(id);
    if (c.valid) then
      c:SetAppearance(1);  -- sitting
    end
  end
  local g = eq.get_entity_list():GetMobByNpcTypeID(GARADAIN);
  local s = seneschal();
  local ch = eq.get_entity_list():GetMobByNpcTypeID(CHURN);
  if (g.valid and s.valid and ch.valid) then
    g:Say("With all due respect, Seneschal, I feel my men are best suited for the eastern post. If the outlander has rounded up enough soldiers to hold 'em off from the south then they'll definitely test us in the gorge. We'll be needin' a solid defense there.");
    s:Say("Very well, Garadain, the eastern post is yours. I'll place Kargin and his bowmen on the hill to the west, and Churn, you'll station your troops up near the caves just past them.");
    ch:Say("Understood sir.");
  end
  state = "staging";
  master_timer("staging", STAGING);
end

local function spawn_next_wave()
  master_stop("wave");
  master_stop("backstop");
  if (state ~= "war") then
    return;
  end
  wave = wave + 1;
  if (wave <= #WAVES) then
    local conds = WAVES[wave];
    for _, c in ipairs(conds) do
      if (eq.get_spawn_condition("greatdivide", eq.get_zone_instance_id(), c) ~= 0) then
        eq.spawn_condition("greatdivide", eq.get_zone_instance_id(), c, 0);  -- (reused: what is left of its earlier wave goes)
      end
      eq.spawn_condition("greatdivide", eq.get_zone_instance_id(), c, 1);
    end
    masters_left = #conds;
    master_timer("backstop", BACKSTOP);
    eq.debug("ring_war: wave " .. wave .. " (conditions " .. table.concat(conds, ",") .. ")", 1);
  elseif (wave == #WAVES + 1) then
    eq.spawn_condition("greatdivide", eq.get_zone_instance_id(), NARANDI_CONDITION, 1);
    eq.debug("ring_war: Narandi", 1);
  end
end

local function start_war()
  if (state == "war" or state == "won") then
    return false;
  end
  master_stop("staging");
  -- the staged Seneschal makes way for condition 2's, who gives the speech as he comes
  eq.depop_all(SENESCHAL);
  state = "war";
  wave = 0;
  masters_left = 0;
  eq.spawn_condition("greatdivide", eq.get_zone_instance_id(), 1, 0);
  eq.spawn_condition("greatdivide", eq.get_zone_instance_id(), 2, 1);
  for _, id in ipairs(COMMANDERS) do
    local c = eq.get_entity_list():GetMobByNpcTypeID(id);
    if (c.valid) then
      c:SetAppearance(0);  -- standing
    end
  end
  master_timer("wave", FIRST);
  return true;
end

function Master_Spawn(e)
  -- every boot: a war cut short by a reboot or a zone shutdown starts clean (its conditions were saved with the zone)
  reset("the controller's spawn");
end

function Master_Signal(e)
  -- (the old signals, kept for anything that still sends them: 1 the war, 2 a wave master dead)
  if (e.signal == 1) then
    start_war();
  elseif (e.signal == 2) then
    masters_left = 0;
    master_timer("wave", delay(wave + 1));
  end
end

function Master_Timer(e)
  eq.stop_timer(e.timer);
  if (e.timer == "wave") then
    spawn_next_wave();
  elseif (e.timer == "backstop") then
    if (state == "war" and wave <= #WAVES) then
      eq.debug("ring_war: wave " .. wave .. "'s masters not dead after the backstop: the next wave", 1);
      spawn_next_wave();
    end
  elseif (e.timer == "staging") then
    if (state == "staging") then
      reset("staging timed out");
    end
  elseif (e.timer == "aftermath") then
    if (state == "won") then
      reset("aftermath over");
    end
  elseif (e.timer == "reloaded") then
    reset("a quest reload");
  end
end

-- Sentry Badain: the ninth ring and the Declaration of War
function Badain_Trade(e)
  local item_lib = require("items");
  if (item_lib.check_turn_in(e.trade, {item1 = 30369, item2 = 1567})) then
    if (state ~= "idle") then
      e.self:Say("The Kromrif are already upon us, " .. e.other:GetName() .. "! Report to the Seneschal at once!");
      e.other:SummonItem(30369); -- Item: Coldain Hero's Insignia Ring
      e.other:SummonItem(1567); -- Item: Declaration of War
      return;
    end
    e.self:Emote("breathes deeply and blows into an ornate horn. The sound echos through the mountain pass. All local inhabitants scurry to take cover.");
    e.self:Say("I'll be right with you, " .. e.other:GetName() .. ".");
    e.other:SummonItem(30369); -- Item: Coldain Hero's Insignia Ring
    leader = e.other:GetName();
    stage();
    e.self:Say("Excellent! All of your commanders have reported to the Dain, and none too soon mind you. We are getting reports of Kromrif troop movement in the area and final preparations must be made. Follow me and the Seneschal will brief you.");
    badain_leg = 1;
    e.self:MoveTo(-104, -6, 99, 253, true);
  end
  item_lib.return_items(e.self, e.other, e.trade);
end

function Badain_Say(e)
  if (e.other:Admin() >= 80 and e.other:GetGM() and e.message:findi("start")) then
    if (state == "idle") then
      stage();
    end
    start_war();
  end
end

-- (arrivals read in 2D: a walk's end can sit on a floor above or below the point asked, e.g. on the arch over the zone line)
local function near2d(m, x, y, r)
  local dx, dy = m:GetX() - x, m:GetY() - y;
  return dx * dx + dy * dy < r * r;
end

function Badain_Waypoint(e)
  if (badain_leg == 1 and near2d(e.self, -104, -6, 25)) then
    badain_leg = 2;
    local s = seneschal();
    e.self:Say("Excuse me, Seneschal Aldikar, you instructed me to report to you when the outlander returned. I have brought " .. (leader ~= "" and leader or "him") .. ".");
    if (s.valid) then
      s:Say("Perfect timing outlander, please be seated and listen carefully. Badain, yer dismissed.");
    end
    e.self:Say("Sir, yessir!");
    if (s.valid) then
      s:Say("We knew the day might come when the Kromrif would discover the location of our beloved city. It was only prudent for there to be a plan for such a circumstance. In light of recent developments, however, our plans have been adjusted. Outlander, the Dain has appointed you to lead our armies in defense of Thurgadin.");
      s:Say("I will stand here with a handful of men as a final line of defense. Should I fall, all will be lost. You will have these men and their soldiers to command. Use them wisely, you will be richly rewarded if your forces are able to keep them alive.");
      s:Say("The leader of this invasion is a powerful Kromrif named Narandi. Rumor has it that he is more powerful than any ten of his peers. He must fall. When he is slain you must show his head and the ninth ring to me.");
      s:Say("Scout Zrelik here will follow you and serve as your herald. He will relay your orders to the troops. Show me your ninth ring now to verify your identity and I will give you the orders to memorize.");
    end
    -- (the next walk from a timer: a MoveTo given in the arrival itself is undone as the server ends the quest's walk after the event,
    -- zone/mob_ai.cpp AI_SetupNextWaypoint, and its arrival never comes)
    eq.set_timer("badain_leave", 3000);
  elseif (badain_leg == 2 and near2d(e.self, -113, 45, 25)) then
    badain_leg = 0;
    eq.stop_timer("badain_gone");
    e.self:Depop(true);  -- (back at his post when his spawn point's timer is up)
  end
end

function Badain_Timer(e)
  eq.stop_timer(e.timer);
  if (e.timer == "badain_leave") then
    e.self:MoveTo(-113, 45, 100, 0, true);  -- (the grids' end by the zone line, on the ground)
    eq.set_timer("badain_gone", 2 * MINUTE);
  elseif (e.timer == "badain_gone") then
    badain_leg = 0;
    e.self:Depop(true);  -- (his walk off didn't end: gone anyway)
  end
end

-- Seneschal Aldikar: the ninth ring for the Orders of Engagement (staging); the ninth ring and Narandi's head for the tenth ring
function Seneschal_Trade(e)
  local item_lib = require("items");
  if (item_lib.check_turn_in(e.trade, {item1 = 30369, item2 = 1739})) then  -- (whenever he's up: the head is one a kill)
    e.self:Emote("unsheathes a knife and shaves the beard from Narandi's face and returns the head to you, 'The Dain will require the beard for his trophy room, please accept this ring on his behalf. May its effect aid you as you have aided us. Be certain to present the ring to the Dain when you're in town. If you remain an ally he will be most gracious, but be warned, if you fall from his good graces he will keep the ring.'");
    e.other:Faction(406, 100); -- Faction: Coldain
    e.other:Faction(405, 100); -- Faction: Dain Frostreaver IV
    e.other:Faction(448, -100); -- Faction: Kromzek
    e.other:Faction(419, -100); -- Faction: Kromrif
    e.other:SummonItem(30385); -- Item: Ring of Dain Frostreaver IV
    e.other:SummonItem(1741); -- Item: Shorn Head of Narandi
  elseif (state == "staging" and item_lib.check_turn_in(e.trade, {item1 = 30369})) then
    e.self:Say("Commit these orders to memory, " .. e.other:GetName() .. ", have them ready to speak at a moment's notice. When you are finished memorizing, repeat them to me. Tell your soldiers to prepare themselves. When the orders are handed to Zrelik we will take up our positions.");
    e.other:SummonItem(30369); -- Item: Coldain Hero's Insignia Ring
    e.other:SummonItem(18511); -- Item: Orders of Engagement
  end
  item_lib.return_items(e.self, e.other, e.trade);
end

function Seneschal_Spawn(e)
  if (state ~= "war") then
    return;  -- (staged before the war: the speech is the war's)
  end
  e.self:Shout(" 'Good citizens of Thurgadin, hear me! Our city, our people, our very lives are in danger this day. The Kromrif are at this very moment marching towards us in an offensive they hope will bring about our demise...' ");

  e.self:Shout(" 'I hereby command, by authority of Dain Frostreaver the Fourth, that all able bodied Coldain fight to the death in defense of our land. Children, disabled citzens, and unseasoned travellers are advised to evacuate immediately!' ");

  e.self:Shout(" 'My fellow soldiers, take heart! For we are not alone in this endeavor. One among us, an outlander, has earned the title Hero of the Dain for valiant service to our people. This newcomer has brought with him allies that will fight alongside you to help bring about our victory.' ");

  e.self:Shout(" 'My friends... Brell did not place us here so many centuries ago to be slaughtered by these heathens. Nor did our forefather, Colin Dain, sacrifice himself simply to have us fail here now. Through these events we were brought to this day to test our strength and our faith.' ");

  e.self:Shout(" 'Will we be shackled together to slave away in Kromrif mines or will we stand united and feed these beasts Coldain blades? By Brell, I promise you, it is better to die on our feet than to live on our knees!' ");

  e.self:Shout(" 'TROOPS, TAKE YOUR POSITIONS!!' ");
end

function Seneschal_Death(e)
  fail("the Seneschal died");
end

-- a wave's master: which wave it came with (its death counts only for that wave)
function WaveMaster_Spawn(e)
  e.self:SetEntityVariable("ring_war_wave", tostring(wave));
end

function WaveMaster_Death(e)
  if (state ~= "war" or tonumber(e.self:GetEntityVariable("ring_war_wave")) ~= wave) then
    return;
  end
  masters_left = masters_left - 1;
  if (masters_left <= 0) then
    master_stop("backstop");
    master_timer("wave", delay(wave + 1));
  end
end

-- a giant at the end of its walk: it got past the defence to Thurgadin
function Giant_Waypoint(e)
  if (state ~= "war") then
    return;
  end
  local dx, dy = e.self:GetX() - GATE_X, e.self:GetY() - GATE_Y;
  if (dx * dx + dy * dy < GATE_R * GATE_R) then
    fail(e.self:GetCleanName() .. " reached Thurgadin");
  end
end

function Narandi_Spawn(e)
  e.self:Shout("So you have defeated my foot soldiers, now come and face me you vile, filthy dwarven rabble...");
end

function Narandi_Death(e)
  if (state ~= "war") then
    return;
  end
  e.self:Say("Rallos! Please accept my soul... I pray that you may find me worthy.");
  state = "won";
  master_stop("wave");
  master_stop("backstop");
  -- the waves and Narandi's condition off, the zone's own spawns back; the Seneschal (condition 2) stays for the hand-ins
  for c = 3, LAST_CONDITION do
    eq.spawn_condition("greatdivide", eq.get_zone_instance_id(), c, 0);
  end
  eq.spawn_condition("greatdivide", eq.get_zone_instance_id(), 1, 1);
  local s = seneschal();
  if (s.valid) then
    s:Shout("Outlander! You've done it! The Kromrif invasion has been frustrated! Bring me the head of Narandi and your Hero's ring.");
  end
  master_timer("aftermath", AFTERMATH);
end

-- Zrelik the Scout: the Orders of Engagement start the war; the orders to the troops; a GM's controls
function Zrelik_Trade(e)
  local item_lib = require("items");
  if (state == "staging" and item_lib.check_turn_in(e.trade, {item1 = 18511})) then
    e.self:Say("At yer service, " .. e.other:GetName() .. ". Remember now, before issuing me an order ya must disengage from any combat and be sure yer speakin to me. I advise you to avoid combat at all costs, your leadership is crucial.");
    start_war();
  end
  item_lib.return_items(e.self, e.other, e.trade);
end

local function call(id, x, y, z)
  local c = eq.get_entity_list():GetNPCByNPCTypeID(id);
  if (c.valid) then
    c:MoveTo(x, y, z, 0, true);
  end
end

function Zrelik_Say(e)
  local x, y, z = e.other:GetX(), e.other:GetY(), e.other:GetZ();
  if (state == "war") then
    if (e.message:findi("for the dain, attack")) then
      e.self:Shout("All able Coldain, come to me at once!");
      for _, id in ipairs(COMMANDERS) do
        call(id, x, y, z);
      end
    elseif (e.message:findi("churn protect me")) then
      e.self:Shout("Churn, get yer men and c'mere on the double! " .. e.other:GetName() .. " needs ye!");
      call(CHURN, x, y, z);
    elseif (e.message:findi("corbin, attack")) then
      e.self:Shout(e.other:GetName() .. " is in need of yer help Corbin. Bring yer men!");
      call(CORBIN, x, y, z);
    elseif (e.message:findi("garadain to my side")) then
      e.self:Shout("Garadain, " .. e.other:GetName() .. " needs ye at once!");
      call(GARADAIN, x, y, z);
    elseif (e.message:findi("dobbin assist me")) then
      call(DOBBIN, x, y, z);
    end
  end
  if (e.other:Admin() >= 80 and e.other:GetGM()) then
    if (e.message:findi("end")) then
      reset("a GM's end");
    elseif (e.message:findi("start")) then
      if (state == "idle") then
        stage();
      end
      start_war();
    elseif (e.message:findi("next")) then
      spawn_next_wave();
    elseif (e.message:findi("fast")) then
      fast = true;
      e.self:Say("Every wait 15 seconds.");
    elseif (e.message:findi("status")) then
      e.self:Say("state " .. state .. ", wave " .. wave .. " of " .. #WAVES .. ", masters left " .. masters_left .. (fast and ", fast" or ""));
    end
  end
end

-- Hand in.: Shorn Head of Narandi (1741)
-- Get back: Crown of Narandi (1746)
-- Get back: Shorn Head of Narandi (1741)
function Churn_Trade(e)
  local item_lib = require("items");
  if (item_lib.check_turn_in(e.trade, {item1 = 1741})) then
    e.other:SummonItem(1741); -- Item: Shorn Head of Narandi
    e.other:SummonItem(1746); -- Item: Crown of Narandi

    e.self:Emote("pries a crown from the head of Narandi, 'The halls of Thurgadin will echo with praises to you for as long as we grace the face of this land. May this crown serve you well. Honor through battle!' ");

    e.self:Depop();
  end

  item_lib.return_items(e.self, e.other, e.trade);
end

-- Hand in.: Shorn Head of Narandi (1741)
-- Get back: Eye of Narandi (1745)
-- Get back: Shorn Head of Narandi (1741)
function Kargin_Trade(e)
  local item_lib = require("items");
  if (item_lib.check_turn_in(e.trade, {item1 = 1741})) then
    e.other:SummonItem(1741); -- Item: Shorn Head of Narandi
    e.other:SummonItem(1745); -- Item: Eye of Narandi

    e.self:Emote("picks up a stick and hits the back of the dismembered head with all his might, knocking one of its eyes out of the socket, 'Bastard killed my brother! Hope his ghost felt that one!' ");

    e.self:Depop();
  end

  item_lib.return_items(e.self, e.other, e.trade);
end

-- Hand in.: Shorn Head of Narandi (1741)
-- Get back: Earring of the Frozen Skull (1744)
-- Get back: Shorn Head of Narandi (1741)
function Corbin_Trade(e)
  local item_lib = require("items");
  if (item_lib.check_turn_in(e.trade, {item1 = 1741})) then
    e.other:SummonItem(1741); -- Item: Shorn Head of Narandi
    e.other:SummonItem(1744); -- Item: Earring of the Frozen Skull

    e.self:Emote("unhooks a glowing earring from Narandi's shorn head, 'Hmm, this looks like something special. Take it, " .. e.other:GetName() .. ", you've earned it! Be well.' ");

    e.self:Depop();
  end

  item_lib.return_items(e.self, e.other, e.trade);
end

-- Hand in.: Shorn Head of Narandi (1741)
-- Get back: Faceguard of Bentos the Hero (1743)
-- Get back: Shorn Head of Narandi (1741)
function Dobbin_Trade(e)
  local item_lib = require("items");
  if (item_lib.check_turn_in(e.trade, {item1 = 1741})) then
    e.other:SummonItem(1741); -- Item: Shorn Head of Narandi
    e.other:SummonItem(1743); -- Item: Faceguard of Bentos the Hero

    e.self:Emote("gives a gentle, warm smile and slight nod of his head in warm welcoming, 'Good day to you, " .. e.other:GetName() .. ", and welcome to the district of Selia. We are children of the light -- beings who valiantly uphold the ways of honor, valor, and merits of goodly faith and virtue. Rather, we are crusaders of these things, collectively comprising the beacon of these traits within the universe in our position in New Tanaan. We are quite pleased to have you approach us with such confidence -- perhaps the inner light has brought you to us, seeking a way to unlock the purity of these merits that you faintly mirror now. If you are seeking council in the ways of enchantments, then I would be more than pleased and honored to aid you where I can, my friend.'");

    e.self:Depop();
  end

  item_lib.return_items(e.self, e.other, e.trade);
end

-- Hand in.: Shorn Head of Narandi (1741)
-- Get back: Choker of the Wretched (1742)
-- Get back: Shorn Head of Narandi (1741)
function Garadain_Trade(e)
  local item_lib = require("items");
  if (item_lib.check_turn_in(e.trade, {item1 = 1741})) then
    e.other:SummonItem(1741); -- Item: Shorn Head of Narandi
    e.other:SummonItem(1742); -- Item: Choker of the Wretched

    e.self:Emote("removes a choker from the severed head and returns both items to you, 'Congratulations on your victory, " .. e.other:GetName() .. ". I couldn't have done a better job myself. May Brell protect and watch over you and your friends. Farewell.'");

    e.self:Depop();
  end

  item_lib.return_items(e.self, e.other, e.trade);
end

function event_encounter_load(e)
  eq.register_npc_event('ring_war', Event.spawn,          MASTER, Master_Spawn);
  eq.register_npc_event('ring_war', Event.signal,         MASTER, Master_Signal);
  eq.register_npc_event('ring_war', Event.timer,          MASTER, Master_Timer);

  eq.register_npc_event('ring_war', Event.trade,          BADAIN, Badain_Trade);
  eq.register_npc_event('ring_war', Event.waypoint_arrive, BADAIN, Badain_Waypoint);
  eq.register_npc_event('ring_war', Event.say,            BADAIN, Badain_Say);
  eq.register_npc_event('ring_war', Event.timer,          BADAIN, Badain_Timer);

  eq.register_npc_event('ring_war', Event.say,            ZRELIK, Zrelik_Say);
  eq.register_npc_event('ring_war', Event.trade,          ZRELIK, Zrelik_Trade);

  eq.register_npc_event('ring_war', Event.spawn,          SENESCHAL, Seneschal_Spawn);
  eq.register_npc_event('ring_war', Event.trade,          SENESCHAL, Seneschal_Trade);
  eq.register_npc_event('ring_war', Event.death_complete, SENESCHAL, Seneschal_Death);

  -- the wave masters: Kromrif Captain, General, Warlord
  for _, id in ipairs(WAVE_MASTERS) do
    eq.register_npc_event('ring_war', Event.spawn,          id, WaveMaster_Spawn);
    eq.register_npc_event('ring_war', Event.death_complete, id, WaveMaster_Death);
  end
  -- every walker: at the end of its walk (the Thurgadin zone line) the war is lost
  for _, id in ipairs(GIANTS) do
    eq.register_npc_event('ring_war', Event.waypoint_arrive, id, Giant_Waypoint);
  end

  eq.register_npc_event('ring_war', Event.death_complete, NARANDI, Narandi_Death);
  eq.register_npc_event('ring_war', Event.spawn,          NARANDI, Narandi_Spawn);

  -- the commanders: the Shorn Head of Narandi
  eq.register_npc_event('ring_war', Event.trade,          CHURN, Churn_Trade);
  eq.register_npc_event('ring_war', Event.trade,          KARGIN, Kargin_Trade);
  eq.register_npc_event('ring_war', Event.trade,          CORBIN, Corbin_Trade);
  eq.register_npc_event('ring_war', Event.trade,          DOBBIN, Dobbin_Trade);
  eq.register_npc_event('ring_war', Event.trade,          GARADAIN, Garadain_Trade);
  -- A #reload quest drops the old copy without its unload (zone/lua_parser.cpp ReloadQuests) and this one starts idle: a war or a
  -- staging in progress would keep its conditions and NPCs with no script running them. With the controller up (a reload,
  -- not a boot: at a boot its spawn resets) the zone is reset two seconds after the load; a war under way is lost.
  if (master().valid) then
    master_timer("reloaded", 2000);
  end
end

function event_encounter_unload(e)
  reset("the encounter's unload");
end
