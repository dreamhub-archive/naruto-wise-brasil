mob
	proc/AI_num_1()
		while(1)
			var/mob/alvo
			while(!alvo)
				step_rand(src)
				var/list/alvos=new/list
				for(var/mob/M in view(4))if(M!=owner&&M.owner!=owner)alvos+=M
				if(alvos.len>0)alvo=pick(alvos)
				sleep(9)
			while(alvo)
				if(get_dist(alvo,src)<2)
					var/pow=0
					var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
					var/miss=0
					if(prob(s_acerto/alvo.s_esquiva*100))pow=rr((s_dano)-(alvo.s_defesa))
					else miss=1
					var/cr=rand(1,8000)
					if(cr<s_critico)
						miss=0
						pow=rr(s_dano)
						style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
					if(pow<0)pow=0
					var/obj/dmg/D=new(alvo.loc)
					D.maptext= style + "<center>[pow]"
					if(miss)D.maptext= style + "<center>Miss"
					D.sshow()
					alvo.s_vida-=pow
					if(alvo.s_vida<1)
						alvo.s_vida=0
						Morte(src.owner,alvo)
					sleep(5)
					continue
				if(get_dist(alvo,src)<9)
					step_to(src,alvo)
					sleep(9)
					continue
				break
			sleep(0.5)
	proc/AI_num_2()
		while(1)
			step_rand(src)
			sleep(9.8)