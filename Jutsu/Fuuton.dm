//Renkuudan and Kaze Dangan
obj/Ninjutsu/Kaze
	icon='Skillcard.dmi'
	icon_state="Kaze"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<usr.MaxChakra*(0.60/skill))
					return
				if(prob(10/skill/skill/skill))
					usr<<output("Your understanding of the Fuuton: Kaze Dangan no Jutsu has increased.","ICout")
					skill+=1
					Update()
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=50
				var/obj/KazeAbil/A = new
				A.damage = rand(60,120)/5+skill
				viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Fuuton: Kaze Dangan no Jutsu!","ICout")
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
					usr.firing=0
					src.Active=0


obj/KazeAbil
	icon='Fuuton.dmi'
	icon_state="Renkuudan"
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

obj/Ninjutsu/Renkuudan
	icon='Skillcard.dmi'
	icon_state="Renkuudan"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<usr.MaxChakra*(0.60/skill))
					return
				if(prob(10/skill/skill/skill))
					usr<<output("Your understanding of the Fuuton: Renkuudan no Jutsu has increased.","ICout")
					skill+=1
					Update()
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=75
				var/obj/RenkuudanAbil/A = new
				A.damage = rand(60,120)/5+skill
				viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Fuuton: Renkuudan no Jutsu!","ICout")
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
					usr.firing=0
					src.Active=0
			if(usr.Fan)
				if(usr.firing)
					return
				if(usr.Chakra<usr.MaxChakra*(0.40/skill))
					return
				if(prob(10/skill/skill/skill))
					usr<<output("Your understanding of the Fuuton: Renkuudan no Jutsu has increased.","ICout")
					skill+=1
					Update()
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=50
				flick("Attack",usr)
				var/obj/RenkuudanAbil/A = new
				A.damage = rand(100,150)/4+skill
				viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Fuuton: Renkuudan no Jutsu!","ICout")
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
					usr.firing=0
					src.Active=0


obj/RenkuudanAbil
	icon='Fuuton.dmi'
	icon_state="KazeDangan"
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
				step(M,usr.dir)
		if(istype(M,/turf))
			if(M.density)
				del(src)


obj/Ninjutsu/Kazekiri
	icon='Skillcard.dmi'
	icon_state="Kazekiri"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<usr.MaxChakra*(0.60/skill))
					return
				if(prob(10/skill/skill/skill))
					usr<<output("Your understanding of the Fuuton: Kazekiri no Jutsu has increased.","ICout")
					skill+=1
					Update()
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=150
				var/obj/Kazekiri/A = new
				A.damage = rand(80,120)/3+skill
				viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Fuuton: Kazekiri no Jutsu!","ICout")
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
					usr.firing=0
					src.Active=0
			if(usr.Fan)
				if(usr.firing)
					return
				if(usr.Chakra<usr.MaxChakra*(0.45/skill))
					return
				if(prob(10/skill/skill/skill))
					usr<<output("Your understanding of the Fuuton: Kazekiri no Jutsu has increased.","ICout")
					skill+=1
					Update()
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=100
				flick("Attack",usr)
				var/obj/Kazekiri/A = new
				A.damage = rand(80,130)/3+skill
				viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Fuuton: Kazekiri no Jutsu!","ICout")
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
					usr.firing=0
					src.Active=0



obj/Kazekiri
	icon='Fuuton.dmi'
	icon_state="Wind Cutter"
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

obj/Ninjutsu/Kaze_no_Yaiba
	icon='Skillcard.dmi'
	icon_state="Yaiba"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.Chakra<30)
					return
				usr.Chakra-=(30)
				var/list/V = new/list
				for(var/mob/M in oview(2))
					V.Add(M)
				var/mob/A=input("Who would you like to use Kaze no Yaiba on?") in V
				if(A==null)
					return
				if(usr.Control >= A.Resistance*3)
					Active=1
					spawn(50) Active=0
					A.overlays += 'Yaiba.dmi'
					viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Kaze no Yaiba no Jutsu!","ICout")
					sleep(5)
					A.overlays -= 'Yaiba.dmi'
					A.Death(usr)
					A.move=1
					A.Dead=1
				if(usr.Ninjutsu >= A.Ninjutsu*1.1)
					Active=1
					spawn(50) Active=0
					A.overlays += 'Yaiba.dmi'
					A.move=0
					viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Kaze no Yaiba no Jutsu!","ICout")
					usr.ChatLog("<font color=[usr.SayFont]>[usr] yells<font color = white>: Kaze no Yaiba no Jutsu!")
					usr.MaxGenjutsu += (1 *0.01)
					sleep(15)
					A.overlays -= 'Yaiba.dmi'
					A.move=1
					A.Health -= (usr.Ninjutsu/4)+1
				else
					Active=1
					spawn(50) Active=0
					usr<<output("[A] resists your Ninjutsu!","ICout")




obj/Ninjutsu/Reppushou
	icon='Skillcard.dmi'
	icon_state="Reppushou"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<25)
					return
				if(prob(10/skill/skill/skill))
					usr<<output("Your understanding of the Fuuton: Reppushou no Jutsu has increased.","ICout")
					skill+=1
					Update()
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=25
				var/obj/Reppushou/A = new
				A.damage = rand(50,80)/4+skill
				viewers(16)<<output("<font color=[usr.SayFont]>[usr] yells<font color = white>: Fuuton: Reppushou no Jutsu!","ICout")
				usr.ChatLog("<font color=[usr.SayFont]>[usr] yells<font color = white>: Fuuton: Reppushou no Jutsu!")
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
					usr.firing=0
					src.Active=0


obj/Reppushou
	icon='Fuuton.dmi'
	icon_state="Reppushou"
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
				step(M,usr.dir)
				step(M,usr.dir)
		if(istype(M,/turf))
			if(M.density)
				del(src)