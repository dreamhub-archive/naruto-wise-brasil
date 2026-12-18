
mob/Login()
	..()
	client.perspective=EYE_PERSPECTIVE
	client.eye=locate(74,53,12)
	client.mouse_pointer_icon='Pointer.dmi'
	winset(src,"Default","size=800x600;pos=0x0")
	winset(src,"Default","is-maximized=true")
	winset(src,"Mapa.mapBC","zoom=1")
	client.Full()

	npc="player"
	var/obj/Login_Main/LM=new()
	client.screen+=LM
	var/obj/hud/Fechar/AKE3=new()
	client.screen+=AKE3
	var/obj/hud/Minimize/AKE4=new()
	client.screen+=AKE4
	var/obj/Novo_b/Nvo=new()
	LM.vis_contents+=Nvo
	var/obj/Carregar_b/Nvo2=new()
	LM.vis_contents+=Nvo2
	var/obj/Deletar_b/Nvo3=new()
	LM.vis_contents+=Nvo3
	var/obj/Deletar_b2/Nvo4=new()
	LM.vis_contents+=Nvo4

mob/proc/prepare_prepare()

	//var/obj/ALMA/UR=new()
	//vis_contents+=UR
	//contents+=UR

	var/obj/hud/Loja_npc/IUJF=new()
	loja_np=IUJF
	var/obj/close/KJHT=new()
	KJHT.pixel_x=219
	KJHT.pixel_y=425
	KJHT.pagina=6
	loja_np.vis_contents.Add(KJHT)
	client.screen.Add(IUJF)

	var/obj/desc_win/LL=new()
	desccw=LL
	var/obj/desc_loc/L=new()
	LL.vis_contents.Add(L)

	var/obj/desc_text/L2=new()
	L.vis_contents.Add(L2)
	descc=L2

	var/obj/desc_up/U=new()
	var/obj/desc_do/U2=new()
	L.vis_contents.Add(U,U2)

	var/obj/chat_loc/RSWW1=new()
	client.screen+=RSWW1
	var/obj/chat_text/RSWW=new()
	XAT=RSWW
	RSWW1.vis_contents.Add(RSWW)
	var/obj/chat_up/RSWW7e=new()
	RSWW1.vis_contents.Add(RSWW7e)
	var/obj/chat_do/RSWW8e=new()
	RSWW1.vis_contents.Add(RSWW8e)
	var/obj/hud/Global_xt/RSQQ1=new()
	var/obj/hud/Local_xt/RSQQ2=new()
	var/obj/hud/Fechar/AKE3=new()
	client.screen+=AKE3
	var/obj/hud/Minimize/AKE4=new()
	client.screen+=AKE4

	var/obj/hud/jan13/janela_mochila/RTEJD=new()
	char_display=RTEJD

	var/obj/hud/jan8/skill_wnd/RTHJ=new()
	Jutwin=RTHJ
	var/obj/close/Lp=new()
	Lp.pagina=4
	Lp.pixel_x=455
	Lp.pixel_y=425
	Lp.layer=801
	Jutwin.vis_contents.Add(Lp)

	var/obj/hud/menu/Bau/SGD7=new()
	var/obj/hud/menu/Status/SGD2=new()
	var/obj/hud/menu/Mochila/SGD3=new()
	var/obj/hud/menu/jutsu/SGD4=new()
	var/obj/hud/menu/Config/SGD5=new()
	//var/obj/hud/menu/Grupo/SGD6=new()
	client.screen.Add(SGD2,SGD3,SGD4,SGD5,SGD7,RTHJ,RTEJD,RSWW,RSQQ1,RSQQ2)

	for(var/obj/hud/jan7/Atributos/ES in usr){client.screen-=ES;del ES}

	var/obj/hud/jan7/Atributos/ESTB=new()
	Atrwin=ESTB
	client.screen+=ESTB

	var/obj/close/Lpi=new()
	Lpi.pagina=5
	Lpi.pixel_x=421
	Lpi.pixel_y=668
	Lpi.layer=889
	Atrwin.vis_contents.Add(Lpi)

	var/obj/hud/jan7/Bau/ESTBL=new()
	Bau=ESTBL
	client.screen+=ESTBL

	var/obj/hud/hphud/ALHP5=new()
	var/obj/hud/chahud/ALHP6=new()
	var/obj/hud/sthud/ALHP18=new()
	var/obj/hud/xphud/ALHP7io=new()
	Hpbar=ALHP5
	Chbar=ALHP6
	Enbar=ALHP18
	Xpbar=ALHP7io
	client.screen.Add(ALHP5,ALHP6,ALHP18,ALHP7io)

	var/obj/hud/qwe123/AKE5=new()
	client.screen+=AKE5

	var/obj/hud/Loja/JKWP=new()
	JKWP.screen_loc="mapH2293030:1,1"
	client.screen+=JKWP
	var/obj/hud/Loja/JKWPS=new()
	JKWPS.screen_loc="mapGF93857:1,1"
	client.screen+=JKWPS

	var/obj/store/PergaminhoF5/TTHJS33=new()
	TTHJS33.screen_loc="mapH2293030:1,15"
	client.screen+=TTHJS33
	var/obj/store/Kage_Bunshin/TTHJ=new()
	TTHJ.screen_loc="mapH2293030:1,22"
	client.screen+=TTHJ
	var/obj/store/At_Am_La/BHKK=new()
	BHKK.screen_loc="mapH2293030:1,21"
	client.screen+=BHKK
	var/obj/store/Cabecada/BHK93=new()
	BHK93.screen_loc="mapH2293030:1,20"
	client.screen+=BHK93
	var/obj/store/Pergaminho4/XGNV=new()
	XGNV.screen_loc="mapH2293030:1,19"
	client.screen+=XGNV
	var/obj/store/Pergaminho5/XG1V2=new()
	XG1V2.screen_loc="mapH2293030:1,18"
	client.screen+=XG1V2
	var/obj/store/Pergaminho6/XG2V2=new()
	XG2V2.screen_loc="mapH2293030:1,17"
	client.screen+=XG2V2
	var/obj/store/Pergaminho7/XG3V2=new()
	XG3V2.screen_loc="mapH2293030:1,16"
	client.screen+=XG3V2

	var/obj/store/Capa_Yondaime/BGA2WSY=new()
	BGA2WSY.screen_loc="mapGF93857:1,22"
	client.screen+=BGA2WSY
	var/obj/store/Sasuke_Hebi/BGA2WYY=new()
	BGA2WYY.screen_loc="mapGF93857:1,21"
	client.screen+=BGA2WYY
	var/obj/store/Roupa_Lee/EVVC=new()
	EVVC.screen_loc="mapGF93857:1,20"
	client.screen+=EVVC
	var/obj/store/Oculos_do_Obito/EVVSC=new()
	EVVSC.screen_loc="mapGF93857:1,19"
	client.screen+=EVVSC
	var/obj/store/Roupa_modo_sennin/AQVSC=new()
	AQVSC.screen_loc="mapGF93857:1,18"
	client.screen+=AQVSC

	Armazem_Main=new
	var/obj/hud/Armazem/DDE3=new()
	DDE3.screen_loc="LEFT:55,TOP:-96"
	Armazem_Main=DDE3

	var/col=2
	var/cox=64
	var/coy=0
	while(col<132)
		cox+=32
		col+=1
		if(cox%448==0)
			cox=96
			coy+=32
		var/obj/hud/Slots/DDE4=new()
		Armazem_Main.vis_contents+=DDE4
		DDE4.pixel_x=cox-93
		DDE4.pixel_y=354-coy
		DDE4.Slot=998+col
		DDE4.name="Armazem [DDE4.Slot]"

	col=0
	cox=4
	coy=354
	while(1)
		col+=1
		var/obj/hud/SlotsBau/DDE4=new()
		Bau.vis_contents+=DDE4
		DDE4.pixel_x=cox
		DDE4.pixel_y=coy
		DDE4.Slot=8000+col
		DDE4.name="Bau [DDE4.Slot]"
		cox+=32+3
		if(col%9==0)
			coy-=32+3
			cox=4
		if(col==81)
			DDE4.icon='SlotsN.dmi'
			DDE4.maptext="       [usr.paginab]"
			break
	Bau.vis_contents+=new/obj/Bau1
	Bau.vis_contents+=new/obj/Bau2
	Bau.vis_contents+=new/obj/Bau3

	var/obj/hud/Slots/EQS1=new()
	slot_a1=EQS1

	slot_a1.name="slotE"
	slot_a1.icon='Slots3.dmi'
	slot_a1.Slot=99003
	slot_a1.pixel_x=6
	slot_a1.pixel_y=234
	slot_a1.maptext="<font color=black>Armadura"
	slot_a1.maptext_width=96
	slot_a1.maptext_x=34
	slot_a1.maptext_y=8

	var/obj/hud/Slots/EQS2=new()
	slot_a2=EQS2

	slot_a2.name="slotE"
	slot_a2.icon='Slots3.dmi'
	slot_a2.Slot=99902
	slot_a2.pixel_x=6
	slot_a2.pixel_y=202
	slot_a2.maptext="<font color=black>Cura"
	slot_a2.maptext_width=96
	slot_a2.maptext_x=34
	slot_a2.maptext_y=8

	var/obj/hud/Slots/EQS3=new()
	slot_a3=EQS3

	slot_a3.name="slotE"
	slot_a3.icon='Slots3.dmi'
	slot_a3.Slot=99901
	slot_a3.pixel_x=6
	slot_a3.pixel_y=266
	slot_a3.maptext="<font color=black>Bandana"
	slot_a3.maptext_width=96
	slot_a3.maptext_x=34
	slot_a3.maptext_y=8

	var/obj/hud/Slots/EQS4=new()
	slot_a4=EQS4

	slot_a4.name="slotE"
	slot_a4.icon='Slots3.dmi'
	slot_a4.Slot=99903
	slot_a4.pixel_x=174
	slot_a4.pixel_y=236+30
	slot_a4.maptext="<font color=black>Acessório"
	slot_a4.maptext_width=96
	slot_a4.maptext_x=34
	slot_a4.maptext_y=8

	var/obj/hud/Slots/EQS5=new()
	slot_a5=EQS5

	slot_a5.name="slotE"
	slot_a5.icon='Slots3.dmi'
	slot_a5.Slot=99904
	slot_a5.pixel_x=174
	slot_a5.pixel_y=204+30
	slot_a5.maptext="<font color=black>Arma"
	slot_a5.maptext_width=96
	slot_a5.maptext_x=34
	slot_a5.maptext_y=8

	var/obj/hud/Slots/EQS6=new()
	slot_a6=EQS6

	slot_a6.name="slotE"
	slot_a6.icon='Slots3.dmi'
	slot_a6.Slot=99905
	slot_a6.pixel_x=174
	slot_a6.pixel_y=172+30
	slot_a6.maptext="<font color=black>Sapatos"
	slot_a6.maptext_width=96
	slot_a6.maptext_x=34
	slot_a6.maptext_y=8

	char_display.vis_contents.Add(slot_a1,slot_a2,slot_a3,slot_a4,slot_a5,slot_a6)

	var/jx=12
	var/jy=162
	for(var/count in 1 to 40)
		var/obj/hud/Slots/KY=new()
		KY.name="slot [count]"
		KY.icon_state="s"
		KY.Slot=count
		KY.pixel_x=jx
		KY.pixel_y=jy
		jx+=32
		if(count%8==0)
			jy-=32
			jx=12
		char_display.vis_contents.Add(KY)

	var/obj/J11=new/obj/hud/skills()
	client.screen+=J11
	J11.icon_state="a1"
	J11.screen_loc="CENTER:-201,TOP"
	J11.name2="<b>1"
	J11.name3="<b>Q"
	J11.maptext="<b>1"

	var/obj/J12=new/obj/hud/skills()
	client.screen+=J12
	J12.icon_state="a1"
	J12.screen_loc="CENTER:-139,TOP"
	J12.name2="<b>2"
	J12.name3="<b>W"
	J12.maptext="<b>2"

	var/obj/J13=new/obj/hud/skills()
	client.screen+=J13
	J13.icon_state="a1"
	J13.screen_loc="CENTER:-77,TOP"
	J13.name2="<b>3"
	J13.name3="<b>E"
	J13.maptext="<b>3"

	var/obj/J14=new/obj/hud/skills()
	client.screen+=J14
	J14.icon_state="a1"
	J14.screen_loc="CENTER:-15,TOP"
	J14.name2="<b>4"
	J14.name3="<b>R"
	J14.maptext="<b>4"

	var/obj/J15=new/obj/hud/skills()
	client.screen+=J15
	J15.icon_state="a1"
	J15.screen_loc="CENTER:47,TOP"
	J15.name2="<b>5"
	J15.name3="<b>T"
	J15.maptext="<b>5"

	var/obj/J16=new/obj/hud/skills()
	client.screen+=J16
	J16.icon_state="a1"
	J16.screen_loc="CENTER:109,TOP"
	J16.name2="<b>6"
	J16.name3="<b>Y"
	J16.maptext="<b>6"

	var/obj/J17=new/obj/hud/skills()
	client.screen+=J17
	J17.icon_state="a1"
	J17.screen_loc="CENTER:171,TOP"
	J17.name2="<b>7"
	J17.name3="<b>U"
	J17.maptext="<b>7"

	Atalhos.Add(J11,J12,J13,J14,J15,J16,J17)

mob/Logout()
	Salvar()
	world<<"<font color=#7B68EE>O shinobi [name] deslogou."
	..()
	del src

mob/verb/Con()
	if(fexists("Save/[src.ckey].sav"))
		Load_Game()
		spawn()Att_hpbar()
		spawn()side()
		client.perspective=MOB_PERSPECTIVE
		client.eye=client.mob
	else
		for(var/obj/Login_Main/N in client.screen)N.maptext="<center>Você não possui uma conta"

mob/proc/Load_Game()
	LoadFile()
	loc=locate(sav_x,sav_y,sav_z)
	winset(usr,"Default","size=800x600;pos=0,0")
	winset(usr,"Default","is-maximized=true")

	for(var/obj/y in contents)y.overlays-='selected.dmi'
	s_defesa-=buff001;s_defesa-=buff002
	s_defesa-=buff003;s_defesa-=buff004
	s_defesa-=buff014
	buff001=0;buff002=0;buff003=0;buff004=0
	overlays-='RasenganP.dmi'
	for(var/a in client.screen)client.screen-=a
	for(var/obj/t6 in usr)for(var/obj/jutsu2/t7 in t6)t7.icon=t7.guard
	for(var/obj/o in vis_contents)if(o.name in list("Kaiten","Byakugan","Tentativa","vida","RasenganP"))vis_contents.Remove(o)
	prepare_prepare()
	for(var/obj/stu/o in contents)if(o.estado=="Equipado"||o.estado=="ComChar")char_display.vis_contents.Add(o)
	for(var/obj/stu/o in contents)if(o.estado=="NoBanco")Armazem_Main.vis_contents.Add(o)
	spawn()s_loop()
	XAT.maptext="Bem vindo ao wise!\n"
	for(var/mob/player/M in world)M.XAT.maptext+="<font color=yellow>[name] acabou de logar</font>\n"