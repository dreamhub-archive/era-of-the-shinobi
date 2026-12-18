mob/Iron_Sand/MouseDrag()
	if(src.Owner==usr.key)
		mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)
mob/Iron_Sand/New()
	..()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)


mob/Iron_Sand/MouseDrop(o_o,s_l,o_l) //make it so if an object has been dragged to someplace...
	if(src.Owner==usr.key)
		if(isturf(o_l)) //making sure it was dropped on the map, and not in a statpanel or off the map
			walk_towards(src,o_l)

mob/Iron_Sand
	Iron_Sand
	icon='Iron Sand.dmi'
	icon_state=""
	var/function
	var/Owner = null
	New()
		..()
	Click()
		if(Owner==usr.key)
			var/list/Choices=new/list
			Choices.Add("Attack Target")
			Choices.Add("Follow")
			Choices.Add("Stay")
			Choices.Add("Cancel")
			Choices.Add("Unsummon Sand")
			switch(input("Choose Option","",text) in Choices)
				if("Unsummon Sand")
					flick('Smoke.dmi',src)
					del(src)
				if("Follow")
					function=1
					spawn while(function==1)
						sleep(5)
						if(prob(20)) step_rand(src)
						else step_towards(src,usr)
				if("Stay") function=2
				if("Attack Target")
					function=3
					var/mob/list/Targets=new/list
					for(var/mob/M in oviewers(12)) Targets.Add(M)
					var/mob/Choice=input("Attack who?") in Targets
					for(var/mob/M in oviewers(12)) if(Choice==M)
						spawn while(function==3)
							sleep(20)
							if(prob(10)) step_rand(src)
							else step_towards(src,M)
							BunshinAttack()

obj/Ninjutsu/Satetsu
	icon='Iron Sand.dmi'
	icon_state=""
	var/Kuchiyoseskill=1
	Click()
		if(src in usr.contents)
			for(var/mob/Iron_Sand/Z in world)
				if(Z.Owner==usr.key)
					usr<<output("You already summoned some sand.","ICout")
					return
			if(usr.Chakra<usr.MaxChakra*(0.80/Kuchiyoseskill))
				return
			if(!usr.move)
				return
				if(prob(10/Kuchiyoseskill/Kuchiyoseskill/Kuchiyoseskill))
					usr<<output("Your understanding of the Iron Sand Summoning has increased.","ICout")
					Kuchiyoseskill+=1
					Update()
			Active=1
			spawn(50) Active=0
			usr.Jutsu_Gain()
			usr.MaxNinjutsu += (1 *0.002)
			usr.Chakra-=usr.MaxChakra*(0.40/Kuchiyoseskill)
			var/mob/Iron_Sand/Z = new()
			Z.Owner = usr.key
			Z.loc = usr.loc
			Z.Health=100
			Z.MaxHealth=100
			Z.Chakra=usr.Chakra/1.5*rand(1.5,3)
			Z.MaxChakra=usr.MaxChakra/1.5*rand(1.5,3)
			Z.Strength=usr.Strength/1.5*rand(1.5,3)
			Z.Agility=usr.Agility/2.5*rand(1.5,3)
			Z.Defence=usr.Defence/2*rand(1.5,3)
			Z.Control=usr.Control/1*rand(1.5,3)
			Z.Resistance=usr.Resistance/1.5*rand(1.5,3)
			Z.Taijutsu=usr.Taijutsu/1.5*rand(1.5,3)
			Z.Ninjutsu=usr.Ninjutsu/2*rand(1.5,3)
			Z.Genjutsu=usr.Genjutsu/1*rand(1.5,3)

obj/Ninjutsu/Satetsu_Kyuu
	icon='IronSB.dmi'
	icon_state="Iron Coffin"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.Chakra<30)
					return
				usr.Chakra-=(30)
				var/list/V = new/list
				for(var/mob/M in oview())
					V.Add(M)
				var/mob/A=input("Who would you like to use the Satetsu Kyuu on?") in V
				if(A==null)
					return
				if(A.Kyuu)
					return
				if(usr.Ninjutsu >= A.Resistance*1.1)
					Active=1
					spawn(50) Active=0
					A.overlays += 'IronSB.dmi'
					A.Kyuu=1
					A.move=0
					viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Satetsu Kyuu!","ICout")
					usr.MaxNinjutsu += (1 *0.01)
					sleep(250)
					A.overlays -= 'IronSB.dmi'
					A.Kyuu=0
					A.move=1
				else
					Active=1
					spawn(50) Active=0
					usr<<output("[A] resists your Satetsu Kyuu!","ICout")

obj/Ninjutsu/Satetsu_Sousou
	icon='IronDead.dmi'
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.Chakra<30)
					return
				usr.Chakra-=(30)
				var/list/V = new/list
				for(var/mob/M in oview())
					V.Add(M)
				var/mob/A=input("Who would you like to use the Satetsu Sousou on?") in V
				if(A==null)
					return
				if(!A.Kyuu)
					return
				if(A.move)
					return
				if(usr.Control >= A.Resistance*1.9)
					Active=1
					spawn(50) Active=0
					A.overlays += 'IronDead.dmi'
					sleep(5)
					A.overlays -= 'IronSB.dmi'
					A.Kyuu=0
					A.sd_SetLuminosity(0)
					A.loc=locate(168,161,22)
					var/Torch=0
					for(var/obj/items/Weapon/Torch/T in A.contents)
						if(T.worn) Torch=1
					if(Torch)
						A.sd_SetLuminosity(5)
					A.move=1
					A.Dead=1
				if(usr.Ninjutsu >= A.Resistance*1.1)
					Active=1
					spawn(50) Active=0
					A.overlays += 'IronDead.dmi'
					sleep(5)
					A.overlays -= 'IronSB.dmi'
					viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Satetsu Sousou!","ICout")
					A.Health -= (usr.Ninjutsu/3)+1
					A.Kyuu=0
					A.move=1
					usr.MaxNinjutsu += (1 *0.01)
					A.overlays -= 'IronDead.dmi'
					A.overlays -= 'IronDead.dmi'
				else
					Active=1
					spawn(50) Active=0
					usr<<output("[A] resists your Satetsu Sousou!","ICout")

obj/Ninjutsu/Satetsu_Shuriken
	icon='Iron Shuriken.dmi'
	icon_state="Sat"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra <= 50)
					return
				if(prob(10/skill/skill/skill))
					usr<<output("Your understanding of the Satetsu Shuriken no Jutsu has increased.","ICout")
					skill+=1
					Update()
					usr.firing=1
					src.Active=1
					usr.MaxNinjutsu += (1*0.001)
					usr.Chakra-=50
					var/obj/Satshuriken/A = new
					A.damage = rand(60,120)/4+skill
					viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Satetsu Shuriken no Jutsu!","ICout")
					usr.Jutsu_Gain()
					A.loc=usr.loc
					A.dir = usr.dir
					walk(A,usr.dir)
					spawn(45)
						usr.firing=0
						src.Active=0
				else
					usr.firing=1
					src.Active=1
					usr.MaxNinjutsu += (1*0.001)
					usr.Chakra-=50
					var/obj/Satshuriken/A = new
					A.damage = rand(60,120)/4+skill
					viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Satetsu Shuriken no Jutsu!","ICout")
					usr.Jutsu_Gain()
					A.loc=usr.loc
					A.dir = usr.dir
					walk(A,usr.dir)
					spawn(45)
						usr.firing=0
						src.Active=0


obj/Satshuriken
	icon='Iron Shuriken.dmi'
	icon_state=""
	density = 1
	var/damage
	New()
		spawn(100)
			del src
	Bump(mob/M)
		if(istype(M,/mob))
			if(M.attackable)
				M.Health -= damage
				M.Ko()
				del(src)
				step(M,usr.dir)
		if(istype(M,/turf))
			if(M.density)
				del(src)
