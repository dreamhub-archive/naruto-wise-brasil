mob/monstros
	Gaara
		pixel_x=-16
		s_vidamax=6000
		s_vida=6000
		s_chakramax=5000
		s_chakra=5000
		s_dano=750
		s_defesamax=1020
		s_defesa=1020
		s_esquivamax=270
		s_esquiva=270
		s_acertomax=800
		s_acerto=800
		name="Gaara"
		icon='npcs71.dmi'
		density=1
		New()
			spawn(2)AI()
			spawn(3)Change()
			..()
		proc/Change()
			if(s_vida<s_vidamax*0.05)
				s_vidamax=9000+1800
				s_vida=9000+1800
				s_chakramax=5000+1500
				s_chakra=5000+1500
				s_dano=750+160
				s_defesamax=1020+306
				s_defesa=1020+306
				s_esquivamax=270-75
				s_esquiva=270-75
				s_acertomax=800+100
				s_acerto=800+100
				name="GaaraJin"
				icon='npcs74.dmi'
				return
			sleep(10)
			Change()
		proc/AI()
			while(1)
				var/mob/alvo
				while(!alvo)
					step_rand(src)
					var/list/alvos=new/list
					for(var/mob/M in view(4))
						if(M.client||istype(M,/mob/Clones/))alvos+=M
					if(alvos.len>0)
						alvo=pick(alvos)
						if(istype(alvo,istype(alvo,/mob/Clones/)))alvo=pick(alvos)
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
							if(pow<1)pow=1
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
				sleep(0.5)
mob/monstros
	Kyuubi
		pixel_x=-16
		s_vidamax=19000
		s_vida=19000
		s_chakramax=26300
		s_chakra=26300
		s_dano=1700
		s_defesamax=1700
		s_defesa=1700
		s_esquivamax=400
		s_esquiva=400
		s_acertomax=1100
		s_acerto=1100
		name="Kyuubi"
		icon='npcs76.dmi'
		density=1
		New()
			spawn(2)AI()
			spawn(3)Change()
			..()
		proc/Change()
			if(s_vida in list(3500,4200,5900))
				s_vidamax=19000+4000
				s_vida=19000+4000
				s_chakramax=26300+6000
				s_chakra=26300+6000
				s_dano=1700+266
				s_defesamax=1700+241
				s_defesa=1700+241
				s_esquivamax=400+127
				s_esquiva=400+127
				s_acertomax=1100+200
				s_acerto=1100+200
				name="Kyuubi Jin"
				icon='npcs77.dmi'
				return
			sleep(10)
			Change()
		proc/AI()
			while(1)
				var/mob/alvo
				while(!alvo)
					step_rand(src)
					var/list/alvos=new/list
					for(var/mob/M in view(4))
						if(M.client||istype(M,/mob/Clones/))alvos+=M
					if(alvos.len>0)
						alvo=pick(alvos)
						if(istype(alvo,istype(alvo,/mob/Clones/)))alvo=pick(alvos)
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
							if(pow<1)pow=1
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
				sleep(0.5)

// ~~ ~~ ~~ ~~ Hotarubi ~~ ~~ ~~ ~~
mob/monstros
	Hotarubi
		pixel_x=-16
		s_level=14
		s_expmax=800
		s_exp=800
		s_vidamax=1600
		s_vida=1600
		s_chakramax=334
		s_chakra=334
		s_defesamax=70
		s_defesa=70
		s_esquivamax=55
		s_esquiva=55
		s_acertomax=44
		s_acerto=44
		name="Hotarubi"
		icon='npcs72.dmi'
		density=1
		New()
			spawn(2)AI()
			..()
		proc/AI()
			while(1)
				var/mob/alvo
				while(!alvo)
					step_rand(src)
					var/list/alvos=new/list
					for(var/mob/M in view(5))
						if(M.client||istype(M,/mob/Clones/))alvos+=M
					if(alvos.len>0)
						alvo=pick(alvos)
						if(istype(alvo,istype(alvo,/mob/Clones/)))alvo=pick(alvos)
					sleep(3.2)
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
							if(pow<1)pow=1
							var/obj/dmg/D=new(alvo.loc)
							D.maptext= style + "<center>[pow]"
							if(miss)D.maptext= style + "<center>Miss"
							D.sshow()
							alvo.s_vida-=pow
							if(alvo.s_vida<1)
								alvo.s_vida=0
								Morte(src,alvo)
						sleep(3.2)
						continue
					if(get_dist(alvo,src)<9)
						step_to(src,alvo)
						sleep(2)
						continue
					break
				sleep(1)

// ~~ ~~ ~~ ~~ Baki ~~ ~~ ~~ ~~
mob/monstros
	Baki
		pixel_x=-16
		s_level=27
		s_expmax=1750
		s_exp=1750
		s_vidamax=1680
		s_vida=1680
		s_chakramax=742
		s_chakra=742
		s_dano=214
		s_defesamax=94
		s_defesa=94
		s_esquivamax=60
		s_esquiva=60
		s_acertomax=48
		s_acerto=48
		name="Baki"
		icon='npcs73.dmi'
		density=1
		New()
			spawn(2)AI()
			..()
		proc/AI()
			while(1)
				var/mob/alvo
				while(!alvo)
					step_rand(src)
					var/list/alvos=new/list
					for(var/mob/M in view(5))
						if(M.client||istype(M,/mob/Clones/))alvos+=M
					if(alvos.len>0)
						alvo=pick(alvos)
						if(istype(alvo,istype(alvo,/mob/Clones/)))alvo=pick(alvos)
					sleep(6.6)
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
							if(pow<1)pow=1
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
						sleep(6.6)
						continue
					break
				sleep(1)

// ~~ ~~ ~~ ~~ Sasori ~~ ~~ ~~ ~~
mob/monstros
	Sasori
		pixel_x=-16
		s_level=777
		s_expmax=900
		s_exp=400
		s_vidamax=1640
		s_vida=1640
		s_chakramax=1014
		s_chakra=1014
		s_dano=182
		s_defesamax=104
		s_defesa=104
		s_esquivamax=65
		s_esquiva=65
		s_acertomax=78
		s_acerto=78
		name="Sasori"
		icon='npcs79.dmi'
		density=1
		New()
			spawn(2)AI()
			..()
		proc/AI()
			while(1)
				var/mob/alvo
				while(!alvo)
					step_rand(src)
					var/list/alvos=new/list
					for(var/mob/M in view(5))
						if(M.client||istype(M,/mob/Clones/))alvos+=M
					if(alvos.len>0)
						alvo=pick(alvos)
						if(istype(alvo,istype(alvo,/mob/Clones/)))alvo=pick(alvos)
					sleep(3.6)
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
							if(pow<1)pow=1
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
						sleep(2)
						continue
					break
				sleep(1)

// ~~ ~~ ~~ ~~ Khan ~~ ~~ ~~ ~~
mob/monstros
	Khan
		pixel_x=-16
		s_level=44
		s_expmax=900
		s_exp=400
		s_vidamax=3120
		s_vida=3120
		s_chakramax=1116
		s_chakra=1116
		s_dano=254
		s_defesamax=116
		s_defesa=116
		s_esquivamax=70
		s_esquiva=70
		s_acertomax=56
		s_acerto=56
		name="Khan"
		icon='npcs80.dmi'
		density=1
		New()
			spawn(2)AI()
			..()
		proc/AI()
			while(1)
				var/mob/alvo
				while(!alvo)
					step_rand(src)
					var/list/alvos=new/list
					for(var/mob/M in view(5))
						if(M.client||istype(M,/mob/Clones/))alvos+=M
					if(alvos.len>0)
						alvo=pick(alvos)
						if(istype(alvo,istype(alvo,/mob/Clones/)))alvo=pick(alvos)
					sleep(7.6)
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
							if(pow<1)pow=1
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
						sleep(5.2)
						continue
					break
				sleep(1)

// ~~ ~~ ~~ ~~ Mizuki ~~ ~~ ~~ ~~
mob/monstros
	Mizuki
		pixel_x=-16

		s_level=41
		s_exp=3000
		s_vidamax=21480
		s_vida=21480
		s_chakramax=1340
		s_chakra=1340

		s_tai=3960
		s_taimax=3960

		s_nin=360
		s_ninmax=360

		s_gen=360
		s_genmax=360

		s_defesamax=1360
		s_defesa=1360

		s_esquivamax=440
		s_esquiva=440

		s_acertomax=352
		s_acerto=352
		talento=4

		s_critico=15

		s_regvidamax=644
		s_regvida=644

		name="Mizuki"
		icon='npcs81.dmi'
		density=1
		New()
			spawn(2)ver_vida()
			spawn(2)AI()
			..()
		proc/AI()
			while(1)
				var/mob/alvo
				while(!alvo)
					step_rand(src)
					var/list/alvos=new/list
					for(var/mob/M in view(6))
						if(M.client||istype(M,/mob/Clones/))alvos+=M
					if(alvos.len>0)
						alvo=pick(alvos)
						if(istype(alvo,istype(alvo,/mob/Clones/)))alvo=pick(alvos)
					sleep(6.6)
				while(alvo)
					if(get_dist(alvo,src)<2)
						if(Funeral_Stop==0)
							var/pow=0
							var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
							var/miss=0
							if(prob(s_acerto/alvo.s_esquiva*100))pow=((s_tai+talento)*0.8)-(alvo.s_defesa)
							else miss=1
							var/kkkk=rand(1,1000)
							if(kkkk<s_critico)
								miss=0
								pow=(s_tai+talento)*0.8
								style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
							if(pow<0)pow=0
							pow=rr(pow)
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
						sleep(6.6)
						continue
					break
				sleep(1)

// ~~ ~~ ~~ ~~ Iruka ~~ ~~ ~~ ~~
mob/monstros
	Iruka
		pixel_x=-16
		s_level=96
		s_expmax=6000
		s_exp=6000
		s_vidamax=28400
		s_vida=28400
		s_chakramax=3700
		s_chakra=3700
		s_dano=1910
		s_defesamax=840
		s_defesa=840
		s_esquivamax=225
		s_esquiva=225
		s_acertomax=210
		s_acerto=210
		name="Iruka"
		icon='npcs82.dmi'
		density=1
		New()
			spawn(2)AI()
			..()
		proc/AI()
			while(1)
				var/mob/alvo
				while(!alvo)
					step_rand(src)
					var/list/alvos=new/list
					for(var/mob/M in view(5))
						if(M.client||istype(M,/mob/Clones/))alvos+=M
					if(alvos.len>0)
						alvo=pick(alvos)
						if(istype(alvo,istype(alvo,/mob/Clones/)))alvo=pick(alvos)
					sleep(6.6)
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
							if(pow<1)pow=1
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
						sleep(6.6)
						continue
					break
				sleep(1)

// ~~ ~~ ~~ ~~ Hayate ~~ ~~ ~~ ~~
mob/monstros
	Hayate
		pixel_x=-16
		s_level=99
		s_expmax=7200
		s_exp=7200
		s_vidamax=5400
		s_vida=5400
		s_chakramax=3394
		s_chakra=3394
		s_dano=462
		s_defesamax=204
		s_defesa=204
		s_esquivamax=95
		s_esquiva=95
		s_acertomax=74
		s_acerto=74
		name="Hayate"
		icon='npcs83.dmi'
		density=1
		New()
			spawn(2)AI()
			..()
		proc/AI()
			while(1)
				var/mob/alvo
				while(!alvo)
					step_rand(src)
					var/list/alvos=new/list
					for(var/mob/M in view(5))
						if(M.client||istype(M,/mob/Clones/))alvos+=M
					if(alvos.len>0)
						alvo=pick(alvos)
						if(istype(alvo,istype(alvo,/mob/Clones/)))alvo=pick(alvos)
					sleep(6.6)
				while(alvo)
					if(get_dist(alvo,src)<2)
						if(Funeral_Stop==0)
							var/pow=0
							var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
							var/miss=0
							if(prob(s_acerto/alvo.s_esquiva*100))pow=rr((s_tai)-(alvo.s_defesa))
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
						sleep(6.6)
						continue
					break
				sleep(1)

// ~~ ~~ ~~ ~~ Tenten ~~ ~~ ~~ ~~
mob/monstros
	Tenten
		pixel_x=-16
		s_level=122
		s_expmax=5000
		s_exp=5000
		s_vidamax=6600
		s_vida=6600
		s_chakramax=3020
		s_chakra=3020
		s_dano=598
		s_defesamax=282
		s_defesa=282
		s_esquivamax=110
		s_esquiva=110
		s_acertomax=88
		s_acerto=88
		name="Tenten"
		icon='npcs84.dmi'
		density=1
		New()
			spawn(2)AI()
			..()
		proc/AI()
			while(1)
				var/mob/alvo
				while(!alvo)
					step_rand(src)
					var/list/alvos=new/list
					for(var/mob/M in view(5))
						if(M.client||istype(M,/mob/Clones/))alvos+=M
					if(alvos.len>0)
						alvo=pick(alvos)
						if(istype(alvo,istype(alvo,/mob/Clones/)))alvo=pick(alvos)
					sleep(0.8)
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
							if(pow<1)pow=1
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
						sleep(0.8)
						continue
					break
				sleep(1)

// ~~ ~~ ~~ ~~ Kiba ~~ ~~ ~~ ~~
mob/monstros
	Kiba
		pixel_x=-16
		s_level=27
		s_expmax=200
		s_exp=200

		s_vidamax=12912
		s_vida=12912
		s_chakramax=1256
		s_chakra=1256

		s_tai=3104
		s_taimax=3104

		s_nin=304
		s_ninmax=304

		s_gen=304
		s_genmax=304

		s_defesamax=352
		s_defesa=352

		s_esquivamax=422
		s_esquiva=422

		s_acertomax=312
		s_acerto=312
		talento=3

		s_critico=14

		name="Kiba"
		icon='npcs85.dmi'
		density=1
		glide_size=1
		New()
			spawn(2)AI()
			..()
		proc/AI()
			while(1)
				var/mob/alvo
				while(!alvo)
					step_rand(src)
					var/list/alvos=new/list
					for(var/mob/M in view(5))
						if(M.client||istype(M,/mob/Clones/))
							alvos+=M
							if(M.z==12)alvos-=M
					if(alvos.len>0)
						alvo=pick(alvos)
						if(istype(alvo,istype(alvo,/mob/Clones/)))alvo=pick(alvos)
					sleep(6.6)
				while(alvo)
					if(get_dist(alvo,src)<2)
						if(Funeral_Stop==0)
							var/pow=0
							var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
							var/miss=0
							if(prob(s_acerto/alvo.s_esquiva*100))pow=((s_tai+talento)*0.8)-(alvo.s_defesa)
							else miss=1
							var/cr=rand(1,8000)
							if(cr<s_critico)
								miss=0
								pow=(s_tai+talento)*0.8
								style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
							if(pow<1)pow=1
							pow=rr(pow)
							var/obj/dmg/D=new(alvo.loc)
							D.maptext= style + "<center>[pow]"
							if(miss)D.maptext= style + "<center>Miss"
							D.sshow()
							alvo.s_vida-=pow
							if(alvo.s_vida<1)
								alvo.s_vida=0
								Morte(src,alvo)
						sleep(3.4)
						continue
					if(get_dist(alvo,src)<9)
						step_to(src,alvo)
						sleep(5.2)
						if(prob(3))sleep(0.2)
						if(prob(1))sleep(5.4)
						continue
					break
				sleep(1)

// ~~ ~~ ~~ ~~ Shimo ~~ ~~ ~~ ~~
mob/monstros
	Shino
		pixel_x=-16
		s_level=154
		s_expmax=5000
		s_exp=5000
		s_vidamax=6600
		s_vida=6600
		s_chakramax=3020
		s_chakra=3020
		s_dano=598
		s_defesamax=282
		s_defesa=282
		s_esquivamax=110
		s_esquiva=110
		s_acertomax=88
		s_acerto=88
		name="Shino"
		icon='npcs86.dmi'
		density=1
		New()
			spawn(2)AI()
			..()
		proc/AI()
			while(1)
				var/mob/alvo
				while(!alvo)
					step_rand(src)
					var/list/alvos=new/list
					for(var/mob/M in view(5))
						if(M.client||istype(M,/mob/Clones/))alvos+=M
					if(alvos.len>0)
						alvo=pick(alvos)
						if(istype(alvo,istype(alvo,/mob/Clones/)))alvo=pick(alvos)
					sleep(6.6)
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
							if(pow<1)pow=1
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
						sleep(6.6)
						continue
					break
				sleep(1)