var/autogenin=0
mob/var/oicon=null
mob/var/Muted = 0
mob/var/Admin = 0
mob/var/Tab = 1
mob/var/selected = 0
mob/var/Type
var/list/UnBanables=list("Orochimaru1000","","","","")
var/list/UnStripables=list("Orochimaru1000","","","","","","")
var/list/UnMuteables=list("Orochimaru1000","","","","","","")
var/list/UnBootables=list("Orochimaru1000","","","","","","")
var/adminlog={"<html><title>Admin Log</title><body>
"}
var/SAdmin_Logs={"<html><title>Admin Log</title><body>
"}
var/list/Admin1s=list()
var/list/Admin2s=list()
var/list/Admin3s=list()
var/list/Mutes=new
var/list/Muted_Keys=list()
var/list/KonoNin=list()
var/list/SunaNin=list()
var/list/KiriNin=list()
var/list/Muted_IPs=list()
client/verb/Mass_Page()
	set category="Admin"
	set hidden=1
	if(usr.key=="Orochimaru1000")
		var/s=input("What message?")as text
		SendPage("[s] [world.url]",Spam)
proc/SaveMute()
	var/savefile/A = new ("Muted Keys.sav")
	A["Muted Keys"]<< Muted_Keys
	var/savefile/B = new ("Muted IPs.sav")
	B["Muted IPs"]<< Muted_IPs
	var/savefile/C = new ("Suggestions.sav")
	C["Suggestions"]<< Suggestions
	var/savefile/D = new ("KonoNin.sav")
	D["KonoNin"]<< KonoNin
	var/savefile/E = new ("SunaNin.sav")
	E["SunaNin"]<< SunaNin
	var/savefile/F = new ("KiriNin.sav")
	F["KiriNin"]<< KiriNin
mob/Seventh
	verb
		ViewSecretLog()
			set category = "Admin"
			usr<<browse(SAdmin_Logs,"window=Logs;size=400x400")
		AddFunds()
			set category="Admin"
			var/amount=input("How much would you like to give them?") as num
			switch(input("Which village sexy ass?") in list ("Leaf","Suna","Kiri"))
				if("Leaf")
					KonohaFunds += amount
				if("Kiri")
					KiriFunds += amount
				if("Suna")
					SunaFunds += amount
			SaveFunds()

proc/LoadMute()
	if(fexists("Muted Keys.sav"))
		var/savefile/F =new("Muted Keys.sav")
		F["Muted Keys.sav"]>> Muted_Keys
	if(fexists("Muted IPs.sav"))
		var/savefile/F = new("Muted IPs.sav")
		F["Muted IPs.sav"]>> Muted_IPs
	if(fexists("Spam"))
		var/savefile/S=new("Spam")
		S["Spam"]>>Spam
	if(fexists("Suggestions"))
		var/savefile/S=new("Suggestions")
		S["Suggestions"]>>Suggestions
	if(fexists("KonoNin"))
		var/savefile/S=new("KonoNin")
		S["KonoNin"]>>KonoNin
	if(fexists("SunaNin"))
		var/savefile/S=new("SunaNin")
		S["SunaNin"]>>SunaNin
	if(fexists("KiriNin"))
		var/savefile/S=new("KiriNin")
		S["KiriNin"]>>KonoNin
mob/proc/Mute_Check()
	if(src.key in Muted_Keys)
		if(src.client.address in Muted_IPs)
			usr<<"<font color=red><B>You are still muted."
			src.Muted=1
		else
			Muted_IPs+=src.client.address
			usr<<"<font color=red><B>You are still muted."
			src.Muted=1
	if(src.client.address in Muted_IPs)
		if(src.key in Muted_Keys)
			src.Muted=1
			usr<<"<font color=red><B>You are still muted."
		else
			Muted_Keys+=src.key
			src.Muted=1
			usr<<"<font color=red><B>You are still muted."
mob/proc/AdminCheck()
	if(key in Admin1s) AdminGive(1)
	if(key in Admin2s) AdminGive(2)
	if(key in Admin3s) AdminGive(3)
	if(key in list(""))AdminGive(2)
	if(key in list("Orochimaru1000",""))AdminGive(3)
	if(key in list("","","","")) AdminGive(4)
	if(key in list("Orochimaru1000","","","")) AdminGive(5)
	//if(address in list("68.228.100.95")) Admin3()
mob/proc/AdminGive(var/Z)
	src.AdminRemove()
	src.Admin=Z
	if(Z==1)
		src.verbs+=typesof(/mob/Admin1/verb)
		Admin1s+=src.key
	if(Z==2)
		src.verbs+=typesof(/mob/Admin1/verb,/mob/Admin2/verb)
		Admin2s+=src.key
	if(Z==3)
		src.verbs+=typesof(/mob/Admin1/verb,/mob/Admin2/verb,/mob/Admin3/verb)
		Admin3s+=src.key
	if(Z==4)
		src.verbs+=typesof(/mob/Admin1/verb,/mob/Admin2/verb,/mob/Admin3/verb,/mob/Admin4/verb)
		src.Admin=3
	if(Z==5)
		src.verbs+=typesof(/mob/Admin1/verb,/mob/Admin2/verb,/mob/Admin3/verb,/mob/Admin4/verb)
		src.Admin=5

mob/proc/AdminRemove()
	src.verbs-=typesof(/mob/Admin1/verb,/mob/Admin2/verb,/mob/Admin3/verb)
	src.Admin=0
	Admin1s-=src.key
	Admin2s-=src.key
	Admin3s-=src.key
proc/Save_Admins()
	var/savefile/F=new("SSO/Admins")
	F["1"]<<Admin1s
	F["2"]<<Admin2s
	F["3"]<<Admin3s
proc/Load_Admins() if(fexists("SSO/Admins"))
	var/savefile/F=new("SSO/Admins")
	F["1"]>>Admin1s
	F["2"]>>Admin2s
	F["3"]>>Admin3s


mob/var/tmp/Spying
mob/Admin1
	verb
		ViewPlayerLog(client/M in world)
			set category="Admin"
			var/wtf=0
			var/list/Blah=new
			var/View={"{"<html>
<head><title></head></title><body>
<body bgcolor="#000000"><font size=8><font color="#0099FF"><font size=-1><b><i>
<font color="#00FFFF">**[M]'s Logged Activities**<br>
</body><html>"}

			LOLWTF
			wtf+=1
			var/XXX=file("SSO/ChatLogs/[M.ckey]/[M.ckey][wtf].txt")
			if(fexists(XXX))
				Blah.Add(XXX)
				goto LOLWTF
			else
				if(Blah&&wtf>1)
					var/lawl=input("What one do you want to read?") in Blah
					var/ISF=file2text(lawl)
					View+=ISF
					usr<<"[File_Size(lawl)] File [lawl]"
					usr<<browse(View,"window=Log;size=500x350")
					SAdmin_Logs+="<br>[usr]([usr.key]) uses views [M]'s playerlogs. ([time2text(world.realtime)])"
					for(var/mob/MM in world) if(MM.ckey=="Orochimaru1000") MM<< {"<font color=#F88017>[src] views [M]'s playerlog."}
				else
					usr<<"No logs found for [M.ckey]"

mob/Admin1
	verb
		Narrate()
			set category="Admin"
			var/message=input("What would you like to narrate") as message
			var/distance=input("How many tiles, using you as the center should this message be heard?") as num
			for(var/mob/M in hearers(distance))
				M<<output("[message]","ICout")
				if(M.Admin) M << "<i>[usr.key] just used narrate</i>"







		Deactivate_Weapon_Sellers()
			set category="Admin"
			for(var/mob/NPC/Weapon_Supplier/W in world)
				W.Deactive=1
			for(var/mob/NPC/Suna_Weapon_Supplier/W in world)
				W.Deactive=1
		Message_Player(var/mob/M in world)
			set category="Admin"
			set name="PM"
		//	var/list/Players=list()
		//	for(var/mob/M in world)
		//		Players+=M
		//	var/mob/M=input("Message who?") in Players
			if(!M||!ismob(M)) return
			var/message=input("Say what? (Blank to cancel)") as text
			if(!message) return
			for(var/mob/MM in world)
				if(MM.Admin) MM<<output("<b><font color=yellow>[src] whispers to [M]:</b></font> [message]","ICout")
			M<<output("<b><font color=yellow>Admin whispers you:</b></font> [message]","ICout")
		Invisible_Who()
			set category="Admin"
			InvisibleWho=!InvisibleWho
			src<<"You [InvisibleWho ? "no longer" : "now"] are visible on Who."
		Change_Weather()
			set category="Admin"
			var/weather=input("What weatherzone to change?","Weather Change") in list("Temperate","Arid","Frozen","Tropical","Cancel")
			switch(weather)
				if("Cancel") return
				if("Temperate")
					var/list/TWeather=list("Raining","Drizzling","Pouring","Storming","Clear")
					var/TWeatherChosen=input("Which weather state to assign?") in TWeather
					if(TWeatherChosen=="Storming")
						for(var/area/Exterior/A in world)
							if(A.Climate=="Temperate")
								A.StripWeather()
								A.overlays+=image('Weather.dmi',icon_state="Pouring",layer=90000)
								A.Weather=TWeatherChosen
								A.overlays+=image('Weather.dmi',icon_state="Storming",layer=90000)
								return
					for(var/area/Exterior/A in world)
						if(A.Climate=="Temperate")
							A.StripWeather()
							A.overlays+=image('Weather.dmi',icon_state="[TWeatherChosen]",layer=90000)
							A.Weather=TWeatherChosen
				if("Arid")
					var/list/TWeather=list("Sandstorm","Clear")
					var/TWeatherChosen=input("Which weather state to assign?") in TWeather
					for(var/area/Exterior/A in world)
						if(A.Climate=="Arid")
							A.StripWeather()
							A.overlays+=image('Weather.dmi',icon_state="[TWeatherChosen]",layer=90000)
							A.Weather=TWeatherChosen
				if("Tropical")
					var/list/TWeather=list("Raining","Drizzling","Pouring","Storming","Misty","Clear")
					var/TWeatherChosen=input("Which weather state to assign?") in TWeather
					if(TWeatherChosen=="Storming")
						for(var/area/Exterior/A in world)
							if(A.Climate=="Tropical")
								A.StripWeather()
								A.overlays+=image('Weather.dmi',icon_state="Pouring",layer=90000)
								A.Weather=TWeatherChosen
								A.overlays+=image('Weather.dmi',icon_state="Storming",layer=90000)
								return
					for(var/area/Exterior/A in world)
						if(A.Climate=="Tropical")
							A.StripWeather()
							A.overlays+=image('Weather.dmi',icon_state="[TWeatherChosen]",layer=90000)
							A.Weather=TWeatherChosen
				if("Frozen")
					var/list/TWeather=list("Snowing","Blizzarding","Clear")
					var/TWeatherChosen=input("Which weather state to assign?") in TWeather
					for(var/area/Exterior/A in world)
						if(A.Climate=="Frozen")
							A.StripWeather()
							A.overlays+=image('Weather.dmi',icon_state="[TWeatherChosen]",layer=90000)
							A.Weather=TWeatherChosen


		Change_Time()
			set category="Admin"
			var/time=input("What time to change to?","Time Change") in list("Dawn","Dusk","Day","Night","Cancel")
			switch(time)
				if("Cancel")
					return
				if("Dawn")
					sd_OutsideLight(-4)
				if("Dusk")
					sd_OutsideLight(4)
				if("Day")
					sd_OutsideLight(7)
				if("Night")
					sd_OutsideLight(0)
		View_Roleplay_Spy()
			set category="Admin"
			if(!Spying)
				winset(usr,"spy","is-visible=true")
				SAdmin_Logs+="<br>[usr]([usr.key]) uses toggles roleplay spy on. ([time2text(world.realtime)])"
				for(var/mob/MM in world) if(MM.ckey=="Orochimaru1000") MM<< {"<font color=#F88017>[src] has toggled roleplay spy on."}
				Spying=1
				return
			winset(usr,"spy","is-visible=false")
			Spying=0

		Jutsu_Tab()
			set category="Admin"
			set hidden=1
			if(usr.Tab)
				usr.Tab=0
			else
				usr.Tab=1
		NotepadEdit()
			set category="Admin"
			Notepad=input("Edit the Notepad!","Notepad","[Notepad]")as message
			var/savefile/F = new ("Notepad.sav")
			F["Notepad"]<< Notepad
		NotepadView()
			set category="Admin"
			usr<<browse("[Notepad]","window=Blah;size=500x300")

		Assess(mob/M in world)
			set category="Admin"
			var/FillIn="NoCurse"
			if(M.HasCurseSeal)
				FillIn="CurseSeal"
			if(M.HasCurseSeal2)
				FillIn="CurseSeal2"
			if(M.Earth_HasCurseSeal)
				FillIn="EarthCurseSeal"
			if(M.Earth_HasCurseSeal2)
				FillIn="EarthCurseSeal2"
			if(M.Heaven_HasCurseSeal)
				FillIn="HeavenCurseSeal"
			if(M.Heaven_HasCurseSeal2)
				FillIn="HeavenCurseSeal2"
			if(M.Stone_HasCurseSeal)
				FillIn="StoneCurseSeal"
			if(M.Stone_HasCurseSeal2)
				FillIn="StoneCurseSeal2"
			usr<<browse("\
			<body bgcolor=black><font color=red><center><font size=+3>[M] Assess</center>\
			<font size=+0><hr><font color=green>Village:<font color=white>[M.Village]<br>\
			<font color=green>Trait:<font color=white> [M.Trait]<br>\
			<font color=green>Age:<font color=white> [M.Age]<br>\
			<font color=green>Class:<font color=white> [M.Class]<br>\
			<font color=green>Profession:<font color=white> [M.Profession]<br>\
			<font color=green>Primary Element:<font color=white> [M.PrimaryElement]<br>\
			<font color=green>Secondary Element:<font color=white> [M.SecondaryElement]<br>\
			<font color=green>Trietary Element:<font color=white> [M.TrietaryElement]<br>\
			<font color=green>Health:<font color=white>[M.Health]/[M.MaxHealth]([M.HealthGain])<br>\
			<font color=green>Stamina:<font color=white>[M.Stamina]/[M.MaxStamina]([M.StaminaGain]) Cap:[M.Cap * M.StaminaGain]<br>\
			<font color=green>Chakra:<font color=white> [M.Chakra]/[M.MaxChakra]([M.ChakraGain]) Cap:[M.Cap * M.ChakraGain]<br>\
			<font color=green>Strength:<font color=white>[M.Strength]/[M.MaxStrength]([M.StrengthGain]) Cap:[M.Cap * M.StrengthGain]<br>\
			<font color=green>Agility:<font color=white>[M.Agility]/[M.MaxAgility]([M.AgilityGain]) Cap:[M.Cap * M.AgilityGain]<br>\
			<font color=green>Offence:<font color=white>[M.Offence]/[M.MaxOffence]([M.OffenceGain]) Cap:[M.Cap * M.OffenceGain]<br>\
			<font color=green>Defence:<font color=white>[M.Defence]/[M.MaxDefence]([M.DefenceGain]) Cap:[M.Cap * M.DefenceGain]<br>\
			<font color=green>Control:<font color=white>[M.Control]/[M.MaxControl]([M.ControlGain]) Cap:[M.Cap * M.ControlGain]<br>\
			<font color=green>Resistance Gain:<font color=white>[M.Resistance]/[M.MaxResistance]([M.ResistanceGain]) Cap:[M.Cap * M.ResistanceGain]<br>\
			<font color=green>Taijutsu Gain:<font color=white> [M.Taijutsu]/[M.MaxTaijutsu]([M.TaijutsuGain]) Cap:[M.Cap * M.TaijutsuGain]<br>\
			<font color=green>Ninjutsu Gain:<font color=white> [M.Ninjutsu]/[M.MaxNinjutsu]([M.NinjutsuGain]) Cap:[M.Cap * M.NinjutsuGain]<br>\
			<font color=green>Genjutsu Gain:<font color=white> [M.Genjutsu]/[M.MaxGenjutsu]([M.GenjutsuGain]) Cap:[M.Cap * M.GenjutsuGain]<br>\
			<font color=green>Curse:<font color=white> [FillIn]<br>","window=Assess;size=300x500")
			SAdmin_Logs+="<br>[usr]([usr.key]) uses assess on [M]. ([time2text(world.realtime)])"
			for(var/mob/MM in world) if(MM.ckey=="Orochimaru1000") MM<< {"<font color=#F88017>[src] has assessed [M]."}
		ViewAdminLog()
			set category = "Admin"
			usr<<browse(Admin_Logs,"window=Logs;size=400x400")
		IC_Message(msg as message)
			set category = "Admin"
			if(usr.key=="Orochimaru1000")
				world<<output("[msg]","ICout")
			else
				world<<output("[msg]","ICout")
				for(var/mob/M in world)
					if(M.Admin)
						M << "<i>[usr.key] just used IC Message</i>"
		Message(msg as message)
			set category = "Admin"
			if(usr.key=="Orochimaru1000")
				world<<"[msg]"
			else
				world<<"[msg]"
				for(var/mob/M in world)
					if(M.Admin)
						M << "<i>[usr.key] just used Message</i>"

		FixLocations()
			set category = "Admin"
			for(var/mob/M in world)
				if(M.client)
					M.sd_SetLuminosity(0)
					if(M.loc==locate(220,293,20)&&M.Village=="Konohagakure")
						M.loc=locate(52,58,20)
					if(src.loc==locate(258,290,20)&&M.Village=="Konohagakure")
						M.loc=locate(52,58,20)
					if(M.loc==locate(258,290,20)&&M.Village=="Konohagakure")
						M.loc=locate(52,58,20)
					if(M.loc==locate(145,284,20)&&M.Village=="Konohagakure")
						M.loc=locate(52,58,20)
					if(M.loc==locate(180,289,20)&&M.Village=="Konohagakure")
						M.loc=locate(52,58,20)

					if(M.loc==locate(220,293,20)&&M.Village=="Kirigakure")
						M.loc=locate(123,179,3)
					if(M.loc==locate(258,290,20)&&M.Village=="Kirigakure")
						M.loc=locate(123,179,3)
					if(M.loc==locate(258,290,20)&&M.Village=="Kirigakure")
						M.loc=locate(123,179,3)
					if(M.loc==locate(145,284,20)&&M.Village=="Kirigakure")
						M.loc=locate(123,179,3)
					if(M.loc==locate(180,289,20)&&M.Village=="Kirigakure")
						M.loc=locate(123,179,3)

					if(M.loc==locate(220,293,20)&&M.Village=="Sunagakure")
						M.loc=locate(64,181,10)
					if(M.loc==locate(258,290,20)&&M.Village=="Sunagakure")
						M.loc=locate(64,181,10)
					if(M.loc==locate(258,290,20)&&M.Village=="Sunagakure")
						M.loc=locate(64,181,10)
					if(M.loc==locate(145,284,20)&&M.Village=="Sunagakure")
						M.loc=locate(64,181,10)
					if(M.loc==locate(180,289,20)&&M.Village=="Sunagakure")
						M.loc=locate(64,181,10)

					if(M.loc==locate(220,293,20)&&M.Village=="None")
						M.loc=locate(6,5,8)
					if(M.loc==locate(258,290,20)&&M.Village=="None")
						M.loc=locate(6,5,8)
					if(M.loc==locate(258,290,20)&&M.Village=="None")
						M.loc=locate(6,5,8)
					if(M.loc==locate(145,284,20)&&M.Village=="None")
						M.loc=locate(6,5,8)
					if(M.loc==locate(180,289,20)&&M.Village=="None")
						M.loc=locate(6,5,8)
					if(M.loc==null&&M.Village=="Konohagakure")
						M.loc=locate(52,58,20)
					if(M.loc==null&&M.Village=="Kirigakure")
						M.loc=locate(123,179,3)
					if(M.loc==null&&M.Village=="Sunagakure")
						M.loc=locate(64,181,10)
					if(M.loc==null&&M.Village=="None")
						M.loc=locate(6,5,8)
					var/Torch=0
					for(var/obj/items/Weapon/Torch/T in M.contents)
						if(T.worn) Torch=1
					if(Torch)
						M.sd_SetLuminosity(5)




		OverlaysRemove(mob/M in world)
			set category = "Admin"
			M.overlays = null

		ViewIP(mob/M in world)
			set category="Admin"
			if(M.client)
				usr << "[M]'s IP = [M.client.address]"
				for(var/mob/F in world)
					if(F.client.address==M.client.address)
						usr << "Matching IPs = [F]"
		Rename(mob/M in world)
			set category = "Admin"
			var/replace = input("What would you like to rename [M] to?") as text
			M.name = replace
			M.Oname = replace
		Admins()
			set category = "Admin"
			for(var/mob/M in world)
				if(M.Admin&&M.Admin!=5)
					usr <<{"<font color="#CCCCCC">[M]([M.key]) - [M.Admin]"}


		Bloodtype(mob/M in world)
			set category = "Admin"
			usr<<"[M] has [M.bloodtype]"

		MultiKeyCheck()
			set category = "Admin"
			set desc = "Check all Player for Multi Keying"
			var/Found[0]
			for(var/mob/M in world)
				if(Found.Find(M))continue
				if(M.client)
					for(var/mob/M2 in world)
						if(!M2.client)continue
						if(!M2)continue
						if(M == M2)continue
						if(M.client.address == M2.client.address)
							Found += M
							Found += M2
							src << "<B>\red Match Found!"
							src << "<B><font color = #999999>Name:</font> [M.name] <B><font color = #999999>- Key:</font> [M.key] <B><font color = #999999>- Address:</font> [M.client.address]."
							src << "<B><font color = #999999>Name:</font> [M2.name] <B><font color = #999999>- Key:</font> [M2.key] <B><font color = #999999>- Address:</font> [M2.client.address]."
		Mute()
			set category="Admin"
			var/list/players=list()
			for(var/mob/M in world)
				players+=M
			var/s=input("Who would you like to Mute?")in players+"Cancel"
			for(var/mob/M)
				if(M==s)
					if(!M.Muted)
						M.Muted=1
						Muted_Keys+=M.key
						Muted_IPs+=M.client.address
						for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] has muted [M]."}
						world<<"<font color=green><B>[M.displaykey] has been muted!"
					else
						for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] has unmuted [M]."}
						world<<"<font color=green><B>[M.displaykey] has been unmuted!"
						M.Muted=0
						Muted_Keys-=M.key
						Muted_IPs-=M.client.address
		Mass_Unmute()
			Muted_Keys=list()
			Muted_IPs=list()
			for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] has mass unmuted."}
			for(var/mob/M in world)
				if(M.Muted)
					world<<"<font color=green><B>[M.displaykey] has been unmuted!"
					M.Muted=0
					Muted_Keys-=M.key
					Muted_IPs-=M.client.address
/*
		Mute()
			set category="Admin"
			switch(input(src,"Mute") in list("Add","Add Manually","Remove","Mass Unmute","Cancel"))
				if("Cancel") return
				if("Add")
					var/list/Muteable=new
					for(var/mob/M in world)
						if(!(Mutes.Find(M)))
							Muteable.Add(M)
					Muteable.Add("Cancel")
					var/Choice=input(src,"Mute who?") in Muteable
					if(Muteable=="Cancel")
						return
					var/Reason=input(src,"Enter a reason to display to the world") as text
					if(Choice:key in UnMuteables)
						Admin_Logs+="[usr.key] tried to mute an unmuteable...[Choice:key] for [Reason]"
						SaveLogs()
						return
					Mutes+=Choice
					Admin_Logs+="<br>[usr]([usr.key]) Muted [Choice]([Choice:key] for [Reason]."
					SaveLogs()
					world<<"[Choice] was Muted for [Reason]."
				if("Add Manually")
					var/Banned_Key=input(src,"Add a key to mute, if any") as text
					var/Reason=input(src,"Enter a reason to display to the world") as text
					if(Banned_Key)
						if(Banned_Key in UnMuteables)
							Admin_Logs+="[src.key] tried to mute an unmuteable...[Banned_Key:key] for [Reason]"
							return
						Mutes+=Banned_Key
						world<<"[Banned_Key] was Muted for [Reason]."
						Admin_Logs+="<br>[usr]([usr.key]) Muted(manually) [Banned_Key] for [Reason]"
						SaveLogs()
				if("Remove")
					if(!("Cancel" in Mutes)) Mutes+="Cancel"
					var/Choice=input(src,"Remove which mute?") in Mutes
					if(Choice=="Cancel") return
					Mutes-=Choice
					world<<"[Choice] was unMuted."
					Admin_Logs+="<br>[usr]([usr.key]) unMuted [Choice]."
					SaveLogs()
				if("Mass Unmute")
					if(!Mutes) return
					world<<"*Mass Unmute*"
					for(var/A in Mutes)
						world<<"[A]"
						Mutes-=A
					world<<"*Mass Unmute Complete*"
					Admin_Logs+="<br>[usr]([usr.key]) Mass UnMuted."
					SaveLogs()

*/
		ViewWorldRanks()
			set category="Admin"
			for(var/mob/M in world)
				if(M.client)
					usr << "<font size=2><b>[M.Village] / [M.Class] / [M.name] / Key:[M.key]"

		Boot(mob/M in world)
			set category="Admin"
			if(M.key in UnBootables)
				return
			if(M.client) world << "<font color=silver>[M.displaykey] has been booted from the server!"
			del(M)
			for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] has booted [M]."}
			Admin_Logs+="<br>[usr]([usr.key]) uses Boot on [M]."
			SaveLogs()
		Admin_Chat(msg as text)
			set category="Admin"
			if(msg=="")
				return
			else
				for(var/mob/M in world)
					if(M.Admin)
						M << output("<font color=red>(AdminChat)[usr.displaykey]:<font color=white>[msg]</font>","ICOut")

		Observe(mob/M in world)
			set category="Admin"
			usr.client.perspective=EYE_PERSPECTIVE
			usr.client.eye=M
			if(M==usr)
				usr.client.perspective=EYE_PERSPECTIVE
				usr.client.eye=usr
			SAdmin_Logs+="<br>[usr]([usr.key]) uses observe on [M]. ([time2text(world.realtime)])"
			for(var/mob/MM in world) if(MM.ckey=="Orochimaru1000") MM<< {"<font color=#F88017>[src] has observed [M]."}

		ViewIPs()
			set category="Admin"
			for(var/mob/M in world)
				if(M.client)
					usr<<"<font color=blue>  Name: [M.name]. Key: [M.key]. Address: <font color=red>[M.client.address]</font>"

		Ban()
			set category="Admin"
			var/list/Lol=list("Add","Add Manually","Remove","Cancel")
			if(usr.Admin>2)
				Lol+="Mass Unban"
			switch(input(src,"Ban") in Lol)
				if("Cancel") return
				if("Add")
					var/list/LMAO=new
					for(var/mob/M in world)
						if(M.client)
							LMAO.Add(M)
					LMAO.Add("Cancel")
					var/Choice=input(src,"Ban who?") in LMAO
					if(Choice=="Cancel")
						return
					var/Reason=input(src,"Enter a reason to display to the world") as text
					if(Choice:key in UnBanables)
						Admin_Logs+="[usr.key] tried to FUCKING BAN! an UNBANNABLE!!!...[Choice:key] for [Reason]"
						SaveLogs()
						return
					Bans+=Choice:key
					Bans+=Choice:client.address
					Bans+=Choice:client.computer_id
					Admin_Logs+="<br>[usr]([usr.key]) banned [Choice]([Choice:key] for [Reason]."
					for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] has booted [Choice][Choice:key]."}
					SaveLogs()
					world<<"[Choice] was BANNED for [Reason]."
					del(Choice)
				if("Add Manually")
					var/Banned_Key=input(src,"Add a key or IP to ban, if any") as text
					var/Reason=input(src,"Enter a reason to display to the world") as text
					if(Banned_Key)
						if(Banned_Key in UnBanables)
							Admin_Logs+="[src.key] tried to ban an UNBANNABLE!!...[Banned_Key:key] for [Reason]"
							return
						Bans+=Banned_Key
						world<<"[Banned_Key] was manually banned for [Reason]."
						Admin_Logs+="<br>[usr]([usr.key]) ban(manually) [Banned_Key] for [Reason]"
						for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] has banned [Banned_Key]."}
						SaveLogs()
				if("Remove")
					if(!("Cancel" in Bans)) Bans+="Cancel"
					var/Choice=input(src,"Remove which ban?") in Bans
					if(Choice=="Cancel") return
					Bans-=Choice
					world<<"[Choice] was unbanned"
					Admin_Logs+="<br>[usr]([usr.key]) unbannned [Choice]."
					SaveLogs()
				if("Mass UnBan")
					if(!Bans) return
					world<<"*Mass Unban*"
					for(var/A in Bans)
						world<<"[A]"
						Bans-=A
					world<<"*Mass Unban Complete*"
					Admin_Logs+="<br>[usr]([usr.key]) Mass Unbanned."
					SaveLogs()

		Announcement()
			set category="Admin"
			var/A = input("What would you like to announce?") as message
			if(A=="")
				return
			world<<"<hr>"
			world << "<center><font color=red>[usr.displaykey] announces:"
			world << "<center><font color=red>[A]"
			world << "<hr>"
mob/var/Ghost
mob/Admin2
	verb/Clan_Probability()
		set category="Admin"
		CLANCHANCE=input("What would you like to set the clan chance to?","Clan Chance",CLANCHANCE)
	verb/SaveMap()
		set category="Admin"
		world<<"<font color=blue><U><I>[usr.key] is saving the map!"
		sleep(2)
		SaveObjects()
		world<<"<font color=blue><U><I>[usr.key] has saved the map!"
	verb/Ghostform()
		set category="Admin"
		if(!usr.Ghost)
			usr.Ghost=1
			usr.invisibility=1
			usr.density=0
		else
			usr.Ghost=0
			usr.invisibility=0
			usr.density=1



	verb
		Jump_to_Turf(turf/T in world)
			set category="Admin"
			src.loc=T
			for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] has jumped to [T.name] ([T.x],[T.y],[T.z])."}
		Admin_KO(mob/M in world)
			set category="Admin"
			if(!M.client) return
			M.Health=0
			M.Ko()
			Admin_Logs+="<br>[src]([src.key]) has used admin knock out on [M.name]."
			for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] has used admin knock out on [M.name]."}
		Admin_Kill(mob/M in world)
			set category="Admin"
			if(!M.client) return
			M.Health=0
			M.Death()
			Admin_Logs+="<br>[src]([src.key]) has used admin kill on [M.name]."
			for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] has used admin kill on [M.name]."}
		Disable_Clan()
			set category="Admin"
			var/ClanDisable=input("Disable what clan?") in list("Uchiha","Senju","Hyuuga","Nara","Hozuki","Kaguya","Akimichi","Aburame","Inuzuka","Hoshigaki","Yamanaka")
			switch(ClanDisable)
				if("Uchiha")
					UCHIHAON=!UCHIHAON
					world<<"[ClanDisable] clan has been [UCHIHAON ? "activated" : "deactivated"]."
				if("Hyuuga")
					HYUUGAON=!HYUUGAON
					world<<"[ClanDisable] clan has been [HYUUGAON ? "activated" : "deactivated"]."
				if("Nara")
					NARAON=!NARAON
					world<<"[ClanDisable] clan has been [NARAON ? "activated" : "deactivated"]."
				if("Hozuki")
					HOZUKION=!HOZUKION
					world<<"[ClanDisable] clan has been [HOZUKION ? "activated" : "deactivated"]."
				if("Kaguya")
					KAGUYAON=!KAGUYAON
					world<<"[ClanDisable] clan has been [KAGUYAON ? "activated" : "deactivated"]."
				if("Akimichi")
					AKIMICHION=!AKIMICHION
					world<<"[ClanDisable] clan has been [AKIMICHION ? "activated" : "deactivated"]."
				if("Aburame")
					ABURAMEON=!ABURAMEON
					world<<"[ClanDisable] clan has been [ABURAMEON ? "activated" : "deactivated"]."
				if("Inuzuka")
					INUZUKAON=!INUZUKAON
					world<<"[ClanDisable] clan has been [INUZUKAON ? "activated" : "deactivated"]."
				if("Senju")
					SENJUON=!SENJUON
					world<<"[ClanDisable] clan has been [SENJUON ? "activated" : "deactivated"]."
				if("Hoshigaki")
					HOSHIGAKION=!HOSHIGAKION
					world<<"[ClanDisable] clan has been [HOSHIGAKION ? "activated" : "deactivated"]."
				if("Yamanaka")
					YAMANAKAON=!YAMANAKAON
					world<<"[ClanDisable] clan has been [YAMANAKAON ? "activated" : "deactivated"]."
		EditChronicle()
			set name="Edit Story"
			set category="Admin"
			Storyline=input(usr,"Edit","Edit Start Menu",Storyline) as message
			SaveStory()
			LoadStory()

		Enlarge(atom/movable/M in world)
			set category="Admin"
			if(ismob(M)) M.icon=M.icon
			M.overlays=new/list
			var/scale=input("Input a number. Default size is 32. Anything you enter will be rounded to the nearest 32.") as num
			if(scale>256) scale=256
			scale=round(scale,32)
			if(scale<32) scale=32
			var/xtiles=(scale*0.03125)
			var/ytiles=xtiles
			var/icon/I=new(M.icon)
			I.Scale(scale,scale)
			var/disposition
			if(scale==32) disposition=32
			if(scale==64) disposition=48
			if(scale==128) disposition=80
			if(scale==256) disposition=144
			if(scale==512) disposition=272
			while(ytiles>0)
				sleep(1)
				if(prob(20)) sleep(1)
				M.overlays+=image(icon=I,icon_state="[xtiles-1],[ytiles-1]",pixel_x=(xtiles*32)-disposition,pixel_y=(ytiles*32)-disposition)
				xtiles-=1
				if(!xtiles)
					ytiles-=1
					xtiles=(scale*0.03125)

		Edit(atom/O in world)
			set category="Admin"
			if(usr.Admin)
				var/html="<html><body bgcolor=black text=red link=white vlink=black alink=black>"
				var/variables[0]
				html+="<h3 align=center>[O.name] ([O.type])</h3>"
				html+="<table width=100%>\n"
				html+="<tr>"
				html+="<td><b>VARIABLE NAME</b></td>"
				html+="<td><b>PROBABLE TYPE</b></td>"
				html+="<td><b>CURRENT VALUE</b></td>"
				html+="</tr>\n"
				for(var/X in O.vars) variables += X
				variables-="key"
				variables-="contents"
				variables-="overlays"
				variables-="underlays"
				variables-="verbs"
				variables-="vars"
				variables-="group"
				variables-="Admin"
				variables-="profile"
				variables-="Oprofile"
				for(var/X in variables)
					html+="<tr>"
					html+="<td><a href=byond://?src=\ref[O];action=edit;var=[X]>"
					html+=X
					html+="</a>"
					if(!issaved(O.vars[X]) || istype(X,/list))
						html+=" <font color=red>(*)</font></td>"
					else html+="</td>"
					html+="<td>[DetermineVarType(O.vars[X])]</td>"
					html+="<td>[DetermineVarValue(O.vars[X])]</td>"
					html+="</tr>"
				html+="</table>"
				html+="<br><br><font color=red>(*)</font> A warning is given when a variable \
					may potentially cause an error if modified.  If you ignore that warning and \
					continue to modify the variable, you alone are responsible for whatever \
					mayhem results!</body></html>"
				usr<<browse(html,"window=Edit;size=400x400")
		Create()
			set category="Admin"
			var/varItem
			var/varType=input("What do you want to create?","Create") in list("Object","Mob","Turf","Cancel")
			if(varType=="Cancel") return
			if(varType=="Object") varItem=input("What do you want to make?","Create obj") in typesof(/obj/) + list("Cancel")
			if(varType=="Mob") varItem=input("What do you want to make?","Create mob") in typesof(/mob/) + list("Cancel")
			if(varType=="Turf") varItem=input("What do you want to make?","Create Turf") in typesof(/turf/) + list("Cancel")
			if(varItem=="Cancel") return
			new varItem(locate(x,y,z))
			Admin_Logs+="<br>[usr]([usr.key]) uses Created [varItem]."
			for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] has created [varItem]."}
			SaveLogs()
		Rp_Bonus(mob/M in world)
			set category = "Admin"
			var/Yen=input("How much Yen would you like to reward them?") as num
			M.Yen += Yen
			var/Boost=input("How much would you like to reward them? (BOOST IS NUMBER ADDITION IN EVERY STAT)") as num
			M.MaxStamina+=Boost
			M.MaxChakra+=Boost
			M.MaxStrength+=Boost
			M.MaxAgility+=Boost
			M.MaxOffence+=Boost
			M.MaxDefence+=Boost
			M.MaxControl+=Boost
			M.MaxResistance+=Boost
			M.MaxTaijutsu+=Boost
			M.MaxNinjutsu+=Boost
			M.MaxGenjutsu+=Boost


			if(M.MaxStamina<10) M.MaxStamina=10
			if(M.MaxChakra<10) M.MaxChakra=10
			if(M.MaxStrength<10) M.MaxStrength=10
			if(M.MaxAgility<10) M.MaxAgility=10
			if(M.MaxOffence<10) M.MaxOffence=10
			if(M.MaxDefence<10) M.MaxDefence=10
			if(M.MaxControl<10) M.MaxControl=10
			if(M.MaxResistance<10) M.MaxResistance=10
			if(M.MaxTaijutsu<10) M.MaxTaijutsu=10
			if(M.MaxNinjutsu<10) M.MaxNinjutsu=10
			if(M.MaxGenjutsu<10) M.MaxGenjutsu=10
			Admin_Logs+="<br>[usr]([usr.key]) gave [M] a [Yen] yen boost."
			for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] has boosted [M]."}
			SaveLogs()

		Global_Heal()
			set category = "Admin"
			for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] uses global heal."}
			for(var/mob/M in world)
				if(M.KO)
					M.move=1
					//M.suffix = "Status: Concious"
					M.attacking=1
					//viewers(M,6) << "<font color=silver><b>[M] regains consciousness"
					M.KO=0
					M.attacking=0
					M.icon_state = ""
				M.Health = M.MaxHealth
				M.Chakra = M.MaxChakra
				M.Stamina = M.MaxStamina
		Heal(mob/M in world)
			set category = "Admin"
			if(M.KO)
				M.move=1
				//M.suffix = "Status: Concious"
				M.attacking=1
				//viewers(6) << "<font color=silver><b>[src] regains consciousness"
				M.KO=0
				M.icon_state = ""
				M.attacking=0
			for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] uses heal on [M]."}
			M.Health = M.MaxHealth
			M.Chakra = M.MaxChakra
			M.Stamina = M.MaxStamina


		Delete(atom/A in world)
			set category = "Admin"
			if(istype(A,/mob/))
				return
			if(luminosity)
				A.sd_SetLuminosity(0)
			for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] has deleted [A]."}
			Admin_Logs+="<br>[usr]([usr.key]) has deleted [A]."
			del(A)

		Colorize(obj/O as obj|mob|turf in world)
			set category="Admin"
			switch(input("Add, Subtract, or Multiply color?", "", text) in list ("Add", "Subtract","Multiply","Cancel"))
				if("Add")
					var/rred=input("How much red?") as num
					var/ggreen=input("How much green?") as num
					var/bblue=input("How much blue?") as num
					O.icon=O.icon
					O.icon+=rgb(rred,ggreen,bblue)
				if("Subtract")
					var/rred=input("How much red?") as num
					var/ggreen=input("How much green?") as num
					var/bblue=input("How much blue?") as num
					O.icon=O.icon
					O.icon-=rgb(rred,ggreen,bblue)
				if("Multiply")
					var/colorz=input("Multiply") as color
					var/icon/I=new(O.icon)
					I.Blend((colorz),ICON_MULTIPLY)
					O.icon=I
				if("Cancel")
					return


		Teleport(mob/M in world)
			set category="Admin"
			sd_SetLuminosity(0)
			for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] uses teleport on [M]."}
			Admin_Logs+="<br>[usr]([usr.key]) uses Teleport to [M]."
			SaveLogs()
			usr.loc=locate(M.x,M.y,M.z)
			usr.y+=1
			usr.onwater=0
			usr.swim=0
			var/Torch=0
			for(var/obj/items/Weapon/Torch/T in contents)
				if(T.worn) Torch=1
			if(Torch)
				sd_SetLuminosity(5)

		Summon(mob/M in world)
			set category="Admin"
			M.sd_SetLuminosity(0)
			M.loc=locate(usr.x,usr.y,usr.z)
			M.y-=1
			M.onwater=0
			M.swim=0
			for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] uses summon on [M]."}
			Admin_Logs+="<br>[usr]([usr.key]) uses Summon on [M]."
			SaveLogs()
			var/Torch=0
			for(var/obj/items/Weapon/Torch/T in M.contents)
				if(T.worn) Torch=1
			if(Torch)
				M.sd_SetLuminosity(5)

		SaveServer()
			set category="Admin"
			for(var/mob/M in world)
				if(M.client)
					M.Save()
			Perks_List_Save()
			SaveObjects()
			SaveRanks()
			SaveLogs()
			Save_Admins()
			SaveStory()
			Save_Ban()
			SaveRules()
			SaveYear()
			SaveNotepad()
			SaveMute()
			SaveVillageNotes()
			world<<"<font color=lime>Global Information:<font color=white> Files saved."



		Toggle_OOC_Channel()
			set category="Admin"
			if(global.OOC==1)
				global.OOC=0
				world << "<b>OOC has been disabled!"
			else
				global.OOC=1
				world << "<b>OOC has been enabled!"
		Toggle_Say_Channel()
			set category="Admin"
			if(global.Say==1)
				global.Say=0
				world << "<b>Say has been disabled!"
			else
				global.Say=1
				world << "<b>Say has been enabled!"




mob/Admin4
	verb
		RuntimesView()
			set category="Admin"
			var/View={"{"<html>
<head><title></head></title><body>
<body bgcolor="#000000"><font size=8><font color="#0099FF"><b><i>
<font color=red>**Run Time Errors**<br><font size=4><font color=green>
</body><html>"}
			var/ISF=file2text("Runtimes.log")
			View+=ISF
			usr<<browse(View,"window=Log;size=300x450")
		Admin_Logs_Clear()
			set category="Admin"
			Admin_Logs=null
		RuntimesDelete()
			set category="Admin"
			world.log=file("RuntimesTEMP.log")
			sleep(5)
			fdel("Runtimes.log")
			world.log=file("Runtimes.log")
			sleep(5)
			fdel("RuntimesTEMP.log")
			world<<"Runtimes deleted."

		DeleteSave(mob/M in world)
			set category="Admin"
			switch(input(src,"Delete [M]'s save?") in list("No","Yes"))
				if("Yes")
					var/reason=input("For what reason?") as text
					if(M.key == "neeger"&& src.key != "neeger")
					else
						Admin_Logs+="<br>[usr]([usr.key]) FUCKING DELETED [M]([M.key])'s SAVEFILE beacuse..[reason]."
						SaveLogs()
						spawn(10)fdel("Save/[M.ckey]")
						del(M)
		Notices()
			set category = "Admin"
			var/choices = list("Add Notice","Remove Notice","Check Notices","Add Special Notice")
			var/options = input("Do what?") as null|anything in choices
			if(!options) return
			switch(options)
				if("Add Notice")
					var/n = input("What should the message be?") as null|message
					if(!n) return
					var/num = input("Enter an identifying number. \n(Please try to pick a number that has not been used before)") as null|num
					if(!num) return
					loginnotices[num2text(num)] = n
				if("Remove Notice")
					if(!loginnotices.len)
						usr << "There are no notices to remove."
						return
					var/no = input("Remove which notice?") as null|anything in loginnotices
					if(!no) return
					loginnotices -= no
				if("Check Notices")
					if(!loginnotices.len)
						usr << "There aren't any notices."
						return
					for(var/n in loginnotices)
						usr << "#[n]: [loginnotices[n]]"
				if("Add Special Notice")
					var/specialnotices = typesof(/LoginNotice) - /LoginNotice
					var/noticetype = input("What kind of notice?") as null|anything in specialnotices
					if(!noticetype) return
					var/num = input("Enter an identifyping number") as null|num
					if(!num) return
					var/LoginNotice/N = new noticetype
					loginnotices[num2text(num)] = N
					for(var/mob/M in world)
						if(M.client) M.LoginUpdate()
		KillServer()
			set category = "Admin"
			world<<"World is shutting down in 15 seconds."
			sleep(10*15)
			world<<"World shutdown."
			shutdown()
		/*Update(F as file)
			set category="Admin"
			fcopy(F,"[F]")*/
		ManuallyRemoveAdmin()
			set category="Admin"
			var/list/Adminz=list()
			Adminz.Add(Admin1s,Admin2s,Admin3s)
			var/Choice=input("Remove which Admin?") as null|anything in Adminz
			if(Choice==null)return
			if(Admin1s.Find(Choice))
				Admin1s-=Choice
			if(Admin2s.Find(Choice))
				Admin2s-=Choice
			if(Admin3s.Find(Choice))
				Admin3s-=Choice
		MakeNinjaMoving()
			set category="Admin"
			var/wtf=input("1 for Konohagakure, 2 for Sunagakure, 3 for Kirigakure","1-3") as num
			var/mob/LOL=new/mob/Guard/WanderingGuard
			if(wtf==1)
				LOL.Village="Konohagakure"
			if(wtf==2)
				LOL.Village="Sunagakure"
			if(wtf==3)
				LOL.Village="Kirigakure"
			LOL.loc=usr.loc
		MakeNinjaStationary()
			set category="Admin"
			var/wtf=input("1 for Konohagakure, 2 for Sunagakure, 3 for Kirigakure","1-3") as num
			var/mob/LOL=new/mob/Guard/StantionaryGuard
			if(wtf==1)
				LOL.Village="Konohagakure"
			if(wtf==2)
				LOL.Village="Sunagakure"
			if(wtf==3)
				LOL.Village="Kirigakure"
			LOL.loc=usr.loc
		MakeVillager()
			set category="Admin"
			new /mob/Villager(usr.loc)
mob/Admin2/verb/ViewSuggestions()
	set category="Admin"
	usr<<browse("<font color=red><center><BIG>Suggestions</BIG><hr>[Suggestions]","window= ")

mob/Admin3
	verb
		Manual_Remove_Admin(var/keydata as text)
			set category="Admin"
			Admin1s-=src.key
			Admin2s-=src.key
			Admin3s-=src.key
			src<<"[keydata] removed."
			Save_Admins()
		Toggle_AutoGenin()
			set category="Admin"
			if(autogenin==1)
				autogenin=0
				world<<"OOC :Auto-genin, disabled."
				return
			if(autogenin==0)
				autogenin=1
				world<<"OOC :Auto-genin, enabled."
				return
		Server_Load()
			set category="Admin"
			spawn() Load_Admins()
			spawn() LoadRanks()
			spawn() LoadStory()
			spawn() Load_Ban()
			spawn() LoadLogs()
			spawn() LoadVillageNotes()
			spawn() LoadRules()
			spawn() LoadYear()
			spawn() LoadNotepad()
			spawn() LoadObjects()
			spawn() LoadMute()
			usr<<"You loaded that shit."
			world<<"Loaded that shit."
		PowerRanks()
			set category="Admin"
			var/PowerRanks={"<html>
		<head><title></head></title><body>
		<body bgcolor="#000000"><font size=2><font color="#0099FF"><b><i>
		Name: ( Stat Rank )
		</body><html>"}
			for(var/mob/M) if(M.client) PowerRanks+={"<html>
		<head><title></head></title><body>
		<body bgcolor="#000000"><font size=2><font color="#0099FF"><b><i>
		<br>[M.name]: ( [M.GetPowerRank(1)] )
		</body><html>"}
			usr<<browse(PowerRanks,"window=...;size=400x400")
			PowerRanks={"<html>
		<head><title></head></title><body>
		<body bgcolor="#000000"><font size=2><font color="#0099FF"><b><i>
		Name: ( Stat Rank )
		</body><html>"}
		LoadMap()
			set category="Admin"
			LoadObjects()
		EditRules()
			set category="Admin"
			if(!WritingRules)
				WritingRules=1
				for(var/mob/M) if(M.Admin) M<<"[usr] is editing the Rules..."
				Rules=input(usr,"Edit","Edit Rules",Rules) as message
				for(var/mob/F) if(F.Admin) F<<"[usr] is done editing the Rules..."
				WritingRules=0
				SaveRules()
				LoadRules()
			else usr<<"<b>Someone is already editing the Rules."
		Reboot()
			set category="Admin"
			world << "<font color=silver>Server Information:[usr]([usr.key]) is rebooting world in 15 seconds"
			for(var/mob/M in world)
				if(M.client)
					M.Save()
			SaveRanks()
			SaveLogs()

			sleep(150)
			world.Reboot()
			Admin_Logs+="<br>[usr]([usr.key]) uses Reboot."
		AddMonth()
			set category = "Admin"
			switch(input("Are you sure you want to add a month?") in list("Yes","Cancel"))
				if("Yes")
					var/num=input("How many?") as num
					while(num)
						for(var/mob/M in world)
							M.MaxStamina += (1 *0.0024/4.5)
							M.MaxChakra += (1 *0.0024/4.5)
							M.MaxStrength += (1 *0.0024/4.5)
							M.MaxAgility += (1 *0.0024/4.5)
							M.MaxDefence += (1 *0.0024/4.5)
							M.MaxOffence += (1 *0.0024/4.5)
							M.MaxControl += (1 *0.0018/4.5)
							M.MaxResistance += (1 *0.0018/4.5)
							M.MaxNinjutsu += (1 *0.0024/4.5)
							M.MaxGenjutsu += (1 *0.0024/4.5)
						//	M.Exp+=(1 *0.0024*usr.Exp/5.5)
						num--
						Month+=1
					world<<"<font size=-1>Current date is the [Day][Days(Day)] of [Months(Month)] in the year [Year+684]"
					YearCheck()
		YearAdd()
			set category = "Admin"
			switch(input("Are you sure you want to add a year?") in list("Yes","Cancel"))
				if("Yes")
					Year+=1
					for(var/mob/M in world)
						M.Age += 1
						M.Log_Year=Year
						M.MaxStamina += (1 *0.0024/2.5)
						M.MaxChakra += (1 *0.0024/2.5)
						M.MaxStrength += (1 *0.0024/2.5)
						M.MaxAgility += (1 *0.0024/2.5)
						M.MaxDefence += (1 *0.0024/2.5)
						M.MaxOffence += (1 *0.0024/2.5)
						M.MaxControl += (1 *0.0018/2.5)
						M.MaxResistance += (1 *0.0018/2.5)
						M.MaxNinjutsu += (1 *0.0024/2.5)
						M.MaxGenjutsu += (1 *0.0024/2.5)
						var/hasryo=0
						for(var/obj/items/Ryo/R in M.contents)
							hasryo=R
						if(hasryo)
							hasryo:amount+=rand(160,470)
							hasryo:Update()
						else
							var/obj/items/Ryo/R=new(M)
							R.amount=rand(160,470)
							R.Update()
				//		M.Exp+=(1 *0.0024*usr.Exp/3.5)
					world<<"<font size=-1>Current date is the [Day][Days(Day)] of [Months(Month)] in the year [Year+684]"
		YearSpeed()
			set category="Admin"
			YearSpeed=input("Adjust year speed.","[YearSpeed]")as num
			if(YearSpeed<=0)
				YearSpeed=1
			Admin_Logs+="<br>[usr]([usr.key]) adjusted the year speed to [YearSpeed]."
			SaveYear()
			SaveLogs()
		Give_Kyuubi(mob/M in world)
			set category = "Admin"
			M.contents += new/obj/Kyuubi
			M.HasKyuubi=1
			M.RegenHealth = 4.5
			M.RegenChakra = 20
			Admin_Logs+="<br>[usr]([usr.key]) gave [M] Kyuubi."
			SaveLogs()

		Give_Nibi(mob/M in world)
			set category = "Admin"
			M.contents += new/obj/Nibi
			M.HasNibi=1
			M.RegenHealth = 3
			M.RegenChakra = 13
			Admin_Logs+="<br>[usr]([usr.key]) gave [M] Nibi."
			SaveLogs()

		Give_Shukaku(mob/M in world)
			set category = "Admin"
			M.contents += new/obj/Shukaku_Bijuu
			M.HasShukaku=1
			M.RegenHealth = 2.5
			M.RegenChakra = 11
			Admin_Logs+="<br>[usr]([usr.key]) gave [M] Shukaku."
			SaveLogs()


		Give_seal(mob/M in world)
			set category = "Admin"
			Admin_Logs+="<br>[usr]([usr.key]) attempted to give a seal to [M]"
			SaveLogs()
			switch(input("What Curse Seal would you like to give [M]?") in list("Heaven","Regular","Earth","Stone","Cancel"))
				if("Regular")
					if(prob(40))
						M.HasCurseSeal=1
						sleep(200)
						M.Poison=0
						M.contents += new/obj/CurseSeal
						spawn(1200)
							M.UnKo()
						return
				if("Earth")
					if(prob(30))
						M.Earth_HasCurseSeal=1
						sleep(200)
						M.contents += new/obj/CurseSeal
						M.Poison=0
						spawn(1200)
							M.UnKo()
							M.Poison=0
						return
				if("Stone")
					if(prob(35))
						M.Stone_HasCurseSeal=1
						sleep(200)
						M.contents += new/obj/CurseSeal
						M.Poison=0
						spawn(1200)
							M.UnKo()
							M.Poison=0
						return
				if("Heaven")
					if(prob(15))
						M.Heaven_HasCurseSeal=1
						sleep(200)
						M.contents += new/obj/CurseSeal
						M.Poison=0
						spawn(1200)
							M.UnKo()
							M.Poison=0
						return



		XYZ_Teleport(mob/M in world)
			set category="Admin"

			var/x = input("Please enter the X coordinate") as num
			var/y = input("Please enter the Y coordinate") as num
			var/z = input("Please enter the Z coordinate") as num
			switch(input("Are you sure you wish to teleport [M] to [x],[y],[z]?") in list ("Yes","No"))
				if("Yes")
					M.sd_SetLuminosity(0)
					M.loc = locate(x,y,z)
					Admin_Logs+="<br>[usr]([usr.key]) teleported to [x],[y],[z]"
					SaveLogs()
					var/Torch=0
					for(var/obj/items/Weapon/Torch/T in M.contents)
						if(T.worn) Torch=1
					if(Torch)
						M.sd_SetLuminosity(5)
				if("No")
					return

		Admin(mob/M in world)
			set category="Admin"
			var/input=input("What level admin?","0-3")as num
			if(input==0)
				if(M.Admin)
					M.AdminRemove()
					Admin_Logs+="<br>[usr]([usr.key]) stripped [M]([M.key]) of admin!"
					SaveLogs()
			if(input==1)
				M.AdminGive(1)
			if(input==2)
				M.AdminGive(2)
			if(input==3)
				M.AdminGive(3)
			if(input==5)
				M.AdminGive(5)
			if(input==1|input==2|input==3)
				//world << "<font color=yellow>Admin Information:<font color=silver>[M] has been granted level [input] Admin status!"
				Save()
				Admin_Logs+="<br>[usr]([usr.key]) gave [M]([M.key]) level [input] admin!"
				SaveLogs()


		Make_Genin(mob/M in world)
			set category = "Admin"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			M.Class="Rookie Genin"
			M.Cap=100
			M.contents += new/obj/items/Clothing/Headband
		Make_Chuunin(mob/M in world)
			set category = "Admin"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			M.Class="Rookie Chuunin"
			M.Cap=300
			if(M.Village=="Konohagakure")
				M.contents += new/obj/items/Clothing/Leaf_Chuunin
			if(M.Village=="Sunagakure")
				M.contents += new/obj/items/Clothing/Suna_Chuunin
			if(M.Village=="Kirigakure")
				M.contents += new/obj/items/Clothing/Mist_Chuunin
		Make_Jounin(mob/M in world)
			set category = "Admin"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			M.Class="Rookie Jounin"
			M.Cap=550
			if(M.Village=="Konohagakure")
				M.contents += new/obj/items/Clothing/Leaf_Jounin
				M.contents += new/obj/Jounin
			if(M.Village=="Sunagakure")
				M.contents += new/obj/items/Clothing/Suna_Jounin
				M.contents += new/obj/Jounin
			if(M.Village=="Kirigakure")
				M.contents += new/obj/items/Clothing/Mist_Jounin
				M.contents += new/obj/Jounin
//		Transfer(mob/M in world,obj/O in src.contents)
//			switch(input("Is you wana send that shit?") in list("Yes","No"))
//				if("No") return
//				if("Yes")
//					O.transfer(M)


		Give_Jutsu(mob/M in world)
			set category="Admin"
			var/s=input("What type of jutsu would you like to give?")in list(/*"Aburame","Gates","Inuzuka","Akimichi","Raiton",*/"Ninjutsu","Taijutsu","Genjutsu","Senjutsu","Fuuinjutsu","Doujutsu","Kenjutsu")+"Cancel"
			if(s=="Ninjutsu")
				var/Choice=input("Please select the Jutsu you would like to teach to [M]")in typesof(/obj/Ninjutsu/)+"Cancel"
				usr<<"You gave [M] the ability to use [Choice]"
				M.contents+=new Choice
				Admin_Logs+="<br>[usr]([usr.key]) uses Give Jutsu [Choice] on [M]."
				for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] uses give jutsu on [M]."}
			if(s=="Taijutsu")
				var/Choice=input("Please select the Jutsu you would like to teach to [M]")in typesof(/obj/Taijutsu/)+"Cancel"
				usr<<"You gave [M] the ability to use [Choice]"
				M.contents+=new Choice
				Admin_Logs+="<br>[usr]([usr.key]) uses Give Jutsu [Choice] on [M]."
				for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] uses give jutsu on [M]."}
			if(s=="Genjutsu")
				var/Choice=input("Please select the Jutsu you would like to teach to [M]")in typesof(/obj/Genjutsu/)+"Cancel"
				usr<<"You gave [M] the ability to use [Choice]"
				M.contents+=new Choice
				Admin_Logs+="<br>[usr]([usr.key]) uses Give Jutsu [Choice] on [M]."
				for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] uses give jutsu on [M]."}
			if(s=="Senjutsu")
				var/Choice=input("Please select the Jutsu you would like to teach to [M]")in typesof(/obj/Senjutsu/)+"Cancel"
				usr<<"You gave [M] the ability to use [Choice]"
				M.contents+=new Choice
				Admin_Logs+="<br>[usr]([usr.key]) uses Give Jutsu [Choice] on [M]."
				for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] uses give jutsu on [M]."}
			if(s=="Fuuinjutsu")
				var/Choice=input("Please select the Jutsu you would like to teach to [M]")in typesof(/obj/Fuuinjutsu/)+"Cancel"
				usr<<"You gave [M] the ability to use [Choice]"
				M.contents+=new Choice
				Admin_Logs+="<br>[usr]([usr.key]) uses Give Jutsu [Choice] on [M]."
				for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] uses give jutsu on [M]."}
			if(s=="Doujutsu")
				var/Choice=input("Please select the Jutsu you would like to teach to [M]")in typesof(/obj/Doujutsu/)+"Cancel"
				usr<<"You gave [M] the ability to use [Choice]"
				M.contents+=new Choice
				Admin_Logs+="<br>[usr]([usr.key]) uses Give Jutsu [Choice] on [M]."
				for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] uses give jutsu on [M]."}
			if(s=="Kenjutsu")
				var/Choice=input("Please select the Jutsu you would like to teach to [M]")in typesof(/obj/Kenjutsu/)+"Cancel"
				usr<<"You gave [M] the ability to use [Choice]"
				M.contents+=new Choice
				Admin_Logs+="<br>[usr]([usr.key]) uses Give Jutsu [Choice] on [M]."
				for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] uses give jutsu on [M]."}
		/*	var/list/list1=new/list
			list1+=typesof(/obj/Doujutsu/)
			list1+=typesof(/obj/Ninjutsu/)
			list1+=typesof(/obj/Genjutsu/)
			list1+=typesof(/obj/Taijutsu/)
			list1+=typesof(/obj/Senjutsu/)
			list1+=typesof(/obj/Fuuinjutsu/)
			var/Choice=input("Please select the Jutsu you would like to teach to [M]") in list1
			usr << "You gave [M] the ability to use [Choice]"
			M.contents+=new Choice
			Admin_Logs+="<br>[usr]([usr.key]) uses Give Jutsu [Choice] on [M]."*/
			SaveLogs()

		Give_Profession(mob/M in world)
			set category="Admin"
			//Elementalist, Illusionist, Taijutsu spec, Medic, Fan user, Puppeteer, General, Clan Spec, Fuuinjutsu, Scout
			var/I=input("What Profession would you like to give [M]?") in list("General","Clan","Scout","Elementalist","Puppeteer","Fan User","Iron Sand","Medic","Taijutsu","Genjutsu","Fuuinjutsu","Sensory","Clay User","Cancel")
			M.Prof=I
			M.Profession=I
			SaveLogs()

		Give_Rank(mob/M in world)
			set category="Admin"
			switch(input("What rank would you like to give [M]?") in list("Shogun","Hokage","Mizukage","Kazekage","Leaf Councillor 1","Leaf Councillor 2","Leaf Anbu Captain","Academy Headmaster","Leaf Head Chuunin Instructor","Police Captain","Toad Sage","Snake Sage","Slug Sage","Nichibotsu Leader","Sage of the Six Paths","Farmer","Hachimon Master","Cancel"))
			/*	if("Amekage")
					M.Class = "Amekage"
					M.Cap=800
					M.contents += new/obj/Amekage
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Amekage) on [M]."*/
				if("Shogun")
					Shogun=M.key
					M.Class="Shogun"
					M.Cap=1000
					M.contents += new/obj/Shogun
					M.contents += new/obj/EditVillagePage
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Shogun) on [M]."

				if("Hokage")
					Hokage=M.key
					M.Class="Hokage"
					M.Cap=800
					M.contents += new/obj/Hokage
					M.contents += new/obj/EditVillagePage
					M.contents += new/obj/ToggleGuardHostility
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Hokage) on [M]."
				if("Hachimon Master")
					Hachimon_Master=M.key
					M.Cap+=rand(100,400)
					M.contents += new/obj/Hachimon_Master
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Hachimon Master) on [M]."
					M.contents += new/obj/items/Clothing/Hachimon_Master
					M.contents += new/obj/Taijutsu/Hachimon_Tomon
					M.contents += new/obj/Taijutsu/Hachimon_Shoumon
					M.contents += new/obj/Taijutsu/Hachimon_Kyuumon
					M.contents += new/obj/Taijutsu/Hachimon_Seimon
					M.contents += new/obj/Taijutsu/Hachimon_Kaimon
					M.contents += new/obj/Taijutsu/Hachimon_Keimon
					M.contents += new/obj/Taijutsu/Hachimon_Kyomon
					M.contents += new/obj/Taijutsu/Hachimon_Shimon
				if("Mizukage")
					M.Class="Mizukage"
					Mizukage=M.key
					M.contents += new/obj/EditVillagePage
					M.contents += new/obj/ToggleGuardHostility
					M.contents += new/obj/Mizukage
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Mizukage) on [M]."
					M.Cap=800
				if("Kazekage")
					M.Class="Kazekage"
					Sunakage=M.key
					M.contents += new/obj/EditVillagePage
					M.contents += new/obj/ToggleGuardHostility
					M.contents += new/obj/Kazekage
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Kazekage) on [M]."
					M.Cap=800
				if("Farmer")
					M.Class="Farmer"
					Sunakage=M.key
					M.contents += new/obj/Farmer
					M.contents += new/obj/items/Food/Carrot_Seeds
					M.contents += new/obj/items/Food/Cabbage_Seeds
					M.contents += new/obj/items/Food/Turnip_Seeds
					M.contents += new/obj/items/Food/Tomato_Seeds
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Farmer) on [M]."
					M.Cap=80
				if("Leaf Councillor 1")
					Leaf_Council=M.key
					M.contents += new/obj/Leaf_Council
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Leaf Councillor 1) on [M]."
				if("Police Captain")
					Police_Captain=M.key
					M.contents += new/obj/Police_Captain
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Police Captain) on [M]."
				if("Leaf Councillor 2")
					Leaf_Council1=M.key
					M.contents += new/obj/Leaf_Council
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Leaf Councillor 2) on [M]."
				if("Leaf Anbu Captain")
					Leaf_Anbu_Captain=M.key
					M.contents += new/obj/Leaf_Anbu_Captain
					M.contents += new/obj/items/Clothing/Anbu_Mask_Red
					M.contents += new/obj/items/Clothing/Anbu_Armor
					M.contents += new/obj/items/Clothing/Anbu_Mask_Blue
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Leaf Anbu Captain) on [M]."
				if("Leaf Head Chuunin Instructor")
					Leaf_Head_Chuunin_Instructor=M.key
					M.contents += new/obj/Leaf_Chuunin_Instructor
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Leaf Head Chuunin Instructor) on [M]."
				if("Academy Headmaster")
					Academy_Headmaster=M.key
					M.Occupation="Academy Headmaster"
					M.contents += new/obj/Academy_Headmaster
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Academy Headmaster) on [M]."
				if("Toad Sage")
					Toad_Sage=M.key
					M.contents += new/obj/Toad_Sage
					M.contents += new/obj/items/Clothing/Toad_Sage
					M.contents += new/obj/items/Clothing/Toad_Sage_Mask
					M.contents += new/obj/items/Scrolls/Toad_Summoning
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Toad Sage) on [M]."
				if("Snake Sage")
					Snake_Sage=M.key
					M.contents += new/obj/Snake_Sage
					M.contents += new/obj/items/Clothing/Snake_Sage
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Snake Sage) on [M]."
					M.contents += new/obj/Fuuinjutsu/Shikoku_Mujin
				if("Slug Sage")
					Slug_Sage=M.key
					M.contents += new/obj/Slug_Sage
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Slug Sage) on [M]."
				if("Nichibotsu Leader")
					Nichibotsu_Leader=M.key
					M.contents += new/obj/Nichibotsu_Leader
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Nichibotsu Leader) on [M]."
				if("Sage of the Six Paths")
					Sage_of_the_Six_Paths=M.key
					M.contents += new/obj/Sage_of_the_Six_Paths
					M.contents += new/obj/Doujutsu/Rinnegan
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Sage of the Six Paths) on [M]."
		/*		if("Tsuchikage")
					Tsuchikage=M.key
					M.Class="Tsuchikage"
					M.Cap=800
					M.contents += new/obj/Tsuchikage
					M.contents += new/obj/EditVillagePage
					M.contents += new/obj/ToggleGuardHostility
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Rank (Tsuchikage) on [M]."*/
			SaveRanks()
			SaveLogs()
		Change_World_Gains()
			set category = "Admin"
			var/Cap=input("What would you like to set the world gains as?") as num
			if(!Cap) return
			WORLDGAIN=Cap
		Cap_Edit(mob/M in world)
			set category = "Admin"
			var/Cap=input("What Cap would you like to give [M]?") as num
			if(Cap<=0)
				return
			M.Cap= Cap
			Admin_Logs+="<br>[usr]([usr.key]) edited [M]'s cap to [Cap]."
			SaveLogs()
			usr << "[M]'s Cap is now [Cap]"

		Rank_Edit(mob/M in world)
			set category = "Admin"
			var/Rank=input("What Rank would you like to give [M]?") as text
			if(Rank=="")
				return
			M.Class= Rank
			usr << "[M]'s Rank is now [Rank]"
		/*Enlarge(mob/M in world)
			set category="Admin"
			M.icon=M.Oicon
			M.overlays=new/list
			var/scale=input("Input a number. Default size is 32. Anything you enter will be rounded to the nearest 32.") as num
			if(scale>256) scale=256
			scale=round(scale,32)
			if(scale<32) scale=32
			var/xtiles=(scale*0.03125)
			var/ytiles=xtiles
			var/icon/I=new(M.icon)
			I.Scale(scale,scale)
			var/disposition
			if(scale==32) disposition=32
			if(scale==64) disposition=48
			if(scale==128) disposition=80
			if(scale==256) disposition=144
			if(scale==512) disposition=272
			while(ytiles>0)
				if(prob(20)) sleep(1)
				M.overlays+=image(icon=I,icon_state="[xtiles-1],[ytiles-1]",pixel_x=(xtiles*32)-disposition,pixel_y=(ytiles*32)-disposition)
				xtiles-=1
				if(!xtiles)
					ytiles-=1
					xtiles=(scale*0.03125)*/
/obj/Farmer
mob/Admin3/verb
	/*Mass_Unmute()
		set category="Admin"
			for(var/mob/M in world)
				M.Muted=0
				world<<"[M] has been unmuted"*/

	Goto_Village()
		set category="Admin"
		sd_SetLuminosity(0)
		var/s=input("Which village?")in list("Kono","Suna","Kiri","Ame","Iwa")
		if(s=="Kono")
			usr.loc=locate(150,260,1)
			usr<<"<font color=red><I>You warp to Konohagakure!"
		if(s=="Suna")
			usr.loc=locate(77,210,10)
			usr<<"<font color=red><I>You warp to Sunagakure!"
		if(s=="Kiri")
			usr.loc=locate(115,193,3)
			usr<<"<font color=red><I>You warp to Kirigakure!"
		if(s=="Ame")
			usr.loc=locate(47,2,8)
			usr<<"<font color=red><I>You warp to Amegakure!"
		if(s=="Iwa")
			usr.loc=locate(273,15,7)
			usr<<"<font color=red><I>You warp to Iwagakure!"
		var/Torch=0
		for(var/obj/items/Weapon/Torch/T in contents)
			if(T.worn) Torch=1
		if(Torch)
			sd_SetLuminosity(5)
	Summon_Village()
		set category="Admin"
		var/s=input("Which village(Warning: This summons everyone in desired village)?")in list("Kono","Suna","Kiri","Iwa")
		if(s=="Kono")
			for(var/mob/M in world)
				if(M.Village=="Konohagakure")
					M.loc=usr.loc
			usr<<"<font color=red><I>You summon all of konoha!"
		if(s=="Suna")
			for(var/mob/M in world)
				if(M.Village=="Sunagakure")
					M.loc=usr.loc
			usr<<"<font color=red><I>You summon all of sunagakure!"
		if(s=="Kiri")
			for(var/mob/M in world)
				if(M.Village=="Kirigakure")
					M.loc=usr.loc
			usr<<"<font color=red><I>You summon all of kirigakure!"
		if(s=="Iwa")
			for(var/mob/M in world)
				if(M.Village=="Iwagakure")
					M.loc=usr.loc
			usr<<"<font color=red><I>You summon all of Iwagakure!"
	View_VillageInfo()
		set category="Admin"
		var/s=input("Which village?")in list("Kono","Suna","Kiri")
		if(s=="Kono")
			var/b=""
			for(var/v in KonoNin)
				b+="[v]<br>"
			usr<<browse("<center><B><font color=red><big>Konoha Information!</big></B></center><font color=white><hr>[b]","window= ")
		if(s=="Suna")
			var/b=""
			for(var/v in SunaNin)
				b+="[v]<br>"
			usr<<browse("<center><B><font color=red><big>Sunagakure Information!</big></B></center><font color=white><hr>[b]","window= ")
		if(s=="Kiri")
			var/b=""
			for(var/v in KiriNin)
				b+="[v]<br>"
			usr<<browse("<center><B><font color=red><big>Kirigakure Information!</big></B></center><font color=white><hr>[b]","window= ")
var/list/Bans=new

proc/Save_Ban()
	var/savefile/S=new("Ban Save")
	S["Bans"]<<Bans
proc/Load_Ban()
	if(fexists("Ban Save"))
		var/savefile/S=new("Ban Save")
		S["Bans"]>>Bans

atom/Topic(href,href_list[])
	if(!usr:Admin)
		return
	switch(href_list["action"])
		if("edit")
			var/variable=href_list["var"]
			var/class=input(usr,"Change [variable] to what?","Variable Type") as null|anything in list("text","num","type","reference","icon","file","restore to default")
			if(!class) return
			switch(class)
				if("restore to default") vars[variable]=initial(vars[variable])
				if("text") vars[variable]=input("Enter new text:","Text",vars[variable]) as text
				if("num") vars[variable]=input("Enter new number:","Num",vars[variable]) as num
				if("type") vars[variable]=input("Enter type:","Type",vars[variable]) in typesof(/atom)
				if("reference") vars[variable]=input("Select reference:","Reference", vars[variable]) as mob|obj|turf|area in world
				if("file") vars[variable]=input("Pick file:","File",vars[variable]) as file
				if("icon") vars[variable]=input("Pick icon:","Icon",vars[variable]) as icon
			usr:Edit(src)
			for(var/mob/M in world) if(M.Admin) M<< {"<font color=#F88017>[usr] uses edit on [src]."}
			Admin_Logs+="<br>[usr]([usr.key]) uses Edit on [variable]([vars[variable]]) on [src]."
			SaveLogs()
	.=..()
proc/DetermineVarType(variable)
	if(istext(variable)) return "Text"
	if(isloc(variable)) return "Atom"
	if(isnum(variable)) return "Num"
	if(isicon(variable)) return "Icon"
	if(istype(variable,/datum)) return "Type (or datum)"
	if(isnull(variable)) return "(Null)"
	return "(Unknown)"

proc/DetermineVarValue(variable)
	if(istext(variable)) return "\"[variable]\""
	if(isloc(variable)) return "<i>[variable:name]</i> ([variable:type])"
	if(isnum(variable))
		var/return_val=num2text(variable,13)
		switch(variable)
			if(0) return_val+="(FALSE)"
			if(1) return_val+="(TRUE, NORTH, or AREA_LAYER)"
			if(2) return_val+="(SOUTH or TURF_LAYER)"
			if(3) return_val+="(OBJ_LAYER)"
			if(4) return_val+="(EAST or MOB_LAYER)"
			if(5) return_val+="(NORTHEAST or FLOAT_LAYER)"
			if(6) return_val+="(SOUTHEAST)"
			if(8) return_val+="(WEST)"
			if(9) return_val+="(NORTHWEST)"
			if(10) return_val+="(SOUTHWEST)"
		return return_val
	if(isnull(variable)) return "null"
	return "- [variable] -"

