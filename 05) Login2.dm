obj/datas/Start/var/list/Start_Data=list("Nickname","Folha","B1","N","Sabaku Gaara")
obj/Login_Main
	icon='Main.dmi'
	screen_loc="CENTER:-246,CENTER:-30"
	maptext_x=149;maptext_y=17
	maptext_width=234
	maptext="<center>Bem vindo ao NWB"

obj/Novo_b
	pixel_y=62
	icon='Menu2.dmi';icon_state="f1"
	maptext="<center>Novo"
	maptext_y=4
	maptext_width=88
	MouseEntered()
		overlays+='go2.dmi'
		..()
	MouseExited()
		overlays-='go2.dmi'
		..()
	Click()
		if(fexists("Save/[usr.ckey].sav"))for(var/obj/Login_Main/N in usr.client.screen)N.maptext="<center>Você já tem uma conta"
		usr.Createe4()
		..()

obj/Carregar_b
	pixel_y=31
	icon='Menu2.dmi';icon_state="f1"
	maptext="<center>Carregar"
	maptext_y=4
	maptext_width=88
	MouseEntered()
		overlays+='go2.dmi'
		..()
	MouseExited()
		overlays-='go2.dmi'
		..()
	Click()
		usr.Con()
		if(usr.z==9)usr.loc=locate("ceu[rand(1,3)]")
		..()

obj/Deletar_b
	icon='Menu2.dmi';icon_state="f1"
	maptext="<center>Deletar"
	maptext_y=4
	maptext_width=88
	MouseEntered()
		overlays+='go2.dmi'
		..()
	MouseExited()
		overlays-='go2.dmi'
		..()
	Click()
		for(var/obj/Login_Main/N in usr.client.screen)
			for(var/obj/Deletar_b2/j in N.vis_contents)
				j.vis_flags=0
				spawn(20)j.vis_flags=VIS_HIDE
		..()

obj/Deletar_b2
	pixel_x=153;pixel_y=62
	vis_flags=VIS_HIDE
	icon='Menu2.dmi';icon_state="f1"
	maptext="<center>Deletar"
	maptext_y=4
	maptext_width=88
	MouseEntered()
		overlays+='go2.dmi'
		..()
	MouseExited()
		overlays-='go2.dmi'
		..()
	Click()
		vis_flags=VIS_HIDE
		fdel("Save/[usr.ckey].sav")
		for(var/obj/Login_Main/N in usr.client.screen)N.maptext="<center>Personagem deletado"
		..()

mob/proc/Createe4()
	for(var/obj/Login_Main/L in usr.client.screen)
		L.vis_contents=null
		L.screen_loc="LEFT:96,BOTTOM:96"
		L.icon=null
		L.maptext=""
		var/obj/Nome_b/N=new
		L.vis_contents+=N
		var/obj/Vila1_b/N2=new
		L.vis_contents+=N2
		N2.overlays+='ok.dmi'
		var/obj/Vila2_b/N5=new
		L.vis_contents+=N5
		var/obj/Base1_b/N3=new
		L.vis_contents+=N3
		var/obj/Base2_b/N4=new
		L.vis_contents+=N4
		var/obj/Cabelo_b/N6=new
		L.vis_contents+=N6
		N6.overlays+='ok.dmi'
		N3.overlays+='ok.dmi'
		var/obj/Personagem_b/N7=new
		L.vis_contents+=N7
		N7.overlays+='ok.dmi'
		var/obj/Terminar_b/N8=new
		L.vis_contents+=N8

		var/obj/CDP=new()
		CDP.pixel_x=12
		CDP.pixel_y=22
		CDP.transform*=2
		char_=CDP
		char_.icon='Base 3.dmi'
		L.vis_contents+=char_
		var/obj/I=new
		I.icon='Base hair 1.dmi'
		CDP.overlays.Add(I)

	var/obj/datas/Start/S=new()
	usr.contents+=S

obj/Nome_b
	pixel_y=62
	icon='Menu2.dmi';icon_state="f1"
	maptext="<center>Nome"
	maptext_y=4
	maptext_width=88
	MouseEntered()
		overlays+='go2.dmi'
		..()
	MouseExited()
		overlays-='go2.dmi'
		..()
	Click()
		for(var/obj/datas/Start/S in usr.contents)
			S.Start_Data[1]=input(usr,"Qual seu nome?")
			overlays+='ok.dmi'
		..()

obj/Vila1_b
	pixel_y=124
	icon='Menu2.dmi';icon_state="f1"
	maptext="<center>Vila da Folha"
	maptext_y=4
	maptext_width=88
	MouseEntered()
		overlays+='go2.dmi'
		..()
	MouseExited()
		overlays-='go2.dmi'
		..()
	Click()
		for(var/obj/Login_Main/L in usr.client.screen)
			for(var/obj/Vila2_b/R in L.vis_contents)
				R.overlays-='ok.dmi'
		for(var/obj/datas/Start/S in usr.contents)
			S.Start_Data[2]="Folha"
			overlays+='ok.dmi'
		..()

obj/Vila2_b
	pixel_y=93
	icon='Menu2.dmi';icon_state="f1"
	maptext="<center>Vila da Areia"
	maptext_y=4
	maptext_width=88
	MouseEntered()
		overlays+='go2.dmi'
		..()
	MouseExited()
		overlays-='go2.dmi'
		..()
	Click()
		for(var/obj/Login_Main/L in usr.client.screen)
			for(var/obj/Vila1_b/R in L.vis_contents)
				R.overlays-='ok.dmi'
		for(var/obj/datas/Start/S in usr.contents)
			S.Start_Data[2]="Areia"
			overlays+='ok.dmi'
		..()

obj/Base1_b
	pixel_x=140;pixel_y=31
	icon='Menu2.dmi';icon_state="f1"
	maptext="<center>Base"
	maptext_y=4
	maptext_width=88
	MouseEntered()
		overlays+='go2.dmi'
		..()
	MouseExited()
		overlays-='go2.dmi'
		..()
	Click()
		for(var/obj/Login_Main/L in usr.client.screen)
			for(var/obj/Base2_b/R in L.vis_contents)
				R.overlays-='ok.dmi'
		for(var/obj/datas/Start/S in usr.contents)
			S.Start_Data[3]="B1"
			overlays+='ok.dmi'
			usr.char_.icon='Base 3.dmi'
		..()

obj/Base2_b
	pixel_x=140
	icon='Menu2.dmi';icon_state="f1"
	maptext="<center>Base black"
	maptext_y=4
	maptext_width=88
	MouseEntered()
		overlays+='go2.dmi'
		..()
	MouseExited()
		overlays-='go2.dmi'
		..()
	Click()
		for(var/obj/Login_Main/L in usr.client.screen)
			for(var/obj/Base1_b/R in L.vis_contents)
				R.overlays-='ok.dmi'
		for(var/obj/datas/Start/S in usr.contents)
			S.Start_Data[3]="B2"
			overlays+='ok.dmi'
			usr.char_.icon='Base 4.dmi'
		..()

obj/Cabelo_b
	pixel_x=140;pixel_y=62
	var/cabelos=1
	icon='Menu2.dmi';icon_state="f1"
	maptext="<center>Cabelo (1)"
	maptext_y=4
	maptext_width=88
	MouseEntered()
		overlays+='go2.dmi'
		..()
	MouseExited()
		overlays-='go2.dmi'
		..()
	Click()
		for(var/obj/datas/Start/S in usr.contents)
			var/obj/I=new
			usr.char_.vis_contents=new/list
			cabelos++
			maptext="<center>Cabelo ([cabelos])"
			usr.char_.overlays=new/list
			switch(cabelos)
				if(1)
					S.Start_Data[4]="G"
					I.icon='Base hair 1.dmi'
					usr.char_.overlays.Add(I)
				if(2)
					S.Start_Data[4]="J"
					I.icon='Base hair 2.dmi'
					usr.char_.overlays.Add(I)
				if(3)
					S.Start_Data[4]="N"
					I.icon='Base hair 3.dmi'
					usr.char_.overlays.Add(I)
				if(4)
					S.Start_Data[4]="I"
					I.icon='Base hair 4.dmi'
					usr.char_.overlays.Add(I)
				if(5)
					S.Start_Data[4]="T"
					I.icon='Base hair 5.dmi'
					usr.char_.overlays.Add(I)
				if(6)
					S.Start_Data[4]="M"
					I.icon='Base hair 6.dmi'
					usr.char_.overlays.Add(I)
				if(7)
					S.Start_Data[4]="C"
					cabelos=0
			overlays+='ok.dmi'
		..()

obj/Personagem_b
	icon='Menu2.dmi';icon_state="f1"
	maptext="<center>Sabaku Gaara"
	maptext_x=-4;maptext_y=4
	maptext_width=96
	pixel_x=140;pixel_y=93
	var/contador6=1
	var/list/clans6=list("Uzumaki Naruto","Hyuuga Neji","Haruno Sakura","Uchiha Sasuke","Hashirama","Darui","Sabaku Gaara")
	MouseEntered()
		overlays+='go2.dmi'
		..()
	MouseExited()
		overlays-='go2.dmi'
		..()
	Click()
		for(var/obj/datas/Start/S in usr.contents)
			S.Start_Data[5]=clans6[contador6]
			contador6++
			if(contador6==7)contador6=1
			maptext="<center>"+S.Start_Data[5]
			overlays+='ok.dmi'

obj/Terminar_b
	icon='Menu2.dmi';icon_state="f1"
	maptext="<center>Criar ninja"
	maptext_y=4
	maptext_width=88
	pixel_x=140;pixel_y=124
	MouseEntered()
		overlays+='go2.dmi'
		..()
	MouseExited()
		overlays-='go2.dmi'
		..()
	Click()
		for(var/obj/datas/Start/S in usr.contents)
			usr.name=S.Start_Data[1]
			usr.s_clan=S.Start_Data[5]
			usr.s_vila=S.Start_Data[2]

			var/obj/body/b=new()
			b.layer=40;b.name="corpo1"
			b.icon='Base 1.dmi'
			usr.vis_contents.Add(b)

			switch(S.Start_Data[3])
				if("B2")b.icon='Base 2.dmi'

			var/obj/body/b2=new()
			b2.layer=43;b2.name="cabelo"
			usr.vis_contents.Add(b2)

			switch(S.Start_Data[4])
				if("N")b2.icon='hair_Naruto.dmi'
				if("J")b2.icon='hair_Jiraya.dmi'
				if("G")b2.icon='hair_Guy.dmi'
				if("I")b2.icon='hair_Itachi.dmi'
				if("T")b2.icon='hair_Temari.dmi'
				if("M")b2.icon='hair_Minato.dmi'
			switch(usr.s_vila)
				if("Folha")usr.loc=locate("a101")
				if("Areia")usr.loc=locate("a102")
			usr.prepare_prepare()
			spawn()usr.s_loop()
			usr.XAT.maptext="Bem vindo!\n"
			for(var/mob/player/M in world)M.XAT.maptext+="<font color=yellow>O shinobi [usr.name] iniciou a sua aventura\n</font>"
			spawn()usr.side()
			var/obj/stu/stuff4/Ouro/E=new();usr.myouro=E
			usr.contents+=E
			usr.contents+=new/obj/stu/stuff2/shuriken()
			usr.contents+=new/obj/stu/stuff2/kunai()
			usr.contents+=new/obj/stu/stuff4/Oculos_do_Obito
			usr.contents+=new/obj/stu/stuff4/Roupa_Lee
			usr.contents+=new/obj/stu/stuff4/Escud_Madeira
			usr.contents+=new/obj/stu/stuff4/Escud_Caveira
			usr.contents+=new/obj/stu/stuff4/Roupa_modo_sennin
			usr.contents+=new/obj/stu/stuff4/Roupa_modo_sennin
			usr.contents+=new/obj/stu/stuff4/Gaara_Shippuden
			usr.contents+=new/obj/stu/stuff4/Oculos_do_Obito
			usr.contents+=new/obj/stu/stuff4/Capa_Yondaime
			usr.contents+=new/obj/stu/stuff4/Cigarro_Asuma
			usr.contents+=new/obj/stu/stuff4/Sasuke_Hebi
			usr.contents+=new/obj/stu/stuff4/Jiraya_Suit
			usr.contents+=new/obj/stu/stuff4/Carne
			usr.contents+=new/obj/stu/stuff4/Morango
			usr.contents+=new/obj/stu/stuff4/Sapatos
			usr.contents+=new/obj/stu/stuff3/Runa
			usr.contents+=new/obj/stu/stuff3/Runa
			usr.contents+=new/obj/stu/stuff3/Runa
			usr.contents+=new/obj/stu/stuff4/Scroll1
			usr.contents+=new/obj/stu/stuff4/Dark_Suit
			usr.contents+=new/obj/stu/stuff4/Kabuto_Suit
			usr.contents+=new/obj/stu/stuff4/Kankuro_Suit

			usr.contents+=new/obj/jutsu/Golpe()
			usr.contents+=new/obj/jutsu/Chute()
			usr.contents+=new/obj/jutsu/Clo_Nor()
			usr.contents+=new/obj/jutsu/Regenerar()

			for(var/obj/stu/o in usr.contents)usr.char_display.vis_contents.Add(o)
			var/obj/stu/stuff4/Ouro/E9=new()
			E9.estado="NoBau"
			E9.qtd=150
			usr.contents+=E9
			usr.ouro_bau=E9

			usr.contents+=new/obj/stu/stuff1/metal
			usr.contents+=new/obj/stu/stuff1/metal
			usr.contents+=new/obj/stu/stuff1/camisa
			usr.contents+=new/obj/stu/stuff1/vareta
			usr.contents+=new/obj/stu/stuff1/grilhao
			usr.contents+=new/obj/stu/stuff1/relogio
			usr.contents+=new/obj/stu/stuff1/relogio
			usr.contents+=new/obj/stu/stuff1/relogio
			usr.contents+=new/obj/stu/stuff1/terno
			usr.contents+=new/obj/stu/stuff1/terno

			for(var/obj/Login_Main/N in usr.client.screen)
				usr.client.screen-=N
				del(N)
			usr.client.perspective=MOB_PERSPECTIVE
			usr.client.eye=usr.client.mob
			spawn()usr.Att_hpbar()
		..()