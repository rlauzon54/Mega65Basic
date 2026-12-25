    1 rem safe! by gary marsa
    2 rem 320 terrace apt. 2-s
    3 rem flushing, mi 48433
    4 :
    5 rem cursor #26, jun, 1981
    6 rem copyright (c) 1981 the code works
    7 rem box 550,goleta,ca.93017
    8 :
   10 rem as of 18 june 81
   80 border 0: background 0: foreground 5: x=rnd(0): print chr$(27)+"4"
   90 pg$="safe!":nm$="26":gosub 62000
  100 c$="{home}{down}{down}{down}{down}{down}{down}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}"
  130 s=255
  170 print"{clr}";tab(17)"{CBM-A}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{CBM-S}":print tab(17)"{SHIFT--}0:00{SHIFT--}":print tab(17)"{CBM-Z}{CBM-R}{SHIFT-*}{SHIFT-*}{CBM-R}{CBM-X}"
  180 print tab(10)"O{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}{CBM-Y}P"
  190 print tab(10)"{CBM-G}{CBM-A}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{CBM-S}{CBM-M}"
  200 print tab(10)"{CBM-G}{SHIFT--}";tab(28)"{rvon}{CBM-K}{rvof}{CBM-M}"
  210 print tab(10)"{CBM-G}{SHIFT--}";tab(28)"{rvon}{CBM-K}{rvof}{CBM-M}"
  220 for i=1 to 3:print tab(10)"{CBM-G}{SHIFT--}";tab(28)"{SHIFT--}{CBM-M}":next
  230 print tab(10)"{CBM-G}{SHIFT--} UI";tab(28)"{SHIFT--}{CBM-M}"
  240 print tab(10)"{CBM-G}{SHIFT--} JK";tab(28)"{SHIFT--}{CBM-M}"
  250 print tab(10)"{CBM-G}{SHIFT--} {CBM-D}";tab(28)"{SHIFT--}{CBM-M}      {CBM-@}"
  260 print tab(10)"{CBM-G}{SHIFT--} {CBM-C}{rvon}{CBM-I}{CBM-I}{rvof}{CBM-V}";tab(28)"{SHIFT--}{CBM-M}     {CBM-M}{rvon}Q{rvof}{CBM-G}"
  270 print tab(10)"{CBM-G}{SHIFT--}";tab(28)"{SHIFT--}{CBM-M}     {CBM-M}{rvon}Q{rvof}{CBM-G}"
  280 print tab(10)"{CBM-G}{SHIFT--}";tab(28)"{SHIFT--}{CBM-M}      {CBM-T}"
  290 print"{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{CBM-G}{SHIFT--}";tab(28)"{rvon}{CBM-K}{rvof}{CBM-M}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}";
  300 print"{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{CBM-G}{SHIFT--}";spc(16)"{rvon}{CBM-K}{rvof}{CBM-M}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}";
  310 printspc(10)"{CBM-G}{CBM-Z}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{CBM-X}{CBM-M}       U{SHIFT-*}{SHIFT-*}";
  320 printspc(10)"L{CBM-P}{CBM-P}{CBM-P}{CBM-P}{CBM-P}{CBM-P}{CBM-P}{CBM-P}{CBM-P}{CBM-P}{CBM-P}{CBM-P}{CBM-P}{CBM-P}{CBM-P}{CBM-P}{CBM-P}{CBM-P}{SHIFT-@}    ={rvon} {rvof}{SHIFT-*}K"
  330 print tab(11)"M{CBM-@}N";tab(26)"M{CBM-@}N"
  340 printc$"{up}{left}{CBM-A}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{CBM-S}{down}{left}{left}{left}{left}{left}{left}{SHIFT--}    {SHIFT--}{down}{left}{left}{left}{left}{left}{left}{CBM-Z}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{CBM-X}"
  350 l=0:gosub 1000:r=-1:y=0
  355 u1=157:u2=29:u3=13: rem arrow left, arrow right, return
  360 for i=1 to 4:c(i)=int(50*rnd(1)):next
  370 co$="":for i=1 to 4:s$="r":if i/2=int(i/2) then s$="l"
  380 co$=co$+s$+mid$(str$(c(i)),2):if i<4 then co$=co$+"-"
  390 next:x=int(49*rnd(1)+1)
  400 for i=1 to 2:for j=0 to 49:print c$;:if j<10 then print" ";
  410 print j"{left} ":next:next
  420 for j=0 to x:print c$;:if j<10 then print" ";
  430 print j"{left} ":next
  439 rem 5 minutes minimum up to 6
  440 tl=270+int(61*rnd(1)):clr ti: t=ti
  450 print"{home}{down}";tab(18);: gosub 2010: rem display elapsed time
  460 if y=1 then l=l+1:gosub 1000:r=not r:y=0:gosub 1050:if l=4 then gosub 1510:goto 710
  465 get k$: if k$="" then 490
  470 if asc(k$)=u1 then 810
  480 if asc(k$)=u2 then 900
  485 if asc(k$)=u3 then 1300
  490 if ti-t<tl then 450
  500 background 7: foreground 0
  505 for i=1 to 60:sound 1,64,2
  510 next
  520 print"{home}{rvon}U{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}I":print"{rvon}{SHIFT--}  turn  {SHIFT--}":print"{rvon}{SHIFT--} around {SHIFT--}"
  530 print"{rvon}{SHIFT--} slowly.{SHIFT--}":print"{rvon}{SHIFT--} {SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*} {SHIFT--}":print"{rvon}{SHIFT--} you're {SHIFT--}"
  540 print"{rvon}{SHIFT--} under  {SHIFT--}":print"{rvon}{SHIFT--} arrest!{SHIFT--}":print"{rvon}J{SHIFT-*}{SHIFT-*}{SHIFT-*}{CBM-R}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}K"
  550 print"{rvon}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}K":fori=1to3000:next
  560 for i=1 to 12:for j=941 to 904 step-1:sound 1,j,1:next
  570 for j=904 to 941:sound 1,j,1:next:next
  580 print"{clr}the combination was: {rvon}"co$
  590 print tab(9)"{down}{CBM-A}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{CBM-S}"
  600 print tab(9)"{CBM-Z}{SHIFT-*}{CBM-R}{SHIFT-*}{CBM-I}{SHIFT-*}{SHIFT-*}{CBM-I}{SHIFT-*}{SHIFT-*}{CBM-I}{SHIFT-*}{SHIFT-*}{CBM-I}{SHIFT-*}{SHIFT-*}{CBM-I}{SHIFT-*}{CBM-R}{SHIFT-*}{CBM-X}"
  610 for i=1 to 7:print tab(11)"{SHIFT--} {rvon} {rvof}  {rvon} {rvof}  {rvon} {rvof}  {rvon} {rvof}  {rvon} {rvof} {SHIFT--}":next
  620 print tab(11)"{SHIFT--} {rvon} {rvof}{CBM-@}N{rvon} {rvof}{CBM-@} {rvon} {rvof} {CBM-@}{rvon} {rvof}M{CBM-@}{rvon} {rvof} {SHIFT--}"
  630 for i=1 to 3:print tab(11)"{SHIFT--} {rvon} {rvof}{CBM-G} {CBM-@}{SHIFT-@} {rvon} {rvof} L{CBM-@} {CBM-M}{rvon} {rvof} {SHIFT--}":next
  640 print tab(11)"{SHIFT--} {rvon} {rvof}M{CBM-@}{CBM-@}{SHIFT-@} {rvon} {rvof} L{CBM-@}{CBM-@}N{rvon} {rvof} {SHIFT--}"
  650 print tab(9)"{CBM-A}{SHIFT-*}{CBM-E}{SHIFT-*}{rvon}{CBM-O}{rvof}{SHIFT-*}{SHIFT-*}{rvon}{CBM-O}{rvof}{SHIFT-*}{SHIFT-*}{rvon}{CBM-O}{rvof}{SHIFT-*}{SHIFT-*}{rvon}{CBM-O}{rvof}{SHIFT-*}{SHIFT-*}{rvon}{CBM-O}{rvof}{SHIFT-*}{CBM-E}{SHIFT-*}{CBM-S}"
  660 print tab(9)"{SHIFT--}";tab(29)"{SHIFT--}"
  670 print tab(9)"{CBM-Z}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{CBM-X}":j$="jailbird"
  675 getkey k$
  680 goto 1300
  709 rem display the number of seconds elapsed
  710 print"{home}{down}";tab(18);:gosub 2010:if ti-t<tl then 730
  720 goto 500
  730 get a$:if a$<>chr$(13) then 710
  735 tt=int(ti)
  740 print"{home}{down}{down}{down}{down}{down}{down}{down}{down}{down}{down}{down}{down}";tab(13)"{CBM-I}":for i=1 to 2:print tab(13)"{CBM-K}   ":next
  750 print tab(13)"{CBM-V}":for i=1 to 2000:next:gosub 1100:for i=1 to 4000:next
  760 print"{clr}the combination was: {rvon}"co$
  770 print"{down}{down}{down}{down}{down}{down}{down}{down}{rght}{rght}{rght}{CBM-R}{$a0}{CBM-R}{down}{left}{left}{left}{SHIFT--}{$a0}{SHIFT--}{down}{left}{left}{left}J{CBM-R}K{down}{left}{left}{SHIFT--}{down}{left}{CBM-E}{rght}{up}{up}U{SHIFT-*}I{down}{left}{left}{left}{SHIFT--}{$a0}{SHIFT--}{down}{left}{left}{left}J{SHIFT-*}K{up}{up}{CBM-S}{$a0}{CBM-S}{down}{left}{left}{left}";
  780 print"{SHIFT--}{$a0}{SHIFT--}{down}{left}{left}{left}J{SHIFT-*}{CBM-E}{rght}{rght}{up}{up}{CBM-R}{SHIFT-*}{CBM-R}{SHIFT-*}I{down}{left}{left}{left}{left}{left}{SHIFT--}{$a0}{SHIFT--}{$a0}{SHIFT--}{down}{left}{left}{left}{left}{left}{CBM-E}{$a0}{CBM-E}{$a0}{CBM-E}{up}{up}U{SHIFT-*}I{down}{left}{left}{left}U{SHIFT-*}{CBM-W}{down}{left}{left}{left}J{SHIFT-*}{CBM-E}";
  790 print"{up}{up}{up}{up}{rght}{rght}{CBM-S}{down}{left}{SHIFT--}{down}{left}{left}{left}U{SHIFT-*}{CBM-W}{down}{left}{left}{left}{SHIFT--}{$a0}{SHIFT--}{down}{left}{left}{left}J{SHIFT-*}{CBM-E}{up}{up}U{SHIFT-*}I{down}{left}{left}{left}{CBM-Q}{SHIFT-*}{CBM-X}{down}{left}{left}{left}J{SHIFT-*}K{rght}{rght}{up}{up}{up}.{down}{left}{CBM-S}{down}{left}{SHIFT--}{down}{left}{CBM-E}";
  800 print"{rght}{up}{up}{up}{SHIFT--}{down}{left}{SHIFT-+}{SHIFT-*}{down}{left}{left}{SHIFT--}{down}{left}JK{rght}{up}{up}{up}{rvon}{CBM-K}{down}{left}{CBM-K}{rvof}{down}{left}{CBM-C}{down}{left}{CBM-C}{down}{down}"
  805 ts=ti
  806 if ti-ts < 1 then 806
  807 goto 1300
  810 y=0:if r=-1 then l=0:gosub 1000
  820 x$=mid$(str$(x),2):if x<10 then x$=" "+x$
  830 x1$=mid$(str$(x+1),2):if x+1<10 then x1$=" "+x1$
  840 if x=49 then x1$=" 0"
  850 print c$x$"  ":gosub 990:print c$right$(x$,1)"  "left$(x1$,1):gosub 990
  860 print c$"  "x1$:gosub 990:print c$" "x1$" ":gosub 990
  870 x=x+1:if x=50 then x=0
  880 if x=c(l+1) and r=0 then y=1:sound 1,50,5
  890 sound 1,50,1:goto 490
  900 y=0:if r=0 then l=0:r=-1:gosub 1000
  910 x$=mid$(str$(x),2):if x<10 then x$=" "+x$
  920 x1$=mid$(str$(x-1),2):if x-1<10 then x1$=" "+x1$
  930 if x=0 then x1$="49"
  940 print c$"  "x$:gosub 990:print c$ right$(x1$,1)"  "left$(x$,1):gosub 990
  950 print c$x1$"  ":gosub 990:print c$" "x1$" ":gosub 990
  960 x=x-1:if x=-1 then x=49
  970 if x=c(l+1) and r=-1 then y=1:sound 1,50,5
  980 sound 1,50,1:goto 490
  990 ts=ti
  991 if ti-ts < 0.1 then 991
  992 return
 1000 t@&(23,6)=48+l:return
 1050 ts=ti
 1051 if ti-ts < 0.1 then 1051
 1052 return
 1100 print"{home}{down}{down}{down}{down}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}{rght}";:cu$="{up}{up}{up}{up}{up}{up}{up}{up}{up}{up}{up}{up}{up}{up}"
 1110 d$=cu$+"{CBM-I}{down}{left}{rvon} {down}{left} {down}{left} {down}{left} {down}{left} {down}{left} {down}{left} {down}{left} {down}{left} {down}{left} {down}{left} {down}{left} {down}{left} {down}{left}{CBM-O}{rvof}{left}"+cu$
 1120 print"{CBM-A}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{CBM-Z}";d$;
 1130 print"{SHIFT-*}{down}{left} {down}{left} {down}{left}{SHIFT-*}{down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left} {down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$;
 1140 print"{SHIFT-*}{down}{left} {down}{left}{CBM-A}{down}{left}{CBM-W}{down}{left}{CBM-E}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}W{down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$;
 1150 print"{SHIFT-*}{down}{left} {down}{left}{SHIFT-*}{down}{left}${down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left}{CBM-A}{down}{left}{SHIFT--}{down}{left}{CBM-E}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}Q{down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$;
 1160 print"{SHIFT-*}{down}{left} {down}{left}{CBM-R}{down}{left}{SHIFT--}{down}{left}{CBM-E}{down}{left}{CBM-T}{down}{left}{SHIFT-*}{down}{left}Z{down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}W{down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$;
 1170 print"{SHIFT-*}{down}{left} {down}{left}{SHIFT-*}{down}{left}${down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left}{CBM-S}{down}{left}{SHIFT--}{down}{left}{CBM-E}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}Q{down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$;
 1180 print"{SHIFT-*}{down}{left} {down}{left}{CBM-S}{down}{left}{CBM-Q}{down}{left}{CBM-E}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}W{down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$;
 1190 print"{SHIFT-*}{down}{left} {down}{left} {down}{left}{CBM-S}{down}{left}{CBM-E}{down}{left}{CBM-T}{down}{left} {down}{left}{CBM-A}{down}{left}{CBM-E}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}Q{down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$;
 1200 print"{CBM-R}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{CBM-X}{down}{left}{CBM-T}{down}{left} {down}{left}{SHIFT-*}{down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}Q{down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$;
 1210 print"{CBM-R}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{SHIFT--}{down}{left}{CBM-Z}{down}{left}{CBM-T}{down}{left}{CBM-A}{down}{left}{CBM-W}{down}{left}{CBM-E}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}Q{down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$;
 1220 print"{SHIFT-*}{down}{left} {down}{left} {down}{left} {down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left}{SHIFT-*}{down}{left}${down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}W{down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$;
 1230 print"{SHIFT-*}{down}{left} {down}{left} {down}{left}U{down}{left}J{down}{left}{CBM-T}{down}{left}{CBM-S}{down}{left}{SHIFT--}{down}{left}{CBM-E}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}Q{down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$;
 1240 print"{SHIFT-*}{down}{left} {down}{left}{CBM-O}{down}{left}K{down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}Q{down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$;
 1250 print"{SHIFT-*}{down}{left} {down}{left}{CBM-O}{down}{left}J{down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left} {down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$;
 1260 print"{SHIFT-*}{down}{left} {down}{left} {down}{left}I{down}{left}K{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left} {down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$;
 1270 print"{SHIFT-*}{down}{left} {down}{left} {down}{left} {down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left}{SHIFT-*}{down}{left}{CBM-T}{down}{left} {down}{left} {down}{left} {down}{left}{SHIFT-*}{down}{left}{SHIFT-*}";d$
 1280 for j=1 to 50:sound 1,int(rnd(1)*1000),5:next j
 1081 getkey k$
 1285 return
 1300 gm=gm+1
 1305 gosub 1510:print"{clr}{down}{down}the combination was {rvon}"co$
 1320 sq$="s":if gm=1 then sq$=""
 1325 if tt>0 then wq=wq+1
 1327 print"{down}{down}games played:"gm
 1330 if wg then print"{down}{down}after"gm"game"sq$" you have succeeded"wq"time"sq$
 1340 if tt>0 and (tt<bs or bs=0) then bs=tt
 1345 if bs=0 then 1390
 1360 if tt then print"{down}time this game:"tab(12)int(tt/100)"{left}:"right$(str$(tt),2)"{down}"
 1380 print"best time yet:"tab(12)int(bs/100)"{left}:"right$(str$(bs),2)"{down}"
 1390 print"{down}{down}{down}want to try again ? ";:gosub 60000
 1400 clr ti
 1410 if left$(in$,1)<>"n" then background 0: foreground 1:goto 170
 1420 scnclr:end
 1500 rem clear keyboard buffer
 1510 get p$:if p$="" then return
 1520 goto 1510
 2000 rem display elapsed time as mm:ss
 2010 te=int(ti-t): rem number of seconds elapsed
 2020 tm = int(te/60): rem number of minutes elapsed
 2030 ts = te-(tm*60): rem number of seconds elapsed
 2040 print using "#";tm;":"; using "%02d";ts
 2050 return
60000 in$=" ":zt=ti:zc=2:zd$=chr$(20)
60010 get z$:if z$<>""then 60070
60020 if zt<=ti then print mid$(" {CBM-+}",zc,1);"{left}";:zc=3-zc:zt=ti+15
60030 goto 60010
60070 z=asc(z$):zl=len(in$):if(z and 127)<32 then print" {left}";:goto 60110
60080 if fl and (z and 127)>64 and (z and 127)<91 then z$=chr$((z+128) and 255)
60090 if zl>254 then 60010
60100 in$=in$+z$:print z$;zd$;z$;
60110 if z=13 then let in$=mid$(in$,2):print chr$(13);:return
60120 if z=20 and zl>1 then let in$=left$(in$,zl-1):print"{left}";:goto 60010
60130 if z=141 then z$=chr$(-20*(zl>1)):for z=2 to zl:print z$;:next z:goto 60000
60140 goto 60010
62000 scnclr: print"{down}{down}";tab(15-len(pg$));pg$;"  by gary marsa"
62010 vol 8:print"{down}     cursor #";nm$;"  copyright (c) 1981{down}"
62020 for i=1 to 13:print"{SHIFT-*}{SHIFT-*}{SHIFT-*}";:next i:print"{left}{inst}{SHIFT-*}"
62030 print"{down}the safe way to be a burglar"
62040 print "combination is r-l-r-l"
62050 print "-> move right, <- move left"
62080 print"{down}{down}{down}press {rvon}return{rvof} to begin"
62090 getkey in$
62300 scnclr:clr
62430 goto 100
