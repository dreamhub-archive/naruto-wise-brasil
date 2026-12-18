mob/var/obj/healthbar
mob/proc/ver_vida_Lop()
	set waitfor=0
	while(healthbar)
		var/p=s_vidamax?rr(min(max(s_vida/s_vidamax,0),2)*100,2):0
		healthbar.icon_state="[p]"
		sleep(1)

mob/proc/ver_vida()
	healthbar=new/obj{icon='Bar1.dmi';pixel_x=6;pixel_y=-5}()
	vis_contents+=healthbar
	ver_vida_Lop()