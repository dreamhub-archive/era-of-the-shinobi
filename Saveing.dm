mob/var/Savable=1
mob
	proc
		Save() // This is the proc that saves the player
		//	if(Savable)
			if(key)
				if(!src.loc)
					return
				if(src.loc==locate(37,239,28))
					return
				var/savefile/F=new("Save/[src.ckey]")
				F["x"]<<src.x
				F["y"]<<src.y
				F["z"]<<src.z
				Write(F)
		AutoSave()
			Save()
			spawn(rand(3000,3500))
				AutoSave()

/*		Load()
			if(client)
				if(fexists("Save/[src.ckey]"))
					var/savefile/F=new("Save/[src.ckey]")
					Read(F)
					F["x"]>>src.x
					F["y"]>>src.y
					F["z"]>>src.z
					src.loc = locate(src.x,src.y,src.z)
					if(src.Village=="Konohagakure")
						if(src.name in KonoNin)
							return
						else
							KonoNin+=src.name
					if(src.Village=="Sunagakure")
						if(src.name in SunaNin)
							return
						else
							SunaNin+=src.name
					if(src.Village=="Kirigakure")
						if(src.name in KiriNin)
							return
						else
							KiriNin+=src.name
				else
					alert("You do not have any characters on this server.")
					usr.Start()*/

		Load()
			if(client)
				if(fexists("Save/[src.ckey]"))
					var/savefile/F=new("Save/[src.ckey]")
					Read(F)
					F["x"]>>src.x
					F["y"]>>src.y
					F["z"]>>src.z
					src.loc = locate(src.x,src.y,src.z)
					overlays-='afk.dmi.png'
					overlays -= 'Swim.dmi'
					overlays-='Bubble.dmi'
					src.icon_state=""
					pixel_y=0
					pixel_x=0
					see_in_dark=3
					if(!usr.icon) usr.icon=usr.Oicon
					src<<"<font size=-1>Current date is the [Day][Days(Day)] of [Months(Month)] in the year [Year+684]"
					sd_SetLuminosity(0)
					FixIcon(src)
					for(var/obj/items/Weapon/Torch/T in src.contents)
						T.worn = 0
						T.suffix=""
						Weapon=0
						overlays -= T.icon
						Taijutsu = MaxTaijutsu
						Ninjutsu = MaxNinjutsu
						Agility = MaxAgility
					OOCFont = "#009966"
					if(client.IsByondMember())
						OOCFont = "#00FFFF"
				//	if(Donator)
				//		OOCFont = "#990000"
					if(Admin)
						OOCFont="#FFFF00"

				else
					alert("You do not have any characters on this server.")

/*mob
	proc
		Save()
			if(Savable)
				var/savefile/F=new("Save/[key]")
				Write(F)

		AutoSave()
			Save()
			spawn(3000)
			AutoSave()

		Load()
			if(client)
				if(fexists("Save/[key]"))
					var/savefile/F=new("Save/[key]")
					Read(F)
					x=returnx
					y=returny
					z=returnz
				else
					alert("You do not have any characters on this server.")
					usr.Start()*/


/*mob
	proc
		Save() // This is the proc that saves the player
			if(src.Savable==1)
				var/savefile/F = new("Save/[src.ckey]") // This creates a new file called your key.sav in the file Save
				F["last_x"] << src.x// This stuff saves the players location
				F["last_y"] << src.y
				F["last_z"] << src.z
				Write(F) // This Writes the file

		AutoSave()
			Save()
			spawn(3000)
			AutoSave()

		Load()
			if(fexists("Save/[src.ckey]")) // This checks if they player has a savfile
				var/savefile/F = new("Save/[src.ckey]")
				Read(F) // This reads the file!
				F["last_x"] >> src.x
				F["last_y"] >> src.y
				F["last_z"] >> src.z
			else
				alert("You do not have any characters on this server.")
				usr.Start()*/