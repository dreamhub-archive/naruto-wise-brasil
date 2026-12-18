mob/player/layer=40
atom/movable/animate_movement=FORWARD_STEPS
client/control_freak=CONTROL_FREAK_ALL

world
	map_format=TOPDOWN_MAP
	loop_checks=0
	movement_mode=TILE_MOVEMENT_MODE
	fps=50
	view=5
	name="Naruto Wise Brasil"
	hub="Klogaum.nw"
	hub_password="senha99333"
	mob=/mob/player

	New()
		..()
		for(var/mob/M)if(M.client==null&&M.z==12)M.glide_size=1
		spawn()
			while(1)
				for(var/mob/monstros/J)
					var/k=rr(J.s_regvida)
					if(J.s_vida+k<J.s_vidamax)J.s_vida+=k
					else J.s_vida=J.s_vidamax
				sleep(90)
		spawn(270)GS()
		spawn(0.2)
			All_Party=new
			var/savefile/F=new("Save/Party")
			F["All_Party"]>>All_Party
		log=file("Save/erro.txt")
		spawn(140)
			for(var/turf/o)
				if(o.name in list("densidade"))
					o.icon=""
					o.layer=TURF_LAYER
				if(o.name in list("densidadeEopa"))
					o.icon=""
					o.layer=4

	Del()
		for(var/mob/M)if(M.client)winset(M,null,"command=.quit")
		sleep(2)
		..()

var/GS=1
proc/GS()
	while(1)
		for(var/mob/player/M)if(M.XAT)M.XAT.maptext+="O exame Genin terá início em 3 minutos!\n"
		sleep(600)
		for(var/mob/player/M)if(M.XAT)M.XAT.maptext+="O exame Genin terá início em 2 minutos!\n"
		sleep(600)
		for(var/mob/player/M)if(M.XAT)M.XAT.maptext+="O exame Genin terá início em 1 minuto!\n"
		sleep(600)
		for(var/mob/player/M)if(M.XAT)M.XAT.maptext+="O exame Genin começou!!\n"
		GS=1
		sleep(1200)
		GS=0
		sleep(2600)
		for(var/mob/player/M)if(M.z==9)M.loc=locate("ceu[rand(1,3)]")
		for(var/mob/monstros/Mizuki/M)
			new/mob/monstros/Mizuki(M.loc)
			del(M)
		sleep(10000)