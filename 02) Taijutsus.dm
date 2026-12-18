mob/verb/Golpe()
	for(var/mob/A in get_step(src,dir))
		var/pow=0
		var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
		var/miss=0
		if(prob(s_acerto/A.s_esquiva*100))pow=((s_tai+talento)*1.07)-(A.s_defesa)
		else miss=1
		var/kkkk=rand(1,1000)
		if(kkkk<s_critico)
			miss=0
			pow=(s_tai+talento)*1.07
			style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
		if(pow<0)pow=0
		pow=rr(pow)
		if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
		var/obj/dmg/D=new(A.loc)
		D.maptext= style + "<center>[pow]"
		if(miss)D.maptext= style + "<center>Miss"
		D.sshow()
		A.s_vida-=pow
		if(A.s_vida<1)
			A.s_vida=0
			Morte(src,A)

mob/verb/Chute()
	for(var/mob/A in get_step(src,dir))
		var/pow=0
		var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
		var/miss=0
		if(prob(s_acerto/A.s_esquiva*100))pow=((s_tai+talento)*1.08)-(A.s_defesa)
		else miss=1
		var/kkkk=rand(1,1000)
		if(kkkk<s_critico)
			miss=0
			pow=(s_tai+talento)*1.08
			style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
		if(pow<0)pow=0
		pow=rr(pow)
		if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
		var/obj/dmg/D=new(A.loc)
		D.maptext= style + "<center>[pow]"
		if(miss)D.maptext= style + "<center>Miss"
		D.sshow()
		A.s_vida-=pow
		if(A.s_vida<1)
			A.s_vida=0
			Morte(src,A)

mob/verb/Cabecada()
	for(var/mob/A in get_step(src,dir))
		var/pow=0
		var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
		var/miss=0
		if(prob(s_acerto/A.s_esquiva*100))pow=((s_tai+talento)*1.08)-(A.s_defesa)
		else miss=1
		var/kkkk=rand(1,1000)
		if(kkkk<s_critico)
			miss=0
			pow=(s_tai+talento)*1.08
			style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
		if(pow<0)pow=0
		pow=rr(pow)
		if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
		var/obj/dmg/D=new(A.loc)
		D.maptext= style + "<center>[pow]"
		if(miss)D.maptext= style + "<center>Miss"
		D.sshow()
		A.s_vida-=pow
		if(A.s_vida<1)
			A.s_vida=0
			Morte(src,A)

mob/verb/Sennem_Goroshi()
	for(var/mob/A in get_step(src,dir))
		if(A.dir==dir)
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			var/miss=0
			if(prob(s_acerto/A.s_esquiva*100))pow=s_dano*3-A.s_defesa
			else miss=1
			if(prob(rr((s_critico/1000)*100)))
				miss=0
				pow=s_dano
				style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
			if(pow<0)pow=0
			pow=rr(pow)
			if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(src,A)

mob/verb/Assassinato_Silencioso()

mob/verb/Corte_VoadorC()