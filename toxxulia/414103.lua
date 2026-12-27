-- right skeleton
-- items: 62829, 62828, 13894, 9304, 12195, 13073, 13074
-- Druid epic 1.5: Animating Heads (62828). The event from tox/38016.pl, moved onto the revamped forest's mine skeletons
-- (414103 here, 414104 the other), for servers where the old Toxxulia (tox) is closed. The walk is re-mapped onto this mine:
-- (-232, -1935) in the tunnel, (-234, -1885) its mouth, (-330, -1790) out in the valley. Guards added: a second
-- "i will do it" while the event runs, a missing heretic pet, and the druid gone when the scroll is given.
-- Needs the abandoned heretic pet (38139) and #wall_echo (38179) spawned in toxxulia (see 38139.lua).

local success = false
local running = false
local quest_client = ""

-- the skeletons' banter after "animated heads": each line, then the next timer two seconds later
local banter = {
	d1 = {"Don't you have some living person you can annoy?"},
	d2 = {"You actually WANT that spell? You do know that, so far anyway, only Elia has been able to cast it, right? Not that anyone's trying all that hard. Besides, what could you possibly offer us to get you a copy of the scroll? Nothing, that's what.", "d3"},
	d3 = {"Hold on there, pal. There's bound to be something that we can get from this. . . druid. Let me think about it for a minute.", "d4"},
	d4 = {"Hah!", "d5"},
	d5 = {"Friend, your mind was devoured by maggots years ago. You couldn't think you way out of this tunnel if your unlife depended on it.", "d6"},
	d6 = {"Shut your trap already. After the centuries that we've been working here, side by side, you'd think that by now you'd have run out of stupid things to say.", "d7"},
	d7 = {"Hang on, that's it! Look around you, this place is spotless and yet they make us pretend to clean up and poke at the rocks like we're doing something useful. We just want to take a break for a few hours, wander down to the beach, scare someone, maybe even feast on someone's bones or something. That's not askin' too much, is it? All you gotta do is stand here with a pick and tell that idiot heretic pet that you are on the job.", "d8"},
	d8 = {"Oh, and ya gotta sing the song.", "d9"},
	d10 = {"We will speed up when you return our mining caps. There are falling rocks all over this place!! We could get killed!!"},
}

function event_say(e)
	if e.other:GetClass() ~= Class.DRUID then
		return
	end
	if e.message:findi("animated heads") then
		e.self:Say("Heh, so you've heard of that, have you. Too funny if you ask me. Who would [" .. eq.say_link("i want to animate a skull", false, "want") .. "] to animate a skull? Darn things can't do any useful work. They can't even talk!")
		eq.set_timer("d1", 2 * 1000)
	end
	if e.message:findi("animate a skull") then
		e.self:Say("That's rich!")
		eq.set_timer("d2", 2 * 1000)
	end
	if e.message:findi("song") then
		e.self:Say("Yo ho. No sun!!")
		e.self:Say("A skeleton's day is never done.")
	end
	if e.message:findi("i will do it") and not running then
		local pet = eq.get_entity_list():GetMobByNpcTypeID(38139) -- abandoned heretic pet
		if not pet.valid then
			e.self:Say("That heretic pet isn't around to fool right now. Come back when it is.")
			return
		end
		e.self:Say("Ya better hold this.")
		e.other:SummonItem(62829) -- Worthless Mining Pick
		eq.set_timer("pathback", 1200 * 1000)
		e.self:MoveTo(-232, -1935, 47.5, 0, true)
		eq.depop_with_timer(414104) -- the left skeleton
		eq.set_timer("movetwo", 12 * 1000)
		quest_client = e.other:GetName()
		success = false
		running = true
		-- tell the heretic pet the event has started
		pet:CastToNPC():Signal(5)
	end
end

function event_timer(e)
	local line = banter[e.timer]
	if line then
		eq.stop_timer(e.timer)
		e.self:Say(line[1])
		if line[2] then
			eq.set_timer(line[2], 2 * 1000)
		end
	elseif e.timer == "d9" then
		eq.stop_timer("d9")
		e.self:Say("Yah, ya gotta sing the [" .. eq.say_link("song") .. "]. Stand right were I am and sing it a lot. If you do that, we'll get a copy of that stupid spell for ya, for all the good it will do. So [" .. eq.say_link("i will do it", false, "will you do it") .. "]? We don't have all day to wait for... oh, well, yeah, I guess we do.")
	elseif e.timer == "pathback" then
		eq.stop_timer("pathback")
		eq.stop_timer("movetwo")
		eq.stop_timer("movethree")
		e.self:MoveTo(-234, -1885, 48, 0, true)
		eq.set_timer("pathbacktwo", 25 * 1000)
	elseif e.timer == "pathbacktwo" then
		eq.stop_timer("pathbacktwo")
		e.self:MoveTo(-232, -1935, 47.5, 0, true)
		eq.set_timer("pathbackthree", 18 * 1000)
	elseif e.timer == "pathbackthree" then
		eq.stop_timer("pathbackthree")
		e.self:MoveTo(-236, -1972, 47.5, 0, true)
		running = false
		if success then
			eq.set_timer("giveitem", 12 * 1000)
			success = false
		end
	elseif e.timer == "giveitem" then
		eq.stop_timer("giveitem")
		local druid = eq.get_entity_list():GetClientByName(quest_client)
		if druid.valid then
			e.self:Say("Well, you somehow managed to not piss off the heretic pet and you sang the song often enough, though I don't think your heart was in it. Here's the scroll you wanted. Of course an animated head just moves around. Without a soul in it, it's pretty worthless.")
			druid:SummonItem(62828) -- Animating Heads
		end
	elseif e.timer == "movetwo" then
		eq.stop_timer("movetwo")
		e.self:MoveTo(-234, -1885, 48, 0, true)
		eq.set_timer("movethree", 20 * 1000)
	elseif e.timer == "movethree" then
		eq.stop_timer("movethree")
		e.self:MoveTo(-330, -1790, 46.5, 0, true)
	end
end

function event_signal(e)
	if e.signal == 1 then -- the heretic pet was fooled: back to work
		eq.set_timer("pathback", 1 * 1000)
		success = true
	end
	if e.signal == 9 then -- the heretic pet tells the skeletons to dig faster
		e.self:Say("We are not your pets!!")
		eq.set_timer("d10", 2 * 1000)
	end
end

function event_trade(e)
	local item_lib = require("items")

	if item_lib.check_turn_in(e.trade, {item1 = 13894}) then -- Useless Cloth Cap
		e.self:Say("Aye.. You cut out the middleman..  I shall reward you.. hmm..  I have not found anything. how about..  <CRACK!! SNAP!! RIPP!!>  How about something off meself?")
		-- Bone Shield (9304), Fractured Femur (12195), Bone Chips (13073), Zombie Skin (13074)
		e.other:QuestReward(e.self, {itemid = eq.ChooseRandom(9304, 12195, 13073, 13074)})
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

-- END of FILE Zone:toxxulia  ID:414103 -- a_skeleton (ported from tox/38016.pl)
