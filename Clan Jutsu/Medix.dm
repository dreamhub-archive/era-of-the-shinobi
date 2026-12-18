/*
Techniques
Shosen no Jutsu - Healing Other (UnKO's)
In'yu Shometsu - Self Heal
Ranshinsho - Causes them to move funny
Deddo Kontan no Jutsu - Ressurection
*/
mob/var/Kyuuin=0
mob/var/Mesu=0
obj/Ninjutsu/Shosen
	icon='Skillcard.dmi'
	icon_state="Shosen"
	var/healskill=1
	Click()
		if(src in usr.contents)
			if(usr.firing)
				return
			if(usr.Chakra<(33/healskill))
				return
			for(var/mob/M in get_step(usr,usr.dir))
				usr.firing=1
				viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Shosen no Jutsu!","ICout")
				Active=1
				spawn(50) Active=0
				M.UnKo()
				M.Health=M.MaxHealth
				M<<output("You have been healed to full Health by [usr]","ICout")
				usr.Chakra-=(150/healskill)
				healskill+=(0.01*2)
				sleep(50)
				usr.firing=0

obj/Ninjutsu/Saikan_Chuushutsu_no_Jutsu
	icon='Skillcard.dmi'
	icon_state="Saikan"
	var/healskill=1
	Click()
		if(src in usr.contents)
			if(usr.firing)
				return
			if(usr.Chakra<(33/healskill))
				return
			if(usr.PuppetPoison)
				usr.Health=usr.MaxHealth/2
				usr.PuppetPoison=0
				usr<<output("You have removed the harmful poisons from your body","ICout")
				usr.Chakra-=(150/healskill)
				healskill+=(0.01*2)
			for(var/mob/M in get_step(usr,usr.dir))
				if(!M.PuppetPoison)
					return
				Active=1
				spawn(50) Active=0
				usr.firing=1
				viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Saikan Chuushutsu no Jutsu!","ICout")
				M.UnKo()
				M.Health=M.MaxHealth/2
				M.PuppetPoison=0
				M<<output("[usr] has removed the harmful poisons from your body","ICout")
				usr.Chakra-=(150/healskill)
				healskill+=(0.01*2)
				sleep(50)
				usr.firing=0

obj/Ninjutsu/Kishou_Tensi_no_Jutsu
	icon='Skillcard.dmi'
	icon_state="Deddo"
	var/healskill=1
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.Chakra<usr.MaxChakra*0.80)
					return
				usr.Chakra-=(usr.MaxChakra*0.80)
				usr.Health-=(usr.MaxHealth*0.30)
				var/list/V = new/list
				for(var/mob/M in world)
					if(M.Dead) V.Add(M)
				var/mob/B=input("Who would you like to Ressurect?","Cancel") in V
				if(B==null)
					return
				if(!B.Dead)
					return
				if(B.Dead)
					B<<output("[usr] has revived you with Kishou Tensi no Jutsu!","ICout")
					B.sd_SetLuminosity(0)
					B.loc=locate(usr.x,usr.y,usr.z)
					var/Torch=0
					for(var/obj/items/Weapon/Torch/T in B.contents)
						if(T.worn) Torch=1
					if(Torch)
						B.sd_SetLuminosity(5)
					B.y-=1
					B.onwater=0
					B.Dead=0
					viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Kishou Tensi no Jutsu!","ICout")
					usr.MaxNinjutsu += (1 *0.01)
					usr.Dead=1
					usr.Death(usr)

obj/Ninjutsu/Shometsu
	icon='Skillcard.dmi'
	icon_state="Shosen"
	var/healskill=1
	Click()
		if(src in usr.contents)
			if(usr.firing)
				return
			if(usr.Chakra<(10/healskill))
				return
			Active=1
			spawn(50) Active=0
			usr.firing=1
			viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: In'yu Shometsu no Jutsu!","ICout")
			usr.Health=usr.MaxHealth
			usr<<output("You have healed yourself to full Health","ICout")
			usr.Chakra-=(10/healskill)
			healskill+=(0.01*2)
			sleep(50)
			usr.firing=0

obj/Ninjutsu/Chakra_Kyuuin_Jutsu
	icon='Skillcard.dmi'
	icon_state="Kyuuin"
	var/healskill=1
	Click()
		if(src in usr.contents)
			if(usr.firing)
				return
			if(usr.Chakra<(33/healskill))
				return
			for(var/mob/M in get_step(usr,usr.dir))
				Active=1
				spawn(50) Active=0
				usr.firing=1
				viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Chakra Kyuuin Jutsu!","ICout")
				M.Kyuuin=1
				M.Kyuuin()
				M<<output("[usr] is leeching your the physical and spiritual energy","ICout")
				usr.Chakra-=(150/healskill)
				usr.overlays += 'Scalpel.dmi'
				healskill+=(0.01*2)
				sleep(rand(80,200))
				usr.firing=0
				M.Kyuuin=0
				usr.overlays -= 'Scalpel.dmi'


obj/Ninjutsu/Chakra_no_Mesu
	icon='Skillcard.dmi'
	icon_state="Kyuuin"
	var/healskill=1
	Click()
		if(src in usr.contents)
			if(usr.firing)
				return
			if(usr.Chakra<(33/healskill))
				return
			for(var/mob/M in get_step(usr,usr.dir))
				Active=1
				spawn(50) Active=0
				usr.firing=1
				viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Chakra no Mesu!","ICout")
				M.Mesu=1
				M.Mesu()
				M.Health-=4
				usr.overlays += 'Scalpel.dmi'
				M<<output("Your muscles and blood vessels have been sliced by [usr]","ICout")
				usr.Chakra-=(100/healskill)
				healskill+=(0.01*2)
				sleep(rand(50,200))
				usr.firing=0
				usr.overlays -= 'Scalpel.dmi'
				sleep(rand(200,400))
				M.Mesu=0
mob/proc/Mesu()
	if(usr.Mesu)
		if(usr.dir==NORTH)
			step(usr,SOUTH)
		if(usr.dir==EAST)
			step(usr,WEST)
		if(usr.dir==SOUTH)
			step(usr,NORTH)
		if(usr.dir==WEST)
			step(usr,EAST)
		sleep(3)
		usr.client:dir = EAST
		sleep(3)
		usr.client:dir = SOUTH
		sleep(3)
		usr.client:dir = WEST
		sleep(3)
		usr.client:dir = NORTH
		usr.times+=1
		spawn(10)
			usr.Mesu()

mob/var/times=0

mob/proc
	Kyuuin()
		if(usr.Kyuuin)
			usr.Health -= rand(1,3)
			usr.Chakra -= rand(1,3)
			usr.Ko()
			spawn(15)
				usr.Kyuuin()


obj/Ninjutsu/Saikan_Chuushutsu_no_Jutsu
	icon='Skillcard.dmi'
	icon_state="Shosen"
	Click()
		if(src in usr.contents)
			if(usr.firing)
				return
			if(usr.Chakra<(10/healskill))
				return
			for(var/mob/M in get_step(usr,usr.dir))
				usr.firing=1
				viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Shosen no Jutsu!","ICout")
				M.UnKo()
				M.Health=M.MaxHealth
				M<<output("You have been healed to full Health by [usr]","ICout")
				usr.Chakra-=(150/healskill)
				healskill+=(0.01*2)
				sleep(50)
				usr.firing=0




