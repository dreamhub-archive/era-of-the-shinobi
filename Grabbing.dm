mob/var/tmp/
	grabbee //who you are grabbing.
	grabber //who is grabbing you

	grabberSTR //the strength of the person grabbing you.

mob/verb
	Grab()
		set category="Combat"
		for(var/mob/M in range(1))
			if(usr.grabbee==M.name && M.grabber==usr.name)
				usr << output("You release [usr.grabbee].","ICout")
				M.grabber=null
				usr.grabbee=null
				usr.attacking=0
				M.pixel_y=0
				M.pixel_x=0
				return
		for(var/mob/M in get_step(src,dir))
			//if(M.client)
			if(istype(M,/mob/NPC/)) return
			if(!grabbee && !attacking && !grabber)
				usr << output("You grab [M].","ICout")
				usr.grabbee=M.name
				M.grabber=usr.name
				M.grabberSTR=usr.Strength
				usr.attacking=1
				usr.grab()

/*	Release()
		set category="Combat"
		for(var/mob/M in oviewers(1))
			if(usr.grabbee==M.name && M.grabber==usr.name)
				usr << output("You release [usr.grabbee].","ICout")
				M.grabber=null
				usr.grabbee=null
				usr.attacking=0*/

mob/proc/grab()
	sleep(rand(1,2))
	if(grabbee)
		if(!grabber)
			var/foundgrabbee=0
			for(var/mob/M in world)
				if(M.name==grabbee && M.grabber==usr.name)
					foundgrabbee=1
					M.sd_SetLuminosity(0)
					M.loc=locate(usr.x,usr.y,usr.z)
					if(M.Fishing)
						M.Fishing=0
						M.move=1
						M<<output("You were forced to stop fishing!","ICout")
						M.icon_state=""
					if(M.Mining)
						M.Mining=0
						M.move=1
						M<<output("You were forced to stop mining!","ICout")
						M.icon_state=""
					var/Torch=0
					for(var/obj/items/Weapon/Torch/T in M.contents)
						if(T.worn) Torch=1
					if(Torch)
						M.sd_SetLuminosity(5)
			if(foundgrabbee)
				spawn(5)
					usr.grab()
			else
				for(var/mob/M in world)
					if(M.name==grabbee | M.grabber==usr.name)
						viewers(9) << output("[usr] loses their grip on [grabbee].","ICout")
						M.grabber=null
						usr.grabbee=null
						usr.attacking=0
						M.pixel_y=0
						M.pixel_x=0
		else
			for(var/mob/M in range(3))
				if(M.name==grabbee | M.grabber==usr.name)
					viewers(9) << output("[usr] is forced to release [grabbee]!","ICout")
					M.grabber=null
					usr.grabbee=null
					usr.attacking=0
					M.pixel_y=0
					M.pixel_x=0

mob/var/escaping=0 //belongs to the Escape_Chance() proc
mob/proc/Escape_Chance()
	if(!usr.escaping)
		usr.escaping=1
		var/holdstr=((usr.Strength/usr.grabberSTR)*rand(1,125))
		//if equal str then about 25% chance to break free.

		//this block provides the small chance to boost escape chance.
		var/random=rand(1,10)
		if(random==5)
			holdstr*=rand(2,5)

		//this block decides if you have beaten the odds to escape.
		if(holdstr>100)
			usr.grabber=null
		else
			viewers(9) << output("[usr] struggles against [usr.grabber]'s hold!","ICout")
		sleep(15)
		usr.escaping=0




						/*	if(usr.dir==NORTH)
						M.pixel_y=32
						M.pixel_x=0
						M.dir=NORTH
					if(usr.dir==SOUTH)
						M.pixel_y=32
						M.pixel_x=0
						M.dir=SOUTH
					if(usr.dir==EAST)
						M.pixel_x=32
						M.pixel_y=0
						M.dir=EAST
					if(usr.dir==WEST)
						M.pixel_x=32
						M.pixel_y=0
						M.dir=WEST
					if(usr.dir==NORTHWEST)
						M.pixel_x=32
						M.pixel_y=32
						M.dir=NORTHWEST
					if(usr.dir==NORTHEAST)
						M.pixel_y=32
						M.pixel_x=32
						M.dir=NORTHEAST
					if(usr.dir==SOUTHWEST)
						M.pixel_y=32
						M.pixel_x=32
						M.dir=SOUTHWEST
					if(usr.dir==SOUTHEAST)
						M.pixel_y=32
						M.pixel_x=32
						M.dir=SOUTHEAST*/