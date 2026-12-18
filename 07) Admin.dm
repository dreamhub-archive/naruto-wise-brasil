mob/verb
	Hit_Fatal(var/mob/O as mob in world)
		set category="Adm"
		O.s_vida=1
	Curar_hp(var/mob/O as mob in world)
		set category="Adm"
		O.s_vida=O.s_vidamax
	ClearHub()
		set category="Adm"
		var/list/a=new/list
		a+=params2list(world.GetScores())
		for(var/k in a)world.SetScores(k,"")
	Atom()
		var/novoTipo=input("Digite o type de atom a ser criado:","Atom")as text
		novoTipo=text2path(novoTipo)
		new novoTipo(src.loc)
	Summon(mob/M as mob in world)
		set category="Adm"
		M.loc=usr.loc
	Teleport(mob/M as mob in world)
		set category="Adm"
		usr.loc=M.loc
	Speed_up(mob/M as mob in world)
		set category="Adm"
		M.gs-=0.2
	Speed_dn(mob/M as mob in world)
		set category="Adm"
		M.gs+=0.2
	Coords(varX as num,varY as num,varZ as num)
		set category="Adm"
		if(varX>world.maxx)src.x=world.maxx
		if(varX<1)src.x=1
		if(varY>world.maxy)src.y=world.maxy
		if(varY<1)src.y=1
		if(varZ>world.maxz)src.z=world.maxz
		if(varZ<1)src.z=1
		src.loc=locate(varX,varY,varZ)
	Coords2()
		set name="Criação"
		set category="Adm"
		var/varItem
		var/varType=input("O que você deseja criar?","Create")in list("Object","Mob","Turf","Cancel")
		if(varType=="Cancel")return
		if(varType=="Object")varItem=input("O que você quer fazer?","Create obj")in typesof(/obj)+list("Cancel")
		if(varType=="Mob")varItem=input("O que você quer fazer?","Create mob")in typesof(/mob)+list("Cancel")
		if(varType=="Turf")varItem=input("O que você quer fazer?","Create turf")in typesof(/turf)+list("Cancel")
		if(varItem=="Cancel")return
		new varItem(locate(src.x,src.y,src.z))
	Coords3(var/O as mob in world)
		set name="Edit mob"
		set category="Adm"
		var/variable=input("Qual Variavel gostaria de mudar?","Var")in O:vars+list("Cancel")
		if(variable=="Cancel")return
		var/default
		var/typeof=O:vars[variable]
		if(isnull(typeof))default="Text"
		else if(isnum(typeof))
			default="Num"
			dir=1
		else if(istext(typeof))default="Text"
		else if(isloc(typeof))default="Reference"
		else if(isicon(typeof))
			typeof="\icon[typeof]"
			default="Icon"
		else if(istype(typeof,/atom)|| istype(typeof,/datum))default="Type"
		else if(istype(typeof,/list))default="List"
		else if(istype(typeof,/client))default="Cancel"
		else default="File"
		var/class=input("Qual tipo de variable?","Variable Type",default)in list("Text","Num","Type","Reference","Icon","File","Restore to default","List","Null","Cancel")
		switch(class)
			if("Cancel")return
			if("Restore to default")O:vars[variable]=initial(O:vars[variable])
			if("Text")O:vars[variable]=input("Enter new text:","Text",O:vars[variable])as text
			if("Num")O:vars[variable]=input("Enter new number:","Num",O:vars[variable])as num
			if("Type")O:vars[variable]=input("Enter type:","Type",O:vars[variable])in typesof(/obj,/mob,/area,/turf)
			if("Reference")O:vars[variable]=input("Select reference:","Reference",O:vars[variable])as mob|obj|turf|area in world
			if("File")O:vars[variable]=input("Pick file:","File",O:vars[variable])as file
			if("Icon")O:vars[variable]=input("Pick icon:","Icon",O:vars[variable])as icon
			if("List")input("This is what's in [variable]")in O:vars[variable]+list("Close")
			if("Null")
				if(alert("Are you sure you want to clear this variable?","Null","Yes","No")=="Yes")
					O:vars[variable]=null
	Coords4(var/O as obj in world)
		set name="Edit obj"
		set category="Adm"
		var/variable=input("Qual Variavel gostaria de mudar?","Var")in O:vars+list("Cancel")
		if(variable=="Cancel")return
		var/default
		var/typeof=O:vars[variable]
		if(isnull(typeof))default="Text"
		else if(isnum(typeof))
			default="Num"
			dir=1
		else if(istext(typeof))default="Text"
		else if(isloc(typeof))default="Reference"
		else if(isicon(typeof))
			typeof="\icon[typeof]"
			default="Icon"
		else if(istype(typeof,/atom)||istype(typeof,/datum))default="Type"
		else if(istype(typeof,/list))default="List"
		else if(istype(typeof,/client))default="Cancel"
		else default="File"
		var/class=input("Qual tipo de variable?","Variable Type",default)in list("Text","Num","Type","Reference","Icon","File","Restore to default","List","Null","Cancel")
		switch(class)
			if("Cancel")return
			if("Restore to default")O:vars[variable]=initial(O:vars[variable])
			if("Text")O:vars[variable]=input("Enter new text:","Text",O:vars[variable])as text
			if("Num")O:vars[variable]=input("Enter new number:","Num",O:vars[variable])as num
			if("Type")O:vars[variable]=input("Enter type:","Type",O:vars[variable])in typesof(/obj,/mob,/area,/turf)
			if("Reference")O:vars[variable]=input("Select reference:","Reference",O:vars[variable])as mob|obj|turf|area in world
			if("File")O:vars[variable]=input("Pick file:","File",O:vars[variable])as file
			if("Icon")O:vars[variable]=input("Pick icon:","Icon",O:vars[variable])as icon
			if("List")input("This is what's in [variable]")in O:vars[variable]+list("Close")
			if("Null")if(alert("Are you sure you want to clear this variable?","Null","Yes","No")=="Yes")
				O:vars[variable]=null
	Fly()
		set category="Adm"
		if(usr.density==0 || usr.density==null)
			usr.density=1
			usr<<"<b><font color=#FF9900>You land on the grr."
		else
			usr.density=null
			usr<<"<b><font color=#FF9900>You begin to fly!"
	Create()
		set category="Adm"
		var/O=input("What would you like to you create?","Create") as null|anything in typesof(/mob,/obj,/turf)
		if(O==null)
			return..()
		else
			chooseamount:
			var/X=input("How many [O] would you like to create?","Create") as num
			if(X<=20)
				usr<<"<b><font color=#FF9900>You create [X] x [O]."
				for(X, X>0, X--)
					new O(usr.loc)
			else
				alert("You can only make up to 20 of a single item at a time.","Game Message")
				goto chooseamount
	Delete(O as obj in view())
		set category="Adm"
		if(O==null)
			return..()
		else
			usr<<"<b><font color=#FF9900>You delete this [O]."
			del(O)