mob
	var/pagina=1
	var/tmp
		gogogo=1
		obj/eyes
		obj/hair
		obj/chapeu
		obj/blusa
		obj/baixo_dir
		obj/topo_dir
		obj/mid_dir
		obj/char_
		obj/slot_a1
		obj/slot_a2
		obj/slot_a3
		obj/slot_a4
		obj/slot_a5
		obj/slot_a6
		obj/Armazem_Main
		obj/Bau
		obj/descc
		obj/desccw
		turf/odloc
		obj/myouro
		obj/select
		obj/Jutwin
		obj/Atrwin
		obj/Hpbar
		obj/Chbar
		obj/Enbar
		obj/Xpbar
		obj/char_display
		obj/ouro_bau
		obj/loja_np
obj/body
	vis_flags=VIS_INHERIT_DIR
	pixel_x=-16
obj/ALMA
	layer=81;icon='alma.dmi'
	Click()
		var/mob/M=loc
		usr.Click(M)
		..()
mob/var/buff001=0
mob/var/buff002=0
mob/var/buff014=0
mob/var
	s_banco=0

	s_level=1
	s_expmax=100
	s_exp=0

	s_vidamax2=720
	s_vidamax=720
	s_vida=34

	s_chakramax2=500
	s_chakramax=500
	s_chakra=25

	s_enermax2=200
	s_enermax=200
	s_ener=11

	j_Pontos=10
	j_Vida=1
	j_Chakra=1
	j_Taijutsu=1
	j_Ninjutsu=1
	j_Genjutsu=1
	j_Defesa=1

	s_dano=100

	s_regvidamax=34
	s_regvida=34

	s_regchakramax=25
	s_regchakra=25

	s_regenermax=10
	s_regener=10

	s_tai=200
	s_taimax=200

	s_nin=200
	s_ninmax=200

	s_gen=200
	s_genmax=200

	s_defesamax=20
	s_defesa=20

	s_esquivamax=400
	s_esquiva=400

	s_acertomax=360
	s_acerto=360

	s_regenerarmax=0.08
	s_regenerar=0.08

	s_criticomax=10
	s_critico=10

	s_sortemax=10
	s_sorte=10

	s_adremax=0
	s_adre=0

	s_kat=1
	s_katmax=1

	s_rai=1
	s_raimax=1

	s_clan="null"
	s_vila="null"

	s_gold=5
	s_rank="Estudante"
	s_sub=""
	s_ele1=""
	s_ele2=""
	f_ele=""

	n_katon=0.01
	n_suiton=0.01
	n_doton=0.01
	n_raiton=0.01
	n_fuuton=0.01

	n2_katon=0.01
	n2_suiton=0.01
	n2_doton=0.01
	n2_raiton=0.01
	n2_fuuton=0.01

	s_ProbCrit=3
	s_ProbSor=3
	inutil=4

	talento=0
	talentomax=0
	talentomax2=0

	JutsudeDisfarceOn=0
	JutsudeDisfarceVar=0
	JutsudeDisfarceTot=0

	carga=2000

mob/proc/Up()
	if(s_exp>=s_expmax)

		s_vidamax2+=34//0,05
		s_vidamax+=34
		s_chakramax2+=25
		s_chakramax+=25
		s_enermax+=10
		s_ener+=10

		s_tai+=10
		s_taimax+=10
		s_nin+=10
		s_ninmax+=10
		s_gen+=10
		s_genmax+=10

		s_defesamax+=1
		s_defesa+=1

		s_regvida+=1.7
		s_regchakra+=1.25
		s_regener+=0.5

		s_exp-=s_expmax
		s_level++
		j_Pontos+=10
		talentomax2+=1
		JutsudeDisfarceVar+=1
		if(JutsudeDisfarceOn)
			if(JutsudeDisfarceVar%40==0)
				s_esquiva+=1;s_esquivamax+=1
				JutsudeDisfarceVar-=40
				JutsudeDisfarceTot+=1
		if(talentomax2==14)
			talentomax2=0
			talentomax+=1
			talento+=1
			s_criticomax++
			s_critico++
		if(s_level%2==0)
			s_esquiva+=10;s_esquivamax+=10
			s_acerto+=9;s_acertomax+=9
		s_expmax+=rr(s_expmax*0.1)
		att_eqp()

mob/proc/s_loop()

	spawn(2)while(1)
		glide_size=16
		if(gs>0.2)glide_size=8
		if(gs>0.6)glide_size=4
		if(gs>1.4)glide_size=2
		Up()
		sleep(0.2)

	spawn()while(1)
		if(stop>0)stop-=0.2
		s_ProbCrit=rr(s_critico/10,0.01)
		s_ProbSor=rr(s_sorte/10,0.01)
		inutil=4
		sleep(0.4)

	spawn while(1)
		partyy=null
		for(var/image/I in client.images)client.images-=I
		var/Party/PAR
		for(var/Party/PA in All_Party)
			if(key in PA.Membros)
				PAR=PA
				break
		if(PAR)
			winset(src,"Party.label3","text='[PAR.Nome]'")
			partyy=PAR.Nome
			for(var/a in PAR.Membros)
				for(var/mob/M in world)
					if(M.key==a)
						winset(src,"Party.label9","text='[M.name]'")
						var/image/I=image('Party_seta.dmi',M)
						client.images+=I
		sleep(0.20)

	spawn()
		var/obj/PP=new
		char_display.vis_contents+=PP
		PP.maptext_x=6
		PP.maptext_y=4
		PP.maptext_width=131
		var/ppcount=3

		var/obj/CDP=new()
		CDP.pixel_x=126
		CDP.pixel_y=241
		CDP.transform*=2
		char_=CDP
		while(1)
			sleep(0.2)
			char_display.vis_contents.Add(CDP)
			for(var/obj/o in vis_contents)
				if(o.name in list("vida"))continue
				CDP.vis_contents.Add(o)

			var/nb=1000
			var/tem=0

			var/soma=0
			for(var/obj/stu/o in contents)
				if(o.estado=="ComChar")
					ppcount+=o.peso
					ppcount=rr(ppcount)
					o.vis_flags=VIS_HIDE
					soma+=1
					o.pagina=1
					if(soma>=40)o.pagina=2
					if(soma>=79)o.pagina=3

			PP.maptext="<font color=black>Peso: [ppcount] de [carga]"
			ppcount=3
			if(Armazem_Main.screen_loc)
				for(var/obj/stu/o in contents)
					if(o.estado=="NoBanco")
						nb+=1
						for(var/obj/hud/Slots/j in Armazem_Main.vis_contents)
							if(j.Slot==nb)
								o.pixel_x=j.pixel_x
								o.pixel_y=j.pixel_y
								if(o.just_one==0)o.maptext="[o.qtd]"
			soma=0
			for(var/obj/stu/o in contents)
				if(o.estado=="NoBau")
					o.vis_flags=VIS_HIDE
					soma+=1
					o.paginab=1
					if(soma>=81)o.paginab=2
					if(soma>=156)o.paginab=3
					Bau.vis_contents.Remove(o)

			nb=8000
			if(Bau.screen_loc)
				for(var/obj/stu/o in contents)
					if(o.estado=="NoBau")
						if(o.paginab==paginab)
							Bau.vis_contents.Add(o)
							nb+=1
							for(var/obj/hud/SlotsBau/j in Bau.vis_contents)
								if(j.Slot==nb)
									o.pixel_x=j.pixel_x
									o.pixel_y=j.pixel_y
									o.vis_flags=0
									var/style="<style>body {-dm-text-outline: 2 #ffffff;}</style>"
									if(o.just_one==0)o.maptext=style + "<font color=black><b>[o.qtd]"

			var/cc=0
			if(char_display.screen_loc)
				cc=0
				for(var/obj/stu/o in contents)
					if(o.estado=="Equipado")
						if(o.ativo==1)
							for(var/obj/stu/stuff4/f in contents)
								if(f.pixel_x==slot_a3.pixel_x&&f.pixel_y==slot_a3.pixel_y)tem=1
							if(tem==0){o.pixel_x=slot_a3.pixel_x;o.pixel_y=slot_a3.pixel_y}
						tem=0
						if(o.ativo==2)
							for(var/obj/stu/stuff4/f in contents)
								if(f.pixel_x==slot_a1.pixel_x&&f.pixel_y==slot_a1.pixel_y)tem=1
							if(tem==0){o.pixel_x=slot_a1.pixel_x;o.pixel_y=slot_a1.pixel_y}
						tem=0
						if(o.ativo==3)
							for(var/obj/stu/stuff4/f in contents)
								if(f.pixel_x==slot_a2.pixel_x&&f.pixel_y==slot_a2.pixel_y)
									tem=1
									var/style="<style>body {-dm-text-outline: 2 #ffffff;}</style>"
									if(o.just_one==0)o.maptext=style + "<font color=black><b>[o.qtd]"
							if(tem==0){o.pixel_x=slot_a2.pixel_x;o.pixel_y=slot_a2.pixel_y}
						tem=0
						if(o.ativo==4)
							for(var/obj/stu/stuff4/f in contents)
								if(f.pixel_x==slot_a4.pixel_x&&f.pixel_y==slot_a4.pixel_y)tem=1
							if(tem==0){o.pixel_x=slot_a4.pixel_x;o.pixel_y=slot_a4.pixel_y}
						tem=0
						if(o.ativo==5)
							for(var/obj/stu/stuff4/f in contents)
								if(f.pixel_x==slot_a5.pixel_x&&f.pixel_y==slot_a5.pixel_y)tem=1
							if(tem==0){o.pixel_x=slot_a5.pixel_x;o.pixel_y=slot_a5.pixel_y}
						tem=0
						if(o.ativo==6)
							for(var/obj/stu/stuff4/f in contents)
								if(f.pixel_x==slot_a6.pixel_x&&f.pixel_y==slot_a6.pixel_y)tem=1
							if(tem==0){o.pixel_x=slot_a6.pixel_x;o.pixel_y=slot_a6.pixel_y}
					if(o.estado=="ComChar")
						if(o.pagina==pagina)
							if(cc<39)
								cc+=1
								for(var/obj/hud/Slots/j in char_display.vis_contents)
									if(j.Slot==cc)
										o.vis_flags=0
										o.pixel_x=j.pixel_x
										o.pixel_y=j.pixel_y
										if(o.just_one==0)
											if(o.color_black==1)
												var/style="<style>body {-dm-text-outline: 2 #ffffff;}</style>"
												if(o.just_one==0)o.maptext=style + "<font color=black><b>[o.qtd]"
											else
												var/style="<style>body {-dm-text-outline: 2 #ffffff;}</style>"
												if(o.just_one==0)o.maptext=style + "<font color=black><b>[o.qtd]"

	spawn(0.6)
		while(1)
			if(Armazem_Main in client.screen)
				for(var/mob/o in view(src,5))if(o.name=="(npc) Banco")goto jjj
				client.screen-=Armazem_Main
				jjj
			if(winget(src,"LOJA","is-visible")=="true")
				for(var/mob/o in view(src,2))if(o.npc=="loja")goto jjj
				winset(src,"LOJA","is-visible=false")
				winset(src,"Bar.bar1","focus=true")
				jjj
			if(s_vida>s_vidamax)s_vida=s_vidamax
			sleep(2)

	spawn(0.6)
		while(1)
			var/a=0
			if(s_clan=="Haruno Sakura")
				for(var/obj/o in usr)if(o.name=="Okasho Punch"){a=1;break}
				if(a==0)new/obj/jutsu/Okasho_Punch(usr);a=0
				for(var/obj/o in usr)if(o.name=="Kuchiyose no jutsu"){a=1;break}
				if(a==0)new/obj/jutsu/Kuchiyose(usr);a=0
				for(var/obj/o in usr)if(o.name=="Lâminas"){a=1;break}
				if(a==0)new/obj/jutsu/Laminas_s(usr)

			if(s_clan=="Darui")
				a=0
				for(var/obj/jutsu/o in usr)if(o.name=="Shunshin no Jutsu"){a=1;break}
				if(a==0)new/obj/jutsu/d_Shunshin(usr);a=0
				for(var/obj/o in usr)if(o.name=="Raiton Gyakuage"){a=1;break}
				if(a==0)new/obj/jutsu/Rai_Gyak(usr);a=0
				for(var/obj/o in usr)if(o.name=="Elevação Inversa"){a=1;break}
				if(a==0)new/obj/jutsu/Elevacao_Inversa(usr)

			if(s_clan=="Hashirama")
				a=0
				for(var/obj/jutsu/o in usr)if(o.name=="Grande Árvore"){a=1;break}
				if(a==0)new/obj/jutsu/Grande_Arvore(usr);a=0
				for(var/obj/o in usr)if(o.name=="Grande Raíz"){a=1;break}
				if(a==0)new/obj/jutsu/Grande_Raiz(usr);a=0

			if(s_clan=="Uzumaki Naruto")
				a=0
				for(var/obj/jutsu/o in usr)if(o.name=="Fuuma Shuriken"){a=1;break}
				if(a==0)new/obj/jutsu/Fuuma_Shuriken(usr);a=0
				for(var/obj/jutsu/o in usr)if(o.name=="Rasengan"){a=1;break}
				if(a==0)new/obj/jutsu/Rasengan(usr);a=0
				for(var/obj/o in usr)if(o.name=="Chakra Abundante"){a=1;break}
				if(a==0)new/obj/jutsu/Chakra_Abundante(usr);a=0
				for(var/obj/o in usr)if(o.name=="Cabeçada"){a=1;break}
				if(a==0)new/obj/jutsu/Cabecada(usr);a=0
				for(var/obj/o in usr)if(o.name=="Oodama Rasengan"){a=1;break}
				if(a==0)new/obj/jutsu/Oodama_Rasengan(usr);a=0
				for(var/obj/o in usr)if(o.name=="Rasen Shuriken"){a=1;break}
				if(a==0)new/obj/jutsu/rasen_shuriken(usr);a=0

			if(s_clan=="Hyuuga Neji")
				a=0
				for(var/obj/jutsu/o in usr)if(o.name=="Juuken Ryuu"){a=1;break}
				if(a==0)new/obj/jutsu/Juuken_Ryuu(usr)
				a=0
				for(var/obj/o in usr)if(o.name=="Oito Trigramas Sessenta e Quatro Palmas"){a=1;break}
				if(a==0)new/obj/jutsu/Oito_Trigramas_Sessenta_e_Quatro_Palmas(usr)
				a=0
				for(var/obj/o in usr)if(o.name=="Oito Trigramas Palmas Giratórias do Céu"){a=1;break}
				if(a==0)new/obj/jutsu/Oito_Trigramas_Palmas_Giratorias_do_Ceu(usr)
				a=0
				for(var/obj/o in usr)if(o.name=="Hakke Kuushou"){a=1;break}
				if(a==0)new/obj/jutsu/Hakke_K(usr)
				a=0
			if(s_clan=="Sabaku Gaara")

				a=0
				for(var/obj/jutsu/o in usr)if(o.name=="Armadura de areia"){a=1;break}
				if(a==0)new/obj/jutsu/Armadura_de_areia(usr)

				a=0
				for(var/obj/o in usr)if(o.name=="Escudo de areia"){a=1;break}
				if(a==0)new/obj/jutsu/Escudo_de_areia(usr)

				a=0
				for(var/obj/o in usr)if(o.name=="Lança de Areia de Ferro"){a=1;break}
				if(a==0)new/obj/jutsu/Lan(usr)

				a=0
				for(var/obj/o in usr)
					if(o.name=="Fluxo da Cachoeira de Areia Movediça"){a=1;break}
				if(a==0)new/obj/jutsu/Flux(usr)

				a=0
				for(var/obj/o in usr)if(o.name=="Shuriken de areia"){a=1;break}
				if(a==0)new/obj/jutsu/Shuriken_de_areia(usr)

				a=0
				for(var/obj/o in usr)if(o.name=="Bakuryu Heki"){a=1;break}
				if(a==0)new/obj/jutsu/Bak_Hek(usr)

				a=0
				for(var/obj/o in usr)if(o.name=="Sabaku Taisou"){a=1;break}
				if(a==0)new/obj/jutsu/Sab_Tai(usr)

				a=0
				for(var/obj/o in usr)if(o.name=="Gaara no jutsu"){a=1;break}
				if(a==0)new/obj/jutsu/Gaara_no_jutsu(usr)

				a=0
				for(var/obj/o in usr)if(o.name=="Funeral do Deserto"){a=1;break}
				if(a==0)new/obj/jutsu/Funeral(usr)

			if(s_clan=="Uchiha Sasuke")

				a=0
				for(var/obj/o in usr)if(o.name=="Katon Goukakyuu"){a=1;break}
				if(a==0)new/obj/jutsu/Kat_Gou(usr)
				a=0
				for(var/obj/o in usr)if(o.name=="Katon Housenka"){a=1;break}
				if(a==0)new/obj/jutsu/Kat_Hou(usr)
				a=0
				for(var/obj/o in usr)if(o.name=="Chidori Senbon"){a=1;break}
				if(a==0)new/obj/jutsu/Chi_Sen(usr)
				a=0
				for(var/obj/o in usr)if(o.name=="Chidori Nagashi"){a=1;break}
				if(a==0)new/obj/jutsu/Chi_Nag(usr)
				a=0
				for(var/obj/o in usr)if(o.name=="Raiton Kirin"){a=1;break}
				if(a==0)new/obj/jutsu/Rai_Kir(usr)
				a=0
				for(var/obj/o in usr)if(o.name=="Chidori Kouken"){a=1;break}
				if(a==0)new/obj/jutsu/Chi_Kou(usr)
			sleep(10)

	spawn(16)while(1)
		for(var/obj/hud/skills/U in client.screen)
			if(U.icon_state=="b1"&&U.maptext!=U.name3)U.maptext=U.name3
			if(U.icon_state=="a1"&&U.maptext!=U.name2)U.maptext=U.name2

		if(gogogo)
			var/turf/T=loc
			if(loc&&T.tag)
				gogogo=0;spawn(8.8)gogogo=1

				//if(T.tag){var/obj/Escuridao/E=new();client.screen.Add(E);E.hide_me(src)}
				switch(T.tag)
					if("exitceu")LIFE(src)
					if("pol1"){loc=locate("pol2")}
					if("pol2"){loc=locate("pol1")}
					if("pol3"){loc=locate("pol4")}
					if("pol4"){loc=locate("pol3")}
					if("cs1"){loc=locate("cs2")}
					if("cs2"){loc=locate("cs1")}
					if("cs3"){loc=locate("cs4")}
					if("cs4"){loc=locate("cs3")}
					if("cs5"){loc=locate("cs6")}
					if("cs6"){loc=locate("cs5")}
					if("31"){loc=locate("32")}
					if("32"){loc=locate("31")}
					if("34"){loc=locate("35")}
					if("35"){loc=locate("34")}
					if("36"){loc=locate("37")}
					if("37"){loc=locate("36")}
					if("38"){loc=locate("39")}
					if("39"){loc=locate("38")}
					if("40"){loc=locate("41")}
					if("734"){loc=locate("735")}
					if("735"){loc=locate("734")}
					if("128"){loc=locate("129")}
					if("129"){loc=locate("128")}
					if("754"){loc=locate("755")}
					if("755"){loc=locate("754")}
					if("781"){loc=locate("782")}
					if("782"){loc=locate("781")}
					if("821"){loc=locate("822")}
					if("822"){loc=locate("821")}
					if("921"){loc=locate("922")}
					if("922"){loc=locate("921")}
					if("2921"){loc=locate("2922")}
					if("2922"){loc=locate("2921")}
					if("2931"){loc=locate("2932")}
					if("2932"){loc=locate("2931")}
					if("2933"){loc=locate("2934")}
					if("2934"){loc=locate("2933")}
					if("A2001"){loc=locate("A2002")}
					if("A2002"){loc=locate("A2001")}
					if("B2001"){loc=locate("B2002")}
					if("B2002"){loc=locate("B2001")}
					if("C2001"){loc=locate("C2002")}
					if("C2002"){loc=locate("C2001")}
					if("D2001"){loc=locate("D2002")}
					if("D2002"){loc=locate("D2001")}
					if("A2001A"){loc=locate("A2002A")}
					if("A2002A"){loc=locate("A2001A")}
					if("B2001B"){loc=locate("B2002B")}
					if("B2002B"){loc=locate("B2001B")}
					if("C2001C"){loc=locate("C2002C")}
					if("C2002C"){loc=locate("C2001C")}
					if("D2001D"){loc=locate("D2002D")}
					if("D2002D"){loc=locate("D2001D")}
					if("A2001AA"){loc=locate("A2002AA")}
					if("A2002AA"){loc=locate("A2001AA")}
					if("B2001BB"){loc=locate("B2002BB")}
					if("B2002BB"){loc=locate("B2001BB")}
					if("C2001CC"){loc=locate("C2002CC")}
					if("C2002CC"){loc=locate("C2001CC")}
					if("D2001DD"){loc=locate("D2002DD")}
					if("D2002DD"){loc=locate("D2001DD")}
					if("sA2001"){loc=locate("sA2002")}
					if("sA2002"){loc=locate("sA2001")}
					if("sB2001"){loc=locate("sB2002")}
					if("sB2002"){loc=locate("sB2001")}
					if("sC2001"){loc=locate("sC2002")}
					if("sC2002"){loc=locate("sC2001")}
					if("sD2001"){loc=locate("sD2002")}
					if("sD2002"){loc=locate("sD2001")}
					if("sA2001A"){loc=locate("sA2002A")}
					if("sA2002A"){loc=locate("sA2001A")}
					if("sB2001B"){loc=locate("sB2002B")}
					if("sB2002B"){loc=locate("sB2001B")}
					if("sC2001C"){loc=locate("sC2002C")}
					if("sC2002C"){loc=locate("sC2001C")}
					if("sD2001D"){loc=locate("sD2002D")}
					if("sD2002D"){loc=locate("sD2001D")}
					if("sA2001AA"){loc=locate("sA2002AA")}
					if("sA2002AA"){loc=locate("sA2001AA")}
					if("sB2001BB"){loc=locate("sB2002BB")}
					if("sB2002BB"){loc=locate("sB2001BB")}
					if("sC2001CC"){loc=locate("sC2002CC")}
					if("sC2002CC"){loc=locate("sC2001CC")}
					if("sD2001DD"){loc=locate("sD2002DD")}
					if("sD2002DD"){loc=locate("sD2001DD")}

					if("gym7001A"){loc=locate("gym7001B")}
					if("gym7002A"){loc=locate("gym7001B")}
					if("gym7003A"){loc=locate("gym7001B")}
					if("gym7004A"){loc=locate("gym7001B")}
					if("gym7001B")
						var/list/lr=list("gym7001A","gym7002A","gym7003A","gym7004A")
						loc=locate(pick(lr))

					if("gym7005A"){loc=locate("gym7005B")}
					if("gym7006A"){loc=locate("gym7006B")}
					if("gym7007A"){loc=locate("gym7007B")}
					if("gym7008A"){loc=locate("gym7008B")}
					if("gym7009A"){loc=locate("gym7009B")}
					if("gym70010A"){loc=locate("gym70010B")}

					if("gym7005B"){loc=locate("gym7005A")}
					if("gym7006B"){loc=locate("gym7006A")}
					if("gym7007B"){loc=locate("gym7007A")}
					if("gym7008B"){loc=locate("gym7008A")}
					if("gym7009B"){loc=locate("gym7009A")}
					if("gym70010B"){loc=locate("gym70010A")}

					if("gym70011A"){loc=locate("gym70011B")}
					if("gym70012A"){loc=locate("gym70012B")}
					if("gym70013A"){loc=locate("gym70013B")}
					if("gym70014A"){loc=locate("gym70014B")}
					if("gym70015A"){loc=locate("gym70015B")}
					if("gym70016A"){loc=locate("gym70016B")}

					if("gym70011B"){loc=locate("gym70011A")}
					if("gym70012B"){loc=locate("gym70012A")}
					if("gym70013B"){loc=locate("gym70013A")}
					if("gym70014B"){loc=locate("gym70014A")}
					if("gym70015B"){loc=locate("gym70015A")}
					if("gym70016B"){loc=locate("gym70016A")}

					if("gym70017A"){loc=locate("gym70017B")}
					if("gym70018A"){loc=locate("gym70018B")}
					if("gym70019A"){loc=locate("gym70019B")}
					if("gym70020A"){loc=locate("gym70020B")}
					if("gym70021A"){loc=locate("gym70021B")}
					if("gym70022A"){loc=locate("gym70022B")}
					if("gym70023A"){loc=locate("gym70023B")}
					if("gym70024A"){loc=locate("gym70024B")}
					if("gym70025A"){loc=locate("gym70025B")}
					if("gym70026A"){loc=locate("gym70026B")}
					if("gym70027A"){loc=locate("gym70027B")}
					if("gym70028A"){loc=locate("gym70028B")}

					if("gym70017B"){loc=locate("gym70017A")}
					if("gym70018B"){loc=locate("gym70018A")}
					if("gym70019B"){loc=locate("gym70019A")}
					if("gym70020B"){loc=locate("gym70020A")}
					if("gym70021B"){loc=locate("gym70021A")}
					if("gym70022B"){loc=locate("gym70022A")}
					if("gym70023B"){loc=locate("gym70023A")}
					if("gym70024B"){loc=locate("gym70024A")}
					if("gym70025B"){loc=locate("gym70025A")}
					if("gym70026B"){loc=locate("gym70026A")}
					if("gym70027B"){loc=locate("gym70027A")}
					if("gym70028B"){loc=locate("gym70028A")}

					if("gym7003A"){loc=locate("gym7001B")}
					if("gym7004A"){loc=locate("gym7001B")}

					if("A2001Af"){loc=locate("A2002Af")}
					if("A2002Af"){loc=locate("A2001Af")}

					if("ab101","ab101b","ab101c","ab101d")
						loc=locate("ab102")
						y-=1
					if("ab102")
						var/r=rand(1,4)
						switch(r)
							if(1)loc=locate("ab101")
							if(2)loc=locate("ab101b")
							if(3)loc=locate("ab101c")
							if(4)loc=locate("ab101d")
		sleep(0.2)

	spawn(3)while(1)
		var/k=rr(s_regvida)
		if(s_vida+k<s_vidamax)
			s_vida+=k
			for(var/obj/stu/stuff4/Carne/L in contents)
				if(L.estado=="Equipado")
					L.qtd--
					if(L.qtd==0)
						L.DblClick()
						del(L)
			for(var/obj/stu/stuff4/Morango/L in contents)
				if(L.estado=="Equipado")
					L.qtd--
					if(L.qtd==0)
						L.DblClick()
						del(L)
		else s_vida=s_vidamax
		sleep(96)
	spawn(3)while(1)
		var/k=rr(s_regchakra)
		if(Chakra_Abundante_On)k=rr(s_regchakra*5)
		if(s_chakra+k<s_chakramax)s_chakra+=k
		else s_chakra=s_chakramax
		sleep(96)
	spawn(3)while(1)
		var/k=rr(s_regener)
		if(s_ener+k<s_enermax)s_ener+=k
		else s_ener=s_enermax
		sleep(32)

	spawn()
		while(1)
			winset(src,"LOJA.lolo2","text='Seu dinheiro: [s_gold]'")
			sleep(0.8)

mob/proc/att_eqp()
	for(var/obj/stu/S in usr)
		if(S.estado=="Equipado")
			S.DblClick()
			S.DblClick()