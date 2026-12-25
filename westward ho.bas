  100 border 0: background 0: foreground 5:scnclr:x=rnd(0)
  110 cursor 31,10  : print "westward ho! 1847" : print : print
  120 print tab(28) "(c) david h. ahl, 1986" : cursor 21, 23
  130 rem 
  140 rem initialization
  150 dim da$(20), ep(20), mp(15), pl$(15)
  160 gosub 3430 : gosub 3530 : gosub 3700 : rem put data in variables
  170 print "press any key when you're ready to go"
  190 scnclr
  200 gosub 490 : rem display the scenario
  210 gosub 690 : rem make initial purchases
  220 gosub 920 : rem how good a shot are you?
  230 print : print " your trip is about to begin... " : print : gosub 3830
  240 rem 
  250 rem main program
  260 if m > 2039 then 3190 : rem reached the final segment?
  270 j = j + 1 : rem iterate through 2-week trip segments
  280 if j > 20 then 3080 : rem on the trail too long?
  290 print : print "monday, " da$(j) ", 1847. you are ";
  300 for i = 1 to 15 : if m > mp(i) then next i
  305 print pl$(i)
  310 if f < 6 then print "you're low on food. better buy some or go hunting soon."
  320 if ks<>1 and kh<>1 then 370 : rem any sickness or injuries?
  330 t = t - 10 : if t < 0 then 3010
  335 print "doctor charged $10 for his services";
  340 print "to treat your "; : if ks = 1 then print "illness." else print "injuries."
  350 ks = 0 : kh = 0 : rem set illness and injury flags to normal
  360 m = int(m) : ma = m : rem update cumulative mileage
  370 if mp = 1 then print "total mileage to date is 950." : mp = 0 : goto 400
  380 print "total mileage to date is" int(m + .5)
  390 m = m + 200 + (a - 110) / 2.5 + 10 * rnd(1) : rem calculate how far we travel in 2 weeks
  400 print "here's what you now have (no. of bullets, $ worth of other items) :"
  410 gosub 3350 : rem print inventory
  420 gosub 1000 : rem stop at fort, hunt, or push on routine
  430 gosub 1310 : rem eating routine
  440 gosub 1390 : print : rem riders - attack routine
  450 gosub 1800 : print : rem hazards - and - events routine
  460 gosub 2640 : rem mountains routine
  470 goto 260 : rem end of the 2-week trip segment
  480 rem 
  490 rem subroutine to print initial scenario
  500 print tab(23) "westward ho! 1847" : print
  510 print "{ensh}your journey over the oregon trail takes place in 1847. start."
  520 print "ing in independence, missouri, you plan to take your family of"
  530 print "five over 2040 tough miles to oregon city."
  540 print "{ensh}having saved $420 for the trip, you bought a wagon for $70 and"
  550 print "now have to purchase the following items :" : print
  560 print " * oxen (spending more will buy you a larger and better team which"
  570 print "    will be faster so you'll be on the trail for less time)"
  580 print " * food (you'll need ample food to keep up your strength and health)"
  590 print " * ammunition ($1 buys a belt of 50 bullets. you'll need ammo for"
  600 print "    hunting and for fighting off attacks by bandits and animals)"
  610 print " * clothing (you'll need warm clothes, especially when you hit the"
  620 print "    snow and freezing weather in the mountains)"
  630 print " * other supplies (includes medicine, first-aid supplies, tools, and"
  640 print "    wagon parts for unexpected emergencies)" : print
  650 print "    you can spend all your money at the start or save some to spend"
  660 print "at forts along the way. however, items cost more at the forts. you"
  670 print "can also hunt for food if you run low." : print : return
  680 rem 
  690 rem subroutine to get initial purchases of player
  700 print : input "how much do you want to pay for a team of oxen";a : a = int(a)
  710 if a < 100 then print "no one in town has a team that cheap." : goto 700
  720 if a < 151 then 760
  730 print "you choose an honest dealer who tells you that $" a "is too much for"
  740 print "a team of oxen. he charges you $150 and gives you $" a.150 "change."
  750 a = 150
  760 input "how much do you want to spend on food";f : f = int(f)
  770 if f > 13 then 790 else print "that won't even get you to the kansas river";
  780 print " - better spend a bit more." : goto 760
  790 if a + f > 300 then print "you won't have any for ammo and clothes." : goto 760
  800 input "how much do you want to spend on ammunition";b : b = int(b)
  810 if b < 2 then print "better take a bit just for protection." : goto 800
  820 if a + f + b > 320 then print "that won't leave any money for clothes." : goto 800
  830 input "how much do you want to spend on clothes";c : c = int(c)
  840 if c > 24 then 860 else print "your family is going to be mighty cold in";
  850 print " the mountains." : print "better spend a bit more." : goto 830
  860 if a + f + b + c > 345 then print "that leaves nothing for medicine." : goto 830
  870 input "how much for medicine, bandages, repair parts, etc.";r
  880 r = int(r) : if r < 5 then print "that's not at all wise." : goto 870
  890 if a + f + b + c + r > 350 then print "you don't have that much money." : goto 870
  900 t = 350 - a - f - b - c - r : print : print "you now have $" t "left." : b = 50 * b : return
  910 rem 
  920 rem subroutine to initialize shooting routine
  930 print : print "please rank your shooting (typing) ability as follows :"
  940 print "{ensh}(1) ace marksman (2) good shot (3) fair to middlin'"
  950 print "{ensh}(4) need more practice (5) shaky knees"
  960 input "how do you rank yourself";dr
  970 if dr > 1 and dr < 6 then return
  980 print "please enter 1, 2, 3, 4, or 5." : goto 960
  990 rem 
 1000 rem subroutine to stop at fort, hunt, or push on
 1010 if int(j / 2)<>j / 2 then 1060 : rem are we on an even trip segment?
 1020 input "want to (1) stop at next fort, (2) hunt, or (3) push on";x
 1030 if x < 1 or x > 3 then print "enter a 1, 2, or 3 please." : goto 1020
 1040 if x = 3 then return
 1045 on x gosub 1100, 1200
 1050 if kq = 1 then 1020 else return : rem not enough ammo to hunt?
 1060 input "would you like to (1) hunt or (2) continue on";x
 1070 if x < 1 or x > 2 then print "enter a 1 or 2 please." : goto 1060
 1080 if x = 2 then return
 1085 gosub 1200 : return
 1090 rem 
 1100 rem subroutine to stop at a fort
 1110 if t > 0 then 1130 else print "you sing with the folks there and get a good"
 1120 print "night's sleep, but you have no money to buy anything." : return
 1130 print "what would you like to spend on each of the following;"
 1140 input "food";p1 : input "ammunition";p2 : input "clothing";p3
 1150 input "medicine and supplies";p4 : p = p1 + p2 + p3 + p4 : p1 = .67 * p1 : p2 = 33 * p2
 1160 print "the storekeeper tallies up your bill. it comes to $" p
 1170 if t >= p then t = t - p : f = f + p1 : b = b + p2 : c = c + .67 * p3 : r = r + .67 * p4 : return
 1180 print "uh, oh. that's more than you have. better start over." goto 1130
 1190 rem 
 1200 rem subroutine to hunt
 1210 kq = 0 : if b > 39 then 1230 : rem enough ammo to hunt?
 1220 print "tough luck. you don't have enough ammo to hunt." : kq = 1 : return
 1230 m = m - 45 : gosub 3870 : if br <= 1 then 1270
 1240 if 100 * rnd(1) < 13 * br then 1290
 1250 print "nice shot... right on target... good eatin' tonight!"
 1260 f = f + 24 - 2 * br : b = b - 10 - 3 * br : return
 1270 print "right between the eyes... you got a big one!" : f = f + 26 + 3 * rnd(1)
 1280 print "full bellies tonight!" : b = b - 10 - 4 * rnd(1) : return
 1290 print "you missed completely... and your dinner got away." : return
 1300 rem 
 1310 rem subroutine to eat
 1320 if f < 5 then 3000 : rem not enough food?
 1330 input "do you want to eat (1) poorly (2) moderately or (3) well";e
 1340 if e < 1 or e > 3 then print "enter a 1, 2, or 3, please." : goto 1330
 1350 f = f - 4 - 2.5 * e : if f > 0 then return : rem eating more food than you have?
 1360 if e = 1 then return
 1370 f = f + 4 + 2.5 * e : print "you don't have enough to eat that well." : goto 1330
 1380 rem 
 1390 rem subroutine for riders attack
 1400 if rnd(1) * 10 > ((m / 100 - 4) ^ 2 + 72) / ((m / 100 - 4) ^ 2 + 12) - 1 then return
 1410 x$ = "" : gh = 0 : if rnd(1) > .2 then x$ = "don't " : gh = 1
 1420 print : print "riders ahead! they " x$ "look hostile."
 1430 print "you can (1) run, (2) attack, (3) ignore them, or (4) circle wagons."
 1440 input "what do you want to do";gt
 1450 if gt < 1 or gt > 4 then print "please enter 1, 2, 3, or 4." : goto 1440
 1460 if rnd(1) < .2 then gh = 1 - gh : rem maybe they're hostile after all
 1470 if gh = 1 then 1680 : rem are they friendly?
 1480 on gt goto 1510, 1540, 1610, 1650
 1490 rem 
 1500 rem try to run away
 1510 m = m + 20 : r = r - 7 : b = b - 150 : a = a - 20 : goto 1730 : rem lose stuff when you run
 1520 rem 
 1530 rem attack the riders
 1540 gosub 3870 : b = b - br * 40 - 80 : rem firefight uses ammo
 1550 if br <= 1 then print "nice shooting - you drove them off." : goto 1730
 1560 if br <= 4 then print "kind of slow with your colt .45." : goto 1730
 1570 print "pretty slow on the draw, partner. you got a nasty flesh wound."
 1580 kh = 1 : print "you'll have to see the doc soon as you can." : goto 1730
 1590 rem 
 1600 rem ignore the riders
 1610 if rnd(1) > .8 then print "they did not attack. whew!" : return
 1620 b = b - 150 : r = r - 7 : goto 1730
 1630 rem 
 1640 rem circle wagons
 1650 gosub 3870 : b = b - br * 30 - 80 : m = m - 25 : goto 1550
 1660 rem 
 1670 rem cost of each tactic if riders were friendly
 1680 if gt = 1 then let m = m + 15 : a = a - 5 : goto 1730
 1690 if gt = 2 then let m = m - 5 : b = b - 100 : goto 1730
 1700 if gt = 3 then 1730 else let m = m - 20
 1710 rem 
 1720 rem final messages about riders
 1730 if gh = 0 then 1750 : rem were riders hostile?
 1740 print "riders were friendly, but check for possible losses." : return
 1750 print "riders were hostile. better check for losses!"
 1760 if b >= 0 then return
 1765 print : gosub 3740 : print "oh, my gosh!";
 1770 print "they're coming back and you're out of ammo! your dreams turn to"
 1780 print "dust as you and your family are massacred on the prairie." : goto 3110
 1790 rem 
 1800 rem subroutine to deal with hazards and special events
 1810 rn = 100 * rnd(1) : rem rn determines which event happens
 1820 for i = 1 to 15 : rem iterate through possible events
 1830 if rn > ep(i) then let i = 16 : next i : rem if event happened, exit loop
 1840 if i > 8 then 1860
 1850 on i goto 1880, 1910, 1940, 1980, 2010, 2040, 2080, 2180
 1860 on i - 8 goto 2290, 2320, 2350, 2410, 2440, 2530, 2560, 2610
 1870 rem 
 1880 print "your wagon breaks down. it costs you time and supplies to fix it."
 1890 m = m - 15 - 5 * rnd(1) : r = r - 4 : return
 1900 rem 
 1910 print "an ox gores your leg. that slows you down for the rest of the trip."
 1920 m = m - 25 : a = a - 10 : return
 1930 rem 
 1940 print "bad luck... your daughter breaks her arm. you must stop and"
 1950 print "make a splint and sling with some of your medical supplies."
 1960 m = m - 5 - 4 * rnd(1) : r = r - 1 - 2 * rnd(1) : return
 1970 rem 
 1980 print "an ox wanders off and you have to spend time looking for it."
 1990 m = m - 17 : return
 2000 rem 
 2010 print "your son gets lost and you spend half a day searching for him."
 2020 m = m - 10 : return
 2030 rem 
 2040 print "nothing but contaminated and stagnant water near the trail."
 2050 print "you lose time looking for a clean spring or creek."
 2060 m = m - 2 - 10 * rnd(1) : return
 2070 rem 
 2080 if m > 950 then 2130 : rem if in mountains, go to snow; otherwise rain
 2090 print "heavy rains. traveling is slow in the mud and you break your spare"
 2100 print "ox yoke using it to pry your wagon out of the mud. worse yet, some"
 2110 print "of your ammo is damaged by the water."
 2120 m = m - 5 - 10 * rnd(1) : r = r - 7 : b = b - 400 : f = f - 5 : return
 2130 print "cold weather... brrrrrrr!... you ";
 2140 if c < 11 + 2 * rnd(1) then print "don't "; : c1 = 1
 2150 print "have enough clothing to keep warm."
 2160 if c1 = 0 then return else gosub 2880 : return
 2170 rem 
 2180 print "bandits attacking!" : gosub 3870
 2190 b = b - 20 * br : if b > 0 then 2220 else let t = t / 3
 2200 print "you try to drive them off but you run out of bullets."
 2210 print "they grab as much cash as they can find." : goto 2230
 2220 if br <= 1 then 2260 : rem good response time?
 2230 print "you get shot in the leg - "; : gosub 3740 : kh = 1
 2240 print "and they grab one of your oxen." : a = a - 10 : r = r - 2
 2250 print "better have a doc look at your leg... and soon!" : return
 2260 print "that was the quickest draw outside of dodge city."
 2270 print "you got at least one and drove 'em off." : return
 2280 rem 
 2290 print "you have a fire in your wagon. food and supplies are damaged."
 2300 m = m - 15 : f = f - 20 : b = b - 400 : r = r - 2 * 6 * rnd(1) : return
 2310 rem 
 2320 print "you lose your way in heavy fog. time lost regaining the trail."
 2330 m = m - 10 - 5 * rnd(1) : return
 2340 rem 
 2350 print "you come upon a rattlesnake and before you are able to get your gun"
 2360 print "out, it bites you." : b = b - 10 : r = r - 2 : if r < 0 then 2390
 2370 print "fortunately, you acted quickly, sucked out the poison, and"
 2380 print "treated the wound. it is painful, but you'll survive." : return
 2390 print "you have no medical supplies left, and you die of poison." : goto 3060
 2400 rem 
 2410 print "your wagon gets swamped fording a river; you lose food and clothes."
 2420 m = m - 20 - 20 * rnd(1) : f = f - 15 : c = c - 10 : return
 2430 rem 
 2440 print "you're sound asleep and you hear a noise... get up to investigate."
 2450 gosub 3740 : print "it's wild animals! they attack you!" : gosub 3870
 2460 if b > 39 then 2480 else print "you're almost out of ammo; can't reach more."
 2470 print "the wolves come at you biting and clawing." : kh = 1 : goto 3030
 2480 if br > 2 then 2500
 2490 print "nice shooting, pardner... they didn't get much." : return
 2500 print "kind of slow on the draw. the wolves got at your food and clothes."
 2510 b = b - 20 * br : c = c - 2 * br : f = f - 4 * br : return
 2520 rem 
 2530 print "you're caught in a fierce hailstorm; ammo and supplies are damaged."
 2540 m = m - 5 - 10 * rnd(1) : b = b - 150 : r = r - 2 - 2 * rnd(1) : return
 2550 rem 
 2560 rem problems from not eating well enough?
 2570 if e = 1 then gosub 2880 : return : rem if eating poorly, go to sickness routine
 2580 if e = 2 and rnd(1) > .25 then gosub 2880 : return
 2590 if e = 3 and rnd(1) > .5 then gosub 2880 : return
 2600 rem 
 2610 print "helpful indians show you where to find more food."
 2620 f = f + 7 : return
 2630 rem 
 2640 rem subroutine to travel through mountains
 2650 if m <= 975 then return : rem not in mountains yet?
 2660 if 10 * rnd(1) > 9 - ((m / 100 - 15) ^ 2 + 72) / ((m / 100 - 15) ^ 2 + 12) then 2750
 2670 print "you're in rugged mountain country." : if rnd(1) > .1 then 2700
 2680 print "you get lost and lose valuable time trying to find the trail."
 2690 m = m - 60 : goto 2750
 2700 if rnd(1) > .11 then 2730
 2710 print "trail cave in damages your wagon. you lose time and supplies."
 2720 m = m - 20 - 30 * rnd(1) : b = b - 200 : r = r - 3 : goto 2750
 2730 print "the going is really slow; oxen are very tired." : m = m - 45 - 50 * rnd(1)
 2740 rem 
 2750 rem south pass routine
 2760 if kp = 1 then 2790 : rem is the south pass clear?
 2770 kp = 1 : if rnd(1) < .8 then 2840 : rem 80% chance of blizzard
 2780 print "you made it safely through the south pass....no snow!"
 2790 if m < 1700 then 2810
 2800 if km = 1 then 2810 : rem through blue mts yet?
 2810 km = 1 : if rnd(1) < .7 then 2840 else return : rem get through without mishap?
 2820 mp = 1 : return : rem set south pass flag
 2830 rem 
 2840 print "blizzard in the mountain pass. going is slow; supplies are lost."
 2850 kb = 1 : m = m - 30 - 40 * rnd(1) : f = f - 12 : b = b - 200 : r = r - 5
 2860 if c < 18 + 2 * rnd(1) then goto 2880 else return : rem enough clothes?
 2870 rem 
 2880 rem subroutine to deal with illness
 2890 if 100 * rnd(1) < 10 + 35 * (e - 1) then 2930
 2900 if 100 * rnd(1) < 100 - (40 / 4 ^ (e - 1)) then 2950
 2910 print "serious illness in the family. you'll have to stop and see a doctor"
 2920 print "soon. for now, your medicine will work." : r = r - 5 : ks = 1 : goto 2970
 2930 print "mild illness. your own medicine will cure it."
 2940 m = m - 5 : r = r - 1 : goto 2970
 2950 print "the whole family is sick. your medicine will probably work okay."
 2960 m = m * 5 : r = r * 2.5
 2970 if r > 0 then return
 2975 print " ... if only you had enough." : goto 3020
 2980 rem 
 2990 rem many ways to die on the trail
 3000 print "you run out of food and starve to death." : goto 3110
 3010 t = 0 : print "you need a doctor badly, but can't afford one." : goto 3030
 3020 print "you have run out of all medical supplies."
 3030 print : print "the wilderness is unforgiving and you die of ";
 3040 if kh = 1 then print "your injuries." : goto 3060
 3050 print "pneumonia."
 3060 print "your family tries to push on, but finds the going too rough";
 3070 print " without you." : goto 3110
 3080 print "your oxen are worn out and can't go another step. you try pushing"
 3090 print "ahead on foot, but it is snowing heavily and everyone is exhausted."
 3100 print : gosub 3740 : print "you stumble and can't get up...."
 3110 print : gosub 3740 : print "some travelers find the bodies of you and your"
 3120 print "family the following spring. they give you a decent"
 3130 print "burial and notify your next of kin." : print
 3140 d = int(14 * (j + ml)) : dm = int(d / 30.5) : dd = int(d - 30.5 * dm)
 3150 print "at the time of your unfortunate demise, you had been on the trail"
 3160 print "for" dm "months and" dd "days and had covered" int(m + 70) " miles."
 3170 print " you had a few supplies left :" : gosub 3350 : print : goto 3310
 3180 rem 
 3190 rem made it!
 3200 ml = (2040 - ma) / (m - ma) : f = f + (1 - ml) * (8 + 5 * e) : gosub 3830
 3210 print "you finally arrived at oregon city after 2040 long miles."
 3220 print "you're exhausted and haggard, but you made it! a real pioneer!"
 3230 d = int(14 * (j + ml)) : dm = int(d / 30.5) : dd = int(d - 30.5 * dm)
 3240 print "you've been on the trail for" dm "months and" dd "days."
 3250 print "you have few supplies remaining :" : gosub 3350
 3260 print : print "president james a. polk sends you his heartiest"
 3270 print "congratulations and wishes you a prosperous life in your new home."
 3280 goto 3310
 3290 rem 
 3300 rem play - again query
 3310 print : input "would you like to play again";a$ : gosub 3770
 3320 if a = 0 then print "okay, good luck!" : gosub 3740 : run
 3330 print "okay. so long for now." : gosub 3740 : scnclr : end
 3340 rem 
 3350 rem subroutine to print inventory
 3360 print "cash", "food", "ammo", "clothes", "medicine, parts, etc."
 3370 if f < 0 then f = 0 else f = int(f)
 3380 if b < 0 then b = 0 else b = int(b)
 3390 if c < 0 then c = 0 else c = int(c)
 3400 if r < 0 then r = 0 else r = int(r)
 3410 print t, f, b, c, r : print : return
 3420 rem 
 3430 rem subroutine to read shooting words and dates
 3440 for i = 1 to 8 : read s$(i) : next i
 3450 data "pow", "bang", "blam", "whop", "pow", "bang", "blam", "whop"
 3460 for i = 1 to 20 : read da$(i) : next i : return
 3470 data "march 29", "april 12", "april 26", "may 10", "may 24", "june 7", "june 21"
 3480 data "july 5", "july 19", "august 2", "august 16", "august 31", "september 13"
 3490 data "september 27", "october 11", "october 25", "november 8", "november 22"
 3500 data "december 6", "december 20"
 3510 rem 
 3520 rem subroutine to read distances and place names
 3530 for i = 1 to 15 : read mp(i), pl$(i) : next i : return
 3540 data 5, "on the high prairie."
 3550 data 200, "near independence crossing on the big blue river."
 3560 data 350, "following the platte river."
 3570 data 450, "near fort kearney."
 3580 data 600, "following the north platte river."
 3590 data 750, "within sight of chimney rock."
 3600 data 850, "near fort laramie."
 3610 data 1000, "close upon independence rock."
 3620 data 1050, "in the big horn mountains."
 3630 data 1150, "following the green river."
 3640 data 1250, "not too far from fort hall."
 3650 data 1400, "following the snake river."
 3660 data 1550, "not far from fort boise."
 3670 data 1850, "in the blue mountains."
 3680 data 2040, "following the columbia river."
 3690 rem 
 3700 rem read probabilities of events
 3710 for i = 1 to 15 : read ep(i) : next : return
 3720 data 6, 11, 13, 15, 17, 22, 32, 35, 37, 42, 44, 54, 64, 69, 95
 3730 rem 
 3740 rem subroutine to create a short pause
 3750 for i = 1 to 1000 : next i : return
 3760 rem 
 3770 rem subroutine to read a yes/no answer
 3780 x$ = left$(a$, 1) : if x$ = "y" or x$ = "y" then a = 0 : return
 3790 if x$ = "n" or x$ = "n" then a = 1 : return
 3800 print "don't understand your answer of " a$ "."
 3810 input "please enter y for 'yes' or n for 'no.' which is it";a$ : goto 3780
 3820 rem 
 3830 rem subroutine to play a fanfare
 3840 fq = 220 : sound 1,fq, 3 : sound 1,fq * 1.333, 3 : sound 1,fq * 1.584, 3
 3850 sound 1,fq * 1.885, 5 : sound 1,fq * 1.584, 2 : sound 1,fq * 1.885, 10 : return
 3860 rem 
 3870 rem subroutine to shoot gun
 3880 rn = 1 + int(4 * rnd(1)) : rem pick a random shooting word
 3890 s1 = ti
 3900 print "type " s$(rn); : input x$
 3910 if s$(rn)<>x$ and s$(rn + 4)<>x$ then print "nope. try again. "; : goto 3900
 3930 br = ti - s1 - dr - 1 : return
