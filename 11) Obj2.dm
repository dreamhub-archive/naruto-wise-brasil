obj/body_e
	pixel_x=-16

obj/chat_up
	icon='chat UP.dmi'
	pixel_y=70
	layer = 140
	Click()
		usr.XAT.pixel_y+=8
		..()

obj/chat_do
	icon='chat UP.dmi'
	icon_state="b"
	pixel_y=0
	layer = 91
	Click()
		usr.XAT.pixel_y-=8
		..()

obj/chat_text
	icon='chat map2.dmi'
	maptext_x=6
	maptext_y=5
	maptext_width=447
	maptext_height=720
	maptext="Kk"
	plane=FLOAT_PLANE
	layer=FLOAT_LAYER
	blend_mode=BLEND_INSET_OVERLAY

obj/chat_loc
	icon='chat map.dmi'
	screen_loc="LEFT:5,BOTTOM:5"
	pixel_x=1
	pixel_y=38
	layer=FLOAT_LAYER
	plane=FLOAT_PLANE
	appearance_flags=KEEP_TOGETHER

obj/hud/skills
	name="img778"
	icon='AtalhosNew.dmi'
	layer=38
	maptext_x=16
	maptext_y=10

obj/hud/Slots
	icon='Slots.dmi'
	layer=2
	New()
		spawn(2)
			if(name=="slot 40")
				icon='SlotsN.dmi'
				maptext="       [usr.pagina]"
			if(Slot>1000)icon='Armazem4.dmi'
			if(Slot>8000)icon='BauSlot.dmi'
			if(name=="slotE")
				icon='Slots3.dmi'
		..()
	Click()
		if(name=="slot 40")
			usr.pagina+=1
			if(usr.pagina==4)usr.pagina=1
			maptext="       [usr.pagina]"

		..()

obj/hud/SlotsBau
	icon='BauSlot.dmi'
	layer=5
	Click()
		usr.paginab+=1
		if(usr.paginab==4)usr.paginab=1
		maptext="       [usr.paginab]"

		..()
mob/var/tmp/paginab=1

obj/hud/Loja
	layer=2
	icon_state="c"
	icon='BAN.dmi'

obj/hud/Armazem
	layer=2
	icon='Armazem.dmi'

obj/hud/Loja_npc
	layer=2
	icon='Lojas.dmi'
	maptext_width=268
	maptext_y=427
	maptext="<center>Comércio - {npc} ?"
	New()
		var/obj/hud/Buy_item/J=new
		vis_contents+=J
		..()

obj/hud/Buy_item
	layer=3
	icon='Menu2.dmi';icon_state="f1"
	maptext="<center>Comprar"
	maptext_width=88
	pixel_x=8
	pixel_y=8
	maptext_y=4
	MouseEntered()
		overlays+='go2.dmi'
		..()
	MouseExited()
		overlays-='go2.dmi'
		..()

obj/hud/ArmazemSlot
	layer=2
	icon='Armazem4.dmi'
obj/IVT_clone
	layer=12
	screen_loc="map918273a:3:18,11:25"
obj/hud/qwe123
	icon='Atalhos.dmi'
	layer=3
	screen_loc="RIGHT:-3,TOP:-150"
	Click()
		usr.go2("1")
		for(var/obj/hud/skills/L in usr.client.screen)
			if(L.icon_state=="a1")
				for(var/obj/hud/skills/U in usr.client.screen)U.icon_state="b1"
			else
				for(var/obj/hud/skills/U in usr.client.screen)U.icon_state="a1"
			break
		..()
obj/hud/Fechar
	icon='X.dmi'
	icon_state=""
	layer=3
	screen_loc="RIGHT:-3,TOP:-78"
	Click()
		winset(usr,null,"command=.quit")
		..()
	MouseEntered()
		icon_state="s"
		..()
	MouseExited()
		icon_state=""
		..()
obj/hud/Minimize
	icon='X.dmi'
	icon_state="i"
	layer=3
	screen_loc="RIGHT:-3,TOP:-114"
	Click()
		winset(usr,"Default","is-minimized=true")
		..()

mob/var/klt=33
mob/var/tmp/pontos=0
mob/player/verb/janelas(var/qual as text)

	if(qual=="loja2perg2comp")
		var/numP=text2num(winget(usr,"lojanuma","text"))
		numP=rr(numP)
		if(numP<1)return;var/s=0
		for(var/obj/stu/t in usr)if(t.estado=="ComChar")s+=1
		if(s+numP>25)
			usr<<output("Sua mochila não comporta mais itens.","XAT1.output2")
			usr<<output("Sua mochila não comporta mais itens.","XAT2.outputh")
			return

		for(var/obj/store/SS in usr.client.screen)
			if(SS.overlays.len>0)

				if(istype(SS,/obj/store/Roupa_modo_sennin))
					if(s_gold>4*numP)
						s_gold-=4*numP
						for(var/count in 1 to numP)
							var/obj/stu/stuff4/Roupa_modo_sennin/the_obj=new(usr)
							char_display.vis_contents.Add(the_obj)

				if(istype(SS,/obj/store/Oculos_do_Obito))
					if(s_gold>4*numP)
						s_gold-=4*numP
						for(var/count in 1 to numP)
							var/obj/stu/stuff4/Oculos_do_Obito/the_obj=new(usr)
							char_display.vis_contents.Add(the_obj)

				if(istype(SS,/obj/store/Roupa_Lee))
					if(s_gold>4*numP)
						s_gold-=4*numP
						for(var/count in 1 to numP)
							var/obj/stu/stuff4/Roupa_Lee/the_obj=new(usr)
							char_display.vis_contents.Add(the_obj)

				if(istype(SS,/obj/store/Capa_Yondaime))
					if(s_gold>4*numP)
						s_gold-=4*numP
						for(var/count in 1 to numP)
							var/obj/stu/stuff4/Capa_Yondaime/the_obj=new(usr)
							char_display.vis_contents.Add(the_obj)

				if(istype(SS,/obj/store/Sasuke_Hebi))
					if(s_gold>4*numP)
						s_gold-=4*numP
						for(var/count in 1 to numP)
							var/obj/stu/stuff4/Sasuke_Hebi/the_obj=new(usr)
							char_display.vis_contents.Add(the_obj)

				if(istype(SS,/obj/store/Kage_Bunshin))
					if(s_gold>20000*numP)
						s_gold-=20000*numP
						for(var/count in 1 to numP)
							var/obj/stu/stuff1/Kage_Bunshin/the_obj=new(usr)
							char_display.vis_contents.Add(the_obj)

				if(istype(SS,/obj/store/At_Am_La))
					if(s_gold>20000*numP)
						s_gold-=20000*numP
						for(var/count in 1 to numP)
							var/obj/stu/stuff1/At_Am_La/the_obj=new(usr)
							char_display.vis_contents.Add(the_obj)

				if(istype(SS,/obj/store/Cabecada))
					if(s_gold>17000*numP)
						s_gold-=17000*numP
						for(var/count in 1 to numP)
							var/obj/stu/stuff1/Cabecada/the_obj=new(usr)
							char_display.vis_contents.Add(the_obj)

				if(istype(SS,/obj/store/Pergaminho4))
					if(s_gold>23000*numP)
						s_gold-=23000*numP
						for(var/count in 1 to numP)
							var/obj/stu/stuff1/Pergaminho4/the_obj=new(usr)
							char_display.vis_contents.Add(the_obj)

				if(istype(SS,/obj/store/PergaminhoF5))
					if(s_gold>3*numP)
						s_gold-=3*numP
						for(var/count in 1 to numP)
							var/obj/stu/stuff1/PergaminhoF5/the_obj=new(usr)
							char_display.vis_contents.Add(the_obj)

				if(istype(SS,/obj/store/Pergaminho5))
					if(s_gold>23000*numP)
						s_gold-=23000*numP
						for(var/count in 1 to numP)
							var/obj/stu/stuff1/Pergaminho5/the_obj=new(usr)
							char_display.vis_contents.Add(the_obj)

				if(istype(SS,/obj/store/Pergaminho6))
					if(s_gold>25000*numP)
						s_gold-=25000*numP
						for(var/count in 1 to numP)
							var/obj/stu/stuff1/Pergaminho6/the_obj=new(usr)
							char_display.vis_contents.Add(the_obj)

				if(istype(SS,/obj/store/Pergaminho7))
					if(s_gold>25000*numP)
						s_gold-=25000*numP
						for(var/count in 1 to numP)
							var/obj/stu/stuff1/Pergaminho7/the_obj=new(usr)
							char_display.vis_contents.Add(the_obj)

	if(qual=="closeloja")
		winset(src,"LOJA","is-visible=false")
		//winset(src,"Bar.bar1","focus=true")

	if(qual=="01ut")
		for(var/obj/stu/stuff4/U in usr)
			if(U.estado=="Equipado")
				U.Click()
				U.Click()