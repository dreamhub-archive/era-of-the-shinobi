
proc/copyatom(atom/a)
    if(!a) return
    var/atom/b = new a.type
    b.name = a.name
    for(var/v in a.vars)
        if(issaved(a.vars[v]))
            b.vars[v] = a.vars[v]
    return b
var/list/PerkDatabase=list()


proc/
	Perk_List_Load()
		if(fexists("Perksave.sav"))
			var/savefile/F=new("Perksave.sav")
			if(!isnull(F["Perksave.sav"])) F["Perksave.sav"]>> PerkDatabase
	Perks_List_Save()
		var/savefile/F = new ("Perksave.sav")
		F["Perksave.sav"]<< PerkDatabase
mob/Admin2
	verb
		Copy(var/obj/o in world)
			set category="Admin"
			var/obj/n = copyatom(o)
			n.loc = o.loc
		Give_Perk(mob/M in world)
			set category = "Admin"
			var/preicon2=null
			switch(input("Create a perk, or use one from the database?","Database") in list("Database","Create"))
				if("Create")
					switch(input("Perks","Does this perk have an icon for it's skillcard?") in list("Yes","No"))
						if("Yes")
							var/preicon = input("Perks","Pick an icon for this perk.") as icon
							preicon2=preicon
					var/preicon_state = input("Perks","What is this perk's .png name? If none, place this blank.") as text
					var/prename = input("Perks","What is the name of the perk?") as text
					var/predescription	= input("Perks","What is the perk's description?") as message
					var/prenote = input("Perks","Does this perk have a note?") as text
					var/precolor = input("Perks","What is the perk's text color? Use xfade's code (example:'#8FBC8F') or text (example:'red')") as text
					if(precolor==null)
						precolor="#8FBC8F"
					if(precolor=="")
						precolor="#8FBC8F"
					if(precolor==" ")
						precolor="#8FBC8F"
					switch(input("Add to database","Database") in list("Yes","No"))
						if("Yes")
							var/obj/OO = new/obj/Perk
							OO:preseticon=preicon2
							OO:preseticon_state="[preicon_state]"
							OO:presetname="[prename]"
							OO:presetdescription="[predescription]"
							OO:presetnote="[prenote]"
							OO:presetcolor="[precolor]"
							PerkDatabase+=OO
							Perks_List_Save()
					var/obj/O = new/obj/Perk
					O:preseticon=preicon2
					O:preseticon_state="[preicon_state]"
					O:presetname="[prename]"
					O:presetdescription="[predescription]"
					O:presetnote="[prenote]"
					O:presetcolor="[precolor]"
					M:contents+=O
					for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] gives [M] [prename] perk."}
					Admin_Logs+="<br>[src]([src.key]) gave [M] a perk( [prename] )"
					SaveLogs()
				else
					if(isnull(PerkDatabase))
						src<<"Database is invalid!"
						return
					if(!PerkDatabase.len)
						src<<"No entries in the database!"
						return
					var/obj/Perk/P=input("Which perk will you give them?","Database") in PerkDatabase
					if(!P) return
					if(!istype(P,/obj/Perk)) return
					var/obj/Perk/O=copyatom(P)
					M:contents+=O
					for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] gives [M] [O.name] perk."}
					Admin_Logs+="<br>[src]([src.key]) gave [M] a perk( [O.presetname] )"
					SaveLogs()

					//This person is fast, allowing them to both accelerate and maintain an above average speed. (2 OOC tiles)
mob/Admin3
	verb
		Perks_List_View()
			set category="Admin"
			Perk_List_Load()
			src<<browse("Perkssave.txt","window=;size=500x300")
		Modify_Perk_Database()
			set category = "Admin"
			if(isnull(PerkDatabase))
				src<<"Database is invalid!"
				return
			if(!PerkDatabase.len)
				src<<"No entries in the database!"
				return
			var/obj/Perk/P=input("Which perk will you give them?","Database") in PerkDatabase
			if(!P) return
			if(!istype(P,/obj/Perk)) return
			if(input(usr,"Delete or modify?") in list("Modify","Delete")=="Delete")
				del(P)
				return
			var/preicon2=null
			switch(input("Perks","Does this perk have an icon for it's skillcard?") in list("Yes","No"))
				if("Yes")
					var/preicon = input("Perks","Pick an icon for this perk.") as icon
					preicon2=preicon
			var/preicon_state = input("Perks","What is this perk's .png name? If none, place this blank.") as text
			var/prename = input("Perks","What is the name of the perk?") as text
			var/predescription	= input("Perks","What is the perk's description?") as message
			var/prenote = input("Perks","Does this perk have a note?") as text
			var/precolor = input("Perks","What is the perk's text color? Use xfade's code (example:'#8FBC8F') or text (example:'red')") as text
			if(precolor==null)
				precolor="#8FBC8F"
			if(precolor=="")
				precolor="#8FBC8F"
			if(precolor==" ")
				precolor="#8FBC8F"
			P:preseticon=preicon2
			P:preseticon_state="[preicon_state]"
			P:presetname="[prename]"
			P:presetdescription="[predescription]"
			P:presetnote="[prenote]"
			P:presetcolor="[precolor]"




/*		Give_JutsuDesc(mob/M in world) // Also there Is something wrong with Haku Clan Idk what Is It but It's messed up really badly  |
			set category="Admin"
			switch(input("WHAT DO HERE?","Make") in list ("Select off List","Make new One"))
				if("Select off List")
					var/list/list1=new/list
					list1+=typesof(/obj/Custom/)
					list1+=typesof(/obj/Jutsu/Doujutsu/)
					list1+=typesof(/obj/Jutsu/Ninjutsu/)
					list1+=typesof(/obj/Jutsu/Genjutsu/)
					list1+=typesof(/obj/Jutsu/Taijutsu/)
					list1+=typesof(/obj/Jutsu/Senjutsu/)
					list1+=typesof(/obj/Jutsu/Fuuinjutsu/)
					var/Choice=input("Please select the Jutsu you would like to teach to [M]") in list1
					usr << "You gave [M] the ability to use [Choice]"
					M.contents+=new Choice
					Admin_Logs+="<br>[usr]([usr.key]) uses Give Jutsu [Choice] on [M]."
					SaveLogs()
				if("Make new One")
					var/prename = input("Jutsu","What is the name of the jutsu?") as text
					var/predescription	= input("Perks","What is the jutsu's description?") as message
					var/prenote = input("Jutsu","Does this jutsu have a note?") as text
					var/preExperience = input("Experience with the Jutsu?","Experience") as text
					var/preRanking = input("Ranking of the jutsu?","Rank") as text
					var/preUses = input("Uses per day, for the jutsu?","Uses") as text
					var/preType = input("What is the jutsu's type, example: Taijutsu","Types: Taijtusu, Genjutsu, Ninjutsu, Doujutsu, Fuuinjutsu, Senjutsu, Kenjutsu, Kinjutsu") as text
					var/precolor = input("Jutsu","What is the perk's text color? Use xfade's code (example:'#8FBC8F') or text (example:'red')") as text
					if(precolor==null)
						precolor="#8FBC8F"
					if(precolor=="")
						precolor="#8FBC8F"
					if(precolor==" ")
						precolor="#8FBC8F"

					if(preType=="Doujutsu")
						var/obj/O = new/obj/Jutsu/Doujutsu
						O:presetname="[prename]"
						O:presetdescription=predescription
						O:presetnote=prenote
						O:presetcolor="[precolor]"
						O:Ranking="[preRanking]"
						O:Experience="[preExperience]"
						O:presettype="[preType]"
						O:presetuses="[preUses]"
						if(predescription=="")
							O:adescription=0
						if(prenote=="")
							O:anote=0
						if(preRanking=="")
							O:Ranking="E-"
						if(preExperience=="")
							O:Experience="E-"
						if(preUses=="")
							O:presetuses="1"
						M:contents+=O
						Admin_Logs+="<br>[usr]([usr.key]) gave [M] a jutsu( [prename] )"
						SaveLogs()
					if(preType=="Genjutsu")
						var/obj/O = new/obj/Jutsu/Genjutsu
						O:presetname="[prename]"
						O:presetdescription=predescription
						O:presetnote=prenote
						O:presetcolor="[precolor]"
						O:Ranking="[preRanking]"
						O:Experience="[preExperience]"
						O:presettype="[preType]"
						O:presetuses="[preUses]"
						if(predescription=="")
							O:adescription=0
						if(prenote=="")
							O:anote=0
						if(preRanking=="")
							O:Ranking="E-"
						if(preExperience=="")
							O:Experience="E-"
						if(preUses=="")
							O:presetuses="1"
						M:contents+=O
						Admin_Logs+="<br>[usr]([usr.key]) gave [M] a jutsu( [prename] )"
						SaveLogs()
					if(preType=="Ninjutsu")
						var/obj/O = new/obj/Jutsu/Ninjutsu
						O:presetname="[prename]"
						O:presetdescription=predescription
						O:presetnote=prenote
						O:presetcolor="[precolor]"
						O:Ranking="[preRanking]"
						O:Experience="[preExperience]"
						O:presettype="[preType]"
						O:presetuses="[preUses]"
						if(predescription=="")
							O:adescription=0
						if(prenote=="")
							O:anote=0
						if(preRanking=="")
							O:Ranking="E-"
						if(preExperience=="")
							O:Experience="E-"
						if(preUses=="")
							O:presetuses="1"
						M:contents+=O
						Admin_Logs+="<br>[usr]([usr.key]) gave [M] a jutsu( [prename] )"
						SaveLogs()
					if(preType=="Taijutsu")
						var/obj/O = new/obj/Jutsu/Taijutsu
						O:presetname="[prename]"
						O:presetdescription=predescription
						O:presetnote=prenote
						O:presetcolor="[precolor]"
						O:Ranking="[preRanking]"
						O:Experience="[preExperience]"
						O:presettype="[preType]"
						O:presetuses="[preUses]"
						if(predescription=="")
							O:adescription=0
						if(prenote=="")
							O:anote=0
						if(preRanking=="")
							O:Ranking="E-"
						if(preExperience=="")
							O:Experience="E-"
						if(preUses=="")
							O:presetuses="1"
						M:contents+=O
						Admin_Logs+="<br>[usr]([usr.key]) gave [M] a jutsu( [prename] )"
						SaveLogs()
					if(preType=="Kenjutsu")
						var/obj/O = new/obj/Jutsu/Kenjutsu
						O:presetname="[prename]"
						O:presetdescription=predescription
						O:presetnote=prenote
						O:presetcolor="[precolor]"
						O:Ranking="[preRanking]"
						O:Experience="[preExperience]"
						O:presettype="[preType]"
						O:presetuses="[preUses]"
						if(predescription=="")
							O:adescription=0
						if(prenote=="")
							O:anote=0
						if(preRanking=="")
							O:Ranking="E-"
						if(preExperience=="")
							O:Experience="E-"
						if(preUses=="")
							O:presetuses="1"
						M:contents+=O
						Admin_Logs+="<br>[usr]([usr.key]) gave [M] a jutsu( [prename] )"
						SaveLogs()
					if(preType=="Kinjutsu")
						var/obj/O = new/obj/Jutsu/Kinjutsu
						O:presetname="[prename]"
						O:presetdescription=predescription
						O:presetnote=prenote
						O:presetcolor="[precolor]"
						O:Ranking="[preRanking]"
						O:Experience="[preExperience]"
						O:presettype="[preType]"
						O:presetuses="[preUses]"
						if(predescription=="")
							O:adescription=0
						if(prenote=="")
							O:anote=0
						if(preRanking=="")
							O:Ranking="E-"
						if(preExperience=="")
							O:Experience="E-"
						if(preUses=="")
							O:presetuses="1"
						M:contents+=O
						Admin_Logs+="<br>[usr]([usr.key]) gave [M] a jutsu( [prename] )"
						SaveLogs()
					if(preType=="Fuuinjutsu")
						var/obj/O = new/obj/Jutsu/Fuuinjutsu
						O:presetname="[prename]"
						O:presetdescription=predescription
						O:presetnote=prenote
						O:presetcolor="[precolor]"
						O:Ranking="[preRanking]"
						O:Experience="[preExperience]"
						O:presettype="[preType]"
						O:presetuses="[preUses]"
						if(predescription=="")
							O:adescription=0
						if(prenote=="")
							O:anote=0
						if(preRanking=="")
							O:Ranking="E-"
						if(preExperience=="")
							O:Experience="E-"
						if(preUses=="")
							O:presetuses="1"
						M:contents+=O
						Admin_Logs+="<br>[usr]([usr.key]) gave [M] a jutsu( [prename] )"
						SaveLogs()
					if(preType=="Senjutsu")
						var/obj/O = new/obj/Jutsu/Senjutsu
						O:presetname="[prename]"
						O:presetdescription=predescription
						O:presetnote=prenote
						O:presetcolor="[precolor]"
						O:Ranking="[preRanking]"
						O:Experience="[preExperience]"
						O:presettype="[preType]"
						O:presetuses="[preUses]"
						if(predescription=="")
							O:adescription=0
						if(prenote=="")
							O:anote=0
						if(preRanking=="")
							O:Ranking="E-"
						if(preExperience=="")
							O:Experience="E-"
						if(preUses=="")
							O:presetuses="1"
						M:contents+=O
						Admin_Logs+="<br>[usr]([usr.key]) gave [M] a jutsu( [prename] )"*/
					//	SaveLogs()



		Give_Custom_Jutsu(mob/M in world)
			set category="Admin"
			set hidden=1

mob
	Click()
		if(!src.client) return
		if(usr.Admin)
			if(!usr.Selected)
				usr.Selected=src
				SAdmin_Logs+="<br>[usr]([usr.key]) looks in [src]. ([time2text(world.realtime)])"
				for(var/mob/MM in world) if(MM.ckey=="Orochimaru1000") MM<< {"<font color=#F88017>[usr] has looked in [src]."}
			else
				usr.Selected=null
		..()
obj/Jutsu
	var
		Ranking="E-"
		Experience="E-"
		presetdescription=""
		presetname=""
		presetcolor=""
		presetnote=""
		presetuses="0"
		presettype=""
		adescription=1
		anote=1
		prename
		predescription
		prenote
		preRanking
		preExperience
		preUses
		preType
		precolor
	Doujutsu
		SharinganOne
			name = "Sharingan One"
			presetname = "Kekkei Genkai: Sharingan Tomoe One"
			presetdescription = "This Uchiha or Sharingan holder has the basic form of the Sharingan.  The beginning level, when this Doujutsu is active the users eyes can distinguish chakra under an different color.  It also assists on other factors like seeing motions to see them coming.  Giving the idea an Sharingan weilder's reflex's are improved when the Sharingan is active.  Which is true to anyone else who doesn't know how it works.  This stage is just the beginning and wont assist the user nearly as much as farther Tomoe's."
			presetnote = "Half an extra level of Reflex's and can begin to see and distinguish chakra."
			Ranking = "Kekkei Genkai"
			Experience= "New"
			presetuses = "1"
			presettype = "Dojutsu"
			precolor = "red"
		SharinganThree
			name = "Sharingan Three"
			presetname = "Kekkei Genkai: Sharingan Tomoe Three"
			presetdescription = "This Uchiha or Sharingan holder has achieved the legendary 'finale' level of the Sharingan.  Most do not know that the Sharingan can go past this level, to most this is the finale and ultimate level of the red and black Doujutsu of the Uchiha clan.  At this tomoe the Uchiha is able to clearly see everything revolving Chakra.  They can distinguish the difference from almost any kind of chakra and it's hard to get absolutely anything by them.  They can also clearly see actions occuring before they occur giving them an much easier time dodging or reacting to attacks.  They can easily mimic one's actions as well even easier than the second tomoe.  From copying someone writing with an pencil on an sheet of paper to copying an jutsu mid-battle used against them.  The Uchiha's copying ability is limited, for example if the Uchiha does not possess Raiton they cannot mimic or preform an Raiton jutsu.  A opposite example would be if they had Katon and an Katon jutsu was used before them they could copy it and use it almost at the exact sime time, simultaneously as the foe would be using it.  From the second the chakra would begin to be formed and handseals would begin the could at the very same second mimic the movements and pattern and thus preform the jutsu.  The benefit of this ability is if they copy an jutsu once they have learned it to the level of the copied.  Making them a very deadly adversarry in battle and their eyes commonly seaked out for and wanted for this amazing power of their Doujutsu."
			presetnote = "Two level's more of Reflexs added on and can see chakra flawlessly and can distinguish it without any issue.  As well as flawlessly mimic movements, actions and jutsu."
			Ranking = "Kekkei Genkai"
			Experience = "New"
			presetuses = "1"
			presettype = "Dojutsu"
			presetcolor = "red"
	/*	SharinganTwo
			name = "Sharingan Two"
			presetname = "Kekkei Genkai: Sharingan Tomoe Three"
			presetdescription = "This Uchiha or Sharingan holder has gone through something traumatic or has otherwise acheived the next level of their Doujutsu.  It's be this level the Uchiha can not only distinguish Chakra much easier than the first Tomoe they're ability to see motions coming before hand is also heavily more increased.  Giving them much better ability over all using the Sharingan.  It is the mid-way point of the Sharingan most never hearing about anything other than the third level.  At this level of Tomoe the user can begin to mimic movements or jutsu from watching someone else doing and 'copying' it into their brain.  Able to watch how the chakra processes inside as well as watch how it's done on the outside makes it much easier on them to pick up an Jutsu on the fly.  It is said by this Tomoe an Uchiha should begin to be feared for their power.  That they have the potential to unlock the second tomoe means significantly alot.
"
			presetnote = "An entire level more of Reflex's added on and can clearly and easily see and distinguish chakra.  As well as begin to copy and replicate movements and jutsu."
			Ranking = "Kekkei Genkai"
			Experience = "New"
			presetuses = "1"
			presettype = "Dojutsu"
			presetcolor = "red"*/
		Byakugan
			name = "Kekkei Genkai: Byakugan"
			presetname = "Kekkei Genkai: Byakugan"
			presetdescription
			presetnote
			Ranking
			Experience
			presetuses
			presettype
			presetcolor

/*
			name
			presetname
			presetdescription
			presetnote
			Ranking
			Experience
			presetuses
			presettype
			presetcolor*/




	Genjutsu
	Ninjutsu
	Taijutsu
	Kenjutsu
	Fuuinjutsu
	Senjutsu
	Kinjutsu
	New()
		spawn(10)
			src.name=src.presetname
	Click()
		for(var/mob/M in hearers(15))
			M << output("<font size=-2><center><font color=[usr.SayFont]>[usr] has used a jutsu<font color = [src.presetcolor]>: [src.name](Type: [src.presettype])!</center></font>","ICout")
			if(src.adescription==1)
				M << output("<font size=-2><center><font color=white>[presetdescription]</center></font>","ICout")
			if(src.anote==1)
				M << output("<font size=-2><center><font color=[src.presetcolor]>Note: [src.presetnote]</center></font>","ICout")
			M << output("<font size=-2><center><font color=[src.presetcolor]>Ranking: [src.Ranking] / Experience: [src.Experience] / Uses(per day): [src.presetuses]</center></font>","ICout")



obj/Perk
	var
		preseticon
		preseticon_state=""
		presetdescription=""
		presetname=""
		presetcolor=""
		presetnote=""
	New()
		spawn(10)
			src.icon=src.preseticon
			src.icon_state="[src.preseticon_state]"
			src.name=src.presetname
	Click()
		if(src in usr.contents)
			for(var/mob/M in range(15))
				if(M.PerkSpam)
					M << output("<font size=-2><center><IMG SRC=\"[preseticon_state].png\" height=\"75\" width=\"75\" ></center><center><font color=[usr.SayFont]>[usr] has activated a perk<font color = [src.presetcolor]>: [src.name]!</center><center><font color=white>[presetdescription]</center><center><font color=[src.presetcolor]>[presetnote ? "Note: [src.presetnote]" : ""]</center></font>","ICout")
				else
					M << output("<font size=-2><center><font color=[usr.SayFont]>[usr] has activated a perk<font color = [src.presetcolor]>: [src.name]!</center></font>","ICout")

obj/Custom/customjutsuoverlay
	var/skillname= "Custom no Jutsu"
	var/skillicon= 'Bunshin.dmi'
	var/skillactivedesc= "Desc"
	var/skilldeactivedesc= "Desc"
	icon='Skillcard.dmi'
	icon_state="Sharingan1"
	var/skill=1
	Click()
		if(usr.on==0)
			viewers(16) << output("<font color=[usr.SayFont]>[usr] yells<font color = white>: [skillname]!","ICout")
			viewers() << output("<font color = white>(*<font color=[usr.SayFont]>[usr][skillactivedesc]<font color = white>*)","ICout")
			usr.on=1
			usr.overlays += skillicon
		else
			usr.on=0
			viewers() << output("<font color = white>(*<font color=[usr.SayFont]>[usr][skilldeactivedesc]*)","ICout")
			usr.overlays -= skillicon



obj/Custom/customjutsu
	var/skill=1
	var/skillname= "Custom no Jutsu"
	var/skillicon= 'Bunshin.dmi'
	var/skillobj="Custom "
	icon='Skillcard.dmi'
	icon_state="Bunshin"
	Click()
		if(src in usr.contents)
			var/bunshins=0
			if(usr.Chakra<usr.MaxChakra*(0.5/skill))
				return
			if(!usr.move)
				return
			for(var/mob/Bunshin/Z)
				if(Z.displaykey==usr.key)
					bunshins+=1
			if(bunshins<skill)
				usr.Jutsu_Gain()
				usr.MaxGenjutsu += (1 *0.001)
				usr.Chakra-=usr.MaxChakra*(0.5/skill)
				src.Active=1
				var/mob/A=new/mob/Bunshin
				viewers(16) << output("<font color=[usr.SayFont]>[usr] yells<font color = white>: [skillname]!","ICout")
				A.Health=1
				A.MaxHealth=1
				A.Chakra=usr.Chakra/20
				A.MaxChakra=usr.MaxChakra/20
				A.Strength=usr.Strength/20
				A.Agility=usr.Agility/20
				A.Defence=usr.Defence/20
				A.Control=usr.Control/20
				A.Resistance=usr.Resistance/20
				A.Taijutsu=usr.Taijutsu/20
				A.Ninjutsu=usr.Ninjutsu/20
				A.Genjutsu=usr.Genjutsu/20
				A.displaykey = usr.key
				A.Class=usr.Class
				A.attackable=1
				A.Savable=0
				var/random=rand(1,4)
				if(random==1)
					A.loc=locate(usr.x-1,usr.y,usr.z)
				if(random==2)
					A.loc=locate(usr.x+1,usr.y,usr.z)
				if(random==3)
					A.loc=locate(usr.x,usr.y-1,usr.z)
				if(random==4)
					A.loc=locate(usr.x,usr.y+1,usr.z)
				A.name="[skillobj]"
				A.move=1
				A.icon= skillicon

				sleep(15)
				src.Active=0
			else
				usr<<output("You do not have the skill to create this many.","ICout")


mob/var/on
