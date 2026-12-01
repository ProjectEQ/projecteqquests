-- Squire Wimbley (15103) - Sir Morgan's squire

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Hello!  Good to meet you.  The road ahead is full of all sorts of nasty creatures.  If I were you, I would speak with my master, Sir Morgan.");
	end
end

function event_combat(e)
	if(e.joined) then
		e.self:Say("Sir Morgan!! Help me!!");
	end
end
