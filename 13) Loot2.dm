obj/stu/stuff1/ouro
	name="Ouro"
	icon_state="Ouro"
	qtd=13
	estado="NoBau"
	inf="Ouro: Cada um x equivale a 1 ouro, peso:1"

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/ouro2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/ouro2

obj/stu/stuff1/metal
	name="Pedaço de metal"
	icon_state="metal"
	qtd=1
	estado="NoBau"
	inf="Pedaço de mental: Valor:5 Peso:6"

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/metal2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/metal2

obj/stu/stuff1/camisa
	name="Camisa"
	icon_state="camisa"
	qtd=1
	estado="NoBau"
	inf="Camisa: Valor:3 Peso:1"

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/camisa2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/camisa2

obj/stu/stuff1/relogio
	name="Relogio"
	icon_state="relogio"
	qtd=1
	estado="NoBau"
	inf="Relogio: Valor:5 Peso:1"

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/relogio2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/relogio2

obj/stu/stuff1/vareta
	name="Vareta"
	icon_state="vareta"
	qtd=1
	estado="NoBau"
	inf="Vareta: Valor:2 Peso:1"

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/vareta2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/vareta2

obj/stu/stuff1/grilhao
	name="Grilhão"
	icon_state="GRILHÃO"
	qtd=1
	estado="NoBau"
	inf="Grilhão: Valor:3 Peso:10"

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/grilhao2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/grilhao2

obj/stu/stuff1/terno
	name="Terno"
	icon_state="terno"
	qtd=1
	estado="NoBau"
	inf="Terno: Valor:4 Peso:2"

	proc/startgo()
		if(src.contents.len==0)

			clone=new/obj/stu/stuff11/terno2
			src.contents+=clone
		sleep(1)
		if(clone)
			clone.maptext=maptext
			var/mob/J=loc
			if(J&&J.client)J.client.screen+=clone

	New()
		spawn(1)startgo()
		..()

obj/stu/stuff11/terno2








