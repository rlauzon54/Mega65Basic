    2 border 0: background 0: foreground 5: x=rnd(0):scnclr:print chr$(27)+"8"
    7 print tab(34);"oregon trail": print tab(34);"1975 version":print:print
    8 print tab(15)"by minnesota educational computing consortium staff":print:print:print
    9 rem  programming revisions by don rawitsch - 1975
   11 rem  current version - 3/27/75
   15 rem  **for the meaning of the variables used, list lines 4900-4960**
   30 print "do you need instructions  (yes/no)";
   35 input c$
   40 if c$="no" then 400
   45 print:print:print
   59 rem ***instructions***
   60 print "this program simulates a trip over the oregon trail from"
   65 print "independence, missouri to oregon city, oregon in 1847."
   70 print "your family of five will cover the 2000 mile oregon trail"
   75 print "in 5-6 months --- if you make it alive."
   80 print
   85 print "you had saved $900 to spend for the trip, and you've just"
   90 print "   paid $200 for a wagon."
   95 print "you will need to spend the rest of your money on the"
  100 print "   following items:"
  105 print
  110 print "     oxen - you can spend $200-$300 on your team"
  115 print "            the more you spend, the faster you'll go"
  120 print "               because you'll have better animals"
  125 print
  130 print "     food - the more you have, the less chance there"
  135 print "               is of getting sick"
  140 print
  145 print "     ammunition - $1 buys a belt of 50 bullets"
  150 print "            you will need bullets for attacks by animals"
  155 print "               and bandits, and for hunting food"
  160 print "press a key to continue...":getkey k$:scnclr
  165 print "     clothing - this is especially important for the cold"
  170 print "               weather you will encounter when crossing"
  175 print "               the mountains"
  180 print
  185 print "     miscellaneous supplies - this includes medicine and"
  190 print "               other things you will need for sickness"
  195 print "               and emergency repairs"
  205 print "press any key to continue...":getkey k$:scnclr
  210 print "you can spend all your money before you start your trip -"
  215 print "or you can save some of your cash to spend at forts along"
  220 print "the way when you run low.  however, items cost more at"
  225 print "the forts.  you can also go hunting along the way to get"
  230 print "more food."
  235 print "whenever you have to use your trusty rifle along the way,"
  240 print "you will see the words: type bang.  the faster you type"
  245 print "in the word 'bang' and hit the 'return' key, the better"
  250 print "luck you'll have with your gun."
  260 print
  262 print "when asked to enter money amounts, don't use a '$'."
  263 print
  265 print "good luck!!!"
  300 print "press any key to continue...":getkey k$:scnclr
  399 rem ***initial purchases***
  400 x1=-1
  405 k8=0:s4=0:f1=0:f2=0:m=0:m9=0:d3=0
  410 print:print:print
  415 print "how much do you want to spend on your oxen team";
  420 input a
  425 if a >= 200 then 440
  430 print "not enough"
  435 goto 415
  440 if a <= 300 then 455
  445 print "too much"
  450 goto 415
  455 print "how much do you want to spend on food";
  460 input f
  470 if f >= 0 then 485
  475 print "impossible"
  480 goto 455
  485 print "how much do you want to spend on ammunition";
  490 input b
  495 if b >= 0 then 510
  500 print "impossible"
  505 goto 485
  510 print "how much do you want to spend on clothing";
  515 input c
  520 if c >= 0 then 535
  525 print "impossible"
  530 goto 510
  535 print "how much do you want to spend on miscelaneous supplies";
  540 input m1
  545 if m1 >= 0 then 560
  550 print "impossible"
  555 goto 535
  560 t=700-a-f-b-c-m1
  565 if t >= 0 then 580
  570 print "you overspent--you only had $700 to spend.  buy again"
  575 goto 410
  580 b=50*b
  585 print "after all your purchases, you now have";t;"dollars left"
  590 print
  595 print "monday march 29 1847"
  600 print
  605 goto 1000
  700 if m >= 2040 or d3>17 then 4000
  709 rem ***setting date***
  710 d3=d3+1
  715 print:print:print
  720 print "monday ";
  725 if d3>10 then 735
  730 on d3 goto 740,750,760,770,780,790,800,810,820,830
  735 on d3-10 goto 840,850,860,870,880,890,900
  740 print "april 12 ";
  744 goto 910
  750 print "april 26 ";
  755 goto 910
  760 print "may 10 ";
  765 goto 910
  770 print "may 24 ";
  775 goto 910
  780 print "june 7 ";
  785 goto 910
  790 print "june 21 ";
  795 goto 910
  800 print "july 5 ";
  805 goto 910
  810 print "july 19 ";
  815 goto 910
  820 print "august 2 ";
  825 goto 910
  830 print "august 16 ";
  835 goto 910
  840 print "august 31 ";
  845 goto 910
  850 print "september 13 ";
  855 goto 910
  860 print "september 27 ";
  865 goto 910
  870 print "october 11 ";
  875 goto 910
  880 print "october 25 ";
  885 goto 910
  890 print "november 8 ";
  895 goto 910
  900 print "november 22 ";
  910 print "1847"
  915 print
  999 rem ***beginning each turn***
 1000 if f >= 0 then 1015
 1010 f=0
 1015 if b >= 0 then 1025
 1020 b=0
 1025 if c >= 0 then 1035
 1030 c=0
 1035 if m1 >= 0 then 1045
 1040 m1=0
 1045 if f >= 12 then 1055
 1050 print "you'd better do some hunting or buy food and soon!!!!"
 1055 f=int(f)
 1060 b=int(b)
 1065 c=int(c)
 1070 m1=int(m1)
 1075 t=int(t)
 1080 m=int(m)
 1085 m2=m
 1090 if s4=1 then 1105
 1095 if k8=1 then 1105
 1100 goto 1130
 1105 t=t-20
 1110 if t<0 then 3520
 1115 print "doctor's bill is $20"
 1120 let k8=s4=0
 1130 if m9=1 then 1145
 1135 print "total mileage is";m
 1140 goto 1160
 1145 print "total mileage is 950"
 1150 m9=0
 1160 print "food","bullets","clothing","misc.","cash"
 1165 print f,b,c,m1,t
 1300 if x1=-1 then 1350
 1305 x1=x1*-1
 1310 print "do you want to (1) stop at the next fort, (2) hunt, ";
 1315 print "or (3) continue"
 1320 input x
 1325 if x>2 then 1340
 1330 if x<1 then 1340
 1332 let x=int(x)
 1335 goto 1400
 1340 let x=3
 1345 goto 1400
 1350 print "do you want to (1) hunt, or (2) continue"
 1355 input x
 1360 if x=1 then 1370
 1365 let x=2
 1370 let x=x+1
 1375 if x=3 then 1395
 1380 if b>39 then 1395
 1385 print "tough---you need more bullets to go hunting"
 1390 goto 1350
 1395 x1=x1*-1
 1400 on x goto 1500,1700,1800
 1499 rem ***stopping at fort***
 1500 print "enter what you wish to spend on the following"
 1505 print "food";
 1510 gosub 1520
 1515 goto 1555
 1520 input p
 1525 if p<0 then 1550
 1530 t=t-p
 1535 if t >= 0 then 1550
 1537 print "you don't have that much--keep your spending down"
 1540 t=t+p
 1545 p=0
 1550 return
 1555 f=f+2/3*p
 1560 print "ammunition";
 1565 gosub 1520
 1570 let b=int(b+2/3*p*50)
 1575 print "clothing";
 1580 gosub 1520
 1585 c=c+2/3*p
 1590 print "miscellaneous supplies";
 1595 gosub 1520
 1600 m1=m1+2/3*p
 1605 m=m-45
 1610 goto 1800
 1699 rem ***hunting***
 1700 if b>39 then 1715
 1705 print "tough---you need more bullets to go hunting"
 1710 goto 1310
 1715 m=m-45
 1720 gosub 4500
 1725 if b1 <= 1 then 1755
 1730 if 100*rnd(1)<13*b1 then 1780
 1735 f=f+48-2*b1
 1740 print "nice shot--right through the neck--feast tonight!!"
 1745 b=b-10-3*b1
 1750 goto 1800
 1752 rem **bells in line 1755**
 1755 print "right ";:play "d": print"between ";:play "d": print"the eyes";:play "d": print"---you got a";:play "d": print" big one!!!!":play "d"
 1765 f=f+52+rnd(1)*6
 1770 b=b-10-rnd(1)*4
 1775 goto 1800
 1780 print "sorry---no luck today"
 1800 if f >= 13 then 1900
 1805 goto 3500
 1899 rem ***eating***
 1900 print "do you want to eat (1) poorly  (2) moderately ";
 1902 print "or (3) well";
 1905 input e:print:print:print
 1910 if e>3 then 1900
 1915 if e<1 then 1900
 1920 let e=int(e)
 1930 let f=f-8-5*e
 1935 if f >= 0 then 2000
 1940 f=f+8+5*e
 1945 print "you can't eat that well"
 1950 goto 1900
 2000 let m=m+200+(a-220)/5+10*rnd(1)
 2005 l1=c1=0
 2099 rem ***riders attack***
 2100 if rnd(1)*10>((m/100-4)^2+72)/((m/100-4)^2+12)-1 then 2500
 2105 print "riders ahead.  they ";
 2110 s5=0
 2115 if rnd(1)<.8 then 2130
 2120 print "don't ";
 2125 s5=1
 2130 print "look hostile"
 2135 print "tactics"
 2140 print "(1) run  (2) attack  (3) continue  (4) circle wagons"
 2145 print "if you run you'll gain time but wear down your oxen"
 2150 print "if you circle you'll lose time"
 2155 if rnd(1)>.2 then 2165
 2160 s5=1-s5
 2165 input t1
 2170 if t1<1 then 2140
 2175 if t1>4 then 2140
 2180 t1=int(t1)
 2185 if s5=1 then 2330
 2190 if t1>1 then 2220
 2195 m=m+20
 2200 m1=m1-15
 2205 b=b-150
 2210 a=a-40
 2215 goto 2395
 2220 if t1>2 then 2285
 2225 gosub 4500
 2230 b=b-b1*40-80
 2235 if b1>1 then 2250
 2240 print "nice shooting---you drove them off"
 2245 goto 2395
 2250 if b1 <= 4 then 2275
 2255 print "lousy shot---you got knifed"
 2260 k8=1
 2265 print "you have to see ol' doc blanchard"
 2270 goto 2395
 2275 print "kinda slow with your colt .45"
 2280 goto 2395
 2285 if t1>3 then 2310
 2290 if rnd(1)>.8 then 2390
 2295 let b=b-150
 2300 m1=m1-15
 2305 goto 2395
 2310 gosub 4500
 2315 b=b-b1*30-80
 2320 m=m-25
 2325 goto 2235
 2330 if t1>1 then 2350
 2335 m=m+15
 2340 a=a-10
 2345 goto 2395
 2350 if t1>2 then 2370
 2355 m=m-5
 2360 b=b-100
 2365 goto 2395
 2370 if t1>3 then 2380
 2375 goto 2395
 2380 m=m-20
 2385 goto 2395
 2390 print "they did not attack"
 2392 goto 2500
 2395 if s5=0 then 2410
 2400 print "riders were friendly, but check for possible losses"
 2405 goto 2500
 2410 print "riders were hostile--check for losses"
 2415 if b >= 0 then 2500
 2420 print "you ran out of bullets and got massacred by the riders"
 2425 goto 3600
 2499 rem ***selection of events***
 2500 let d1=0
 2505 restore
 2510 r1=100*rnd(1)
 2515 let d1=d1+1
 2520 if d1=16 then 3020
 2525 read d
 2530 if r1>d then 2515
 2535 data 6,11,13,15,17,22,32,35,37,42,44,54,64,69,95
 2537 if d1>10 then 2545
 2540 on d1 goto 2550,2570,2590,2615,2630,2645,2660,2690,2785,2810
 2545 on d1-10 goto 2825,2860,2885,2970,2990,3020
 2550 print "wagon breaks down--lose time and supplies fixing it"
 2555 let m=m-15-5*rnd(1)
 2560 let m1=m1-8
 2565 goto 3100
 2570 print "ox injures leg---slows you down rest of trip"
 2575 let m=m-25
 2580 let a=a-20
 2585 goto 3100
 2590 print "bad luck---your daughter broke her arm"
 2595 print "you had to stop and use supplies to make a sling"
 2600 m=m-5-4*rnd(1)
 2605 m1=m1-2-3*rnd(1)
 2610 goto 3100
 2615 print "ox wanders off---spend time looking for it"
 2620 m=m-17
 2625 goto 3100
 2630 print "your son gets lost---spend half the day looking for him"
 2635 m=m-10
 2640 goto 3100
 2645 print "unsafe water--lose time looking for clean spring"
 2650 let m=m-10*rnd(1)-2
 2655 goto 3100
 2660 if m>950 then 2935
 2665 print "heavy rains---time and supplies lost"
 2670 f=f-10
 2672 b=b-500
 2675 m1=m1-15
 2680 m=m-10*rnd(1)-5
 2685 goto 3100
 2690 print "bandits attack"
 2700 gosub 4500
 2705 b=b-20*b1
 2715 if b >= 0 then 2735
 2720 print "you ran out of bullets---they get lots of cash"
 2725 t=t/3
 2730 goto 2740
 2735 if b1 <= 1 then 2770
 2740 print "you got shot in the leg and they took one of your oxen"
 2745 k8=1
 2750 print "better have a doc look at your wound"
 2755 m1=m1-5
 2760 a=a-20
 2765 goto 3100
 2770 print "quickest draw outside of dodge city!!!"
 2775 print "you got 'em!"
 2780 goto 3100
 2785 print "there was a fire in your wagon--food and supplies damaged"
 2790 f=f-40
 2792 b=b-400
 2795 let m1=m1-rnd(1)*8-3
 2800 m=m-15
 2805 goto 3100
 2810 print "lose your way in heavy fog---time is lost"
 2815 m=m-10-5*rnd(1)
 2820 goto 3100
 2825 print "you killed a poisonous snake after it bit you"
 2830 b=b-10
 2835 m1=m1-5
 2840 if m1 >= 0 then 2855
 2845 print "you die of snakebite since you have no medicine"
 2850 goto 3600
 2855 goto 3100
 2860 print "wagon gets swamped fording river--lose food and clothes"
 2865 f=f-30
 2870 c=c-20
 2875 m=m-20-20*rnd(1)
 2880 goto 3100
 2885 print "wild animals attack!"
 2887 gosub 4500
 2889 if b>39 then 2895
 2890 print "you were too low on bullets--"
 2891 print "the wolves overpowered you"
 2892 k8=1
 2893 goto 3555
 2895 if b1>2 then 2910
 2900 print "nice shootin' pardner---they didn't get much"
 2905 goto 2915
 2910 print "slow on the draw---they got at your food and clothes"
 2915 b=b-20*b1
 2920 c=c-b1*4
 2925 f=f-b1*8
 2930 goto 3100
 2935 print "cold weather---brrrrrrr!---you ";
 2940 if c>22+4*rnd(1) then 2955
 2945 print "don't ";
 2950 c1=1
 2955 print "have enough clothing to keep you warm"
 2960 if c1=0 then 3100
 2965 goto 4700
 2970 print "hail storm---supplies damaged"
 2975 m=m-5-rnd(1)*10
 2977 b=b-200
 2980 m1=m1-4-rnd(1)*3
 2985 goto 3100
 2990 if e=1 then 4700
 2995 if e=3 then 3010
 3000 if rnd(1)>.25 then 4700
 3005 goto 3100
 3010 if rnd(1)<.5 then 4700
 3015 goto 3100
 3020 print "helpful indians show you where to find more food"
 3025 f=f+14
 3030 goto 3100
 3099 rem ***mountains***
 3100 if m <= 950 then 700
 3105 if rnd(1)*10>9-((m/100-15)^2+72)/((m/100-15)^2+12) then 3175
 3110 print "rugged mountains"
 3115 if rnd(1)>.1 then 3135
 3120 print "you got lost---lose valuable time trying to find trail!"
 3125 m=m-60
 3130 goto 3175
 3135 if rnd(1)>.11 then 3160
 3140 print "wagon damaged!---lose time and supplies"
 3145 m1=m1-5
 3147 b=b-200
 3150 m=m-20-30*rnd(1)
 3155 goto 3175
 3160 print "the going gets slow"
 3165 m=m-45-rnd(1)/.02
 3175 if f1=1 then 3195
 3180 f1=1
 3185 if rnd(1)<.8 then 3300
 3190 print "you made it safely through south pass--no snow"
 3195 if m<1700 then 3215
 3200 if f2=1 then 3215
 3205 f2=1
 3210 if rnd(1)<.7 then 3300
 3215 if m>950 then 700
 3220 m9=1
 3225 goto 700
 3300 print "blizzard in mountain pass--time and supplies lost"
 3305 l1=1
 3310 f=f-25
 3315 m1=m1-10
 3317 b=b-300
 3320 m=m-30-40*rnd(1)
 3325 if c<18+2*rnd(1) then 4700
 3330 goto 3215
 3499 rem ***dying***
 3500 print "you ran out of food and starved to death"
 3505 goto 3600
 3520 let t=0
 3525 print "you can't afford a doctor"
 3530 goto 3555
 3550 print "you ran out medical supplies"
 3555 print "you died of ";
 3560 if k8=1 then 3575
 3565 print "pneumonia"
 3570 goto 3600
 3575 print "injuries"
 3600 print
 3602 print "do to your unfortunate situation, there are a few"
 3605 print "formalities we must go through"
 3610 print
 3615 print "would you like a minister?"
 3620 input c$
 3630 print "would you like a fancy funeral?"
 3635 input c$
 3650 print "would you like us to inform your next of kin?"
 3652 input c$
 3654 if c$="yes" then 3670
 3656 print "your aunt nellie in st. louis is anxious to hear"
 3658 print
 3670 print "we thank you for this information and we are sorry you"
 3675 print "didn't make it to the great territory of oregon"
 3680 print "better luck next time"
 3685 print
 3690 print
 3695 print tab(30);"sincerely"
 3700 print
 3705 print tab(17);"the oregon city chamber of commerce"
 3710 end
 3999 rem ***final turn***
 4000 f9=(2040-m2)/(m-m2)
 4005 f=f+(1-f9)*(8+5*e)
 4010 print
 4012 rem *bells in lines 4015, 4020*
 4015 print "you";:play "d": print" finally arrived";:play "d": print" at oregon";:play "d": print" city";:play "d"
 4020 print " after";:play "d": print" 2040 long miles";:play "d": print"---hooray!!!!!":play "d"
 4025 print
 4030 f9=int(f9*14)
 4035 d3=d3*14+f9
 4040 f9=f9+1
 4045 if f9<8 then 4055
 4050 f9=f9-7:print:print:print
 4055 on f9 goto 4060,4070,4080,4090,4100,4110,4120
 4060 print "monday ";
 4065 goto 4125
 4070 print "tuesday ";
 4075 goto 4125
 4080 print "wednesday ";
 4085 goto 4125
 4090 print "thursday ";
 4095 goto 4125
 4100 print "friday ";
 4105 goto 4125
 4110 print "saturday ";
 4115 goto 4125
 4120 print "sunday ";
 4125 if d3>124 then 4145
 4130 d3=d3-93
 4135 print "july ";d3;" 1847"
 4140 goto 4215
 4145 if d3>155 then 4165
 4150 d3=d3-124
 4155 print "august ";d3;" 1847"
 4160 goto 4215
 4165 if d3>185 then 4185
 4170 d3=d3-155
 4175 print "september ";d3;" 1847"
 4180 goto 4215
 4185 if d3>216 then 4205
 4190 d3=d3-185
 4195 print "october ";d3;" 1847"
 4200 goto 4215
 4205 d3=d3-216
 4210 print "november ";d3;" 1847"
 4215 print
 4220 print "food","bullets","clothing","misc. supp.","cash"
 4230 if b>0 then 4240
 4235 let b=0
 4240 if c>0 then 4250
 4245 let c=0
 4250 if m1>0 then 4260
 4255 let m1=0
 4260 if t>0 then 4270
 4265 let t=0
 4270 if f>0 then 4285
 4275 let f=0
 4285 print int(f),int(b),int(c),int(m1),int(t)
 4290 print
 4295 print "president james k. polk sends you his"
 4297 print "      heartiest congratulations"
 4300 print
 4305 print tab(11);"and wishes you a prosperous life ahead"
 4310 print
 4315 print tab(22);"at your new home"
 4320 end
 4499 rem ***shooting sub-routine***
 4500 print "type bang";
 4510 b2=7: c$="": b1=ti
 4515 input c$
 4520 print
 4525 if c$="bang" then let b1=(ti-b1)/60: goto 4535
 4530 b1=7
 4535 return
 4699 rem ***illness sub-routine***
 4700 if 100*rnd(1)<10+35*(e-1) then 4740
 4705 if 100*rnd(1)<100-(40/4^(e-1)) then 4760
 4715 print "serious illness---"
 4720 print "you must stop for medical attention"
 4725 m1=m1-10
 4730 s4=1
 4735 goto 4780
 4740 print "mild illness---medicine used"
 4745 m=m-5
 4750 m1=m1-2
 4755 goto 4780
 4760 print "bad illness---medicine used"
 4765 m=m-5
 4770 m1=m1-5
 4780 if m1<0 then 3550
 4785 if l1=1 then 3215
 4790 goto 3100
 4900 rem ***idendification of variables in the program***
 4902 rem a = amount spent on animals
 4904 rem b = amount spent on ammunition
 4906 rem b1 = actual response time for inputing 'bang'
 4908 rem b2 = maximum response time for inputing 'bang'
 4910 rem c = amount spent on clothing
 4912 rem c1 = flag for insufficient clothing in cold weather
 4914 rem c$ = yes/no response to questions
 4916 rem d1 = counter in generating events
 4918 rem d3 = turn number for setting date
 4920 rem d4 = current date
 4922 rem e = choice of eating
 4924 rem f = amount spent on food
 4926 rem f1 = flag for clearing south pass
 4928 rem f2 = flag for clearing blue mountains
 4930 rem f9 = fraction of 2 weeks traveled on final turn
 4932 rem k8 = flag for injury
 4934 rem l1 = flag for blizzard
 4936 rem m = total mileage whole trip
 4938 rem m1 = amount spent on miscellaneous supplies
 4940 rem m2 = total mileage up through previous turn
 4942 rem m9 = flag for clearing south pass in setting mileage
 4944 rem p = amount spent on items at fort
 4946 rem r1 = random number in choosing events
 4948 rem s4 = flag for illness
 4950 rem s5 = 'hostility of riders' factor
 4952 rem t = cash left over after initial purchases
 4954 rem t1 = choice of tactics when attacked
 4956 rem x = choice of action for each turn
 4958 rem x1 = flag for fort option
 5000 end
