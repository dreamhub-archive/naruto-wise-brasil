obj/Totens
	icon='etc32.dmi';icon_state="totem"
	New()
		icon=""
		..()
obj/Totens/TSasuke
obj/Totens/TNaruto
obj/Totens/TEspantalho
obj/Totens/TSamurai
obj/Totens/THotarubi
obj/Totens/TBaki
obj/Totens/TSasori
obj/Totens/TKhan
obj/Totens/TMizuki
obj/Totens/TIruka
obj/Totens/THayate
obj/Totens/TTenten
obj/Totens/TKiba
obj/Totens/TTemari
obj/Totens/TAbelha
mob/var/Toten

obj/LLOSE
	New()
		spawn(38)del(src)
		spawn(5.2)
			icon='LLOSE.dmi'
			while(1)
				pixel_y++
				sleep(0.2)
		..()

proc/LIFE(mob/B)
	if(ismob(B))
		switch(B.s_vila)
			if("Folha")B.loc=locate("a101")
			if("Areia")B.loc=locate("a102")
			if("Chuva")B.loc=locate("a103")
			if("Pedra")B.loc=locate("a104")

mob/var/money=0
proc/Morte(mob/A,mob/B)
	if(A&&B)
		if(B.s_expmax==1)return
		if(B.s_vida==0)
			for(var/mob/player/M in world)if(get_dist(M,A)<28)
				M.XAT.maptext+="<font color=#FF4500>> [A] matou [B]</font>\n"
			if(B.client)
				if(B.z==3)
					if(B.y>200) B.loc=locate(57,326,3)
					else B.loc=locate(58,44,3)
				else
					B.loc=locate("ceu[rand(1,3)]")
				B.s_vida=rr(B.s_vidamax/2)
			else
				A.money=0
				if(istype(B,/mob/monstros/))
					B.s_vida=B.s_vidamax

					if(B.name=="Temari")
						var/list/Ress=list()
						for(var/obj/Totens/TTemari/O)Ress+=O
						var/obj/U=pick(Ress);B.loc=U.loc
						A.s_exp+=B.s_exp
						A.money=4
						//ITEM
						var/obj/stu/stuff4/Carne/E9=new()
						E9.estado="NoBau"
						E9.qtd=5
						for(var/obj/stu/stuff4/Carne/PO in A.contents)
							if(PO.estado=="NoBau")
								if(PO.name=="Carne")
									PO.qtd+=5
									goto have
						A.contents+=E9
						A.Bau.vis_contents+=E9
						goto jumpT
						have
						del(E9)
						jumpT
						rr1"<font color=#FF4500>Recompensa de abate: <font color=yellow>5</font> Carne</font>\n"
						A.ouro_bau.qtd+=3
						rr1"<font color=#FF4500>Recompensa de abate: <font color=yellow>[A.money]</font> Yens</font>\n"
					if(B.name=="Kiba")
						var/list/Ress=list()
						for(var/obj/Totens/TKiba/O)Ress+=O
						var/obj/U=pick(Ress);B.loc=U.loc
						A.s_exp+=B.s_exp
						A.money=4
					if(B.name=="Sasuke")
						var/list/Ress=list()
						for(var/obj/Totens/TSasuke/O)Ress+=O
						var/obj/U=pick(Ress);B.loc=U.loc
						A.ouro_bau.qtd+=3
						rr1"<font color=#FF4500>Recompensa de abate: <font color=yellow>[A.money]</font> Yens</font>\n"
						A.s_exp+=B.s_exp
						new/obj/LLOSE/(B.loc)

					if(B.name=="Mizuki")
						if(A.s_rank=="Estudante")
							A.s_rank="Genin"
							for(var/mob/player/M)if(M.XAT)M.XAT.maptext+="{npc} Iruka: [A.name] se qualificou Genin da [A.s_vila]\n"
							A.loc=locate("ceu[rand(1,3)]")
							A.s_exp+=B.s_exp
							A.money=4
					if(B.name=="Espantalho")
						var/list/Ress=list()
						for(var/obj/Totens/TEspantalho/O)Ress+=O
						var/obj/U=pick(Ress);B.loc=U.loc
						A.s_exp+=900
						A.money=3
				else
					if(istype(B,/mob/Clones/))
						new/obj/boom(B.loc)
						del(B)
