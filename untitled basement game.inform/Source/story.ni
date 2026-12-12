"Monsters in the Basement" by Adam Biltcliffe

The release number is 2.

Include Basic Screen Effects by Emily Short.

Use unabbreviated object names.

The set pronouns from items in room descriptions rule is not listed in any rulebook.

The taking action has a thing called the prior burden.

Setting action variables for taking:
	Now the prior burden is a random carried thing.

First carry out taking something:
	If the prior burden is not nothing, silently try dropping the prior burden.
	
Report taking something:
	If the prior burden is not nothing, say "[first time]One thing you've learned from your time dealing with monsters that want to eat your face is that people who lumber around with both hands full are almost always the first to get dragged screaming into something's fanged maw. [only]You [if a monster is not nowhere]drop [the prior burden] and grab [the noun] instead[otherwise]set down [the prior burden] before picking up [the noun][end if]." instead.

The parser error internal rule response (E) is "Either that isn't here, or it's not relevant to defeating the monster."

The parser error internal rule response (N) is "[limited parser text]".

The description of the player is "You're apparently what passes in these parts for a professional monster hunter, which is not news that would fill your mother with joy if she were still around to hear about it."

To say limited parser text:
	Say "This is a limited parser game. You can move around using commands like NORTH or N, you can LOOK or take INVENTORY, you can EXAMINE things, TAKE them and DROP them again. You can SHOW things to Annie and PUT them in the furnace if you think they're secretly monster eggs in disguise. [if the fight is on]And when it comes to it, you can ATTACK any monsters that make an appearance[otherwise]And hopefully you won't need to ATTACK any monsters[end if].[run paragraph on]";

Before doing something:
	If the current action is going or waiting or looking or taking inventory or examining or showing something to someone or taking or dropping or burning or inserting something into something or vaguely attacking or attacking something with something or vaguely shooting or shooting something with something:
		continue the action;
	Say limited parser text;
	Say paragraph break;
	Stop the action.

To decide whether the fight is on:
	If the flying menace is not nowhere, decide yes;
	If the flying menace is defeated, decide yes;
	Decide no.

To decide whether Paul is your brother:
	If the gelatinous mass is defeated:
		Decide no;
	Decide yes.

A thing can be mundane or evil. A thing is usually mundane. A thing can be dangerous. A thing is usually not dangerous. A thing can be suspicious. A thing is usually not suspicious. A dangerous thing is usually suspicious. An evil thing is usually suspicious. A thing has some text called the revelation. A thing can be irrelevant.

A thing can be examined or unexamined. A thing is usually unexamined. Carry out examining something: now the noun is examined; continue the action.

A thing can be compared or uncompared. A thing is usually uncompared.

Foot of stairs is a room. It is down from Top of stairs. "You're at the foot of the stairs that lead down from the house proper. The basement is gloomy, but as well as the stairs leading up, there is a doorway in the southwest corner leading to a storage area and one to the south leading to the room with the furnace. A narrow crawlspace opens low down in the east wall."

Top of stairs is a room. "There's a sort of wooden platform here above the basement proper. The door back into the house is in the north wall."

Instead of going north in Top of stairs:
	If Paul is your brother:
		Say "Paul has got things covered out there - or at least, you hope he has, because once again you just have to hope he does his job right or you're both going to be devoured.";
	Otherwise:
		Say "You need to end things down here first."

In Top of stairs is a scenery thing called the door back into the house. The description of the door back into the house is "It's closed, and unfortunately needs to stay that way until this is over."

The staircase itself is a backdrop. It is irrelevant scenery. It is in Top of stairs and Foot of stairs. Understand "stair" or "stairs" as the staircase itself.

Storage area is a room. It is southwest of Foot of stairs. "This is a dark, claustrophobic room densely packed with cheap shelving units. The basement staircase is back to the northeast and a doorway to the east leads to the furnace."

Some shelves are irrelevant scenery in Storage area. Understand "shelving" or "units" or "shelf" as the shelves.

Crawlspace is a room. It is east of Foot of stairs. "You're hunched in a low space adjoining the basement proper, which lies back to the west. You have to contort yourself to avoid banging your face into pipes and ductwork. One time when you were kids, Paul tried to hide in here and got himself stuck between two pipes, and your dad had to crawl in here to haul him out[unless Paul is your brother]. Or at least, that's what you recalled until a few minutes ago[end if]."

Some pipework is irrelevant scenery in Crawlspace. Understand "pipe" or "pipes" or "duct" or "ducts" or "ductwork" as the pipework.

Furnace Room is a room. It is south from Foot of Stairs and east from Storage Area. "This is a big square room whose only purpose, pretty much, is to house the furnace which [if the furnace is in Furnace Room]stands[else]used to stand[end if] in its centre. Doorways open to the north and west."

A super soaker is a dangerous thing in Storage Area. "A bright green plastic super soaker sits on one of the shelves." The description is "This is a bright green plastic water pistol, except 'pistol' is the wrong word because it's actually some kind of overengineered monstrosity that sprays out its contents with the force of a jackhammer. It's filled with an evil-smelling energy drink from the local discount supermarket[if Paul is your brother] which Paul claimed would drive away demons[end if]." The revelation is "'You told me that it's for driving away demons,' says Annie. 'Is it still full of that awful orange drink?'[paragraph break]'Don't knock it until you've tried it,' you say.[paragraph break]'I did try it,' says Annie, 'and I couldn't pee for three days.'".

An axe is a dangerous thing in Furnace Room. The description is "A fire axe is a thing, right? This must be a fire axe. Why else would someone leave it sitting next to the furnace?" The revelation is "'I told you that you don't need a fire axe,' says Annie. 'That's for getting into burning buildings. But you keep leaving it lying around down here anyway.'".

A cattle prod is a dangerous thing in Crawlspace. "Nestled underneath some ducting is an electric cattle prod." The description is "You bought this from a Korean shopping site of dubious repute. It came disassembled and the accompanying instructions just came up with a skull and crossbones when you put them into an online translator." The revelation is "'I still don't think that thing is safe,' says Annie. 'How many times did you shock yourself while you were trying to screw it together?'[paragraph break]'It would have been fine if it screwed in clockwise like everything else on earth,' you mutter, wincing at the memory.".

A creepy doll is a suspicious thing in Storage Area. "Pride of place is given to a grinning, child-size Victorian doll." The description is "This was a memento from one of your early monster-hunting cases. The owner called you [if Paul is your brother]and Paul [end if]in insisting that the doll was haunted. It turned out that the guy had murdered his mother-in-law and her ghost was haunting his air conditioning unit. The case ended with the whole house going up in flames; ironic that the doll was one of the few things saved from the blaze." The revelation is "'You told me that that came from one of your first cases,' says Annie. 'The guy with the supposedly haunted AC, right?'[paragraph break]'It was genuinely haunted,' you say.".

A music box is a suspicious thing in Furnace Room. "A music box sits discarded in the corner." The description is "This belonged to your [if Paul is your brother]and Paul's [end if]grandmother, and there's nothing supernatural or sinister about it, but there's a bent tine inside it somewhere that means that the third note in every bar is sharp by just enough to set your teeth on edge." The revelation is "'I still think you should be taking better care of your grandma's stuff', says Annie. 'I don't think it's as out of tune as you keep claiming.'[paragraph break]'Once you hear it, you can't unhear it,' you say, shaking your head.".

A sack of potatoes is a suspicious thing in Foot of Stairs. The description is "It's a regular sack which, as far as you remember, contains potatoes. You haven't been able to check for a long time because the neck of the sack is tied tight with some kind of twine that leaves your hands raw and bleeding every time you try to work it loose." The revelation is "'You told me you got a bulk deal on potatoes at the farmer's market,' says Annie. 'But I don't understand why you bought them when you don't even know how to cook.'".

A briefcase is an evil thing in Crawlspace. "A briefcase sits in the middle of the floor." The description is "You originally bought this as an accessory for a fancy dress costume. Since you found yourself involved with the supernatural on a regular basis, you've had to use it occasionally for carrying around occult tomes too sinister-looking to be borne openly." The revelation is "'I bought that for you as a present,' says Annie. 'The one time you were dallying with giving up on the monster-hunting gig and getting a boring job in an office. And yet you've never even used it,' she adds, accusingly.". Understand "case" as the briefcase.

A rabbit onesie is an evil thing in Top of Stairs. "An adult-sized rabbit onesie hangs beside the door." The description is "Paul gave you this as a birthday present when you went through your ill-fated Donnie Darko phase." The revelation is "'Don't remind me about that,' says Annie. 'You came back wearing it after a drunken night out and we never even figured out who it belonged to. Not your finest hour.'".

A remote-controlled car is an evil thing in Foot of Stairs. The description is "This was delivered in error when you were trying to buy a remote-controlled detonator as part of an extremely risky plan for catching a sasquatch. You've never used it." The revelation is "'That was yours from when you were a kid, right?' asks Annie. 'I guess your parents must have stashed it down here after you stopped playing with it?'".

Instead of doing something with irrelevant scenery: 
	Say "You don't need to pay attention to [the noun] right now."

Annie is a woman in Foot of Stairs. "[Annie locale text]". The description is "Annie is your girlfriend, or maybe your fiancé, except that part is kind of contentious some of the time. She doesn't really appreciate being drawn into your and Paul's monster-hunting escapades, but it happens often enough anyway, and she tolerates it because she loves you. Better not to question why."

Instead of taking Annie: say "Now is not an appropriate time for trying to sweep Annie off her feet, and you'd probably end up hurting one or both of you anyway."

To say Annie locale text:
	If a monster (called M) is in the location:
		say "Annie stares in alarm at [the M].[run paragraph on]";
	Otherwise:
		say "Annie is here, glancing around intently.[run paragraph on]"

A furnace is a container in Furnace Room. The furnace is scenery. The description is "It's a huge old metal furnace with a fire blazing inside. You've run across a lot of monsters, cryptids, demons and other things that mean you ill over the last few years, but very few of them have been able to tolerate the inside of a furnace for long." 

A monster is a kind of person. A monster can be defeated or undefeated. A monster is usually undefeated. A monster has a number called the hunger. The hunger of a monster is usually 0. Understand "monster" or "beast" or "thing" or "shape" or "creature" as a monster.

A tentacled horror is a monster. "A frantic, evil mass of writhing tentacles whips about the room." The description is "You can't make out whether there's anything at the centre of the mass of purple tentacles, because they're whipping back and forth too fast and they're too intent on tearing your arms off." Understand "mass of/--" or "tentacle" or "tentacles" or "writhing" or "limb" or "limbs" as the tentacled horror.

A gelatinous mass is a monster. "The room is almost filled with a bubbling, fetid gelatinous mass." The description is "Like a huge gobbet of phlegm or mucus, quivering with malicious anticipation as it tries to envelop you." Understand "tendril" or "tendrils" or "huge" or "stinking" or "phlegm" or "mucus" or "gobbet" or "bulk" as the gelatinous mass.

A flying menace is a monster. "The monster that emerged from the furnace beats its wings above you." The description is "It's moving too fast for you to really work out what it is - some kind of huge, hairy creature, somewhere between a bat and a buzzard." Understand "hairy" or "wings" or "winged" or "dark" or "bat" or "buzzard" as the flying menace.

A Paul-monster is kind of monster. A Paul-monster is always privately-named. A Paul-monster is always proper-named. The printed name of a Paul-monster is always "Paul". Understand "Paul" or "monster" as a Paul-monster.

Paul-tentacles is a Paul-monster. "The monster that you thought of as Paul lurches around the room, its segmented appendages flailing." The description is "It looks kind of like some inhuman, insectile monster got tired of wearing Paul's skin and decided to burst out from inside. In fact, that's probably exactly what happened." Understand "tendrils" or "segmented" or "appendage" or "appendages" as Paul-tentacles.

Paul-gelatinous is a Paul-monster. "The Paul monster has spread out into a fleshy, goopy mass which mostly fills the room, only his head bearing any resemblance to its original form." The description is "Paul's head, with spikes still sticking out of his temples, is floating atop the fleshy mass and laughing hysterically." Understand "ooze" or "mass" or "flesh" or "fleshy" or "head" as Paul-gelatinous.

Paul-flying is a Paul-monster. "The mangled remains of Paul's head flit around the room on bloody, tattered wings." The description is "The spikes are still protruding from his forehead, but now his ears have ripped themselves apart to unfold into ragged, skeletal wings which beat unevenly as the head flaps around the room. In short, Paul has seen better days." Understand "vortex" or "head" or "wings" as Paul-flying.

To end the game in death:
	End the story saying "You have died".

When play begins:
	say "The worst thing about being a professional ... no, wait. One of the many bad things about being a professional monster hunter is that work has a way of following you home.[paragraph break]You, Paul and Annie are standing in the doorway to the basement of the house which you and Paul have been sole proprietors of ever since your parents passed away. Paul is fumbling with an extremely jury-rigged home-made flamethrower which will almost certainly explode as soon as he attempts to actually make use of it.[paragraph break]'I'm going to flush it out,' he says. 'You two head into the basement and make sure that whatever ... eggs, larvae, whatever they are it's left down there, they have to burn, right?'[paragraph break]'Don't we have a rule about not splitting up?' you ask.[paragraph break]'No choice,' he says. 'If all three of us go down there, the thing can corner us there. If I see any sign, and I can't take it out myself, I'll draw it away so that you and Annie aren't trapped.' He opens the door and bundles you through it. Just as it slams shut, you hear him call: 'Remember, compare notes!'";
	pause the game.

Before looking when the location is Foot of Stairs:
	If "[one of]a[or]b[stopping]" matches the text "a":
		say "As you and Annie reach the foot of the staircase, Annie asks, 'What did he mean, compare notes?'[paragraph break]'You remember I said that the monster was messing with our memories, right?' you ask. Annie nods, and you continue, 'It can disguise itself, but it can also make you think that it's something familiar. Like, when we first tracked it down, it was disguised as this guy's dog. But the guy swore he'd had the dog for years. The only thing is, it's not great at dealing with more than one person. The guy said they got it from a pet store but his wife said they adopted it from a shelter. Anyway, we think it's laid eggs or something in the basement, and there's a good chance they can camouflage themselves in the same way.'[paragraph break]'Got it,' Annie says. 'So that's why it needs two of us down here.'[paragraph break]'Right,' you say. 'If I see anything that looks kind of suspicious - or even if it doesn't, really - I'll need to show it to you. If our memories match, it's probably harmless, but if they don't, it's probably a baby monster.'";
		Continue the action;

Every turn when the gelatinous mass is undefeated and a random chance of 1 in 4 succeeds:
	Say "[one of]You hear Paul's footsteps upstairs[or]You hear noises from Paul moving around upstairs[or]You hear a floorboard creak[or]You hear Paul opening and then closing a door, somewhere above[or]You hear a crash, and then the muffled sounds of Paul swearing[as decreasingly likely outcomes]."

United-with-Annie is a truth state that varies. United-with-Annie is initially true.

Monster-rampaging is a truth state that varies. Monster-rampaging is initially false.

Every turn:
	If a monster is not nowhere:
		If Annie is not in the location:
			Now Annie is in the location;
			say "Annie follows you.";
	Otherwise:
		Let D be the location of Annie;
		If (the player does not carry an uncompared thing and united-with-Annie is true) or Annie is not in the location:
			Now D is a random room;
		If the player carries a compared evil thing:
			Now D is Furnace Room;
		If D is not the location of Annie:
			Let the way be the best route from the location of Annie to D;
			Try Annie going the way;
		Otherwise:
			If united-with-Annie is true and Annie is in the location:
				Narrate Annie business;
	If Annie is in the location:
		Now united-with-Annie is true;
	Otherwise:
		Now united-with-Annie is false;
	If a monster is not nowhere:
		Now monster-rampaging is true;
	Otherwise:
		Now monster-rampaging is false.

Report Annie going:
	If the location is the room gone to:
		Let the way be the opposite of the noun;
		Narrate Annie arriving in the location from the way;
	If the location is the room gone from:
		Narrate Annie leaving the location to the noun;
	Rule succeeds.

To narrate Annie arriving in (R - a room) from (D - a direction):
	Say "Annie appears from the doorway to [the D].";

To narrate Annie arriving in (R - Top of stairs) from (D - down):
	Say "Annie hurries up the stairs to join you.";

To narrate Annie arriving in (R - Foot of stairs) from (D - up):
	Say "Annie comes down the stairs.";

To narrate Annie arriving in (R - Foot of stairs) from (D - east):
	Say "Annie extricates herself from the crawlspace.";

To narrate Annie arriving in (R - Storage area) from (D - northeast):
	Say "Annie enters from the area to the northeast, briefly blocking out the meagre light filtering in through the doorway.";

To narrate Annie arriving in (R - Crawlspace) from (D - west):
	Say "Annie squeezes herself into the crawlspace with you.";

To narrate Annie arriving in (R - Furnace room) from (D - north):
	Say "Annie comes in from the area to the north.";

To narrate Annie leaving (R - a room) to (D - a direction):
	Say "Annie goes [D].";

To narrate Annie leaving (R - Top of stairs) to (D - down):
	Say "Annie takes a final glance around the area and then quickly disappears down the stairs.";

To narrate Annie leaving (R - Foot of stairs) to (D - up):
	Say "Annie peers upwards for a second and then sets off up the stairs.";

To narrate Annie leaving (R - Foot of stairs) to (D - east):
	Say "Annie [one of]stoops down for a second to peer into the crawlspace to the east as if something has caught her eye, and then crawls inside and out of sight[or]hunches over and squeezes herself into the crawlspace[stopping].";

To narrate Annie leaving (R - Foot of stairs) to (D - southwest):
	Say "Annie hurries anxiously through the doorway to the southwest.";

To narrate Annie leaving (R - Foot of stairs) to (D - south):
	Say "Annie hurries south, towards the furnace.";

To narrate Annie leaving (R - Storage area) to (D - northeast):
	Say "Annie disappears through the door to the northeast, looking thoughtful.";

To narrate Annie leaving (R - Storage area) to (D - east):
	Say "Annie hurries east, towards the furnace.";

To narrate Annie leaving (R - Crawlspace) to (D - west):
	Say "Annie wriggles out of the crawlspace, back into the more open area to the west.";

To narrate Annie leaving (R - Furnace room) to (D - north):
	Say "Annie heads back through the door to the north, towards the stairs.";

To narrate Annie leaving (R - Furnace room) to (D - west):
	Say "Annie disappears through the darkened doorway to the west.";

To narrate Annie business:
	If a compared evil thing is not nowhere:
		Rule succeeds;
	If monster-rampaging is true:
		Rule succeeds;
	If a random chance of 1 in 4 succeeds:
		Rule succeeds;
	If a random chance of 1 in 2 succeeds:
		Narrate Annie business in the location;
		Rule succeeds;
	Let the puzzle be nothing;
	If a random chance of 1 in 2 succeeds:
		Let the puzzle be a random uncompared suspicious thing enclosed by the location;
	If the puzzle is nothing:
		Say "Annie [one of]looks around the room[or]seems lost in thought for a second[or]cocks her head as if trying to make out a sound[or]stoops down to look at something[in random order].";
	Otherwise:
		Say "Annie [one of]peers at[or]stares at[or]frowns at[or]catches your eye, then inclines her head towards[or]reaches hesitantly for[or]looks thoughtfully at[in random order] [the puzzle]."

To narrate Annie business in (L - top of stairs):
	Say "Annie [one of]looks down into the gloom below[or]runs her hand down the wall beside the door[or]looks at the door, chewing her lip[in random order]."

To narrate Annie business in (L - foot of stairs):
	Say "Annie [one of]looks upwards towards the top of the staircase[or]scuffs her foot back and forth in the dirt[or]peers into a corner of the room[or]shivers[in random order]."

To narrate Annie business in (L - crawlspace):
	Say "Annie [one of]winces as she squeezes herself between some ducts[or]recoils from a hot pipe[or]shifts awkwardly below the low ceiling[in random order]."

To narrate Annie business in (L - storage area):
	Say "Annie [one of]casts an eye over the shelves[or]stoops down to look under something[or]glances around as if looking for a light switch, but there isn't one[in random order]."

To narrate Annie business in (L - furnace room):
	Say "Annie [one of]peers into a corner of the room[or]steps hesitantly towards the furnace[or]watches her shadow flickering in the light from the furnace[or]scuffs her foot back and forth in the dirt[in random order]."

Instead of showing something to Annie when a compared evil thing (called the threat) is not nowhere:
	say "Annie pushes you away. 'Stop wasting time,' she says with a glare. 'We need to deal with [the threat] first!'".
	
Instead of showing something to Annie when a monster (called the threat) is not nowhere:
	say "Annie gestures at [the threat] in alarm. 'Not the time right now!' she says."

Instead of showing an unexamined thing to Annie:
	say "You should probably take a proper look at it yourself first, so that you know what you're comparing her answer to."

Instead of showing something to Annie:
	say the revelation of the noun;
	now the noun is compared;
	If the noun is evil:
		say "[paragraph break]You stare at Annie. She looks wordlessly at [the noun].[paragraph break][one of]'We burn it,'[or]'This one burns too,'[or]'That's another,'[stopping] you say immediately.";
	Otherwise:
		say line break;

After examining a compared evil thing:
	say "At least, that's what you previously recalled. But your memory doesn't match Annie's, so this is probably the disguised offspring of a hideous monster, in which case you should incinerate it immediately, with prejudice."

Instead of inserting something uncompared into the furnace:
	say "You need to show [the noun] to Annie and compare her memories of it with your own before you jump to conclusions about whether it's what it seems."
	
Instead of inserting a compared mundane thing into the furnace:
	say "You already checked with Annie, and you're pretty sure [the noun] is harmless."
	
Instead of inserting a compared evil thing into the furnace:
	now the noun is nowhere;
	Let M be the next monster to emerge;
	Narrate the arrival of M;
	move M to the location.
	
To decide what monster is the next monster to emerge:
	If the flying menace is undefeated, decide on the flying menace;
	If the tentacled horror is undefeated, decide on the tentacled horror;
	Decide on the gelatinous mass.

Understand "burn [something]" as burning.
Understand "incinerate [something]" as burning.
The block burning rule is not listed in any rulebook.
Check burning:
	If the furnace is not in the location, say "You don't have any way to burn [the noun] here." instead;
	Try inserting the noun into the furnace instead.

Understand nothing as attacking.

Acceptable targets is a rulebook. An acceptable targets rule:
	If the noun is a compared evil thing, say "[The noun] is definitely bad news, but dumping it in the furnace seems more likely to work than any other way you might have of trying to destroy it." instead;
	If the noun is not a monster, say "[The noun] isn't the threat right now!" instead;

Vaguely attacking is an action applying to one thing.
Understand "attack [something visible]" as vaguely attacking.
Understand "hit [something visible]" as vaguely attacking.
Understand "kill [something visible]" as vaguely attacking.

Check vaguely attacking:
	Abide by the acceptable targets rules;
	Let the weapon be a random carried thing;
	If the weapon is nothing:
		Say "You don't have anything you could attack [the noun] with!" instead;
	Say "(with [the weapon])[command clarification break]";
	Try attacking the noun with the weapon instead.

Vaguely shooting is an action applying to one thing.
Understand "shoot [something visible]" as vaguely shooting.

Check vaguely shooting:
	Abide by the acceptable targets rules;
	If the player does not carry the super soaker, say "You don't have anything that you can shoot [the noun] with!" instead;
	Try attacking the noun with the super soaker instead.

Attacking it with is an action applying to two things.
Understand "attack [something visible] with [something preferably held]" as attacking it with.
Understand "hit [something visible] with [something preferably held]" as attacking it with.
Understand "kill [something visible] with [something preferably held]" as attacking it with.

Check attacking it with:
	Abide by the acceptable targets rules;
	If the second noun is not dangerous, say "Of all the weapons you might be able to lay your hands on, that doesn't seem like a particularly good one." instead;
	if the actor is not carrying the second noun, say "But you're not holding [the second noun]!" instead.

Does the player mean attacking something with something dangerous: it is likely.

Shooting it with is an action applying to two things.
Understand "shoot [something visible] with [something preferably held]" as shooting it with.
Understand "spray [something visible] with [something preferably held]" as shooting it with.
Understand "shoot [something preferably held] at/on/onto [something visible]" as shooting it with (with nouns reversed).
Understand "spray [something preferably held] at/on/onto [something visible]" as shooting it with (with nouns reversed).

Check shooting it with:
	If the second noun is not the super soaker, say "You can't shoot anything with that!" instead.
	
Carry out shooting it with:
	Try attacking the noun with the super soaker instead.
	
Does the player mean shooting something with the super soaker: it is very likely.

Every turn when a monster (called the threat) is not nowhere:
	If the threat is in the location:
		Increase the hunger of the threat by 1;
		If the hunger of the threat is greater than 3:
			Narrate the player being devoured by the threat;
			End the game in death;
		Otherwise:
			Narrate the player being menaced by the threat;
	Otherwise:
		Move the threat to the location;
		Narrate the player being pursued by the threat;
		Now the hunger of the threat is 0.

To narrate the arrival of (M - the flying menace):
	Say "No sooner have you slammed the door of the furnace shut than a terrible crash resounds from inside it. The door slams open again and something emerges, showering sparks - a dark, hairy shape with huge, ragged wings. It lunges towards you, and you barely have time to dodge.[paragraph break]'Kill it!' says Annie."

To narrate the player being pursued by (M - the flying menace):
	Say "The flying thing swoops after you."
	
To narrate the player being menaced by (M - the flying menace):
	Say "[one of]The flying menace dives from above once again, claws grasping for your face, and you duck out of the way[or]The dark shape up near the ceiling flits back and forth, making screeching noises[or]The flying creature tries to pounce on Annie, who only just dodges in time[at random]."

To narrate the player being devoured by (M - the flying menace):
	Say "The dark shape rushes past you, and you turn to track it, but too late. You are bowled to the floor, its claws sinking into your neck as you and Annie struggle in vain to get it off you."

To narrate the arrival of (M - the tentacled horror):
	Say "You slam the furnace shut again, bracing yourself for what might emerge this time. Seconds later, the door is forced open by a huge mass of barbed, purple tentacles. It flails wildly around the room, grabbing onto the walls, ceiling and anything within reach.[paragraph break]Annie dives for cover."

To narrate the player being pursued by (M - the tentacled horror):
	Say "The mass of tentacles flows into the room behind you, its undulating limbs whipping within inches of your head."
	
To narrate the player being menaced by (M - the tentacled horror):
	Say "[one of]The tentacles flail around, trying to grab at you and Annie[or]A barbed tentacle tries to grab you by the ankle, and you only narrowly avoid it[or]The tentacled horror flows along the ceiling, limbs whipping back and forth beneath it[at random]."

To narrate the player being devoured by (M - the tentacled horror):
	Say "There is a searing pain in your calf as one of the barbed tentacles wraps around it. In a flash you are hoisted into the air, upside down, and carried towards a cruel beak which has emerged from the centre of the writhing mass."

To narrate the arrival of (M - the gelatinous mass):
	now the furnace is nowhere;
	Say "You slam the door of the furnace and leap back, both you and Annie tensing to see what will emerge this time. Seconds later, the furnace swells and bursts apart entirely, a huge, stinking, gelatinous mass spilling forth to flood the room and flowing across the floor towards you."

To narrate the player being pursued by (M - the gelatinous mass):
	Say "The gelatinous mass flows into the room in hot pursuit."
	
To narrate the player being menaced by (M - the gelatinous mass):
	Say "[one of]Gooey tendrils of the gelatinous mass creep inexorably across the floor towards you[or]The mass pulses, bubbles of foul-smelling gas rising up and bursting on its surface[or]The huge bulk of the gelatinous mass flows across the room towards you with surprising speed, and you only just avoid it[at random]."
		
To narrate the player being devoured by (M - the gelatinous mass):
	Say "The mass gathers itself up and races towards you in a wave. You try to turn but there is nowhere out of its way where you can put yourself in time. Warm goop envelops your lower body and something within the mass grasps at you. In a heartbeat, the whole of you is sucked down below the surface."

To narrate the player being pursued by (M - Paul-tentacles):
	Say "Paul stalks after you, laughing and waving his segmented limbs."
	
To narrate the player being menaced by (M - Paul-tentacles):
	Say "[one of]Paul laughs hysterically, his head waving back and forth on the end of its bizarre segmented appendage[or]One of Paul's limbs whips through the air towards you[or]Paul takes a few tottering steps in your direction[at random]."
		
To narrate the player being devoured by (M - Paul-tentacles):
	Say "The monster that used to be Paul throws itself at you. Annie screams as the spiked limbs coil all around you, constricting to drive their barbs into your flesh."
	
To narrate the player being pursued by (M - Paul-gelatinous):
	Say "The weird mass of flesh with Paul's head atop it flows into the room after you."
	
To narrate the player being menaced by (M - Paul-gelatinous):
	Say "[one of]The mass of flesh undulates alarmingly[or]Paul's head, bobbing on the surface of the fleshy mass, giggles hysterically[or]A tendril of the fleshy mass looms over you for a moment before you can duck out of the way[at random]."
		
To narrate the player being devoured by (M - Paul-gelatinous):
	Say "The pulsating flesh gathers itself up and envelops you. You are dragged across the room towards the laughing head of the monster that had disguised itself as your non-existent brother."
	
To narrate the player being pursued by (M - Paul-flying):
	Say "Paul's flying head continues to flap around above you."
	
To narrate the player being menaced by (M - Paul-flying):
	Say "[one of]The flying head screeches[or]The flying head dives at you and you duck out of the way[or]Annie dodges the head as it swoops down towards her, jaws open[at random]."
		
To narrate the player being devoured by (M - Paul-flying):
	Say "Paul's flying head suddenly swerves in midair and dives directly for you. The last thing you see is dozens of rows of huge teeth suddenly sprouting from his jaws."

To narrate the arrival of (M - a monster): Do nothing.

To narrate the player being pursued by (M - a monster):
	Say "[The M] chases you!"
	
To narrate the player being menaced by (M - a monster):
	Say "[The M] looks dangerous!"
		
To narrate the player being devoured by (M - a monster):
	Say "[The M] eats you up!"

Carry out attacking the tentacled horror with the super soaker:
	say "You aim the super soaker vaguely towards the mass of tentacles and squeeze the trigger. Orange liquid splashes around the monster, but it's hard to tell if there's really anything back there to aim at.[paragraph break]You realise too late that you have let your guard down. One of the tentacles has coiled around your ankle, and the super soaker drops from your hands as you are dragged across the floor towards a beaked maw which has opened up in the midst of the writhing mass.";
	end the game in death.
	
Carry out attacking the tentacled horror with the axe:
	say "You bring the axe down hard on the nearest of the tentacles, and the creature lets out a deafening shriek. You take advantage of its discomfort to slice another tentacle, and another. The remaining tentacles stiffen and retract, drawing themselves back into the centre of the mass as the shrieking becomes more and more piercing. Then the whole thing comes apart into a cloud of oily smoke which billows through the room. You and Annie throw yourselves to the floor.[paragraph break]When you get back up, there is no sign of the monster. 'Gone?' you ask.[paragraph break]'Gone,' Annie confirms.";
	now the tentacled horror is defeated;
	now the tentacled horror is nowhere;
	Stop the action.
	
Carry out attacking the tentacled horror with the cattle prod:
	say "You heft the cattle prod in one hand and advance bravely on the tentacled horror. Bravely but unwisely, it turns out, because one of the fast-moving tentacles snaps across and coils around your wrist. The cattle prod drops from your grasp and goes bouncing away across the floor. More tentacles wrap themselves around your ankles, and you are hoisted into the air and drawn towards a jagged beak which has emerged from the centre of the tentacled mass.";
	end the game in death.
	
Carry out attacking the flying menace with the super soaker:
	say "You sight the super soaker on the dark, flapping shape and squeeze the trigger. A jet of orange liquid arcs out and catches it right in its centre of mass. The creature screams and crashes to the floor, sizzling and smoking. Within seconds, it has burned away entirely.[paragraph break]'I told you that stuff wasn't safe to drink,' says Annie.";
	now the flying menace is defeated;
	now the flying menace is nowhere;
	Stop the action.
	
Carry out attacking the flying menace with the axe:
	say "You wave the axe around helplessly, but the creature is far too mobile. As you take a swing, it flits through the air behind you and latches onto your shoulders, sharp claws sinking into the back of your neck. You drop to the floor, helpless, as the creature continues to bite and gouge at you.";
	end the game in death.
	
Carry out attacking the flying menace with the cattle prod:
	say "You wave the cattle prod around in the vague direction of the flying creature, but it is far too mobile. As you reach out towards it, it flits around the side of you and latches onto your shoulders, sharp claws sinking into the back of your neck. You drop to the floor, helpless, as the creature continues to bite and gouge at you.";
	end the game in death.
	
Carry out attacking the gelatinous mass with the super soaker:
	say "You squirt a jet of the foul orange liquid into the centre of the bubbling mass. It thrashes around and rears up into the air, growing even larger and more foul-smelling. Then it gushes down in a wave which envelops you in an instant.";
	end the game in death.
	
Carry out attacking the gelatinous mass with the axe:
	say "You step forwards and swing the axe down into the bubbling mass. The axe cleaves through the goop exactly as you would have expected, leaving the monster completely unfazed.[paragraph break]As you begin to lift the axe again, the gelatinous mass flows forward around your ankles. You try to leap back, but the sticky goop has got hold of you. More of its mass flows up around you and drags you swiftly down to the floor where you are fully enveloped in its stinking mucus.";
	end the game in death.

Carry out attacking the gelatinous mass with the cattle prod:
	say "You drive the cattle prod into the nearest tendril of the slimy mass. Electricity arcs from it into the goop, and the whole thing is lit up with eldritch blue light. An inhuman scream floods the room, and the whole of the gelatinous horror begins to boil away into foul-smelling smoke. Within seconds nothing is left but a layer of sticky ash.[paragraph break]'Do you think we've got them all?' asks Annie.[paragraph break]'Hard to know,' you say. 'It's not like there's clear documented evidence of the brood size of memory-manipulating, shape-shifting monsters. But we'll get them eventually. Even with all the clutter Paul and I have collected here over the years, there can't be that many places to hide.'[paragraph break]Annie is staring at you. 'You said 'Paul and I,' she says.[paragraph break]'Well, yeah,' you say. 'We've lived here since we were born. Our parents lived here for a good few years before that. Stands to reason that there'd be a bunch of clutter in the basement.'[paragraph break]'You think Paul is your brother,' says Annie in horror. 'You introduced him to me as a client. I'd never seen him before three days ago.'";
	now the gelatinous mass is defeated;
	now the gelatinous mass is nowhere;
	pause the game;
	say "Paul bursts into the room with a crash. At least, it's mostly Paul. His limbs and head seem to have come detached from his body and are arcing wildly through the room on segmented, insectile appendanges. Spikes protrude from his fingers and forehead. He's laughing wildly as he advances on you and Annie.";
	now Paul-tentacles is in the location;
	try looking;
	stop the action.
	
Carry out attacking Paul-tentacles with the super soaker:
	say "You aim the super soaker at the Paul-thing and pull the trigger, but you're too late. As the spray arcs towards him, one of his segmented limbs rakes across the back of your legs and sends you tumbling to the ground. Within seconds, spiked appendanges are wrapped around your limbs and neck.";
	end the game in death.
	
Carry out attacking Paul-tentacles with the cattle prod:
	say "You reach out towards Paul with the cattle prod, but you aren't close enough. As you try to close the distance, one of his segmented limbs rakes across the back of your legs and sends you tumbling to the ground. Within seconds, spiked appendanges are wrapped around your limbs and neck.";
	end the game in death.

Carry out attacking Paul-tentacles with the axe:
	say "You bring the axe down on the nearest of the weird appendages, severing it cleanly from the Paul-thing's body. It shrieks and draws the other appendages back in. Then the whole thing begins to flow and melt, spreading out around the room into a weird, fleshy mass, Paul's spike-pierced head still floating in the middle.";
	now Paul-tentacles is defeated;
	now Paul-tentacles is nowhere;
	now Paul-gelatinous is in the location;
	stop the action.
	
Carry out attacking Paul-gelatinous with the super soaker:
	say "You spray a jet from the super soaker towards Paul's face. The eyes widen in glee and his mouth opens to drink it in. But meanwhile, his fleshy tendrils have spread across the room and wrapped themselves around your ankles. You are dragged down and enveloped by warm, suffocating flesh.";
	end the game in death.
	
Carry out attacking Paul-gelatinous with the axe:
	say "You bring the axe down on the pulsing flesh. It bites deep, but the rest of the fleshy mass simply keeps coming. You are dragged down and enveloped by warm, suffocating flesh.";
	end the game in death.

Carry out attacking Paul-gelatinous with the cattle prod:
	say "You drive the cattle prod into the fleshy mass and electricity arcs right across the room. Paul's head shrieks and starts spinning. The rest of the fleshy tendrils are sucked back inside as his head takes off upwards, his ears unfolding into torn, bloody wings that look nowhere near capable of supporting the weight of the demented head.";
	now Paul-gelatinous is defeated;
	now Paul-gelatinous is nowhere;
	now Paul-flying is in the location;
	stop the action.

Carry out attacking Paul-flying with the cattle prod:
	say "There's no way to reach the flapping, shrieking head with the cattle prod. It bumps erractically against the ceiling, and then all of a sudden, too quickly for you to react, it dives at you, huge teeth unfolding from its mouth as it dives towards your jugular.";
	end the game in death.
	
Carry out attacking Paul-flying with the axe:
	say "There's no way to reach the flapping, shrieking head with the axe. It bumps erractically against the ceiling, and then all of a sudden, too quickly for you to react, it dives at you, huge teeth unfolding from its mouth as it dives towards your jugular.";
	end the game in death.

Carry out attacking Paul-flying with the super soaker:
	say "You draw a bead on the horrible flapping thing as it wobbles unsteadily in the air above you. Muttering a silent apology to the brother you apparently never had, you blast the entire remaining tank of the ghastly orange energy drink right into Paul's laughing face. The laughter turns to enraged screeches, followed by a wail of pain. Trailing sparks, the flying head spirals down to the ground and detonates in an explosion that forces you and Annie to dive to the floor.[paragraph break]Picking herself up, Annie mutters, 'Is that it?'[paragraph break]You nod unsteadily. 'We'd better hope so. We've got some untangling of our memories to do after this, anyway. I'd better start by working out if I even own this house.'";
	end the story finally saying "You have survived".

After printing the banner text, say "Type HELP for commands or ABOUT for further information."

Abouting is an action out of world. Understand "about" or "credits" as abouting.

Carry out abouting: Say "This is Release 2 of Monsters in the Basement by Adam Biltcliffe. The original version was written under a 4-hour development time limit for the La Petite Mort (English language) division of ECTOCOMP 2026, where it placed first among 36 entries. This version adds a small amount of additional text which had to be cut from the original plan for time limit reasons, tweaks some NPC behaviour and command handling, and adds this ABOUT command.[paragraph break]Thanks to Drew Cook, Tabitha and Josh Grams for testing and feedback."