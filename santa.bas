    5 border 0: background 0: foreground 1: x=rnd(0)
   10 mn$=mid$(dt$,4,2): gosub 600
   15 dy=val(left$(dt$,2))
   20 yr=val(right$(dt$,4))
   30 xm=358
   40 if mod(yr,40) =0 and mod(yr,100) <> 0 then xm=xn+1
   50 gosub 370
   70 y=200: y2=200
  180 h=23-val(left$(ti$,2))
  210 m=59-val(mid$(ti$,4,2))
  220 s=60-val(right$(ti$,2))
  230 sh=(h*60)*60
  240 sm=m*60
  250 ts=sh+sm+s
  260 cs=((xm-yd)*86400)+ts
  270 hc=cs/3600
  280 mc=cs/60
  290 pd=ts/86400
  300 print "santa comes in:"
  310 print xm-yd+pd;" days"
  320 print hc;" hours"
  330 print mc;" minutes"
  340 print cs;" seconds"
  360 end
  370 if m = 1 then yd = dy
  380 if m = 2 then yd = 31+dy
  390 if m = 3 then yd = 59+dy
  400 if m = 4 then yd = 90+dy
  410 if m = 5 then yd = 120+dy
  420 if m = 6 then yd = 151+dy
  430 if m = 7 then yd = 181+dy
  440 if m = 8 then yd = 212+dy
  450 if m = 9 then yd = 243+dy
  460 if m = 10 then yd = 273+dy
  470 if m = 11 then yd = 304+dy
  480 if m = 12 then yd = 334+dy
  490 if m> 2 and mod( yr , 4)=0 and mod(yr , 100)<>0 then yd=yd+1
  500 return
  600 ms$="janfebmaraprmayjunjulaugsepoctnovdec"
  610 m=instr(ms$,mn$)
  620 m=int((m-1)/3)+1
  630 return
