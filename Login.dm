mob/var/Proffesion
client/Del()
	..()
	if(!src.mob||!src) return
	for(var/mob/M in world)
		if(M.Admin)
			M<< {"<font color=#F88017>[src] just logged <i>out</i>. ([src.mob.client.address])"}
client/New()//big mudkips
	..()
	if(!src.mob||!src) return
	for(var/mob/M in world)
		if(M.Admin)
			M<< {"<font color=#F88017>[src] just logged <i>in</i>. ([src.mob.client.address])"}
mob/var/tmp/autoafk=0
mob/proc/AutoAFK()
	while(src)
		sleep(10)
		if(!client) continue
		if((client.inactivity/10)>=(60*20))
			if(afk||autoafk) continue
			if(invisibility) continue
			hearers() << "[name] has gone AFK." // tells the world that they've gone AFK
			overlays += 'afk.dmi' // overlays the AFK image on player
			autoafk=1 // so it can effect it when they press AFK again
			if(Fishing)
				Fishing=0
				move=1
				src<<output("You were forced to stop fishing!","ICout")
				icon_state=""
			if(Mining)
				Mining=0
				move=1
				src<<output("You were forced to stop mining!","ICout")
				icon_state=""
		else
			if(!autoafk) continue
			hearers() << "[name] is no longer AFK." // tells the world that they arrived back from AFK.
			overlays -= 'afk.dmi' // removes the AFK image.
			autoafk=0

mob/var/tmp/afk=0
mob/verb/AFK()
	if(RecentVerbCheck("AFK", 30,1)) return
	if(!afk&&!autoafk)
		hearers() << "[name] has gone AFK." // tells the world that they've gone AFK
		overlays += 'afk.dmi' // overlays the AFK image on player
		afk=1 // so it can effect it when they press AFK again
		recentverbs["AFK"] = world.realtime
		if(Fishing)
			Fishing=0
			move=1
			src<<output("You were forced to stop fishing!","ICout")
			icon_state=""
		if(Mining)
			Mining=0
			move=1
			src<<output("You were forced to stop mining!","ICout")
			icon_state=""
	else
		hearers() << "[name] is no longer AFK." // tells the world that they arrived back from AFK.
		overlays -= 'afk.dmi' // removes the AFK image.
		afk=0
var/list/Spam=list()
mob/proc/LoadSpam()
	if(src.key in Spam)
		return
	Spam+=src.key
	var/savefile/load=new("Spam")
	load["Spam"]>>Spam
mob/Login()
	//if(ckey. IP=[src].IP del)
	LoginScreen=0
	winset(src, "startup.Creation","is-visible=false")
//	winset(src, "startup.Konoha","is-disabled=true")
//	winset(src, "startup.Kirigakure","is-disabled=true")
	if(prob(50))
		winset(src, "startup.Konoha","is-visible=true")
		winset(src, "startup.Kirigakure","is-visible=false")
//		winset(src, "startup.Konoha","is-disabled=false")
	if(prob(50))
		winset(src, "startup.Konoha","is-visible=false")
		winset(src, "startup.Kirigakure","is-visible=true")
	if(prob(50))
		winset(src, "startup.Konoha","is-visible=false")
		winset(src, "startup.Kirigakure","is-visible=false")
//			winset(src, "startup.Kirigakure","is-disabled=false")
	winset(src,"default","is-maximized=false")
	winset(src,"default","is-visible=true")
	winset(src,"default","can-resize=false")
	winset(src,"default.Startup","is-visible=true")
	winset(src, null, {"
						default.size      = "600x600";
						default.Startup.size      = "600x600";
					"})
	winset(src, null, {"
						default.focus      = "false";
					"})
	winset(src, null, {"
						default.Startup.focus      = "true";
					"})
	winset(src,"spy","is-visible=false")


	src.Mute_Check()
	if(!(key in UnBanables))
		if(client)
			if(Bans)
				if(Bans.Find(client.address)|Bans.Find(key)|Bans.Find(client.computer_id))
					src<< "<font size=3><font color=red>You Have Been Banned."
					src<< "<font size=3><font color=red>(If you feel this was unjust please go to the forums and post under complaints)"
					del(src)
	grabber=""
	grabbee=""
	grabberSTR=""
	displaykey=src.key
	overlays -= 'Swim.dmi'
	overlays -= 'afk.dmi'
	icon_state=""
	loc=locate(37,239,28)
	src.density=1
	spawn()src.Mute_Check()
	spawn()src.LoadSpam()
	AdminCheck()
	AgeConstruct()
	client.show_verb_panel=0
	pixel_y=0
	pixel_x=0
	if(src.key == "Orochimaru1000"||src.key=="")
		src.verbs+=typesof(/mob/Seventh/verb)
	if(!name) del(src)
	//usr.Start()
	//usr.Load()
	..()

mob/Logout()
	//world <<  {"<font color=yellow>Server Information:<font color="#CCCCCC">[usr]([usr.displaykey]) has gone to sleep!"}
	overlays-='afk.dmi'
	overlays -= 'Bubble.dmi'
	overlays -= 'Bubble2.dmi'
	overlays -= 'Rocks.dmi'
	overlays -= 'Gate_2.dmi'
	overlays -= 'Gate_1.dmi'
	sd_SetLuminosity(0)
	for(var/mob/M in world)
		if(src.grabbee==M.name && M.grabber==name)
			viewers(9) << "[src] is forced to release [grabbee]!"
			grabbee= null
			M.grabber= null
			attacking=0
			M.pixel_y=0
			M.pixel_x=0
	Save()
	spawn(25)
		if(src) del(src)
	..()


mob/proc/LoginUpdate()
	for(var/n in loginnotices)
		if(!notices.Find(n))
			var/notice = loginnotices[n]
			if(istext(notice))
				alert(src,notice)
			if(istype(notice,/LoginNotice))
				var/LoginNotice/LN = notice
				LN.act(src)
			notices[n] = notice
var/list/loginnotices = list()
mob/var/list/notices = list()
mob/var/OOCSayOn=1
LoginNotice
	proc
		act(mob/M)
	ClothingClear
		act(mob/M)
			var/clothing=0
			M<<"All the clothing in your inventory have been deleted, and you've been compensated for their value."
			for(var/obj/items/Clothing/O in M)
				if(O.icon!=initial(O.icon))
					del(O)
					clothing++
			for(var/obj/items/Ryo/R in M)
				R.amount+=(clothing*10)
			M.overlays -= M.hair
			M.overlays=null
			M.hair = null
	TravelAppend
		act(mob/M)
			M.LastTravel=list("Day"=0,"Month"=0,"Year"=0)
	PerkUpdate
		act(mob/M)
			M<<"Some of your perks may have been updated to reflect new changes."
			for(var/obj/Perk/P in M)
				if(P.name=="Daft Handseals")
					P.name="Deft Handseals"
				if(P.name=="Fast")
					P.presetnote="This perk adds one tile to your OOC movement range."
				if(P.name=="Very Fast")
					P.presetnote="This perk adds two tiles to your OOC movement range."
				if(P.name=="Extremely Fast")
					P.presetnote="This perk adds three tiles to your OOC movement range."
				if(P.name=="Bullet")
					P.presetnote="This perk adds four tiles to your OOC movement range."
				if(P.name=="Scorch Elemental Training Level 1")
					P:presetdescription="This user is a rookie in their elemental training. They are capable of harnessing it's nature, but suffer significant chakra loss."
				if(P.name=="Earth Elemental Training Level 1")
					P:presetdescription="This user is a rookie in their elemental training. They are capable of harnessing it's nature, but suffer significant chakra loss."
				if(P.name=="Water Elemental Training Level 1")
					P:presetdescription="This user is a rookie in their elemental training. They are capable of harnessing it's nature, but suffer significant chakra loss."
				if(P.name=="Wind Elemental Training Level 1")
					P:presetdescription="This user is a rookie in their elemental training. They are capable of harnessing it's nature, but suffer significant chakra loss."
				if(P.name=="Lightning Elemental Training Level 1")
					P:presetdescription="This user is a rookie in their elemental training. They are capable of harnessing it's nature, but suffer significant chakra loss."
				if(P.name=="Fire Elemental Training Level 1")
					P:presetdescription="This user is a rookie in their elemental training. They are capable of harnessing it's nature, but suffer significant chakra loss."
				if(P.name=="Explosion Elemental Training Level 1")
					P:presetdescription="This user is a rookie in their elemental training. They are capable of harnessing it's nature, but suffer significant chakra loss."
				if(P.name=="Ice Elemental Training Level 1")
					P:presetdescription="This user is a rookie in their elemental training. They are capable of harnessing it's nature, but suffer significant chakra loss."
				if(P.name=="Storm Elemental Training Level 1")
					P:presetdescription="This user is a rookie in their elemental training. They are capable of harnessing it's nature, but suffer significant chakra loss."

				if(P.name=="Earth Elemental Training Level 2")
					P:presetdescription="This individual is highly trained in utilizing their respective nature. They are capable of unleashing this element at full power, without significant chakra loss!"
				if(P.name=="Water Elemental Training Level 2")
					P:presetdescription="This individual is highly trained in utilizing their respective nature. They are capable of unleashing this element at full power, without significant chakra loss!"
				if(P.name=="Wind Elemental Training Level 2")
					P:presetdescription="This individual is highly trained in utilizing their respective nature. They are capable of unleashing this element at full power, without significant chakra loss!"
				if(P.name=="Lightning Elemental Training Level 2")
					P:presetdescription="This individual is highly trained in utilizing their respective nature. They are capable of unleashing this element at full power, without significant chakra loss!"
				if(P.name=="Fire Elemental Training Level 2")
					P:presetdescription="This individual is highly trained in utilizing their respective nature. They are capable of unleashing this element at full power, without significant chakra loss!"
				if(P.name=="Explosion Elemental Training Level 2")
					P:presetdescription="This individual is highly trained in utilizing their respective nature. They are capable of unleashing this element at full power, without significant chakra loss!"
				if(P.name=="Ice Elemental Training Level 2")
					P:presetdescription="This individual is highly trained in utilizing their respective nature. They are capable of unleashing this element at full power, without significant chakra loss!"
				if(P.name=="Storm Elemental Training Level 2")
					P:presetdescription="This individual is highly trained in utilizing their respective nature. They are capable of unleashing this element at full power, without significant chakra loss!"

				if(P.name=="Earth Elemental Training Level 3")
					P.presetdescription="This individual is a master of their elemental affinity. They are capable of unleashing every aspect of their nature, and with it comes the dominancy of years of training. Their power is significantly increased, all extra chakra conversion null and void."
				if(P.name=="Water Elemental Training Level 3")
					P.presetdescription="This individual is a master of their elemental affinity. They are capable of unleashing every aspect of their nature, and with it comes the dominancy of years of training. Their power is significantly increased, all extra chakra conversion null and void."

				if(P.name=="Wind Elemental Training Level 3")
					P.presetdescription="This individual is a master of their elemental affinity. They are capable of unleashing every aspect of their nature, and with it comes the dominancy of years of training. Their power is significantly increased, all extra chakra conversion null and void."

				if(P.name=="Lightning Elemental Training Level 3")
					P.presetdescription="This individual is a master of their elemental affinity. They are capable of unleashing every aspect of their nature, and with it comes the dominancy of years of training. Their power is significantly increased, all extra chakra conversion null and void."

				if(P.name=="Fire Elemental Training Level 3")
					P.presetdescription="This individual is a master of their elemental affinity. They are capable of unleashing every aspect of their nature, and with it comes the dominancy of years of training. Their power is significantly increased, all extra chakra conversion null and void."

				if(P.name=="Explosion Elemental Training Level 3")
					P.presetdescription="This individual is a master of their elemental affinity. They are capable of unleashing every aspect of their nature, and with it comes the dominancy of years of training. Their power is significantly increased, all extra chakra conversion null and void."

				if(P.name=="Ice Elemental Training Level 3")
					P.presetdescription="This individual is a master of their elemental affinity. They are capable of unleashing every aspect of their nature, and with it comes the dominancy of years of training. Their power is significantly increased, all extra chakra conversion null and void."

				if(P.name=="Storm Elemental Training Level 3")
					P.presetdescription="This individual is a master of their elemental affinity. They are capable of unleashing every aspect of their nature, and with it comes the dominancy of years of training. Their power is significantly increased, all extra chakra conversion null and void."
