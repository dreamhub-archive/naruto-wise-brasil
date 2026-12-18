mob/var/tmp/xat="Global"

mob/player/verb/falando2(u as text)
	if(u=="gm")
		if(winget(src,"Default.inf","is-visible")=="true")
			winset(src,"Default.inf","is-visible=false")
		else
			winset(src,"Default.inf","is-visible=true")
		return
	var/f="#000000"
	if(s_vila=="Folha")f="#00FF7F"
	if(s_vila=="Areia")f="#00FF7F"
	if(s_vila=="Pedra")f="#D2691E"
	if(xat=="Local")
		for(var/mob/player/M in view(4,usr))
			M.XAT.maptext+="Local - <font color=[f]>[name]</font>: [html_encode(u)]\n"
	else
		for(var/mob/player/M in world)
			M.XAT.maptext+="Global - <font color=[f]>[name]</font>: [html_encode(u)]\n"

mob/player/verb/falando3(u as text,a as text)
	var/f="#000000"
	if(s_vila=="Folha")f="#00FF7F"
	if(s_vila=="Areia")f="#00FF7F"
	if(s_vila=="Pedra")f="#D2691E"
	for(var/mob/player/M in world)
		if(M.name==a)M.XAT.maptext+="Global - <font color=[f]>[name]</font>: [html_encode(u)]\n"

mob/player/verb/SENDTXT()
	var/t="text"
	t=winget(src,"XTEXT.input4","text")
	winset(src,"XTEXT.input4","text=''")
	falando2(t)

mob/player/verb/pvSENDTXT()
	var/t=winget(src,"XTEXT.input6","text")
	var/c=winget(src,"XTEXT.input5","text")
	falando2(c,t)