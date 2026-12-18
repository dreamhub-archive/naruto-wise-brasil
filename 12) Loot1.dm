obj
	var/pagina=1
	var/inf=""
	var/qtd=13
	var/peso=15
	var/just_one=0
	var/color_black=0
	stu
		verb/pegar()
			set src in view(1)
			src.loc=usr
			for(var/obj/hud/jan13/janela_mochila/JMjm in usr.client.screen)
				JMjm.vis_contents.Add(src)
				switch(Slot_Nv)
					if(1)underlays+=image('STUFFS4.dmi',icon_state="nv_1(2)")
					if(2)underlays+=image('STUFFS4.dmi',icon_state="nv_2(3)")
					if(3)underlays+=image('STUFFS4.dmi',icon_state="nv_3(4)")
					if(4)underlays+=image('STUFFS4.dmi',icon_state="nv_4(5)")
		stuff4
			New()
				spawn(world.tick_lag)
					if(ismob(src.loc))
						if(inf=="var1"||inf=="var2")
							underlays+=image('STUFFS4.dmi',icon_state="nv7")
							goto e
						switch(src.Slot_Nv)
							if(1)underlays+=image('STUFFS4.dmi',icon_state="nv_1(2)")
							if(2)underlays+=image('STUFFS4.dmi',icon_state="nv_2(3)")
							if(3)underlays+=image('STUFFS4.dmi',icon_state="nv_3(4)")
							if(4)underlays+=image('STUFFS4.dmi',icon_state="nv_4(5)")
						e
				..()
		var/Slot_Nv=1
		Click()
			usr.descc.maptext="<text align=top><font color=black>[inf]"
			if(inf=="var1")usr.descc.maptext={"<text align=top><font color=black><b>Nome do item:</b> Ouro\n\n<b>Peso:</b> 0.01\n\n<b>Sobre:</b> Você carrega [qtd] ouro."}
			if(inf=="var2")usr.descc.maptext={"<text align=top><font color=black><b>Nome do item:</b> Quest Genin\n\n<b>Peso:</b> 0.01\n\n<b>Sobre:</b> Você deve se tornar Genin. Após completar entregar Quest no Npc mission Jounin."}
			//for(var/obj/j in usr.contents)j.overlays-='selected.dmi'
			var/obj/j=usr.select
			if(j)usr.select.overlays-='selected.dmi'
			src.overlays+='selected.dmi'
			usr.select=src
			usr.client.screen-=usr.desccw
			usr.char_display.vis_contents.Add(usr.desccw)
			usr.Bau.vis_contents.Remove(usr.desccw)
			usr.loja_np.vis_contents.Remove(usr.desccw)
			usr.desccw.pixel_x=301
			usr.desccw.pixel_y=-5
			usr.desccw.vis_flags=0
			if(src in usr.Bau.vis_contents)
				usr.char_display.vis_contents.Remove(usr.desccw)
				usr.Bau.vis_contents.Add(usr.desccw)
				usr.loja_np.vis_contents.Remove(usr.desccw)
				usr.desccw.pixel_x=-281
				usr.desccw.pixel_y=83
			if(src in usr.loja_np.vis_contents)
				usr.char_display.vis_contents.Remove(usr.desccw)
				usr.Bau.vis_contents.Remove(usr.desccw)
				usr.loja_np.vis_contents.Add(usr.desccw)
				usr.desccw.pixel_x=314
				usr.desccw.pixel_y=108

			for(var/obj/stu/stuff3/Runa/R in usr.desccw.vis_contents)
				usr.desccw.vis_contents.Remove(R)
			if(istype(src,/obj/stu/stuff4))
				var/n=0
				for(var/obj/o in contents)
					n+=1
					var/obj/k=usr.runas[n]
					usr.desccw.vis_contents.Add(o)
					o.pixel_x=k.pixel_x
					o.pixel_y=k.pixel_y;o.layer=92
			..()
obj/store
	icon='STUFFS2.dmi'
	layer=3
	maptext_x=34
	maptext_y=5
	maptext_width=300

obj/stu/stuff1
	icon='STUFFS2.dmi'
	guard='STUFFS2.dmi'
	color_black=1
	maptext_y=-2
	qtd=8
	layer=7

obj/stu/stuff2
	icon='STUFFS2.dmi'
	guard='STUFFS2.dmi'
	color_black=1
	maptext_y=-2
	qtd=8
	layer=4

obj/stu/stuff3
	icon='STUFFS2.dmi'
	guard='STUFFS2.dmi'
	just_one=1
	maptext_y=-2
	qtd=8
	layer=4

obj/stu/stuff4
	just_one=1
	maptext_y=-2
	qtd=1
	layer=7

obj/stu/stuff11
	icon='hotkeys.dmi'
	guard='hotkeys.dmi'
	maptext_y=16
	meucd=4
	layer=42

obj/stu/stuff22
	icon='hotkeys.dmi'
	guard='hotkeys.dmi'
	maptext_y=16
	meucd=4
	layer=42

obj/stu/stuff33
	icon='STUFFS2.dmi'
	guard='STUFFS2.dmi'
	maptext_y=16
	meucd=4
	layer=42

obj/stu/stuff1/carne
	name="Carne"
	icon_state="carne"
	qtd=13
	inf="Carne: Recupera 10% da vida, cd 2 segundos, peso:1"

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/carne2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/carne2
	name="Carne"
	icon_state="carne"
	meucd=20

	Click()
		..()
		if(usr.CD(meucd,"Carne",src)==1)
			var/obj/stu/stuff1/G=loc
			G.qtd--
			G.maptext="[G.qtd]"
			maptext="[G.qtd]"
			if(G.qtd==0)
				usr.client.screen-=src
				src.loc=null
				del(G)
				del(src)


obj/stu/stuff1/Embriao
	name="Embrião"
	icon_state="em"
	qtd=1
	just_one=1
	inf="Embrião: Reseta seus atributos"

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/Embriao2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/Embriao2
	name="Embrião"
	icon_state="em"
	meucd=20

	Click()
		..()
		if(usr.CD(meucd,"Embrião",src)==1)
			var/obj/stu/stuff1/G=loc
			G.qtd--
			G.maptext="[G.qtd]"
			maptext="[G.qtd]"
			if(G.qtd==0)
				usr.client.screen-=src
				src.loc=null
				del(G)
				del(src)



obj/store/At_Am_La
	name="Atacando em Ambos os Lados"
	icon_state="kage"
	maptext="Pergaminho <font color=yellow>gold: 20.000"
	qtd=1
	inf={"Nome do item: Atacando em Ambos os Lados\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}

	Click()
		for(var/obj/o in usr.client.screen)o.overlays-='Select.dmi'
		overlays+='Select.dmi'
		winset(usr,"labelG8182","text='[inf]'")
		..()

obj/stu/stuff1/At_Am_La
	name="Atacando em Ambos os Lados"
	icon_state="kage"
	qtd=1
	peso=15
	just_one=1
	inf={"Nome do item: Atacando em Ambos os Lados\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/At_Am_La2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/At_Am_La2
	name="Atacando em Ambos os Lados"
	icon_state="kage"
	meucd=3

	Click()
		..()
		//if(usr.CD(meucd,name,src)==1)
		var/a=0
		for(var/obj/jutsu/o in usr)if(o.name=="Atacando em Ambos os Lados")
			a=1
			usr<<output("(Sistema): Você não precisa aprender Atacando em Ambos os Lados.","XAT1.output2")
			usr<<output("(Sistema): Você não precisa aprender Atacando em Ambos os Lados.","XAT2.outputh")
			return
		if(a==0)
			new/obj/jutsu/Atc_Amb_Lad(usr)
			usr<<output("(Sistema): Você aprendeu Atacando em Ambos os Lados, parabens!!","XAT1.output2")
			usr<<output("(Sistema): Você aprendeu Atacando em Ambos os Lados, parabens!!","XAT2.outputh")

		var/obj/stu/stuff1/G=loc
		G.qtd--
		G.maptext="[G.qtd]"
		maptext="[G.qtd]"
		if(G.qtd==0)
			usr.client.screen-=src
			src.loc=null
			del(G)
			del(src)










obj/store/Kage_Bunshin
	name="Clones Das Sombras"
	icon_state="kage"
	maptext="Pergaminho <font color=yellow>gold: 20.000"
	qtd=1
	inf={"Nome do item: Clones Das Sombras\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}
	Click()
		for(var/obj/o in usr.client.screen)o.overlays-='Select.dmi'
		overlays+='Select.dmi'
		winset(usr,"labelG8182","text='[inf]'")
		..()

obj/stu/stuff1/Kage_Bunshin
	name="Clones Das Sombras"
	icon_state="kage"
	qtd=1
	peso=15
	just_one=1
	inf={"Nome do item: Clones Das Sombras\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/Kage_Bunshin2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/Kage_Bunshin2
	name="Clones Das Sombras"
	icon_state="kage"
	meucd=3

	Click()
		..()
		//if(usr.CD(meucd,name,src)==1)
		var/a=0
		for(var/obj/jutsu/o in usr)if(o.name=="Clones das Sombras")
			a=1
			usr<<output("(Sistema): Você não precisa aprender Clones das Sombras.","XAT1.output2")
			usr<<output("(Sistema): Você não precisa aprender Clones das Sombras.","XAT2.outputh")
			return
		if(a==0)
			new/obj/jutsu/Clo_Som(usr)
			usr<<output("(Sistema): Você aprendeu Clones das Sombras, parabens!!","XAT1.output2")
			usr<<output("(Sistema): Você aprendeu Clones das Sombras, parabens!!","XAT2.outputh")

		var/obj/stu/stuff1/G=loc
		G.qtd--
		G.maptext="[G.qtd]"
		maptext="[G.qtd]"
		if(G.qtd==0)
			usr.client.screen-=src
			src.loc=null
			del(G)
			del(src)



obj/store/Cabecada
	name="Cabeçada"
	icon_state="kage"
	maptext="Pergaminho <font color=yellow>gold: 17.000"
	qtd=1
	inf={"Nome do item: Cabeçada\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}
	Click()
		for(var/obj/o in usr.client.screen)o.overlays-='Select.dmi'
		overlays+='Select.dmi'
		winset(usr,"labelG8182","text='[inf]'")
		..()

obj/stu/stuff1/Cabecada
	name="Cabeçada"
	icon_state="kage"
	qtd=1
	peso=15
	just_one=1
	inf={"Nome do item: Cabeçada\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/Cabecada2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/Cabecada2
	name="Cabeçada"
	icon_state="kage"
	meucd=3

	Click()
		..()
		//if(usr.CD(meucd,name,src)==1)
		var/a=0
		for(var/obj/jutsu/o in usr)if(o.name=="Cabeçada")
			a=1
			usr<<output("(Sistema): Você não precisa aprender Cabeçada.","XAT1.output2")
			usr<<output("(Sistema) Você não precisa aprender Cabeçada.","XAT2.outputh")
			return
		if(a==0)
			new/obj/jutsu/Cabecada(usr)
			usr<<output("(Sistema) Você aprendeu Cabeçada, parabens!!","XAT1.output2")
			usr<<output("(Sistema) Você aprendeu Cabeçada, parabens!!","XAT2.outputh")

		var/obj/stu/stuff1/G=loc
		G.qtd--
		G.maptext="[G.qtd]"
		maptext="[G.qtd]"
		if(G.qtd==0)
			usr.client.screen-=src
			src.loc=null
			del(G)
			del(src)




obj/store/Pergaminho4
	name="Sombra da Folha Dançante"
	icon_state="kage"
	maptext="Pergaminho <font color=yellow>gold: 23.000"
	qtd=1
	inf={"Nome do item: Sombra da Folha Dançante\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}
	Click()
		for(var/obj/o in usr.client.screen)o.overlays-='Select.dmi'
		overlays+='Select.dmi'
		winset(usr,"labelG8182","text='[inf]'")
		..()

obj/stu/stuff1/Pergaminho4
	name="Sombra da Folha Dançante"
	icon_state="kage"
	qtd=1
	peso=15
	just_one=1
	inf={"Nome do item: Sombra da Folha Dançante\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/Pergaminho42
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/Pergaminho42
	name="Sombra da Folha Dançante"
	icon_state="kage"
	meucd=3

	Click()
		..()
		//if(usr.CD(meucd,name,src)==1)
		var/a=0
		for(var/obj/jutsu/o in usr)if(o.name=="Sombra da Folha Dançante")
			a=1
			usr<<output("(Sistema) Você não precisa aprender Sombra da Folha Dançante.","XAT1.output2")
			usr<<output("(Sistema) Você não precisa aprender Sombra da Folha Dançante.","XAT2.outputh")
			return
		if(a==0)
			new/obj/jutsu/Som_Fol_Dan(usr)
			usr<<output("(Sistema) Você aprendeu Sombra da Folha Dançante, parabens!!","XAT1.output2")
			usr<<output("(Sistema) Você aprendeu Sombra da Folha Dançante, parabens!!","XAT2.outputh")

		var/obj/stu/stuff1/G=loc
		G.qtd--
		G.maptext="[G.qtd]"
		maptext="[G.qtd]"
		if(G.qtd==0)
			usr.client.screen-=src
			src.loc=null
			del(G)
			del(src)





obj/store/PergaminhoF5
	name="Jutsu de Disfarce"
	icon_state="kage"
	maptext="Pergaminho <font color=yellow>gold: 3"
	qtd=1
	inf={"Nome do item:  Jutsu de Disfarce\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}
	Click()
		for(var/obj/o in usr.client.screen)o.overlays-='Select.dmi'
		overlays+='Select.dmi'
		winset(usr,"labelG8182","text='[inf]'")
		..()

obj/stu/stuff1/PergaminhoF5
	name="Jutsu de Disfarce"
	icon_state="kage"
	qtd=1
	peso=15
	just_one=1
	inf={"Nome do item: Jutsu de Disfarce\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/PergaminhoF5R
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/PergaminhoF5R
	name="Jutsu de Disfarce"
	icon_state="kage"
	meucd=3

	Click()
		..()
		//if(usr.CD(meucd,name,src)==1)
		var/a=0
		for(var/obj/jutsu/o in usr)if(o.name=="Jutsu de Disfarce")
			a=1
			usr<<output("(Sistema) Não pode aprender Jutsu de Disfarce.","XAT1.output2")
			usr<<output("(Sistema) Não pode aprender Jutsu de Disfarce.","XAT2.outputh")
			return
		if(a==0)
			new/obj/jutsu/Jutsu_de_Disfarce/(usr)
			usr.XAT.maptext+="Você aprendeu Jutsu de Disfarce\n"
			for(var/obj/hud/jan13/janela_mochila/JMjm in usr.client.screen)for(var/obj/stu/o in usr.contents)JMjm.vis_contents.Remove(o)
			for(var/obj/hud/jan13/janela_mochila/JMjm in usr.client.screen)for(var/obj/stu/o in usr.contents)JMjm.vis_contents.Add(o)
			usr.Jutsu_de_DisfarceC()

		var/obj/stu/stuff1/G=loc
		G.qtd--
		G.maptext="[G.qtd]"
		maptext="[G.qtd]"
		if(G.qtd==0)
			usr.client.screen-=src
			src.loc=null
			del(G)
			del(src)




obj/store/Pergaminho5
	name="Entrada Dinâmica"
	icon_state="kage"
	maptext="Pergaminho <font color=yellow>gold: 25.000"
	qtd=1
	inf={"Nome do item:  Entrada Dinâmica\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}
	Click()
		for(var/obj/o in usr.client.screen)o.overlays-='Select.dmi'
		overlays+='Select.dmi'
		winset(usr,"labelG8182","text='[inf]'")
		..()

obj/stu/stuff1/Pergaminho5
	name="Entrada Dinâmica"
	icon_state="kage"
	qtd=1
	peso=15
	just_one=1
	inf={"Nome do item: Entrada Dinâmica\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/Pergaminho52
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/Pergaminho52
	name="Entrada Dinâmica"
	icon_state="kage"
	meucd=3

	Click()
		..()
		//if(usr.CD(meucd,name,src)==1)
		var/a=0
		for(var/obj/jutsu/o in usr)if(o.name=="Entrada Dinâmica")
			a=1
			usr<<output("(Sistema) Você não precisa aprender Entrada Dinâmica.","XAT1.output2")
			usr<<output("(Sistema) Você não precisa aprender Entrada Dinâmica.","XAT2.outputh")
			return
		if(a==0)
			new/obj/jutsu/Ent_Din(usr)
			usr<<output("(Sistema) Você aprendeu Sombra da Entrada Dinâmica, parabens!!","XAT1.output2")
			usr<<output("(Sistema) Você aprendeu Sombra da Entrada Dinâmica, parabens!!","XAT2.outputh")

		var/obj/stu/stuff1/G=loc
		G.qtd--
		G.maptext="[G.qtd]"
		maptext="[G.qtd]"
		if(G.qtd==0)
			usr.client.screen-=src
			src.loc=null
			del(G)
			del(src)







obj/store/Pergaminho6
	name="Punho Adamantino"
	icon_state="kage"
	maptext="Pergaminho <font color=yellow>gold: 25.000"
	qtd=1
	inf={"Nome do item: Punho Adamantino\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}
	Click()
		for(var/obj/o in usr.client.screen)o.overlays-='Select.dmi'
		overlays+='Select.dmi'
		winset(usr,"labelG8182","text='[inf]'")
		..()

obj/stu/stuff1/Pergaminho6
	name="Punho Adamantino"
	icon_state="kage"
	qtd=1
	peso=15
	just_one=1
	inf={"Nome do item: Punho Adamantino\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/Pergaminho62
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/Pergaminho62
	name="Punho Adamantino"
	icon_state="kage"
	meucd=3

	Click()
		..()
		//if(usr.CD(meucd,name,src)==1)
		var/a=0
		for(var/obj/jutsu/o in usr)if(o.name=="Punho Adamantino")
			a=1
			usr<<output("(Sistema) Você não precisa aprender Punho Adamantino.","XAT1.output2")
			usr<<output("(Sistema) Você não precisa aprender Punho Adamantino.","XAT2.outputh")
			return
		if(a==0)
			new/obj/jutsu/Pun_Ada(usr)
			usr<<output("(Sistema) Você aprendeu Sombra da Punho Adamantino, parabens!!","XAT1.output2")
			usr<<output("(Sistema) Você aprendeu Sombra da Punho Adamantino, parabens!!","XAT2.outputh")

		var/obj/stu/stuff1/G=loc
		G.qtd--
		G.maptext="[G.qtd]"
		maptext="[G.qtd]"
		if(G.qtd==0)
			usr.client.screen-=src
			src.loc=null
			del(G)
			del(src)










obj/store/Pergaminho7
	name="Tática de Ataque Surpresa"
	icon_state="kage"
	maptext="Pergaminho <font color=yellow>gold: 25.000"
	qtd=1
	inf={"Nome do item: Tática de Ataque Surpresa\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}
	Click()
		for(var/obj/o in usr.client.screen)o.overlays-='Select.dmi'
		overlays+='Select.dmi'
		winset(usr,"labelG8182","text='[inf]'")
		..()

obj/stu/stuff1/Pergaminho7
	name="Tática de Ataque Surpresa"
	icon_state="kage"
	qtd=1
	peso=15
	just_one=1
	inf={"Nome do item: Tática de Ataque Surpresa\nPeso: 15\n\nFunção: Ao ser consumido, o usuário aprende o jutsu."}

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/Pergaminho72
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/Pergaminho72
	name="Tática de Ataque Surpresa"
	icon_state="kage"
	meucd=3

	Click()
		..()
		//if(usr.CD(meucd,name,src)==1)
		var/a=0
		for(var/obj/jutsu/o in usr)if(o.name=="Tática de Ataque Surpresa")
			a=1
			usr<<output("(Sistema) Você não precisa aprender Tática de Ataque Surpresa.","XAT1.output2")
			usr<<output("(Sistema) Você não precisa aprender Tática de Ataque Surpresa.","XAT2.outputh")
			return
		if(a==0)
			new/obj/jutsu/Tat_Atq_Sur(usr)
			usr<<output("(Sistema) Você aprendeu Tática de Ataque Surpresa, parabens!!","XAT1.output2")
			usr<<output("(Sistema) Você aprendeu Sombra da Tática de Ataque Surpresa, parabens!!","XAT2.outputh")

		var/obj/stu/stuff1/G=loc
		G.qtd--
		G.maptext="[G.qtd]"
		maptext="[G.qtd]"
		if(G.qtd==0)
			usr.client.screen-=src
			src.loc=null
			del(G)
			del(src)







obj/stu/stuff1/uvas
	name="Uvas"
	icon_state="uvas"
	qtd=30
	inf="Uvas: Recupera 3% da vida, cd 3 segundos, peso:1"

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/uvas2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/uvas2
	name="Uvas"
	icon_state="uvas"
	meucd=11

	Click()
		if(usr.CD(meucd,"Uvas",src)==1)
			var/obj/stu/stuff1/G=loc
			G.qtd--
			G.maptext="[G.qtd]"
			maptext=G.maptext
			if(G.qtd==0)
				usr.client.screen-=src
				src.loc=null
				del(G)
				del(src)

obj/stu/stuff1/morango
	name="Morango"
	icon_state="morango"
	qtd=40
	inf="Morango: Recupera 9% do chakra, cd 4 segundos, peso:1"

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/morango2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/morango2
	name="Morango"
	icon_state="morango"
	meucd=27

	Click()
		if(usr.CD(meucd,"Morango",src)==1)
			var/obj/stu/stuff1/G=loc
			G.qtd--
			G.maptext="[G.qtd]"
			maptext=G.maptext
			if(G.qtd==0)
				usr.client.screen-=src
				src.loc=null
				del(G)
				del(src)

obj/stu/stuff2
	shuriken
		name="Shuriken"
		icon_state="shuriken"
		qtd=450
		peso=10
		inf="Shuriken: Causa ((dano + armas+ tai)*2) - (defesa + resistencia), cd 0.6 segundos, peso:10"

		proc/startgo()
			if(src.contents.len==0)

				clone=new/obj/stu/stuff22/shuriken2
				src.contents+=clone
			sleep(1)
			if(clone)
				clone.maptext=maptext
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone

		New()
			spawn(1)startgo()
			..()

obj/stu/stuff22/shuriken2
	name="Shuriken"
	icon_state="shuriken"
	meucd=4

	Click()
		if(usr.CD(meucd,"Shuriken",src)==1)
			var/obj/stu/stuff2/G=loc
			G.qtd--
			G.maptext="[G.qtd]"
			maptext="[G.qtd]"
			if(G.qtd==0)
				usr.client.screen-=src
				src.loc=null
				del(G)
				del(src)




obj/stu/stuff2/kunai
	name="Kunai"
	icon_state="kunai"
	qtd=450
	peso=8
	inf="Shuriken: Causa  ((dano + armas+ tai)*1.8) - (defesa + resistencia), cd 0.6 segundos, peso:8"

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff22/kunai2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff22/kunai2
	name="Kunai"
	icon_state="kunai"
	meucd=4

	Click()
		if(usr.CD(meucd,"Kunai",src)==1)
			var/obj/stu/stuff2/G=loc
			G.qtd--
			G.maptext="[G.qtd]"
			maptext="[G.qtd]"
			if(G.qtd==0)
				usr.client.screen-=src
				src.loc=null
				del(G)
				del(src)








obj/stu/stuff3/var/show_maptext=0

obj/stu/stuff3/pa2
	name="Pá"
	icon='STUFFS2.dmi'
	icon_state="pá"
	qtd=1
	peso=45
	inf="Pá: Serve para encontrar Dugeons"




obj/stu/stuff33/pa

obj/var/runalvl=1
obj/var/runa_buf="vida"
obj/var/runa_buf2=2

obj/stu/stuff3/Runa
	name="Runa"
	icon='STUFFS2.dmi'
	icon_state="runa"
	runalvl=1
	qtd=1
	peso=50
	inf={"<b>Nome do item:</b> Runa\n\n<b>Peso:</b> 50\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 1.\n<b>
Efeito:</b> +0.8% vida, +0.6% taijutsu, ninjutsu, genjutsu"}

	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		..()
		if(istype(over_object,/obj/stu/stuff4/))
			src.loc=over_object
			for(var/obj/hud/jan13/janela_mochila/j)
				if(src in j.vis_contents)j.vis_contents.Remove(src)

obj/var/bf_vida=0
obj/var/bf_chakra=0
obj/var/bf_tai=0
obj/var/bf_nin=0
obj/var/bf_gen=0
obj/var/bf_def=0
obj/var/bf_esq=0
obj/var/bf_dex=0
obj/var/bf_cri=0
obj/var/bf_reg=0
obj/var/bf_reg1=0
obj/var/bf_reg2=0
obj/var/bf_reg3=0


obj/store/Capa_Yondaime
	name="Capa Yondaime"
	icon_state="capa y"
	maptext="Capa Yondaime <font color=yellow>gold: 4"
	qtd=1
	inf={"Nome do item: Capa Yondaime\nPeso: 17\n\nSobre: null.\n\nEfeito: +30% All stats, +5% crítico, 5% esquiva, 1% regeneração"}
	Click()
		for(var/obj/o in usr.client.screen)o.overlays-='Select.dmi'
		overlays+='Select.dmi'
		winset(usr,"labelG8182","text='[inf]'")
		..()

obj/stu/stuff4/Capa_Yondaime
	name="Capa Yondaime"
	icon='STUFFS2.dmi'
	icon_state="Capa Yondaime"
	qtd=1
	peso=20
	ativo=2
	inf={"<b>Nome do item:</b> Capa Yondaime\n\n<b>Peso:</b> 20\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 70.\n\n<b>Efeito:</b> +2800 vida, +900 taijutsu, +940 ninjutsu, +600 genjutsu"}
	DblClick()
		..()
		if(usr.s_level>69)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==2&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=2800
				bf_chakra=0
				bf_tai=900
				bf_nin=940
				bf_gen=600
				bf_def=0
				bf_esq=0
				bf_dex=0
				bf_cri=0
				bf_reg=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra

				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
				usr.s_regenerar+=bf_reg
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra

				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri
				usr.s_regenerar-=bf_reg

obj/stu/stuff4/Kankuro_Suit
	name="Kankuro Suit"
	icon='STUFFS2.dmi'
	icon_state="Kankuro Suit"
	qtd=1
	peso=70
	ativo=2
	inf={"<b>Nome do item:</b> Kankuro Suit\n\n<b>Peso:</b> 55\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 1.\n\n<b>Efeito:</b> +2800 vida, +900 taijutsu, +940 ninjutsu, +600 genjutsu"}
	DblClick()
		..()
		if(usr.s_level>0)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==2&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=2800
				bf_chakra=0
				bf_tai=900
				bf_nin=940
				bf_gen=600
				bf_def=0
				bf_esq=0
				bf_dex=0
				bf_cri=0
				bf_reg=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra

				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
				usr.s_regenerar+=bf_reg
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra

				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri
				usr.s_regenerar-=bf_reg
	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Kankuro Suit")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			var/obj/body/b=new(usr);b.icon='Kankuro Suit.dmi';b.name="Kankuro Suit";b.layer=44
			usr.vis_contents.Add(b)
			usr.char_.vis_contents.Add(b)
			no
			..()

obj/stu/stuff4/Dark_Suit
	name="Dark Suit"
	icon='STUFFS2.dmi'
	icon_state="Dark Suit"
	qtd=1
	peso=70
	ativo=2
	inf={"<b>Nome do item:</b> Dark Suit\n\n<b>Peso:</b> 70\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 1.\n\n<b>Efeito:</b> +2800 vida, +900 taijutsu, +940 ninjutsu, +600 genjutsu"}
	DblClick()
		..()
		if(usr.s_level>0)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==2&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=2800
				bf_chakra=0
				bf_tai=900
				bf_nin=940
				bf_gen=600
				bf_def=0
				bf_esq=0
				bf_dex=0
				bf_cri=0
				bf_reg=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra

				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
				usr.s_regenerar+=bf_reg
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra

				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri
				usr.s_regenerar-=bf_reg
	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Dark Suit")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			var/obj/body/b=new(usr);b.icon='DarkSuit.dmi';b.name="Dark Suit";b.layer=44
			usr.vis_contents.Add(b)
			usr.char_.vis_contents.Add(b)
			no
			..()

obj/stu/stuff4/Kabuto_Suit
	name="Kabuto Suit"
	icon='STUFFS2.dmi'
	icon_state="Kabuto Suit"
	qtd=1
	peso=63
	ativo=2
	inf={"<b>Nome do item:</b> Kabuto Suit\n\n<b>Peso:</b> 63\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 1.\n\n<b>Efeito:</b> +2800 vida, +900 taijutsu, +940 ninjutsu, +600 genjutsu"}
	DblClick()
		..()
		if(usr.s_level>0)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==2&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=2800
				bf_chakra=0
				bf_tai=900
				bf_nin=940
				bf_gen=600
				bf_def=0
				bf_esq=0
				bf_dex=0
				bf_cri=0
				bf_reg=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra

				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
				usr.s_regenerar+=bf_reg
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra

				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri
				usr.s_regenerar-=bf_reg
	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Kabuto Suit")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			var/obj/body/b=new(usr);b.icon='Kabuto Suit.dmi';b.name="Kabuto Suit";b.layer=44
			usr.vis_contents.Add(b)
			usr.char_.vis_contents.Add(b)
			no
			..()

obj/store/Sasuke_Hebi
	name="Sasuke Hebi"
	icon_state="Sasuke Hebi"
	maptext="Sasuke Hebi <font color=yellow>gold: 4"
	qtd=1
	inf={"Nome do item: Sasuke Hebi\nPeso: 17\n\nSobre: null.\n\nEfeito: +10% All stats, +8% crítico, 3% esquiva, 2% regeneração"}
	Click()
		for(var/obj/o in usr.client.screen)o.overlays-='Select.dmi'
		overlays+='Select.dmi'
		winset(usr,"labelG8182","text='[inf]'")
		..()

obj/stu/stuff4/Sasuke_Hebi
	name="Sasuke Hebi Suit"
	icon='STUFFS2.dmi'
	icon_state="Sasuke Hebi Suit"
	qtd=1
	peso=30
	ativo=2
	inf={"<b>Nome do item:</b> Sasuke Hebi Suit\n\n<b>Peso:</b> 30\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 30.\n<b>
Efeito:</b> +1380 vida, +52 taijutsu, +252 ninjutsu, +252 defesa, +1 dextreza"}

	DblClick()
		..()
		if(usr.s_level>29)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==2&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=1380
				bf_chakra=0
				bf_tai=52
				bf_nin=252
				bf_gen=0
				bf_def=252
				bf_esq=0
				bf_dex=1
				bf_cri=0
				bf_reg=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra

				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
				usr.s_regenerar+=bf_reg
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra

				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri
				usr.s_regenerar-=bf_reg
	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Sasuke Hebi")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			var/obj/body/b=new(usr);b.icon='a4.dmi';b.name="Sasuke Hebi";b.layer=51
			usr.vis_contents.Add(b)
			usr.char_.vis_contents.Add(b)
			no
			..()

obj/stu/stuff4/Sapatos
	name="Sapatos"
	icon='STUFFS2.dmi'
	icon_state="Sapatos"
	qtd=1
	peso=22
	ativo=6
	inf={"<b>Nome do item:</b> Sapatos\n\n<b>Peso:</b> 22\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 5.\n\n<b>Efeito:</b> +0.5% taijutsu, +2 esquiva"}

	DblClick()
		..()
		if(usr.s_level>4)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==6&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=0
				bf_chakra=0
				bf_tai=rr(usr.s_taimax*0.005)
				bf_nin=0
				bf_gen=0
				bf_def=0
				bf_esq=2
				bf_dex=0
				bf_cri=0
				bf_reg=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra

				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
				usr.s_regenerar+=bf_reg
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra

				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri
				usr.s_regenerar-=bf_reg

obj/store/Roupa_Lee
	name="Roupa Lee"
	icon_state="Roupa Lee"
	maptext="Roupa Lee <font color=yellow>gold: 4"
	qtd=1
	inf={"Nome do item: Roupa Lee\nPeso: 17\n\nSobre: null.\n\nEfeito: +10% All stats, +9.5% crítico, 5% esquiva, 2% regeneração"}
	Click()
		for(var/obj/o in usr.client.screen)o.overlays-='Select.dmi'
		overlays+='Select.dmi'
		winset(usr,"labelG8182","text='[inf]'")
		..()

obj/stu/stuff4/Roupa_Lee
	name="Lee Suit"
	icon='STUFFS2.dmi'
	icon_state="Roupa Lee"
	qtd=1
	peso=45
	ativo=2
	inf={"<b>Nome do item:</b> Lee Suit\n\n<b>Peso:</b> 12\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 18.\n\n<b>Efeito:</b> +350 taijutsu, +10 esquiva"}

	DblClick()
		..()
		if(usr.s_level>17)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==2&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=0
				bf_chakra=0
				bf_tai=350
				bf_nin=0
				bf_gen=0
				bf_def=0
				bf_esq=10
				bf_dex=0
				bf_cri=0
				bf_reg=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra

				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
				usr.s_regenerar+=bf_reg
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra

				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri
				usr.s_regenerar-=bf_reg

	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Roupa Lee")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			var/obj/body/b=new(usr);b.icon='a4.dmi';b.name="Roupa Lee";b.layer=51
			usr.vis_contents.Add(b)
			usr.char_.vis_contents.Add(b)
			no
			..()

obj/store/Oculos_do_Obito
	name="Óculos do Obito"
	icon_state="oc_obito"
	maptext="Óculos do Obito <font color=yellow>gold: 4"
	qtd=1
	inf={"Nome do item: Óculos do Obito\nPeso: 17\n\nSobre: null.\n\nEfeito: +10% All stats, +0.3% crítico, 0% regeneração"}
	Click()
		for(var/obj/o in usr.client.screen)o.overlays-='Select.dmi'
		overlays+='Select.dmi'
		winset(usr,"labelG8182","text='[inf]'")
		..()

obj/stu/stuff4/Oculos_do_Obito
	name="Óculos Obito"
	icon='STUFFS2.dmi'
	icon_state="Óculos Obito"
	qtd=1
	peso=12
	ativo=1
	inf={"<b>Nome do item:</b> Óculos Obito\n\n<b>Peso:</b> 12\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 10.\n\n<b>Efeito:</b> +630 vida, +50 taijutsu, +210 ninjutsu, genjutsu"}
	DblClick()
		..()
		if(usr.s_level>9)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==1&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=630
				bf_chakra=0
				bf_tai=50
				bf_nin=210
				bf_gen=210
				bf_def=0
				bf_esq=0
				bf_dex=0
				bf_cri=0
				bf_reg=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra

				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
				usr.s_regenerar+=bf_reg
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra

				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri
				usr.s_regenerar-=bf_reg
	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Óculos do Obito")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			var/obj/body/b=new(usr);b.icon='a4.dmi';b.name="Óculos do Obito";b.layer=51
			usr.vis_contents.Add(b)
			usr.char_.vis_contents.Add(b)
			no
			..()

obj/stu/stuff4/Escud_Madeira
	name="Espada 7 estrelas"
	icon='STUFFS2.dmi'
	icon_state="espadaa"
	qtd=1
	peso=120
	ativo=5
	inf={"<b>Nome do item:</b> Espada 7 estrelas\n\n<b>Peso:</b> 120\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 18.\n\n<b>Efeito:</b> +350 ninjutsu, +2% vida"}

	DblClick()
		..()
		if(usr.s_level>17)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==ativo&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=rr(usr.s_vidamax2*0.02)
				bf_chakra=0
				bf_tai=0
				bf_nin=350
				bf_gen=0
				bf_def=0
				bf_esq=0
				bf_dex=0
				bf_cri=0
				bf_reg=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra
				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakra-=bf_chakra
				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri

	//MouseDrop(over_object,src_location,over_location,src_control,over_control,params)

obj/stu/stuff4/Escud_Caveira
	name="Espada de Cristal"
	icon='STUFFS2.dmi'
	icon_state="espadab"
	qtd=1
	peso=80
	ativo=5
	inf={"<b>Nome do item:</b> Espada de Cristal\n\n<b>Peso:</b> 120\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 18.\n\n<b>Efeito:</b> +350 genjutsu, +2% chakra"}

	DblClick()
		..()
		if(usr.s_level>17)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==ativo&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=0
				bf_chakra=rr(usr.s_chakramax2*0.02)
				bf_tai=0
				bf_nin=0
				bf_gen=350
				bf_def=0
				bf_esq=0
				bf_dex=0
				bf_cri=0
				bf_reg=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra
				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra
				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri

	//MouseDrop(over_object,src_location,over_location,src_control,over_control,params)


obj/stu/stuff4/Suit_Hebi
	name="Suit Hebi"
	icon='STUFFS2.dmi'
	icon_state="suit hebi"
	qtd=1
	peso=45
	ativo=2
	inf={"Nome do item: Suit Hebi\nPeso: 27\n\nSobre: null.\n\nEfeito: +300 crítico, +3% vida, 5% acerto"}

	DblClick()
		..()
		for(var/obj/stu/stuff4/d in usr.contents)
			if(estado=="ComChar"&&d.ativo==ativo&&d.estado=="Equipado")d.DblClick()

		if(estado=="NoBanco")
		else if(estado=="ComChar")
			estado="Equipado"

			bf_vida=rr(usr.s_vidamax2*0.03)
			bf_chakra=0
			bf_tai=0
			bf_nin=0
			bf_gen=0
			bf_def=0
			bf_esq=0
			bf_dex=0
			bf_cri=300
			bf_reg=0

			for(var/obj/u in contents)
				if(u.runa_buf=="vida")bf_vida+=runa_buf2
				if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
				if(u.runa_buf=="tai")bf_tai+=runa_buf2
				if(u.runa_buf=="nin")bf_nin+=runa_buf2
				if(u.runa_buf=="gen")bf_gen+=runa_buf2
				if(u.runa_buf=="def")bf_def+=runa_buf2
				if(u.runa_buf=="esq")bf_esq+=runa_buf2
				if(u.runa_buf=="dex")bf_dex+=runa_buf2
				if(u.runa_buf=="cri")bf_cri+=runa_buf2
				if(u.runa_buf=="reg")bf_reg+=runa_buf2

			usr.s_vidamax+=bf_vida
			usr.s_chakramax+=bf_chakra
			usr.s_taimax+=bf_tai
			usr.s_ninmax+=bf_nin
			usr.s_genmax+=bf_gen
			usr.s_defesamax+=bf_def
			usr.s_esquiva+=bf_esq
			usr.s_acerto+=bf_dex
			usr.s_criticomax+=bf_cri
		else
			estado="ComChar"
			usr.s_vidamax-=bf_vida
			usr.s_chakramax-=bf_chakra
			usr.s_taimax-=bf_tai
			usr.s_ninmax-=bf_nin
			usr.s_genmax-=bf_gen
			usr.s_defesamax-=bf_def
			usr.s_esquiva-=bf_esq
			usr.s_acerto-=bf_dex
			usr.s_criticomax-=bf_cri

	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Suit Hebi")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			var/obj/body/b=new(usr);b.icon='a4.dmi';b.name="Suit Hebi";b.layer=51
			usr.vis_contents.Add(b)
			usr.char_.vis_contents.Add(b)
			no
			..()


obj/stu/stuff4/Mascara_Anbu_3
	name="Máscara Anbu 3"
	icon='STUFFS2.dmi'
	icon_state="m_ambu_3"
	qtd=1
	peso=45
	ativo=1
	inf={"Nome do item: Máscara Anbu 3\nPeso: 10\n\nSobre: null.\n\nEfeito: +10% All stats, +0.3% crítico, 0% regeneração"}

	DblClick()
		..()
		for(var/obj/stu/stuff4/d in usr.contents)
			if(estado=="ComChar"&&d.ativo==ativo&&d.estado=="Equipado")d.DblClick()

		if(estado=="NoBanco")
		else if(estado=="ComChar")
			estado="Equipado"

			bf_vida=rr(usr.s_vidamax2*0.10)
			bf_chakra=rr(usr.s_chakramax2*0.10)
			bf_tai=rr(usr.s_taimax*0.10)
			bf_nin=rr(usr.s_ninmax*0.10)
			bf_gen=rr(usr.s_genmax*0.10)
			bf_def=rr(usr.s_defesamax*0.10)
			bf_esq=rr(usr.s_esquiva*0.10)
			bf_dex=rr(usr.s_acertomax*0.10)
			bf_cri=3
			bf_reg=0

			for(var/obj/u in contents)
				if(u.runa_buf=="vida")bf_vida+=runa_buf2
				if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
				if(u.runa_buf=="tai")bf_tai+=runa_buf2
				if(u.runa_buf=="nin")bf_nin+=runa_buf2
				if(u.runa_buf=="gen")bf_gen+=runa_buf2
				if(u.runa_buf=="def")bf_def+=runa_buf2
				if(u.runa_buf=="esq")bf_esq+=runa_buf2
				if(u.runa_buf=="dex")bf_dex+=runa_buf2
				if(u.runa_buf=="cri")bf_cri+=runa_buf2
				if(u.runa_buf=="reg")bf_reg+=runa_buf2

			usr.s_vidamax+=bf_vida
			usr.s_chakramax+=bf_chakra

			usr.s_tai+=bf_tai
			usr.s_nin+=bf_nin
			usr.s_gen+=bf_gen
			usr.s_defesa+=bf_def
			usr.s_esquiva+=bf_esq
			usr.s_acerto+=bf_dex
			usr.s_critico+=bf_cri
			usr.s_regenerar+=bf_reg
		else
			estado="ComChar"
			usr.s_vidamax-=bf_vida
			usr.s_chakramax-=bf_chakra

			usr.s_tai-=bf_tai
			usr.s_nin-=bf_nin
			usr.s_gen-=bf_gen
			usr.s_defesa-=bf_def
			usr.s_esquiva-=bf_esq
			usr.s_acerto-=bf_dex
			usr.s_critico-=bf_cri
			usr.s_regenerar-=bf_reg

	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Máscara Anbu 3")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			var/obj/body/b=new(usr);b.icon='a4.dmi';b.name="Máscara Anbu 3";b.layer=51
			usr.vis_contents.Add(b)
			usr.char_.vis_contents.Add(b)
			no
			..()

obj/stu/stuff4/Armadura_Suiton
	name="Armadura Suiton"
	icon='STUFFS2.dmi'
	icon_state="a_suiton"
	qtd=1
	peso=45
	ativo=2
	inf={"Nome do item: Armadura Suiton\nPeso: 29\n\nSobre: null.\n\nEfeito: +300 crítico, +3% vida, 5% acerto"}

	DblClick()
		..()
		for(var/obj/stu/stuff4/d in usr.contents)
			if(estado=="ComChar"&&d.ativo==ativo&&d.estado=="Equipado")d.DblClick()

		if(estado=="NoBanco")
		else if(estado=="ComChar")
			estado="Equipado"

			bf_vida=rr(usr.s_vidamax2*0.03)
			bf_chakra=0
			bf_tai=0
			bf_nin=0
			bf_gen=0
			bf_def=0
			bf_esq=0
			bf_dex=0
			bf_cri=300
			bf_reg=0

			for(var/obj/u in contents)
				if(u.runa_buf=="vida")bf_vida+=runa_buf2
				if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
				if(u.runa_buf=="tai")bf_tai+=runa_buf2
				if(u.runa_buf=="nin")bf_nin+=runa_buf2
				if(u.runa_buf=="gen")bf_gen+=runa_buf2
				if(u.runa_buf=="def")bf_def+=runa_buf2
				if(u.runa_buf=="esq")bf_esq+=runa_buf2
				if(u.runa_buf=="dex")bf_dex+=runa_buf2
				if(u.runa_buf=="cri")bf_cri+=runa_buf2
				if(u.runa_buf=="reg")bf_reg+=runa_buf2

			usr.s_vidamax+=bf_vida
			usr.s_chakramax+=bf_chakra
			usr.s_taimax+=bf_tai
			usr.s_ninmax+=bf_nin
			usr.s_genmax+=bf_gen
			usr.s_defesamax+=bf_def
			usr.s_esquiva+=bf_esq
			usr.s_acerto+=bf_dex
			usr.s_criticomax+=bf_cri
		else
			estado="ComChar"
			usr.s_vidamax-=bf_vida
			usr.s_chakramax-=bf_chakra
			usr.s_taimax-=bf_tai
			usr.s_ninmax-=bf_nin
			usr.s_genmax-=bf_gen
			usr.s_defesamax-=bf_def
			usr.s_esquiva-=bf_esq
			usr.s_acerto-=bf_dex
			usr.s_criticomax-=bf_cri

	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Armadura Suiton")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			//var/obj/body/b=new(usr);b.icon='Armadura Suiton.dmi';b.name="Armadura Suiton";b.layer=51
			//usr.vis_contents.Add(b)
			//usr.char_.vis_contents.Add(b)
			no
			..()

obj/stu/stuff4/Camisa_Uchiha
	name="Camisa Uchiha"
	icon='STUFFS2.dmi'
	icon_state="c_uchiha"
	qtd=1
	peso=45
	ativo=2
	inf={"Nome do item: Camisa Uchiha\nPeso: 23\n\nSobre: null.\n\nEfeito: +300 crítico, +3% vida, 5% acerto"}

	DblClick()
		..()
		for(var/obj/stu/stuff4/d in usr.contents)
			if(estado=="ComChar"&&d.ativo==ativo&&d.estado=="Equipado")d.DblClick()

		if(estado=="NoBanco")
		else if(estado=="ComChar")
			estado="Equipado"

			bf_vida=rr(usr.s_vidamax2*0.03)
			bf_chakra=0
			bf_tai=0
			bf_nin=0
			bf_gen=0
			bf_def=0
			bf_esq=0
			bf_dex=0
			bf_cri=300
			bf_reg=0

			for(var/obj/u in contents)
				if(u.runa_buf=="vida")bf_vida+=runa_buf2
				if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
				if(u.runa_buf=="tai")bf_tai+=runa_buf2
				if(u.runa_buf=="nin")bf_nin+=runa_buf2
				if(u.runa_buf=="gen")bf_gen+=runa_buf2
				if(u.runa_buf=="def")bf_def+=runa_buf2
				if(u.runa_buf=="esq")bf_esq+=runa_buf2
				if(u.runa_buf=="dex")bf_dex+=runa_buf2
				if(u.runa_buf=="cri")bf_cri+=runa_buf2
				if(u.runa_buf=="reg")bf_reg+=runa_buf2

			usr.s_vidamax+=bf_vida
			usr.s_chakramax+=bf_chakra
			usr.s_taimax+=bf_tai
			usr.s_ninmax+=bf_nin
			usr.s_genmax+=bf_gen
			usr.s_defesamax+=bf_def
			usr.s_esquiva+=bf_esq
			usr.s_acerto+=bf_dex
			usr.s_criticomax+=bf_cri
		else
			estado="ComChar"
			usr.s_vidamax-=bf_vida
			usr.s_chakramax-=bf_chakra
			usr.s_taimax-=bf_tai
			usr.s_ninmax-=bf_nin
			usr.s_genmax-=bf_gen
			usr.s_defesamax-=bf_def
			usr.s_esquiva-=bf_esq
			usr.s_acerto-=bf_dex
			usr.s_criticomax-=bf_cri

	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Camisa Uchiha")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			//var/obj/body/b=new(usr);b.icon='camisa uchiha.dmi';b.name="Camisa Uchiha";b.layer=51
			//usr.vis_contents.Add(b)
			//usr.char_.vis_contents.Add(b)
			no
			..()

obj/stu/stuff4/Camisa_Uchiha_Premium
	name="Camisa Uchiha Premium"
	icon='STUFFS2.dmi'
	icon_state="c_uchiha_p"
	qtd=1
	peso=45
	ativo=2
	inf={"Nome do item: Camisa Uchiha Premium\nPeso: 23\n\nSobre: null.\n\nEfeito: +300 crítico, +3% vida, 5% acerto"}

	DblClick()
		..()
		for(var/obj/stu/stuff4/d in usr.contents)
			if(estado=="ComChar"&&d.ativo==ativo&&d.estado=="Equipado")d.DblClick()

		if(estado=="NoBanco")
		else if(estado=="ComChar")
			estado="Equipado"

			bf_vida=rr(usr.s_vidamax2*0.03)
			bf_chakra=0
			bf_tai=0
			bf_nin=0
			bf_gen=0
			bf_def=0
			bf_esq=0
			bf_dex=0
			bf_cri=300
			bf_reg=0

			for(var/obj/u in contents)
				if(u.runa_buf=="vida")bf_vida+=runa_buf2
				if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
				if(u.runa_buf=="tai")bf_tai+=runa_buf2
				if(u.runa_buf=="nin")bf_nin+=runa_buf2
				if(u.runa_buf=="gen")bf_gen+=runa_buf2
				if(u.runa_buf=="def")bf_def+=runa_buf2
				if(u.runa_buf=="esq")bf_esq+=runa_buf2
				if(u.runa_buf=="dex")bf_dex+=runa_buf2
				if(u.runa_buf=="cri")bf_cri+=runa_buf2
				if(u.runa_buf=="reg")bf_reg+=runa_buf2

			usr.s_vidamax+=bf_vida
			usr.s_chakramax+=bf_chakra
			usr.s_taimax+=bf_tai
			usr.s_ninmax+=bf_nin
			usr.s_genmax+=bf_gen
			usr.s_defesamax+=bf_def
			usr.s_esquiva+=bf_esq
			usr.s_acerto+=bf_dex
			usr.s_criticomax+=bf_cri
		else
			estado="ComChar"
			usr.s_vidamax-=bf_vida
			usr.s_chakramax-=bf_chakra
			usr.s_taimax-=bf_tai
			usr.s_ninmax-=bf_nin
			usr.s_genmax-=bf_gen
			usr.s_defesamax-=bf_def
			usr.s_esquiva-=bf_esq
			usr.s_acerto-=bf_dex
			usr.s_criticomax-=bf_cri

	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Camisa Uchiha Premium")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			//var/obj/body/b=new(usr);b.icon='camisa uchiha premium.dmi';b.name="Camisa Uchiha Premium";b.layer=51
			//usr.vis_contents.Add(b)
			//usr.char_.vis_contents.Add(b)
			no
			..()

obj/stu/stuff4/Morango
	name="Morango"
	icon='STUFFS2.dmi'
	icon_state="Morango"
	qtd=20;just_one=0
	peso=1
	ativo=3
	inf={"<b>Nome do item:</b> Morango\n\n<b>Peso:</b> 1\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 5.\n<b>
Efeito:</b> +1% chakra, +10% reg vida, +10% reg chakra"}
	DblClick()
		..()
		if(usr.s_level>4)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==3&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=0
				bf_chakra=rr(usr.s_chakramax*0.01)
				bf_tai=0
				bf_nin=0
				bf_gen=0
				bf_def=0
				bf_esq=0
				bf_dex=0
				bf_cri=0
				bf_reg1=rr(usr.s_regvida*0.1)
				bf_reg2=rr(usr.s_regchakra*0.1)
				bf_reg3=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra

				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
				usr.s_regenerar+=bf_reg
				usr.s_regvida+=bf_reg1
				usr.s_regchakra+=bf_reg2
				usr.s_regener+=bf_reg3
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra

				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri
				usr.s_regenerar-=bf_reg
				usr.s_regvida-=bf_reg1
				usr.s_regchakra-=bf_reg2
				usr.s_regener-=bf_reg3

obj/stu/stuff4/Carne
	name="Carne"
	icon='STUFFS2.dmi'
	icon_state="Carne"
	qtd=20;just_one=0
	peso=2
	ativo=3
	inf={"<b>Nome do item:</b> Carne\n\n<b>Peso:</b> 2\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 5.\n<b>
Efeito:</b> +1% vida, +10% reg vida"}
	DblClick()
		..()
		if(usr.s_level>4)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==3&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=rr(usr.s_vidamax*0.01)
				bf_chakra=0
				bf_tai=0
				bf_nin=0
				bf_gen=0
				bf_def=0
				bf_esq=0
				bf_dex=0
				bf_cri=0
				bf_reg1=rr(usr.s_regvida*0.1)
				bf_reg2=0
				bf_reg3=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra

				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
				usr.s_regenerar+=bf_reg
				usr.s_regvida+=bf_reg1
				usr.s_regchakra+=bf_reg2
				usr.s_regener+=bf_reg3
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra

				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri
				usr.s_regenerar-=bf_reg
				usr.s_regvida-=bf_reg1
				usr.s_regchakra-=bf_reg2
				usr.s_regener-=bf_reg3

obj/stu/stuff4/Cigarro_Asuma
	name="Cigarro Asuma"
	icon='STUFFS2.dmi'
	icon_state="Cigarro Asuma"
	qtd=1
	peso=5
	ativo=4
	inf={"<b>Nome do item:</b> Cigarro Asuma\n\n<b>Peso:</b> 5\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 10.\n<b>
Efeito:</b> +480 vida, +95 taijutsu, +95 ninjutsu, +40 genjutsu, +95 defesa"}
	DblClick()
		..()
		if(usr.s_level>9)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==4&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=480
				bf_chakra=0
				bf_tai=95
				bf_nin=95
				bf_gen=40
				bf_def=95
				bf_esq=0
				bf_dex=0
				bf_cri=0
				bf_reg=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra

				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
				usr.s_regenerar+=bf_reg
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra

				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri
				usr.s_regenerar-=bf_reg
	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Cigarro do Asuma")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			//var/obj/body/b=new(usr);b.icon='cigarro asuma.dmi';b.name="Cigarro do Asuma";b.layer=52
			//usr.vis_contents.Add(b)
			//usr.char_.vis_contents.Add(b)
			no
			..()

obj/stu/stuff4/Gaara_Shippuden
	name="Gaara Shipp Suit"
	icon='STUFFS2.dmi'
	icon_state="Gaara Shipp Suit"
	qtd=1
	peso=100
	ativo=2
	inf={"<b>Nome do item:</b> Gaara Shipp Suit\n\n<b>Peso:</b> 100\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 50.\n\n<b>Efeito:</b> +1000 vida, +1000 ninjutsu, defesa, +10 dextreza"}

	DblClick()
		..()
		if(usr.s_level>49)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==2&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=1000
				bf_chakra=0
				bf_tai=0
				bf_nin=1000
				bf_gen=0
				bf_def=1000
				bf_esq=0
				bf_dex=10
				bf_cri=0
				bf_reg=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra

				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
				usr.s_regenerar+=bf_reg
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra

				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri
				usr.s_regenerar-=bf_reg
	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Gaara Shippuden")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			//var/obj/body/b=new(usr);b.icon='Gaara Shippuden.dmi';b.name="Gaara Shippuden";b.layer=51
			//usr.vis_contents.Add(b)
			//usr.char_.vis_contents.Add(b)
			no
			..()

obj/stu/stuff4/Jaqueta_do_Obito
	name="Jaqueta do Obito"
	icon='STUFFS2.dmi'
	icon_state="j_obito"
	qtd=1
	peso=45
	ativo=2
	inf={"Nome do item: Jaqueta do Obito\nPeso: 44\n\nSobre: null.\n\nEfeito: +300 crítico, +3% vida, 5% acerto"}

	DblClick()
		..()
		for(var/obj/stu/stuff4/d in usr.contents)
			if(estado=="ComChar"&&d.ativo==ativo&&d.estado=="Equipado")d.DblClick()

		if(estado=="NoBanco")
		else if(estado=="ComChar")
			estado="Equipado"

			bf_vida=rr(usr.s_vidamax2*0.03)
			bf_chakra=0
			bf_tai=0
			bf_nin=0
			bf_gen=0
			bf_def=0
			bf_esq=0
			bf_dex=0
			bf_cri=300
			bf_reg=0

			for(var/obj/u in contents)
				if(u.runa_buf=="vida")bf_vida+=runa_buf2
				if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
				if(u.runa_buf=="tai")bf_tai+=runa_buf2
				if(u.runa_buf=="nin")bf_nin+=runa_buf2
				if(u.runa_buf=="gen")bf_gen+=runa_buf2
				if(u.runa_buf=="def")bf_def+=runa_buf2
				if(u.runa_buf=="esq")bf_esq+=runa_buf2
				if(u.runa_buf=="dex")bf_dex+=runa_buf2
				if(u.runa_buf=="cri")bf_cri+=runa_buf2
				if(u.runa_buf=="reg")bf_reg+=runa_buf2

			usr.s_vidamax+=bf_vida
			usr.s_chakramax+=bf_chakra
			usr.s_taimax+=bf_tai
			usr.s_ninmax+=bf_nin
			usr.s_genmax+=bf_gen
			usr.s_defesamax+=bf_def
			usr.s_esquiva+=bf_esq
			usr.s_acerto+=bf_dex
			usr.s_criticomax+=bf_cri
		else
			estado="ComChar"
			usr.s_vidamax-=bf_vida
			usr.s_chakramax-=bf_chakra
			usr.s_taimax-=bf_tai
			usr.s_ninmax-=bf_nin
			usr.s_genmax-=bf_gen
			usr.s_defesamax-=bf_def
			usr.s_esquiva-=bf_esq
			usr.s_acerto-=bf_dex
			usr.s_criticomax-=bf_cri

	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Jaqueta do Obito")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			//var/obj/body/b=new(usr);b.icon='jaqueta obito.dmi';b.name="Jaqueta do Obito";b.layer=51
			//usr.vis_contents.Add(b)
			//usr.char_.vis_contents.Add(b)
			no
			..()

obj/stu/stuff4/Jiraya_Suit
	name="Jiraya Suit"
	icon='STUFFS2.dmi'
	icon_state="Jiraya Suit"
	qtd=1
	peso=50
	ativo=2
	inf={"<b>Nome do item:</b> Jiraya Suit\n\n<b>Peso:</b> 50\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 30.\n\n<b>Efeito:</b> +350 taijutsu, +10 esquiva"}

	DblClick()
		..()
		if(usr.s_level>29)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==2&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=0
				bf_chakra=0
				bf_tai=350
				bf_nin=0
				bf_gen=0
				bf_def=0
				bf_esq=10
				bf_dex=0
				bf_cri=0
				bf_reg=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra

				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
				usr.s_regenerar+=bf_reg
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra

				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri
				usr.s_regenerar-=bf_reg
	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Jiraya Suit")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			//var/obj/body/b=new(usr);b.icon='jiraya suit.dmi';b.name="Jiraya Suit";b.layer=51
			//usr.vis_contents.Add(b)
			//usr.char_.vis_contents.Add(b)
			no
			..()


obj/store/Roupa_modo_sennin
	name="Roupa modo sennin"
	icon_state="rmsennin"
	maptext="Roupa modo sennin <font color=yellow>gold: 4"
	qtd=1
	inf={"Nome do item: Roupa modo sennin\nPeso: 17\n\nSobre: null.\n\nEfeito: +20% All stats, +0.3% crítico, 0% regeneração"}
	Click()
		for(var/obj/o in usr.client.screen)o.overlays-='Select.dmi'
		overlays+='Select.dmi'
		winset(usr,"labelG8182","text='[inf]'")
		..()

obj/stu/stuff4/Roupa_modo_sennin
	name="Modo sennin Suit"
	icon='STUFFS2.dmi'
	icon_state="rmsennin"
	qtd=1
	peso=80
	ativo=2
	inf={"<b>Nome do item:</b> Modo sennin Suit\n\n<b>Peso:</b> 80\n\n<b>Sobre:</b> text.\n\n<b>Requerimentos:</b> Lv 50.\n\n<b>Efeito:</b> +3000 vida, +1000 taijutsu, ninjutsu, +10 dextreza"}

	DblClick()
		..()
		if(usr.s_level>49)
			for(var/obj/stu/stuff4/d in usr.contents)
				if(estado=="ComChar"&&d.ativo==2&&d.estado=="Equipado")d.DblClick()

			if(estado=="NoBanco")
			else if(estado=="ComChar")
				estado="Equipado"

				bf_vida=3000
				bf_chakra=0
				bf_tai=1000
				bf_nin=1000
				bf_gen=0
				bf_def=0
				bf_esq=0
				bf_dex=10
				bf_cri=0
				bf_reg=0

				for(var/obj/u in contents)
					if(u.runa_buf=="vida")bf_vida+=runa_buf2
					if(u.runa_buf=="chakra")bf_chakra+=runa_buf2
					if(u.runa_buf=="tai")bf_tai+=runa_buf2
					if(u.runa_buf=="nin")bf_nin+=runa_buf2
					if(u.runa_buf=="gen")bf_gen+=runa_buf2
					if(u.runa_buf=="def")bf_def+=runa_buf2
					if(u.runa_buf=="esq")bf_esq+=runa_buf2
					if(u.runa_buf=="dex")bf_dex+=runa_buf2
					if(u.runa_buf=="cri")bf_cri+=runa_buf2
					if(u.runa_buf=="reg")bf_reg+=runa_buf2

				usr.s_vidamax+=bf_vida
				usr.s_chakramax+=bf_chakra

				usr.s_tai+=bf_tai
				usr.s_nin+=bf_nin
				usr.s_gen+=bf_gen
				usr.s_defesa+=bf_def
				usr.s_esquiva+=bf_esq
				usr.s_acerto+=bf_dex
				usr.s_critico+=bf_cri
				usr.s_regenerar+=bf_reg
			else
				estado="ComChar"
				usr.s_vidamax-=bf_vida
				usr.s_chakramax-=bf_chakra

				usr.s_tai-=bf_tai
				usr.s_nin-=bf_nin
				usr.s_gen-=bf_gen
				usr.s_defesa-=bf_def
				usr.s_esquiva-=bf_esq
				usr.s_acerto-=bf_dex
				usr.s_critico-=bf_cri
				usr.s_regenerar-=bf_reg
	MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
		var/g=0
		for(var/obj/d in usr.char_.vis_contents)if(d==over_object){g=1;break}
		if(over_object==usr.char_||g==1)
			for(var/obj/u in usr.vis_contents)
				if(u.name=="Roupa modo sennin")
					usr.vis_contents.Remove(u)
					usr.char_.vis_contents.Remove(u)
					goto no
			var/obj/body/b=new(usr);b.icon='a4.dmi';b.name="Roupa modo sennin";b.layer=51
			usr.vis_contents.Add(b)
			usr.char_.vis_contents.Add(b)
			no
			..()
