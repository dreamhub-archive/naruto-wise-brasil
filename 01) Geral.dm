// <span style='font-family:calibri;font-size:8pt;color:#FFFFFF'>

// s_expmax == 1 ( npc )

// layer player (corpo) = 40

// layer cabelo = 43

// layer blusa = 44

// layer arvore = 80

// layer construção = 23

// layer construção = 95

// layer menus topo direita 301
#define rr round
#define rr1 for(var/mob/player/M)if(get_dist(M,A)<28)M.XAT.maptext+=
//
//stuff4layer=7
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
obj/var/Qnt=1
obj/var/Slot=100
obj/var/tmp/paginab=1
mob/var/obj/DeSC=new
obj
	var/meucd=20
	var/icon/guard
	var/obj/clone
	var/objdmg=-5
	var/mob/owner
client/var/sc_size_x=3
client/var/sc_size_y=3
mob/var/mob/owner
obj/var/estado="ComChar"
obj/var/ativo=0
obj/var/name2="W"
obj/var/name3="R"
mob/var/npc="Npc"
obj/var/walkw=1
obj/var/walkt=1
mob
	var/walkw=0
	var/walkt=1
	var/list/Atalhos=new()
	var/obj/XAT
client/proc/Zoom()
	var/tanxtan=winget(src,"mapBC","size")
	var/posdox=text2num(findtext("[tanxtan]","x"))
	var/pos=text2num(copytext("[tanxtan]",posdox+1))
	var/numdozoom=text2num(winget(src,"mapBC","zoom"))
	winset(src,"mapBC","zoom='[numdozoom*pos/768]'")
client/proc/Full()
	Zoom()
	var/tanxtan=winget(src,"mapBC","size")
	var/posdox=text2num(findtext("[tanxtan]","x"))
	var/pre=text2num(copytext("[tanxtan]",1,posdox))
	var/pos=text2num(copytext("[tanxtan]",posdox+1))
	var/numdozoom=text2num(winget(src,"mapBC","zoom"))
	var/altura32=(((pos/numdozoom)/32)+1)
	var/largura32=rr(((pre/numdozoom)/32)+1)
	view="[largura32]x[altura32]"
	sc_size_x=pre
	sc_size_y=pos