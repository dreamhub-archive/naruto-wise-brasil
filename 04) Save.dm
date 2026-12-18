mob/var/sav_x=1
mob/var/sav_y=1
mob/var/sav_z=1

mob/proc/Save_file()
	if(z==12)return
	sav_x=x
	sav_y=y
	sav_z=z
	var/savefile/F=new("Save/[ckey].sav")
	Write(F)

mob/proc/LoadFile()
	var/savefile/F=new("Save/[ckey].sav")
	Read(F)

proc/Salvar()for(var/mob/player/M in world)M.Save_file()