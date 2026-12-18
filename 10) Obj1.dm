obj/close
	icon='close.dmi'
	layer=91
	pixel_x=295
	pixel_y=400
	Click()
		switch(pagina)
			if(1)usr.Bau.screen_loc=null
			if(2)
				usr.desccw.screen_loc=null
				usr.desccw.vis_flags=VIS_HIDE
			if(3)usr.char_display.screen_loc=null
			if(4)usr.Jutwin.screen_loc=null
			if(5)usr.Atrwin.screen_loc=null
			if(6)usr.loja_np.screen_loc=null
		..()

obj/desc_up
	icon='descUP.dmi'
	pixel_y=90
	layer = 91
	Click()
		usr.descc.pixel_y+=8
		..()

obj/desc_do
	icon='descUP.dmi'
	icon_state="b"
	pixel_y=50
	layer = 91
	Click()
		usr.descc.pixel_y-=8
		..()

obj/desc_text
	icon='descText.dmi'
	maptext_width=258
	maptext_height=598
	maptext_x=1
	pixel_y=-333
	maptext="Kkk"
	plane=FLOAT_PLANE
	layer=FLOAT_LAYER
	blend_mode=BLEND_INSET_OVERLAY
	Click()
		pixel_y+=8
		..()

obj/desc_loc
	icon='descLOC.dmi'
	pixel_x=1
	pixel_y=38
	layer=FLOAT_LAYER
	plane=FLOAT_PLANE
	appearance_flags=KEEP_TOGETHER

obj/desc_win
	icon='descf.dmi'
	layer=90
	maptext="<center>Info"
	maptext_y=319
	maptext_width=260
	vis_flags=VIS_HIDE
	New()
		var/obj/close/K=new()
		K.pixel_x=237
		K.pixel_y=317
		K.pagina=2
		vis_contents.Add(K)

		var/obj/hud/jan13/runas/R1=new()
		vis_contents.Add(R1);R1.pixel_x=3;R1.pixel_y=3
		var/obj/hud/jan13/runas/R2=new()
		vis_contents.Add(R2);R2.pixel_x=36;R2.pixel_y=3
		var/obj/hud/jan13/runas/R3=new()
		vis_contents.Add(R3);R3.pixel_x=69;R3.pixel_y=3
		var/obj/hud/jan13/runas/R4=new()
		vis_contents.Add(R4);R4.pixel_x=102;R4.pixel_y=3
		var/obj/hud/jan13/runas/R5=new()
		vis_contents.Add(R5);R5.pixel_x=187;R5.pixel_y=3
		var/obj/hud/jan13/runas/R6=new()
		vis_contents.Add(R6);R6.pixel_x=220;R6.pixel_y=3

		usr.runas=new
		usr.runas.Add(R1,R2,R3,R4,R5,R6)
		..()

obj/hud/Global_xt
	screen_loc="LEFT:2,BOTTOM:185"
	icon='xt.dmi'
	maptext_width=60
	maptext_y=2
	maptext="<style>body {-dm-text-outline: 1 #000000;}</style><center><u>Global"
	Click()
		maptext="<style>body {-dm-text-outline: 1 #000000;}</style><center><u>Global"
		for(var/obj/hud/Local_xt/L in usr.client.screen)L.maptext="<style>body {-dm-text-outline: 1 #000000;}</style><center>Local"
		usr.xat="Global"
		winset(usr.client,"XTEXT","is-visible=true")
		winset(usr.client,"XTEXT.label8","text='Texto para Global'")
		winset(usr.client,"XTEXT","pos=[winget(usr.client,"XTEXT2","pos")]")
		..()
obj/hud/Local_xt
	screen_loc="LEFT:84,BOTTOM:185"
	icon='xt.dmi'
	maptext_width=60
	maptext_y=2
	maptext="<style>body {-dm-text-outline: 1 #000000;}</style><center>Local"
	Click()
		maptext="<style>body {-dm-text-outline: 1 #000000;}</style><center><u>Local"
		for(var/obj/hud/Global_xt/L in usr.client.screen)L.maptext="<style>body {-dm-text-outline: 1 #000000;}</style><center>Global"
		usr.xat="Local"
		winset(usr.client,"XTEXT","is-visible=true")
		winset(usr.client,"XTEXT.label8","text='Texto para Local'")
		winset(usr.client,"XTEXT","pos=[winget(usr.client,"XTEXT2","pos")]")
		..()
obj/hud/skill_wind
	icon='skill wind.dmi'
	screen_loc="CENTER:-223,TOP:-77"

mob/proc/Att_hpbar()
	var/obj/F=new()
	F.maptext_width=200;F.maptext_y=2
	F.screen_loc="LEFT:148,TOP:-67";F.layer=951
	client.screen+=F

	var/obj/s=new()
	s.maptext_width=200;s.maptext_y=2
	s.screen_loc="LEFT:148,TOP:-46";s.layer=951
	client.screen+=s

	var/obj/FH=new()
	FH.icon='emblemasvil.dmi'
	FH.screen_loc="LEFT:101,TOP:-36";FH.layer=949
	client.screen+=FH
	spawn while(1)
		if(s_vila=="Folha")FH.icon_state="101"
		else FH.icon_state="201"
		sleep(20)

	var/obj/o=new()
	o.icon='hud bar box.dmi'
	o.screen_loc="LEFT:147,TOP:-36";o.layer=949
	client.screen+=o

	var/obj/o2=new()
	o2.maptext_width=200;o2.maptext_y=2
	o2.screen_loc="LEFT:148,TOP:-25";o2.layer=951
	client.screen+=o2

	var/obj/NN=new()
	NN.maptext_width=200;NN.maptext_y=24
	NN.screen_loc="LEFT:148,TOP:-31";NN.layer=951
	client.screen+=NN

	var/value1=3
	spawn
	while(1)
		value1=s_vida/s_vidamax;if(value1>1)value1=1
		NN.maptext="<style>body {-dm-text-outline: 1 #000000;}</style>[s_level] [name]"
		o2.maptext="<center>[rr((value1*100))]%</center>"
		Hpbar.transform=matrix(value1,0,((value1-1)*200/2),0,1,0)

		value1=s_chakra/s_chakramax;if(value1>1)value1=1
		s.maptext="<center>[rr((value1*100))]%</center>"
		Chbar.transform=matrix(value1,0,((value1-1)*200/2),0,1,0)

		value1=s_exp/s_expmax;if(value1>1)value1=1
		Xpbar.transform=matrix(value1,0,((value1-1)*200/2),0,1,0)

		value1=s_ener/s_enermax;if(value1>1)value1=1
		F.maptext="<center>[rr((value1*100))]%</center>"
		Enbar.transform=matrix(value1,0,((value1-1)*200/2),0,1,0)
		sleep(0.2)

obj/hud/hphud
	layer=950
	icon='hud bar hp.dmi'
	screen_loc="LEFT:148,TOP:-37"
	maptext_x=64;maptext_width=64

obj/hud/chahud
	layer=950
	icon='hud bar cha.dmi'
	screen_loc="LEFT:148,TOP:-58"
	maptext_x=64;maptext_width=64

obj/hud/xphud
	layer=950
	icon='hud bar xp.dmi'
	screen_loc="LEFT:148,TOP:-100"
	maptext_x=64;maptext_width=64

obj/hud/sthud
	layer=950
	icon='hud bar st.dmi'
	screen_loc="LEFT:148,TOP:-79"
	maptext_x=64;maptext_width=64

obj/hud/jan7/Atributos
	layer=887
	maptext_width=444
	maptext_y=670
	icon='janela atb.dmi'
	maptext="<center>Atributos"
	New()
		spawn(0.20)mostrando()
		..()

obj/hud/jan7/Bau
	layer=4
	icon='Bau.dmi'
	maptext="<center>Loots"
	maptext_y=402
	maptext_width=318
	New()
		spawn(1)
			var/obj/close/C=new()
			vis_contents.Add(C)
		..()

obj/hud/jan7/Vida_at
	layer=888
	icon='fundo emb btn.dmi'
	pixel_y=136
	pixel_x=254
	maptext_x=31
	New()
		spawn(1)maptext="<font color=blue>[usr.j_Vida]"
		..()
	Click()
		if(usr.j_Pontos>0)
			usr.j_Pontos-=1
			usr.s_vidamax2+=68;usr.s_vidamax+=68
			usr.s_regvida+=3.4;usr.s_regvidamax+=3.4
			usr.s_ener+=10;usr.s_enermax+=10
			usr.s_regener+=0.5;usr.s_regenermax+=0.5
			usr.j_Vida+=1
			maptext="<font color=blue>[usr.j_Vida]"
		..()
obj/hud/jan7/Vida_at2
	layer=888
	icon='fundo emb btn.dmi'
	pixel_y=136
	pixel_x=269
	maptext_x=31
	Click()
		if(usr.j_Pontos>9)
			usr.j_Pontos-=10
			usr.s_vidamax2+=680;usr.s_vidamax+=680
			usr.s_regvida+=34;usr.s_regvidamax+=34
			usr.s_ener+=100;usr.s_enermax+=100
			usr.s_regener+=5;usr.s_regenermax+=5
			usr.j_Vida+=10
			for(var/obj/hud/jan7/Atributos/G in usr.client.screen)
				for(var/obj/hud/jan7/Vida_at/G2 in G.vis_contents)G2.maptext="<font color=blue>[usr.j_Vida]"
		..()

obj/hud/jan7/Chakra_at
	layer=888
	icon='fundo emb btn.dmi'
	pixel_y=121
	pixel_x=254
	maptext_x=31
	New()
		spawn(1)maptext="<font color=blue>[usr.j_Chakra]"
		..()
	Click()
		if(usr.j_Pontos>0)
			usr.j_Pontos-=1
			usr.s_chakramax2+=50;usr.s_chakramax+=50
			usr.j_Chakra+=1
			maptext="<font color=blue>[usr.j_Chakra]"
		..()
obj/hud/jan7/Chakra_at2
	layer=888
	icon='fundo emb btn.dmi'
	pixel_y=121
	pixel_x=269
	maptext_x=31
	Click()
		if(usr.j_Pontos>9)
			usr.j_Pontos-=10
			usr.s_chakramax2+=500;usr.s_chakramax+=500
			usr.j_Chakra+=10
			for(var/obj/hud/jan7/Atributos/G in usr.client.screen)
				for(var/obj/hud/jan7/Chakra_at/G2 in G.vis_contents)G2.maptext="<font color=blue>[usr.j_Chakra]"
		..()

obj/hud/jan7/Taijutsu_at
	layer=888
	icon='fundo emb btn.dmi'
	pixel_y=106
	pixel_x=254
	maptext_x=31
	New()
		spawn(1)maptext="<font color=blue>[usr.j_Taijutsu]"
		..()
	Click()
		if(usr.j_Pontos>0)
			usr.j_Pontos-=1
			usr.s_taimax+=20;usr.s_tai+=20
			usr.s_ener+=20;usr.s_enermax+=20
			usr.s_regener+=1;usr.s_regenermax+=1
			usr.j_Taijutsu+=1
			maptext="<font color=blue>[usr.j_Taijutsu]"
		..()
obj/hud/jan7/Taijutsu_at2
	layer=888
	icon='fundo emb btn.dmi'
	pixel_y=106
	pixel_x=269
	maptext_x=31
	Click()
		if(usr.j_Pontos>9)
			usr.j_Pontos-=10
			usr.s_taimax+=200;usr.s_tai+=200
			usr.s_ener+=200;usr.s_enermax+=200
			usr.s_regener+=10;usr.s_regenermax+=10
			usr.j_Taijutsu+=10
			for(var/obj/hud/jan7/Atributos/G in usr.client.screen)
				for(var/obj/hud/jan7/Taijutsu_at/G2 in G.vis_contents)G2.maptext="<font color=blue>[usr.j_Taijutsu]"

obj/hud/jan7/Ninjutsu_at
	layer=888
	icon='fundo emb btn.dmi'
	pixel_y=91
	pixel_x=254
	maptext_x=31
	New()
		spawn(1)maptext="<font color=blue>[usr.j_Ninjutsu]"
		..()
	Click()
		if(usr.j_Pontos>0)
			usr.j_Pontos-=1
			usr.s_ninmax+=20;usr.s_nin+=20
			usr.s_ener+=20;usr.s_enermax+=20
			usr.s_regener+=0.6;usr.s_regenermax+=0.6
			usr.j_Ninjutsu+=1
			maptext="<font color=blue>[usr.j_Ninjutsu]"
		..()
obj/hud/jan7/Ninjutsu_at2
	layer=888
	icon='fundo emb btn.dmi'
	pixel_y=91
	pixel_x=269
	maptext_x=31
	Click()
		if(usr.j_Pontos>9)
			usr.j_Pontos-=10
			usr.s_ninmax+=200;usr.s_nin+=200
			usr.s_ener+=200;usr.s_enermax+=200
			usr.s_regener+=6;usr.s_regenermax+=6
			usr.j_Ninjutsu+=10
			for(var/obj/hud/jan7/Atributos/G in usr.client.screen)
				for(var/obj/hud/jan7/Ninjutsu_at/G2 in G.vis_contents)G2.maptext="<font color=blue>[usr.j_Ninjutsu]"
		..()

obj/hud/jan7/Genjutsu_at
	layer=888
	icon='fundo emb btn.dmi'
	pixel_y=76
	pixel_x=254
	maptext_x=31
	New()
		spawn(1)maptext="<font color=blue>[usr.j_Genjutsu]"
		..()
	Click()
		if(usr.j_Pontos>0)
			usr.j_Pontos-=1
			usr.s_genmax+=20;usr.s_gen+=20
			usr.s_ener+=20;usr.s_enermax+=20
			usr.s_regener+=0.6;usr.s_regenermax+=0.6
			usr.j_Genjutsu+=1
			maptext="<font color=blue>[usr.j_Genjutsu]"
		..()
obj/hud/jan7/Genjutsu_at2
	layer=888
	icon='fundo emb btn.dmi'
	pixel_y=76
	pixel_x=269
	maptext_x=31
	Click()
		if(usr.j_Pontos>9)
			usr.j_Pontos-=10
			usr.s_genmax+=200;usr.s_gen+=200
			usr.s_ener+=200;usr.s_enermax+=200
			usr.s_regener+=6;usr.s_regenermax+=6
			usr.j_Genjutsu+=10
			for(var/obj/hud/jan7/Atributos/G in usr.client.screen)
				for(var/obj/hud/jan7/Genjutsu_at/G2 in G.vis_contents)G2.maptext="<font color=blue>[usr.j_Genjutsu]"
		..()

obj/hud/jan7/Defesa_at
	layer=888
	icon='fundo emb btn.dmi'
	pixel_y=61
	pixel_x=254
	maptext_x=31
	New()
		spawn(1)maptext="<font color=blue>[usr.j_Defesa]"
		..()
	Click()
		if(usr.j_Pontos>0)
			usr.j_Pontos-=1
			usr.s_defesamax+=2;usr.s_defesa+=2
			usr.j_Defesa+=1
			maptext="<font color=blue>[usr.j_Defesa]"
		..()
obj/hud/jan7/Defesa_at2
	layer=888
	icon='fundo emb btn.dmi'
	pixel_y=61
	pixel_x=269
	maptext_x=31
	Click()
		if(usr.j_Pontos>9)
			usr.j_Pontos-=10
			usr.s_defesamax+=20;usr.s_defesa+=20
			usr.j_Defesa+=10
			for(var/obj/hud/jan7/Atributos/G in usr.client.screen)
				for(var/obj/hud/jan7/Defesa_at/G2 in G.vis_contents)G2.maptext="<font color=blue>[usr.j_Defesa]"
		..()
obj/hud/jan7/NextBk
	icon='Next.dmi'
	layer=888
	pixel_x=12
	pixel_y=12
	Click()
		var/list/vfh=new
		var/list/vf0=new
		for(var/obj/hud/jan7/Atributos/A in usr.client.screen)
			for(var/obj/B in A.vis_contents)
				if(B==src)continue
				if(B.vis_flags==VIS_HIDE)vfh+=B
				else vf0+=B
		for(var/obj/B in vfh)B.vis_flags=0
		for(var/obj/B in vf0)B.vis_flags=VIS_HIDE
		..()
obj/hud/jan7/Atributos
	proc/mostrando()
		var/obj/hud/jan7/NextBk/nt=new()
		var/obj/p2=new()
		var/obj/ob1=new()
		var/obj/hud/jan7/Vida_at/ob3=new()
		var/obj/hud/jan7/Vida_at2/ob3a=new()
		var/obj/hud/jan7/Chakra_at/ob5=new()
		var/obj/hud/jan7/Chakra_at2/ob5a=new()
		var/obj/hud/jan7/Taijutsu_at/ob6=new()
		var/obj/hud/jan7/Taijutsu_at2/ob6a=new()
		var/obj/hud/jan7/Ninjutsu_at/ob7=new()
		var/obj/hud/jan7/Ninjutsu_at2/ob7a=new()
		var/obj/hud/jan7/Genjutsu_at/ob8=new()
		var/obj/hud/jan7/Genjutsu_at2/ob8a=new()
		var/obj/hud/jan7/Defesa_at/ob9=new()
		var/obj/hud/jan7/Defesa_at2/ob9a=new()
		src.vis_contents.Add(ob1,ob3,ob3a,ob5,ob5a,ob6,ob6a,ob7,ob7a,ob8,ob8a,ob9,ob9a,nt,p2)
		ob1.layer=layer+2;ob1.maptext_width=444;ob1.maptext_height=691
		p2.layer=layer+2;p2.maptext_width=444;p2.maptext_height=691;p2.vis_flags=VIS_HIDE
		while(usr)
			p2.maptext={"<text align=top><font color=black><center>



----------------------------------  Atributos Secundários  ----------------------------------

Talento: <font color=blue>[usr.talento]</font>
Fraqueza: <font color=blue>0</font>
Adrenalina: <font color=blue>[usr.s_adre]</font>

------------------------------------  Bônus  ------------------------------------

Todos: <font color=blue>0</font>
Armas: <font color=blue>0</font>
Katon: <font color=blue>0</font>
Fuuton: <font color=blue>0</font>
Raiton: <font color=blue>0</font>
Doton: <font color=blue>0</font>
Suiton: <font color=blue>0</font>

------------------------------------  Resistência  ------------------------------------

Todos: <font color=blue>0</font>
Armas: <font color=blue>0</font>
Katon: <font color=blue>0</font>
Fuuton: <font color=blue>0</font>
Raiton: <font color=blue>0</font>
Doton: <font color=blue>0</font>
Suiton: <font color=blue>0</font>"}
			ob1.maptext={"<text align=top><font color=black><center>



-----------------------------------  Atributos  -----------------------------------

Vida: <font color=blue>[usr.s_vida]</font>/<font color=blue>[usr.s_vidamax]</font>
Chakra: <font color=blue>[usr.s_chakra]</font>/<font color=blue>[usr.s_chakramax]</font>
Energia: <font color=blue>[usr.s_ener]</font>/<font color=blue>[usr.s_enermax]</font>
Taijutsu: <font color=blue>[usr.s_tai]</font>
Ninjutsu: <font color=blue>[usr.s_nin]</font>
Genjutsu: <font color=blue>[usr.s_gen]</font>
Defesa: <font color=blue>[usr.s_defesa]</font>
Esquiva: <font color=blue>[usr.s_esquiva]</font>
Dextreza: <font color=blue>[usr.s_acerto]</font>
Crítico: <font color=blue>[usr.s_ProbCrit]%</font>
Sorte: <font color=blue>[usr.s_ProbSor]%</font>
Regeneração Vida: <font color=blue>[rr(usr.s_regvida)]</font>
Regeneração Chakra: <font color=blue>[rr(usr.s_regchakra)]</font>
Regeneração Energia: <font color=blue>[rr(usr.s_regener)]</font>

-------------------------------------  Status  -------------------------------------

Level: <font color=blue>[usr.s_level]</font>
Exp: <font color=blue>[usr.s_exp]/[usr.s_expmax] [rr(usr.s_exp/usr.s_expmax*100)]% </font>
Cash: <font color=blue>0</font>
Clan: <font color=blue>[usr.s_clan]</font>
Vila: <font color=blue>[usr.s_vila]</font>
Rank: <font color=blue>[usr.s_rank]</font>
Elemento 1: <font color=blue>[usr.s_ele1]</font>
Elemento 2: <font color=blue>[usr.s_ele2]</font>
Elemento 3: <font color=blue>[usr.s_ele2]</font>
Elemento 4: <font color=blue>[usr.s_ele2]</font>

 ----------------------------------  Distribuição  ----------------------------------

Vida
Chakra
Taijutsu
Ninjutsu
Genjutsu
Defesa
Pontos: <font color=blue>[usr.j_Pontos]"}
			sleep(0.2)

obj/hud/menu/Status
	icon='icons skin.dmi'
	icon_state="a"
	layer=301
	screen_loc="RIGHT:-266,TOP:-4"
	Click()
		for(var/obj/hud/jan7/Atributos/U in usr.client.screen)
			if(U.screen_loc==null)U.screen_loc="RIGHT,TOP:-77"
			else U.screen_loc=null
		..()
obj/hud/menu/Mochila
	icon='icons skin.dmi'
	icon_state="b"
	layer=301
	screen_loc="RIGHT:-132,TOP:-5"
	Click()
		if(usr.char_display.screen_loc==null)usr.char_display.screen_loc="CENTER:-259,TOP:-96"
		else usr.char_display.screen_loc=null
		..()
obj/hud/menu/jutsu
	icon='icons skin.dmi'
	icon_state="c"
	layer=301
	screen_loc="RIGHT:-69,TOP:-5"
	Click()
		for(var/obj/hud/jan8/skill_wnd/U in usr.client.screen)
			if(U.screen_loc==null)U.screen_loc="CENTER:-223,TOP:-77"
			else U.screen_loc=null
		..()
obj/hud/menu/Config
	icon='icons skin 2.dmi'
	layer=4
	screen_loc="RIGHT:-3,TOP:-184"
	Click()
		if(winget(usr,"Skill","is-visible")=="true")
			winset(usr,"Skill","is-visible=false")
			//winset(usr,"Bar.bar1","focus=true")
		else
			winset(usr,"Skill","is-visible=true;pos=215,0;size=372x570")
		..()
obj/hud/menu/Grupo7
	icon='icons skin.dmi'
	icon_state="e"
	layer=301
	screen_loc="RIGHT:-268,TOP:-5"

obj/hud/menu/Bau
	icon='icons skin.dmi'
	icon_state="f"
	layer=301
	screen_loc="RIGHT:-201,TOP:-5"
	Click()
		for(var/obj/hud/jan7/Bau/U in usr.client.screen)
			if(U.screen_loc==null)U.screen_loc="RIGHT:-17,TOP:-187"
			else U.screen_loc=null

obj/Bau1
	pixel_x=2
	pixel_y=43
	icon='Menu2.dmi'
	icon_state="f1"
	maptext="<center>Recolher tudo"
	maptext_y=4
	maptext_width=88
	layer=301
	Click()
		usr.myouro.qtd+=usr.ouro_bau.qtd
		usr.ouro_bau.qtd=0
		for(var/obj/stu/A in usr)
			if(A==usr.ouro_bau)continue
			if(A.estado=="NoBau")
				A.estado="ComChar"
				usr.Bau.vis_contents-=A
				usr.char_display.vis_contents+=A
		..()
	MouseEntered()
		src.overlays+='go2.dmi'
		..()
	MouseExited()
		src.overlays-='go2.dmi'
		..()

obj/Bau2
	pixel_x=92
	pixel_y=43
	icon='Menu2.dmi'
	icon_state="f1"
	maptext="<center>Deletar tudo"
	maptext_y=4
	maptext_width=88
	layer=301
	MouseEntered()
		src.overlays+='go2.dmi'
		..()
	MouseExited()
		src.overlays-='go2.dmi'
		..()

obj/Bau3
	pixel_x=182
	pixel_y=43
	icon='Menu2.dmi'
	icon_state="f1"
	maptext="<center>Recolher"
	maptext_y=4
	maptext_width=88
	layer=301
	Click()
		if(usr.select.name=="Ouro")
			usr.myouro.qtd+=usr.ouro_bau.qtd
			usr.ouro_bau.qtd=0
		else
			for(var/obj/stu/PO in usr.contents)
				if(PO.estado=="ComChar")
					if(PO.name==usr.select.name)
						PO.qtd+=usr.select.qtd
						usr.Bau.vis_contents-=usr.select
						del(usr.select)
						return
			usr.select.estado="ComChar"
			usr.Bau.vis_contents-=usr.select
			usr.char_display.vis_contents+=usr.select
		..()
	MouseEntered()
		src.overlays+='go2.dmi'
		..()
	MouseExited()
		src.overlays-='go2.dmi'
		..()

obj/hud/jan8/DescSlot
	layer=801
	pixel_x=4
	pixel_y=4
	maptext_x=4
	maptext_width=466
	maptext_height=138
	icon='skill desc.dmi'

obj/hud/jan8/skill_wnd
	icon='skill wind.dmi'
	layer=800
	maptext="<center>Jutsus"
	maptext_width=478
	maptext_y=427
	New()
		..()
		spawn(2)
			var/obj/hud/jan8/DescSlot/o=new
			vis_contents.Add(o)
			usr.DeSC=o
			for(var/obj/jutsu/JJ in usr.contents)vis_contents.Add(JJ)
			while(1)
				var/cc=1
				var/px=5
				var/py=340
				for(var/obj/jutsu/JJ in vis_contents)
					JJ.pixel_x=px;JJ.pixel_y=py
					px+=58
					cc+=1
					if(cc in list(9,18,27,36,45)){py-=57;px=5}
				sleep(0.2)

obj/hud/jan13/janela_mochila
	name="Hud Mochila"
	icon='janela mochila.dmi'
	layer=1
	maptext_width=280
	maptext_y=314
	maptext="<center>Mochila"
	New()
		var/obj/close/K=new()
		K.pixel_x=257
		K.pixel_y=312
		K.pagina=3
		vis_contents.Add(K)
		..()

mob/var/list/runas[5]
obj/hud/jan13/runas
	icon='BauSlot.dmi'
	layer=91
	pixel_x=285
	pixel_y=8

mob/verb/XTEXT()
	winset(src,"XTEXT","is-visible=false")
	winset(src,"3FOCUS","focus=true")