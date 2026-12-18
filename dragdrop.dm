
obj/MouseDrop(over_object,src_location,over_location,src_control,over_control,params)
	var/plist[] = params2list(params)
	usr.char_display.screen_loc = plist["screen-loc"]
	..()

obj/MouseDrag(over_object,src_location,over_location,src_control,over_control,params)
	var/plist[] = params2list(params)
	usr.char_display.screen_loc = plist["screen-loc"]
	..()


mob/Login()
	loc=locate(1,1,1)
	..()


mob/var
	s_level=1

	s_expmax=100
	s_exp=2


	s_vidamax2=600
	s_vidamax=600
	s_vida=100

	s_tai=200
	s_taimax=200

	s_nin=200
	s_ninmax=200

	s_gen=200
	s_genmax=200

	s_defesamax=200
	s_defesa=200

	s_esquivamax=400
	s_esquiva=400

	s_acertomax=360
	s_acerto=360