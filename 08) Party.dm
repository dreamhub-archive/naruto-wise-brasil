mob/var/partyy="sem party"
var/list/All_Party
Party
	var/Nome
	var/list/Membros

mob/verb/Abrir_Janela_Party()
	winset(src,"Party","is-visible=true")

mob/verb/CriarParty()
	for(var/Party/PA in All_Party)
		if(key in PA.Membros)
			alert("Vc já está em uma")
			return
	var/Party/P=new
	P.Nome=input("Qual o nome") as text
	P.Membros=new
	P.Membros.Add(usr.key)
	if(!All_Party)All_Party=new
	All_Party.Add(P)
	var/savefile/F=new("Save/Party")
	F["All_Party"]<<All_Party
	Write(F)

mob/verb/SairParty()
	for(var/Party/PA in All_Party)
		if(key==PA.Membros[1])
			All_Party.Remove(PA)
			winset(src,"Party.label3","text=");winset(src,"Party.label9","text=")
			del(PA)
			var/savefile/F=new("Save/Party")
			F["All_Party"]<<All_Party
			Write(F)
			break

mob/verb/ConvidarParty(mob/M as mob in world)
	var/convite=input(M,"Você aceita se juntar ao grupo de [usr]?") in list("Sim","Não")
	if(convite=="Sim")
		for(var/Party/PA in All_Party)
			if(M.key in PA.Membros)
				alert(M,"Vc já está em uma")
				alert(usr,"[M] já está em uma")
				return
		for(var/Party/PA in All_Party)
			if(key in PA.Membros)
				PA.Membros+=M.key
				var/savefile/F=new("Save/Party")
				F["All_Party"]<<All_Party
				Write(F)
				return
	alert(M,"Vc não está em um grupo")
