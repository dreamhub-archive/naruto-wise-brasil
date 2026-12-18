mob/Clones/Katsuyu
	icon='Katsuyu.dmi'
	pixel_x=-16
	New(mob/M)
		..()
		spawn(280)del(src)
		spawn AI_num_1()
		s_level=M.s_level
		s_vidamax=M.s_vidamax; s_vida=M.s_vidamax
		s_chakramax=M.s_chakramax; s_chakra=M.s_chakramax
		s_tai=M.s_tai; s_taimax=M.s_taimax
		s_nin=M.s_nin; s_ninmax=M.s_ninmax
		s_gen=M.s_gen; s_genmax=M.s_genmax
		s_defesamax=M.s_defesamax; s_defesa=M.s_defesa
		s_esquivamax=M.s_esquivamax; s_esquiva=M.s_esquiva
		s_acertomax=M.s_acertomax; s_acerto=M.s_acerto
		s_regenerarmax=M.s_regenerarmax; s_regenerar=M.s_regenerar
		s_criticomax=M.s_criticomax; s_critico=M.s_critico
	proc/AI_Katsuyu()
		while(1)
			var/mob/alvo
			while(!alvo)
				step_rand(src)
				var/list/alvos=new/list
				for(var/mob/M in view(5))
					if(M==owner)continue
					alvos+=M
				if(alvos.len>0)alvo=pick(alvos)
				sleep(9)
			while(alvo)
				if(get_dist(alvo,src)<2)
					if(Funeral_Stop==0)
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
							Morte(src,alvo)
					sleep(5)
					continue
				if(get_dist(alvo,src)<9)
					step_to(src,alvo)
					sleep(9)
					continue
				break
			sleep(1)
mob/Clones/Sombras
	New()
		..()
		spawn(280)del(src)
		spawn(1.8)
			if(owner)
				spawn()AI_num_1()
				s_level=owner.s_level
				s_vidamax=owner.s_vidamax/4
				s_vida=owner.s_vidamax/4
				s_chakramax=owner.s_chakramax/4
				s_chakra=owner.s_chakramax/4

				s_dano=owner.s_dano
				//s_danomax=owner.s_danomax

				s_defesamax=owner.s_defesamax
				s_defesa=owner.s_defesa

				s_esquivamax=owner.s_esquivamax
				s_esquiva=owner.s_esquiva

				s_acertomax=owner.s_acertomax
				s_acerto=owner.s_acerto

				s_regenerarmax=owner.s_regenerarmax
				s_regenerar=owner.s_regenerar

				s_criticomax=owner.s_criticomax
				s_critico=owner.s_critico

				s_nin=owner.s_nin
				s_ninmax=owner.s_ninmax
				s_gen=owner.s_gen
				s_genmax=owner.s_genmax
mob/Clones/Normais
	New()
		..()
		spawn(280)del(src)
		spawn(1.8)
			if(owner)
				if(s_vida==1)
					spawn()AI_num_2()
				if(s_vida==2)
					spawn(5.4)del(src)
				s_level=owner.s_level
				s_vidamax=1
				s_vida=1
				s_chakramax=rr(owner.s_chakramax/10)
				s_chakra=rr(owner.s_chakramax/10)
				//s_dano=1;s_danomax=1