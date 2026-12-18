mob/var/tmp/stop=0

atom/movable/var/tmp/can_walk=1
mob/var/tmp{norteF=0;sulF=0;lesteF=0;oesteF=0}

mob/verb/downkey(o as text)
	set instant=1
	switch(o)
		if("1")norteF=1
		if("2")oesteF=1
		if("3")sulF=1
		if("4")lesteF=1

mob/verb/upkey(o as text)
	set instant=1
	switch(o)
		if("1")norteF=0
		if("2")oesteF=0
		if("3")sulF=0
		if("4")lesteF=0

atom/movable/var/gs=1
mob/glide_size=8
mob/proc/side()
	while(1)
		sleep(0.20)
		if(stop>0||taisou_stop==1||Funeral_Stop>0||Regenerar==1||Palmas_stop_boss==1||Palmas_stop>=1)goto final
		if(log_stop!=0)goto final
		if(kaiten_stop==1)goto final
		if(d_Shunshin==1)goto foi
		if(can_walk==0)goto final
		foi
		can_walk=0
		spawn(gs)can_walk=1
		if(norteF&&lesteF)step(src,NORTHEAST);else if(norteF&&oesteF)step(src,NORTHWEST)
		else if(sulF&&lesteF)step(src,SOUTHEAST);else if(sulF&&oesteF)step(src,SOUTHWEST)
		else if(norteF)step(src,NORTH);else if(lesteF)step(src,EAST)
		else if(oesteF)step(src,WEST);else if(sulF)step(src,SOUTH)
		final

mob/player/Move()
	..()
	if(odloc!=loc)
		odloc=loc
		if(s_ener>0)s_ener--

mob/monstros/Move()
	if(Funeral_Stop>0||Palmas_stop>=1)return
	if(log_stop!=0)return
	..()









