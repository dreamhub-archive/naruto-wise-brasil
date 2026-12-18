turf/var/agua=0

obj/vacuo_de_agua
	icon='vacuo de agua.dmi'
	New()
		spawn()
			flick("s",src)
			sleep(5)
			del(src)
		..()

turf
	Cross(A)
		if(isobj(A))
			var/obj/B=A
			if(src.agua==2)
				if(B.walkw)return 1
				else return 0
			if(src.density)return 0
			return 1

		if(ismob(A))
			var/mob/B=A
			if(src.agua>0)
				new/obj/vacuo_de_agua/(B.loc)
				if(src.agua==1)
					if(!B.walkw)return 0
					if(B.walkw)
						if(B.name=="Abelha")return 1
						if(src.density==0)return 1
				if(src.agua==2)return 0

			if(!B.walkt)return 0
			if(B.walkt)if(src.density==0)return 1
		if(src.density==0)return 1
		..()