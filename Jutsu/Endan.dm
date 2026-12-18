obj/Ninjutsu/Endan
	icon='Skillcard.dmi'
	icon_state="Endan"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<70)
					return
				if(prob(10/skill/skill/skill))
					usr<<output("Your understanding of Katon:Endan no Jutsu has increased.","ICout")
					skill+=0.5
					Update()
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=(70/skill)
				var/obj/Endanabil/Z = new
				Z.damage = rand(100,175)/5+skill
				Z.loc=usr.loc
				Z.dir = usr.dir
				walk(Z,usr.dir)
				viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Katon:Endan no Jutsu!","ICout")
				usr.Jutsu_Gain()
				spawn(45)
					usr.firing=0
					src.Active=0
				sleep(150)

obj/Endan
	Burn
		icon = 'Katon.dmi'
		icon_state="Burn3"
		layer=MOB_LAYER+1
		var/damage
		New()
			spawn(1000)
				del src

obj/Endanabil
	icon='Katon.dmi'
	icon_state="Ama"
	density = 1
	var/damage
	New()
		spawn(100)
			del src
	Bump(mob/M)
		if(istype(M,/mob))
			if(M.attackable)
				M.Health -= damage
				var/obj/Endan/Burn/A = new
				var/obj/Endan/Burn/B = new
				var/obj/Endan/Burn/C = new
				var/obj/Endan/Burn/D = new
				var/obj/Endan/Burn/E = new
				var/obj/Endan/Burn/F = new
				var/obj/Endan/Burn/G = new
				var/obj/Endan/Burn/H = new
				var/obj/Endan/Burn/I = new
				var/obj/Endan/Burn/J = new
				var/obj/Endan/Burn/K = new
				var/obj/Endan/Burn/L = new
				var/obj/Endan/Burn/N = new
				var/obj/Endan/Burn/O = new
				var/obj/Endan/Burn/P = new
				var/obj/Endan/Burn/Q = new
				A.loc = locate(M.x,M.y+1,M.z)
				B.loc = locate(M.x-1,M.y+2,M.z)
				C.loc = locate(M.x-1,M.y+1,M.z)
				D.loc = locate(M.x+2,M.y-1,M.z)
				E.loc = locate(M.x+2,M.y+1,M.z)
				F.loc = locate(M.x+3,M.y+2,M.z)
				G.loc = locate(M.x-1,M.y+3,M.z)
				H.loc = locate(M.x,M.y+2,M.z)
				I.loc = locate(M.x+4,M.y-1,M.z)
				J.loc = locate(M.x-3,M.y-1,M.z)
				K.loc = locate(M.x-4,M.y+4,M.z)
				L.loc = locate(M.x,M.y-4,M.z)
				N.loc = locate(M.x-2,M.y+1,M.z)
				O.loc = locate(M.x-1,M.y-1,M.z)
				P.loc = locate(M.x-2,M.y-3,M.z)
				Q.loc = locate(M.x-2,M.y-4,M.z)
				M.Ko()
				del(src)
		if(istype(M,/turf))
			if(M.density)
				del(src)

