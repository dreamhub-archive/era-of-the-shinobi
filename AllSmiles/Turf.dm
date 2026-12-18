////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////
///////////////////////Iwagakure////////////////////////////////
////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////
/*turf/Rockfloor
	icon='IwaTurf.dmi'
	icon_state="rockfloor"
turf/RockTile
	icon='IwaTurf.dmi'
	icon_state="rocktile"
turf/Ro
obj/RockWall
	icon='IwaWall.dmi'
	layer=100
	density=1
obj/RockWallLeft
	icon='IwaTurf.dmi'
	icon_state="left"
	density=1
obj/RockWallRight
	icon='IwaTurf.dmi'
	icon_state="right"
	density=1
obj/Dense
	density=1
obj/Opac
	opacity=1
obj/Building/IwaKage
	icon='IwaKage.dmi'
	layer=100
obj/Building/IwaAcad
	icon='IwaAcad.dmi'
	layer=100
obj/Building/IwaShop
	icon='IwaShop.dmi'
	layer=100
obj/Building/IwaHouse
	icon='IwaHouse.dmi'
	layer=100*/

turf/TeleporterGenIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.sd_SetLuminosity(0)
				M.loc = locate(299,M.y,29)
				M.overlays -= 'Swim.dmi'
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterGenOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.sd_SetLuminosity(0)
				M.loc = locate(256,M.y,29)
				M.overlays -= 'Swim.dmi'
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)

turf/TeleporterGenIn2
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.sd_SetLuminosity(0)
				M.loc = locate(M.x,14,29)
				M.overlays -= 'Swim.dmi'
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterGenOut2
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.sd_SetLuminosity(0)
				M.loc = locate(M.x,1,29)
				M.overlays -= 'Swim.dmi'
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)





/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
turf/House/IwaHouse1I
	Enter()
		for(var/turf/House/IwaHouse1O/H in world)
			usr.loc=locate(H.x,H.y,H.z)
turf/House/IwaHouse1O
	Enter()
		for(var/turf/House/IwaHouse1I/H in world)
			usr.loc=locate(H.x,H.y,H.z)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
turf/House/IwaHouse2I
	Enter()
		for(var/turf/House/IwaHouse2O/H in world)
			usr.loc=locate(H.x,H.y,H.z)
turf/House/IwaHouse2O
	Enter()
		for(var/turf/House/IwaHouse2I/H in world)
			usr.loc=locate(H.x,H.y,H.z)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
turf/House/IwaHouse3I
	Enter()
		for(var/turf/House/IwaHouse3O/H in world)
			usr.loc=locate(H.x,H.y,H.z)
turf/House/IwaHouse3O
	Enter()
		for(var/turf/House/IwaHouse3I/H in world)
			usr.loc=locate(H.x,H.y,H.z)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
turf/House/IwaHouse4I
	Enter()
		for(var/turf/House/IwaHouse4O/H in world)
			usr.loc=locate(H.x,H.y,H.z)
turf/House/IwaHouse4O
	Enter()
		for(var/turf/House/IwaHouse4I/H in world)
			usr.loc=locate(H.x,H.y,H.z)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
turf/House/IwaHouse5I
	Enter()
		for(var/turf/House/IwaHouse5O/H in world)
			usr.loc=locate(H.x,H.y,H.z)
turf/House/IwaHouse5O
	Enter()
		for(var/turf/House/IwaHouse5I/H in world)
			usr.loc=locate(H.x,H.y,H.z)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
turf/House/IwaHouse6I
	Enter()
		for(var/turf/House/IwaHouse6O/H in world)
			usr.loc=locate(H.x,H.y,H.z)
turf/House/IwaHouse6O
	Enter()
		for(var/turf/House/IwaHouse6I/H in world)
			usr.loc=locate(H.x,H.y,H.z)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
turf/House/IwaHouse7I
	Enter()
		for(var/turf/House/IwaHouse7O/H in world)
			usr.loc=locate(H.x,H.y,H.z)
turf/House/IwaHouse7O
	Enter()
		for(var/turf/House/IwaHouse7I/H in world)
			usr.loc=locate(H.x,H.y,H.z)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
turf/House/IwaHouse8I
	Enter()
		for(var/turf/House/IwaHouse8O/H in world)
			usr.loc=locate(H.x,H.y,H.z)
turf/House/IwaHouse8O
	Enter()
		for(var/turf/House/IwaHouse8I/H in world)
			usr.loc=locate(H.x,H.y,H.z)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
turf/House/IwaHouse9I
	Enter()
		for(var/turf/House/IwaHouse9O/H in world)
			usr.loc=locate(H.x,H.y,H.z)
turf/House/IwaHouse9O
	Enter()
		for(var/turf/House/IwaHouse9I/H in world)
			usr.loc=locate(H.x,H.y,H.z)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
turf/House/IwaKageI
	Enter()
		for(var/turf/House/IwaKageO/H in world)
			usr.loc=locate(H.x,H.y,H.z)
turf/House/IwaKageO
	Enter()
		for(var/turf/House/IwaKageI/H in world)
			usr.loc=locate(H.x,H.y,H.z)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
turf/House/IwaAcadI
	Enter()
		for(var/turf/House/IwaAcadO/H in world)
			usr.loc=locate(H.x,H.y,H.z)
turf/House/IwaAcadO
	Enter()
		for(var/turf/House/IwaAcadI/H in world)
			usr.loc=locate(H.x,H.y,H.z)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
turf/House/IwaShopI
	Enter()
		for(var/turf/House/IwaShopO/H in world)
			usr.loc=locate(H.x,H.y,H.z)
turf/House/IwaShopO
	Enter()
		for(var/turf/House/IwaShopI/H in world)
			usr.loc=locate(H.x,H.y,H.z)
////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////
obj/LayerStates
	LayerPlus
		layer=900
		invisibility=101
		icon='Misc Effects.dmi'
		icon_state="Layer"
		New()
			..()
			icon=null
		var/howmuch=900
		Steppedon(mob/M)
			if(!M.client) return
			M.layer=howmuch
		Steppedoff(mob/M)
			if(!M.client) return
			M.layer=initial(M.layer)
mob
	Bump(obj/A)
		..()
		if(istype(A,/obj/Prison_Door))
			for(var/obj/items/Police_Badge/Z in usr.contents)
				if(Z.Password==A:Password)
					A:OpenClose(usr)
					return
			if(A:Password)
				var/Guess=input(src,"You must know the password to enter here") as text
				if(Guess==A:Password) A:OpenClose(usr)
			else
				A:OpenClose(usr)
obj/Prison_Door/proc/OpenClose(var/mob/Guy)
	if(!src.open)
		src.open=1
		src.density=0
		src.icon_state="Celldoor2"
		view() << "[Guy] opens the door"
		spawn(60)src.open=0
		spawn(60)src.density=1
		spawn(60)src.icon_state="Celldoor"

obj/items/Police_Badge
	icon='InteriorDeco.dmi'
	icon_state="Police"
	var/Password="PolicePassword"

obj/Prison_Door
	icon='InteriorDeco.dmi'
	icon_state="Celldoor"
	density=1
	var/open=0
	var/Password="PolicePassword"

turf
	name="Era of the Shinobi"


turf/Blah
	opacity=1
	Enter(mob/A)
		if(A.Admin>0)
			..()
		else if(ismob(A))
			return
		else del(A)
mob/var/list/LastTravel=list("Day"=0,"Month"=0,"Year"=0)
turf/Teleporter
	var/goto_x
	var/goto_y
	var/goto_z
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				//	if(Month<=M.LastTravel["Month"])
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(goto_x,goto_y,goto_z)
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)

turf/TeleporterFODIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.sd_SetLuminosity(0)
				M.loc = locate(M.x,1,19)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)


turf/TeleporterFODOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.sd_SetLuminosity(0)
				M.loc = locate(M.x,300,1)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)

turf/TeleporterNorthDesertIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(M.x,1,14)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)

turf/TeleporterNorthDesertKonoIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(300,M.y,14)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)



turf/TeleporterNorthDesertInOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(M.x,300,9)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)

turf/TeleporterNorthDesertKonoOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(1,M.y,1)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)

turf/TeleporterKonOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(M.x,299,2)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterKonIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(M.x,2,1)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)





turf/TeleporterSnowIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(1,M.y,23)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterSnowOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(300,M.y,1)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)



turf/TeleporterSnowIn2
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(M.x,1,23)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterSnowOut2
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(M.x,300,4)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)



turf/TeleporterSamuraiIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(1,M.y,24)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterSamuraiOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(300,M.y,23)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)



turf/TeleporterKiriIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(2,M.y,3)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterKiriOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(299,M.y,4)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterForestIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(2,M.y,4)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterForestOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(299,M.y,2)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterSunaIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(299,M.y,9)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterSunaOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(2,M.y,2)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterSunaKazeIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(299,M.y,10)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterSunaKazeOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(2,M.y,9)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterValleyIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(M.x,299,5)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterValleyOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(M.x,2,2)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterSoundIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(2,M.y,7)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)
turf/TeleporterSoundOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(299,M.y,6)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(5)


turf/Tsukuyomi
	icon='Tsukuyomi.dmi'
	Floor
		icon_state="Black"
	Base
		icon_state="Base"
	Cross
		icon_state="Cross"
turf/Clan
	icon='SkillCard.dmi'
	Uchiha
		icon_state="Uchiha"
		layer = 15
	Nara
		icon_state="Nara"
		layer = 15
	Hyuuga
		icon_state="Hyuuga"
		layer = 15
	Inuzuka
		icon_state="Inuzuka"
		layer = 15
	Aburame
		icon_state="Aburame"
		layer = 15
	Akimichi
		icon_state="Akimichi"
		layer = 15
	Fire
		icon_state="Katon"
		layer = 15
	Water
		icon_state="Suiton"
		layer = 15
	Lightning
		icon_state="Raiton"
		layer = 15
	Earth
		icon_state="Doton"
		layer = 15
	Wind
		icon_state="Fuuton"
		layer = 15
turf
	Block
		icon='black.dmi'
		opacity=1
		density=1
		layer = 9999

	white
		icon='white.dmi'
		opacity=1
		density=1
		layer = 2
	Dense
		density=1
		mouse_opacity=0
		layer = 4000
		New()
			..()
			icon=null
turf/Bamboo
	icon='Turf.dmi'
	Bamboo
		icon_state="Bamboo"
		density=1
	Bamboo_2
		icon_state="Bamboo"
		layer=MOB_LAYER+1
	Bamboo_Head
		icon_state="Bamboo Head"
		layer=MOB_LAYER+1

	Big_Bamboo
		icon_state="Big Bamboo"
		density=1
	Big_Bamboo_2
		icon_state="Big Bamboo"
		layer=MOB_LAYER+1
	Big_Bamboo_Head
		icon_state="Big Bamboo Head"
		layer=MOB_LAYER+1

turf/Powerline
	Powerlinemainover
		icon='Powerline.dmi'
		layer=MOB_LAYER+30
	Powerlinemainunder
		icon='Powerline.dmi'
		layer=MOB_LAYER+5

turf/Terrain/Grasslight
	icon='turfgrass.dmi'
	layer=2
turf/Terrain/Grassd
	icon='turfgrassD.dmi'
	layer=2
turf/Terrain/Grass/miscc
	icon='grassmisc.dmi'
	layer=2

turf/Terrain/dirtd
	icon='dirtd.dmi'
	Grass

turf/Terrain/snow
	icon='snow.dmi'

turf/Terrain/sand1
	icon='sandd.dmi'
	//Entered(mob/M)
	//	if(!ismob(M)) return ..()
	//	src.overlays+=image(

turf/Terrain
	icon='grassmisc.dmi'
	Rock
		icon='grassmisc.dmi'
	Flower
		icon='grassmisc.dmi'



turf/Terrain
	icon='Turf.dmi'

	Sand
		icon_state="Sand"


	Grass
		Dark
			icon_state="darkgrass"
		Center
			icon_state="grass"
		Horizon
			icon_state="horizon"
		Verticle
			icon_state="verticle"
		BL
			icon_state="bl"
		BR
			icon_state="br"
		TL
			icon_state="tl"
		TR
			icon_state="tr"
		C1
			icon_state="1"
		C2
			icon_state="2"
		C3
			icon_state="3"
		C4
			icon_state="4"
		Path
			icon_state="path"
turf/Interior
	Academy
		icon='AcademyInside.dmi'
		density=1
	Weapons
		icon='WeaponInside.dmi'
		density=1
	Tea
		icon='TeaInside.dmi'
		density=1
	Flowers
		icon='FlowersInside.dmi'
		density=1
	ClothesInside
		icon='ClothesInside.dmi'
		density=1
	Scrolls
		icon='Scroll.dmi'
		density=1
	Decoration
		icon='InteriorDeco.dmi'
		Photo
			icon_state="gikki"
			density = 1
		Mask
			icon_state="oopi"
			density = 1
		Paper
			icon_state="paper"
			density = 1
		Paper2
			icon_state="p2"
			density = 1
		Unrolled_Scroll
			icon_state="unrolled"
			density = 1
		Poster1
			icon_state="po1"
			density = 1
		Poster2
			icon_state="po2"
			layer=15
			density = 1
		Mat
			icon_state="mat"
		Cushion
			icon_state="cushion"

obj/smallsign
	icon='MISC.dmi'
	layer=999


obj/Chuunin_Door1
	icon='InteriorDeco.dmi'
	icon_state="Celldoor2"
	density=1
	var/open=0
	verb/Open_or_Close()
		set src in view(usr,2)
		if(!open)
			open=1
			density=0
			icon_state="Celldoor3"
			view() << "[usr] opens the door"
			return
		else
			open=0
			density=1
			icon_state="Celldoor2"
			view() << "[usr] closes the door"
			return
obj/blkover
	icon='blank.dmi'
	layer=37
obj/Academy_Door
	icon='AcademyInside.dmi'
	icon_state="DoorClose"
	density=1
	opacity=1
	var/open=0
	verb/Open_or_Close()
		set src in view(usr,2)
		if(!open)
			open=1
			density=0
			opacity=0
			icon_state="DoorOpen"
			view() << "[usr] opens the door"
			return
		else
			open=0
			density=1
			opacity=1
			icon_state="DoorClose"
			view() << "[usr] closes the door"
			return
obj/Academy_Door2
	icon='AcademyInside.dmi'
	icon_state="Close"
	density=1
	opacity=1
	var/open=0
	verb/Open_or_Close()
		set src in view(usr,2)
		if(!open)
			open=1
			density=0
			opacity=0
			icon_state="Open"
			view() << "[usr] opens the door"
			return
		else
			open=0
			density=1
			opacity=1
			icon_state="Close"
			view() << "[usr] closes the door"
			return

obj/Decoration
	icon='InteriorDeco.dmi'
	Bed1
		icon_state="bed1"
		density = 1
	Bed2
		var/inuse=0
		icon_state="bed2"
		verb/Rest()
			set src in view(usr,2)
			if(inuse)
				return
			usr.loc=src.loc
			usr.dir=SOUTH
			src.inuse=1
			usr.bedresting=1
			usr.move=0
			usr.bedrest()
		verb/Stop_Resting()
			set src in view(usr,2)
			src.inuse=0
			usr.bedresting=0
			usr.move=1

	Bench
		var/inuse=0
		icon_state="Bench"
		verb/Rest()
			set src in view(usr,1)
			if(inuse)
				return
			usr.loc=src.loc
			usr.dir=SOUTH
			src.inuse=1
			usr.benchresting=1
			usr.move=0
			usr.icon_state="KO"
			usr.benchrest()
		verb/Stop_Resting()
			set src in view(usr,1)
			src.inuse=0
			usr.benchresting=0
			usr.move=1
			usr.icon_state=""

	Bed3
		icon_state="bed3"
		density = 1
	Bed4
		var/inuse=0
		icon_state="bed4"
		verb/Rest()
			set src in view(usr,2)
			if(inuse)
				return
			usr.loc=src.loc
			usr.dir=SOUTH
			src.inuse=1
			usr.bedresting=1
			usr.move=0
			usr.bedrest()
		verb/Stop_Resting()
			set src in view(usr,2)
			src.inuse=0
			usr.bedresting=0
			usr.move=1
turf/Interior
	Hospital
		icon='HospitalInside.dmi'
		tb
			icon_state="tb"
			density = 1
		tl
			icon_state="tl"
			density = 1
		pb
			icon_state="pb"
			density = 1
		pt
			icon_state="pt"
			density = 0
		s1
			icon_state="s1"
			density = 0
		s2
			icon_state="s2"
			density = 0
		s3
			icon_state="s3"
			density = 0
		s4
			icon_state="s4"
			density = 0
		s5
			icon_state="s5"
			density = 0
		s6
			icon_state="s6"
			density = 0
		f1
			icon_state="f1"
			density = 1
		f2
			icon_state="f2"
			density = 1
		t1
			icon_state="1"
			density = 1
		t2
			icon_state="2"
			density = 1
		t3
			icon_state="3"
			density = 1
		t4
			icon_state="4"
			density = 1
		t5
			icon_state="5"
			density = 1
		t6
			icon_state="6"
			density = 1
		t13
			icon_state="13"
		t14
			icon_state="14"
		t15
			icon_state="15"
		t16
			icon_state="16"
		t17
			icon_state="17"
		t18
			icon_state="18"
		t19
			icon_state="19"
		t20
			icon_state="20"
		t21
			icon_state="21"
			density=1
		t22
			icon_state="22"
			density=1
		w1
			icon_state="w1"
			density=1
		w2
			icon_state="w2"
			density=1
		c1
			icon_state="c1"
		Left_Wall
			icon_state="left wall"
			density=1
		Right_Wall
			icon_state="right wall"
			density=1
		Top
			icon_state="Top"
		Wall
			icon_state="Wall"
			density=1

		Fence
			icon_state="Fence"
			layer = MOB_LAYER+1
		Left
			icon_state="Left"
			layer = MOB_LAYER+1
		Right
			icon_state="Right"
			layer = MOB_LAYER+1
		Left_Fence
			icon_state="left fence"
			layer = MOB_LAYER+1
		Top_Fence
			icon_state="Top Fence"
			layer = MOB_LAYER+1
		Right_Fence
			icon_state="right fence"
			layer = MOB_LAYER+1


	Desk
		icon='Desk.dmi'
		density=1
	HospitalRoom
		icon='RoomInside.dmi'
		t1
			icon_state="1"
		t2
			icon_state="2"
		t3
			icon_state="3"
		t4
			icon_state="4"
		t5
			icon_state="5"
		t6
			icon_state="6"
			density = 1
		t7
			icon_state="7"
			density = 1
		t8
			icon_state="8"
			density = 1
		t9
			icon_state="9"
			density = 1
		t10
			icon_state="10"
			density = 1
		t11
			icon_state="11"
		t12
			icon_state="12"
			density = 1
		t13
			icon_state="13"
			density = 1
		t14
			icon_state="14"
			density = 1
		t15
			icon_state="15"
			density = 1
		t16
			icon_state="16"
		t17
			icon_state="17"
		t18
			icon_state="18"
			density = 1
		t19
			icon_state="19"
			density = 1
		t20
			icon_state="20"
			density = 1
		t21
			icon_state="21"
	Ramen
		icon='RamenInside.dmi'
		tlwall
			icon_state="tlwall"
			density=1
		tbwall
			icon_state="tbwall"
			density=1
		lrwall
			icon_state="lrwall"
			density=1
		trwall
			icon_state="trwall"
			density=1
		wall1
			icon_state="wall1"
			density=1
		wall2
			icon_state="wall2"
		doorway2
			icon_state="doorway2"
			density=1
		doorway1
			icon_state="doorway1"
			density=1
		chair
			icon_state="chair"
		wallA
			icon_state="wallA"
			density=1
		wallB
			icon_state="wallB"
			density=1
		outside
			icon_state="outside"
			density=1
		bchair
			icon_state="bchair/floor"
		floor
			icon_state="floor"
		fridge1
			icon_state="fridge1"
			density=1
		fridge2
			icon_state="fridge2"
			density=1
		cabinet1
			icon_state="cabinet1"
			density=1
		cabinet2
			icon_state="cabinet2"
			density=1
		stove1
			icon_state="stove1"
			density=1
		stove2
			icon_state="stove2"
			density=1
		sink2
			icon_state="sink2"
			density=1
		sink1
			icon_state="sink1"
			density=1
		sign1
			icon_state="sign1"
			layer = MOB_LAYER+1
		sign2
			icon_state="sign2"
			layer = MOB_LAYER+1
		sign3
			icon_state="sign3"
			layer = MOB_LAYER+1
		sign4
			icon_state="sign4"
			layer = MOB_LAYER+1
		sign5
			icon_state="sign5"
			layer = MOB_LAYER+1
		pipe2
			icon_state="pipe2"
			density=1
		pipe1
			icon_state="pipe1"
			density=1
		doorside
			icon_state="doorside"
			density=1
		pipe3
			icon_state="pipe/doorside"
			density=1
		stuff1
			icon_state="stuff1"
			density=1
		stuff2
			icon_state="stuff2"
			density=1
		stuff3
			icon_state="stuff3"
			density=1
		stuff4
			icon_state="stuff4"
			density=1
		ramen
			icon_state="ramen"
			density=1
		counter
			icon_state="counter"
			density=1
		empty
			icon_state="empty"
			density=1
		stuff5
			icon_state="stuff5"
			density=1
	Shop
		icon='ShopInside.dmi'
		t1
			icon_state="1"
			density = 1
		t2
			icon_state="2"
			density = 1
		t3
			icon_state="3"
			density = 1
		t4
			icon_state="4"
			density = 1
		t5
			icon_state="5"
			density = 1
		t6
			icon_state="6"
			layer=MOB_LAYER+1
		t7
			icon_state="7"
			density = 1
		t8
			icon_state="8"
			density = 1
		t9
			icon_state="9"
			layer=MOB_LAYER+1
		t10
			icon_state="10"
			density = 1
		t11
			icon_state="11"
			density = 1
		t12
			icon_state="12"
			density = 1
		t13
			icon_state="13"
			density = 1
		t14
			icon_state="14"
			opacity=1
			density = 1
		t15
			icon_state="15"
			opacity=1
			density = 1
		t16
			icon_state="16"
			opacity=1
			density = 1
		t17
			icon_state="17"
			opacity=1
			density = 1
		t18
			icon_state="19"
			opacity=1
			density = 1
		t19
			icon_state="20"
			opacity=1
			density = 1
		t20
			icon_state="21"
			density = 1
		t21
			icon_state="22"
			density = 1
		MagicWall
			icon_state="17"
			opacity=1
			density = 0


obj/TreeLeaves
	icon='TreeLeaves.dmi'
	New()
		src.pixel_x=rand(-22,22)
		src.pixel_y=rand(-22,22)
		src.icon_state=pick("1","2","3")
		..()
	/*P1
		icon_state="1"
	P2
		icon_state="2"
	P3
		icon_state="3"*/

turf/Ground
	name=""
	Trees
		layer=MOB_LAYER+70
	//	New()
			//src.dir=pick(NORTH,EAST,WEST,SOUTH)
			//..()
		MidPineTree
			icon='TreeMidd1.dmi'
			icon_state="r"

		MidPineTree2
			icon='TreePine.dmi'
			icon_state="r"
		MidTree2
			icon='Tree2.dmi'
			icon_state="r"
		MidTree3
			icon='Tree3.dmi'
			icon_state="r"
		MidTree4
			icon='Tree4.dmi'
			icon_state="r"
		MidPineTreeEnd
			icon='TreeMidd1.dmi'
			icon_state="end"
		MidPineTreeEnd2
			icon='TreePine.dmi'
			icon_state="end"
		MidTree2End
			icon='Tree2.dmi'
			icon_state="end"
		MidTree3End
			icon='Tree3.dmi'
			icon_state="end"
		MidTree4End
			icon='Tree4.dmi'
			icon_state="end"

		treedead
			icon='IECtrees.dmi'

turf/loltree
	icon='NPTree.dmi'

turf/konohatree
	icon='treekonohagkuretree.png'
	layer=3
turf/konohatree1
	icon='treekonohagkuretree2.png'
	layer=999
turf/Tree1
	icon='Trees.dmi'
	layer=99
	var/
		Color=0
	T1
		icon_state="1"
		density=1
		var/attackable=1
		New()
			..()
			spawn(2)
				if(src.icon=='Trees3.dmi'||src.icon=='Trees2.dmi')
					var/leave=pick(1,2)
					if(leave==1)
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
	T4
		icon_state="4"
		layer=MOB_LAYER+1
		New()
			..()
			src.Color=pick(1,2,3)
			if(src.Color==1)
				for(var/turf/Tree1/T in view(src,1))
					T.icon='Trees2.dmi'
			if(src.Color==2)
				for(var/turf/Tree1/T in view(src,1))
					T.icon='Trees3.dmi'
			if(src.Color==3)
				for(var/turf/Tree1/T in view(src,1))
					T.icon='Trees.dmi'

turf/Tree2
	icon='Trees2.dmi'
	layer=99
	var/
		Color=0
	T1
		icon_state="1"
		density=1
		var/attackable=1
		New()
			..()
			spawn(2)
				if(src.icon=='Trees3.dmi'||src.icon=='Trees2.dmi')
					var/leave=pick(1,2)
					if(leave==1)
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
	T2
		icon_state="2"
		layer=MOB_LAYER+1
	T3
		icon_state="3"
		layer=MOB_LAYER+1
	T4
		icon_state="4"
		layer=MOB_LAYER+1
		New()
			..()
			src.Color=pick(1,2,3)
			if(src.Color==1)
				for(var/turf/Tree1/T in view(src,1))
					T.icon='Trees2.dmi'
			if(src.Color==2)
				for(var/turf/Tree1/T in view(src,1))
					T.icon='Trees3.dmi'
			if(src.Color==3)
				for(var/turf/Tree1/T in view(src,1))
					T.icon='Trees.dmi'
	T5
		icon_state="5"
		layer=MOB_LAYER+1
	T6
		icon_state="6"
		layer=99

turf/Tree3
	icon='Trees3.dmi'
	layer=99
	var/
		Color=0
	T1
		icon_state="1"
		density=1
		var/attackable=1
		New()
			..()
			spawn(2)
				if(src.icon=='Trees3.dmi'||src.icon=='Trees2.dmi')
					var/leave=pick(1,2)
					if(leave==1)
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
						new/obj/TreeLeaves(locate(src.x,src.y,src.z))
	T2
		icon_state="2"
		layer=MOB_LAYER+1
	T3
		icon_state="3"
		layer=MOB_LAYER+1
	T4
		icon_state="4"
		layer=MOB_LAYER+1
		New()
			..()
			src.Color=pick(1,2,3)
			if(src.Color==1)
				for(var/turf/Tree1/T in view(src,1))
					T.icon='Trees2.dmi'
			if(src.Color==2)
				for(var/turf/Tree1/T in view(src,1))
					T.icon='Trees3.dmi'
			if(src.Color==3)
				for(var/turf/Tree1/T in view(src,1))
					T.icon='Trees.dmi'
	T5
		icon_state="5"
		layer=MOB_LAYER+1
	T6
		icon_state="6"
		layer=99
turf/Wood
	icon='Turf.dmi'
	icon_state="wood"
turf/Bridge
	icon='Turf.dmi'
	icon_state="Bridge"

turf/Bench
	Bench
		icon='Turf.dmi'
		icon_state="Bench"





turf/Climbing
	icon='Trees.dmi'
	Tree
		icon_state="7"
		Entered(mob/M)
			if(ismob(M)&&M.Convert)
				M.ontree=1
				M.Tree()
		Exited(mob/M)
			if(ismob(M)&&M.Convert)
				M.ontree=0

mob/proc/Tree()
	if(src.ontree&&!src.KO&&!src.waterproc&&src.Convert)
		src.waterproc=1
		if(src.Chakra > 0)
			if(src.Control >= 100||src.Resistance >= 100)
				if(prob(45))
				//	src.Exp += rand(0.0018,0.027)
					src.Jutsu_Gain()
				var/random=rand(1,20)
				if(prob(75))
					//usr.Exp += rand(0.0018,0.037)
					src.Jutsu_Gain()
				else
					if(random==3)
						//usr.Exp += rand(0.0030,0.038)
						src.Jutsu_Gain()
			else
				src.Chakra -= rand(1,6)
				src.MaxChakra += (1 *0.014)
				src.MaxStamina += (1 *0.014)
				src.Jutsu_Gain()

				//if(prob(45))
				//	src.Exp += rand(0.0018,0.027)
				if(prob(25))
					usr.<<"Your couldn't balance your chakra to your feet and ended up slipping."
					step(usr,SOUTH)
					step(usr,SOUTH)
					step(usr,SOUTH)
					step(usr,SOUTH)
				//if(prob(75))
				//	usr.Exp += rand(0.015,0.020)
				//else
				//	if(random==3)
				//		usr.Exp += rand(0.024,0.035)
		else
			src.Health -= rand(1,3)
			src.Ko()
		src.waterproc=0
		spawn(30)
			src.Tree()
	else
		src.ontree=0


turf/Climbing
	icon='Trees.dmi'
	TreeBottom
		icon_state="8"
		Entered(mob/M)
			if(ismob(M))
				M.ontree=1
				M.Tree()
		Exited(mob/M)
			if(ismob(M))
				M.ontree=0
turf
	Suna
		SunaBuilding
			icon='Sand.dmi'
			density=1
		SunaAcademy
			icon='SunaAcademy.dmi'
			density=1
		c2
			icon='SunaAcademy.dmi'
			icon_state="c2"
		Kagebuild
			icon='kazekagebuild.dmi'
			layer=MOB_LAYER+30
		sunanewbuild
			icon='sunabuilding1.dmi'
			layer=MOB_LAYER+30
		SUNANEWKAGEBG
			icon='Kazekagebg.png'
			layer=MOB_LAYER+30
		SUNANEWKAGEFRONT
			icon='Kazekagefront.png'
	Konoha
		Stand
			icon='Turf.dmi'
			Part1
				icon_state="b1"
				layer=MOB_LAYER+1
			Part2
				icon_state="b2"
				layer=MOB_LAYER+1
			Part3
				icon_state="b3"
				layer=MOB_LAYER+1
			Part4
				icon_state="b4"
				density=1
				layer=MOB_LAYER+1
			Part5
				icon_state="b5"
				density=1
				layer=MOB_LAYER+1
		Building1
			icon='Building1.dmi'
			density=1
		Buildingkiriwall
			icon='kiriwall.dmi'
			density=1
		Buildingsunawall
			icon='sunawall.dmi'
			density=1
		Buildingsuna
			icon='sunabuilding.dmi'
			density=1
		Grave
			icon='Grave.dmi'

		Building3
			icon='Building3.dmi'
			density=1
		Building4
			icon='Building4.dmi'
			density=1
		Building5
			icon='Building5.dmi'
			density=1
		Building6
			icon='Building6.dmi'
			density=1
		Building7
			icon='Building7.dmi'
			density=1
		Building8
			icon='Building8.dmi'
			density=1
		Academy
			icon='Academy.dmi'
			density=1
		AcademyEnt
			density=1
		Roof
			icon='Roof.png'
		newbuilding
			icon='newbuildings.dmi'
			layer=MOB_LAYER+30
		NewsStand1
			icon='newstand.dmi'
			layer=30

		ERA
			icon='Startup.dmi'
			density=1
			Click()
				if(usr.clicked==0)
					usr.clicked=1


		Hospital
			icon='Hospital.dmi'
			density=1
		Shop
			icon='Shop.dmi'
			density=1
		Ramen
			icon='Ramen.dmi'
			density=1
		Kage
			icon='hokagebg.png'
			layer=MOB_LAYER+70
		toi
			icon='templeofironback.png'
			layer=MOB_LAYER+70
		toi1
			icon='templeofironfront.png'
		mizuKage
			icon='mizukagebg.png'
			layer=MOB_LAYER+70
		Kagefront
			icon='kagefront.png'
			layer=2
		kumobuilding
			icon='newsBucketImg.jpg'
		Kage1
			icon='hokage.png'
			layer = 1000
		Police
			icon='Police.png'
			density=1
		Food
			icon='Tea.png'
			density=1
		WeaponShop
			icon='WeaponShop.png'
			density=1
		Floor
			icon='Turf.dmi'
			Stone1
				icon_state="stone1"
			Stone2
				icon_state="stone2"
			Stone3
				icon_state="stone3"
	Fence
		icon='Turf.dmi'
		density=1


	Wall
		icon='Wall.dmi'
		layer= MOB_LAYER+20
	arrowpointer
		icon='arrowpoint.dmi'
		layer= MOB_LAYER+20
	Wallkiri
		icon='Wallkiri.dmi'
		layer= MOB_LAYER+20
	Wallsuna
		icon='Wallsuna.dmi'
		layer= MOB_LAYER+29
	Windows
		icon='windows.dmi'
		density=1
	TreeClimbinga
		icon='Tree.dmi'
		T1
			icon_state="1"
			layer= MOB_LAYER+1
		T2
			icon_state="2"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T3
			icon_state="3"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T4
			icon_state="4"
			layer= MOB_LAYER+1
		T5
			icon_state="5"
			layer= MOB_LAYER+1
		T6
			icon_state="6"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T7
			icon_state="7"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T8
			icon_state="8"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T9
			icon_state="9"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T10
			icon_state="10"
			layer= MOB_LAYER+1
		T11
			icon_state="11"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0

		T12
			icon_state="12"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T13
			icon_state="13"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T14
			icon_state="14"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T15
			icon_state="15"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T16
			icon_state="16"
			layer= MOB_LAYER+1
		T17
			icon_state="17"
			density=1
		T18
			icon_state="18"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T19
			icon_state="19"
			density=1
		T20
			icon_state="20"
			density=1
		T21
			icon_state="21"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T22
			icon_state="22"
			density=1
		T23
			icon_state="23"
			density=1
		T24
			icon_state="24"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T25
			icon_state="25"
			density=1
		T26
			icon_state="26"
			density=1
		T27
			icon_state="27"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T28
			icon_state="28"
			density=1
		T29
			icon_state="29"
			density=0
		T30
			icon_state="30"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T31
			icon_state="31"
			density=0
		T32
			icon_state="32"
			density=0
		T33
			icon_state="33"
			density=0
		T34
			icon_state="34"
			density=0