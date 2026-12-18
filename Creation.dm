		//SDG 111 216
var/const/allowed_characters_name = "abcdefghijklmnopqrstuvwxyz' .	"

proc/filter_characters(var/string, var/allowed = allowed_characters_name)
	set background = 1
	if(!string || !allowed) return 0
	var/stringlen = lentext(string)
	var/newstring = ""
	for(var/i = 1 to stringlen)
		var/char = copytext(string, i, i+1)
		if(findtext(allowed, char)) newstring += char
		sleep(-1)
	return newstring

proc/uppercase(var/string, var/pos=1)
	if(!string || !pos) return
	return uppertext(copytext(string, pos, pos+1))+copytext(string, pos+1)


mob
	verb
		begin()
			set hidden= 1
			if(LoginScreen) return
			LoginScreen=1
			if(skalert("Are you sure you want to do this? It will overwrite any previous characters.","ALERT",list("Yes","No"))=="No") return
			if(fexists("Save/[src.ckey]")) fdel("Save/[src.ckey]")
			Creation()
			//world << {"<font color=yellow>Server Information:<font color="#CCCCCC">[src]([src.key]) has begun their adventure!"}
			/*new/obj/hudMeters/Health_01(src.client)
			new/obj/hudMeters/Health_02(src.client)
			updateHealth()
			new/obj/hudMeters2/chakra_01(src.client)
			new/obj/hudMeters2/chakra_02(src.client)
			updateChakra()*/
			src.fakeName="[src.name]"
		contin()
			set hidden= 1
			if(LoginScreen) return
			LoginScreen=1
			winset(usr,"default","is-visible=true")
			winset(usr, null, {"
						default.focus      = "true";
					"})
			winset(src,"default.Startup","is-visible=false")
			winset(src,"default","can-resize=true")
			winset(src,"default","is-maximized=true")
			src.Load()
			//world << {"<font color=yellow>Server Information:<font color="#CCCCCC">[src]([src.key]) has awoken!"}
			src.client.view="[src.width]x[src.height]"
			LoginProc()

		forums()
			set hidden= 1
			src << link("http://rpunited.com/Forum")

mob/var
	hair
	facialhair
	Ranmaru=0
	Uchiha=0
	Hyuuga=0
	Uchiha1=0
	Inuzuka=0
	Nara=0
	Hozuki=0
	Kaguya=0
	Akimichi=0
	Aburame=0
	Dead=0
	White=0
	Pale=0
	Tan=0
	Dark=0
	Female=0
	Kai=0
	returnx
	returny
	returnz
	Kyokugi=0
	copyable=1
	bloodtype=""
	fakeName=""
	Donator=0
var/
	UCHIHAON=1
	NARAON=1
	ABURAMEON=1
	HYUUGAON=1
	INUZUKAON=1
	KAGUYAON=1
	HOZUKION=1
	AKIMICHION=1
	SENJUON=1
	YAMANAKAON=1
	HOSHIGAKION=1
mob/proc
	RandomClans()
		set background=1
		if(prob(0.5)) return "Sensor"
		if(src.Village=="Konohagakure")
			if(prob(2+CLANCHANCE)&&UCHIHAON) return "Uchiha"
			if(prob(3+CLANCHANCE)&&NARAON) return "Nara"
			if(prob(4+CLANCHANCE)&&AKIMICHION) return "Akimichi"
			if(prob(4+CLANCHANCE)&&INUZUKAON) return "Inuzuka"
			if(prob(2+CLANCHANCE)&&HYUUGAON) return "Hyuuga"
			if(prob(2+CLANCHANCE)&&YAMANAKAON) return "Yamanaka"
			if(prob(3+CLANCHANCE)&&ABURAMEON) return "Aburame"
			if(prob(1+CLANCHANCE)&&SENJUON) return "Senju"
		if(src.Village=="Kirigakure")
			if(prob(4+CLANCHANCE)&&KAGUYAON) return "Kaguya"
			if(prob(4+CLANCHANCE)&&HOZUKION) return "Hozuki"
			if(prob(2+CLANCHANCE)&&HOSHIGAKION) return "Hoshigaki"
		return "None"

mob/LOL/verb
	Send_File(mob/person in viewers(src),filez as file)
		set category = "Commands"
		switch(alert(person,"[src]([src.key]) is trying to send you [filez].  Do you accept the file?","**File Transfer**","Yes","No"))
			if("Yes")
				alert(src,"[person] accepted the file","File Accepted")
				person<<ftp(filez)
			if("No")
				alert(src,"[person] declined the file","File Declined")
mob/verb
	FemaleClick()
		set hidden=1
		winset(src,"create.Male","is-checked=false")
	MaleClick()
		set hidden=1
		winset(src,"create.Female","is-checked=false")
	KonohaClick()
		set hidden=1
		winset(src,"create.Sunagakure","is-checked=false")
		winset(src,"create.Kirigakure","is-checked=false")
		winset(src,"create.IronTemple","is-checked=false")
	SunaClick()
		set hidden=1
		winset(src,"create.Konohagakure","is-checked=false")
		winset(src,"create.Kirigakure","is-checked=false")
		winset(src,"create.IronTemple","is-checked=false")
	KiriClick()
		set hidden=1
		winset(src,"create.Konohagakure","is-checked=false")
		winset(src,"create.Sunagakure","is-checked=false")
		winset(src,"create.IronTemple","is-checked=false")
	IronClick()
		set hidden=1
		winset(src,"create.Konohagakure","is-checked=false")
		winset(src,"create.Sunagakure","is-checked=false")
		winset(src,"create.Kirigakure","is-checked=false")
	ClanClick()
		set hidden=1
		if(winget(src,"create.Clan","is-checked")=="true")
			winset(src,"create.ClanName","is-visible=true")
		else
			winset(src,"create.ClanName","is-visible=false")
	Finish()
		set hidden=1
		if(!src.client) return
		if(client.show_verb_panel) return
		src.Uchiha=0
		src.Hyuuga=0
		src.Yamanaka=0
		src.Hoshigaki=0
		src.Inuzuka=0
		src.Akimichi=0
		src.Aburame=0
		src.Nara=0
		src.Kaguya=0
		src.Hozuki=0
		src.Senju=0
		White=0
		Pale=0
		Tan=0
		Dark=0
		Female=0
		if(winget(src,"create.Clan","is-checked")=="true"&&client)
			src.Clan = winget(src,"create.ClanName","text")//skinput2("What will your family name be? (No commas, one word only)", "Name")
			var/leng = lentext(src.Clan)
			if((leng>20) || (leng<3))
				skalert("The name must be between 3 and 20 characters.")
				src.Clan = "None"
				return
			if(uppertext(src.Clan) == src.Clan)
				skalert("Your name may not consist entirely of capital letters.")
				src.Clan = "None"
				return
			if(filter_characters(Clan)!=src.Clan)
				skalert("\"[src.Clan]\" contains an invalid character.  Allowed characters are:\n[allowed_characters_name]")
				Clan = "None"
				return
			if(Clan==""||findtext(Clan,"\n"))
				skalert("You name contains an invalid character.")
				Clan="None"
				return
			src.Clan = uppercase(src.Clan, 1)
		else
			Clan="None"
		src.name = winget(src,"create.Name","text")//skinput2("What will your name be? (No commas, one word only)", "Name")
		var/lengs = lentext(src.name)
		if((lengs>20) || (lengs<3))
			skalert("The name must be between 3 and 20 characters.")
			src.name = null
			return
		if(uppertext(src.name) == src.name)
			skalert("Your name may not consist entirely of capital letters.")
			src.name = null
			return
		if(filter_characters(name)!=src.name)
			skalert("\"[src.name]\" contains an invalid character.  Allowed characters are:\n[allowed_characters_name]")
			name = null
			return
		if(name==""||findtext(name,"\n"))
			skalert("You name contains an invalid character.")
			name=null
			return
		if(Clan=="None") src.name = uppercase(src.name, 1)
		else src.name = "[uppercase(Clan, 1)], [uppercase(src.name, 1)]"
		var/Age=winget(src,"create.Age","text")
		if(findtext(Age,"."))
			skalert("Your age must be a whole number.")
			return
		Age=text2num(Age)
		if(!isnum(Age))
			skalert("Your age contains an invalid character.")
			return
		if(Age<=1)
			skalert("Your age must be above 1.")
			return
		if(Age>=45)
			skalert("Your age must be below 45.")
			return
		src.Age=Age
		var/village
		if(winget(src,"create.IronTemple","is-checked")=="true")
			village="Northern Temple"
			if(iwa=="Disabled")
				skalert("The Northern Temple is currently disabled.")
				return
		if(winget(src,"create.Konohagakure","is-checked")=="true")
			village="Konohagakure"
			if(kono=="Disabled")
				skalert("Konohagakure is currently disabled.")
				return
		if(winget(src,"create.Sunagakure","is-checked")=="true")
			village="Sunagakure"
			if(suna=="Disabled")
				skalert("Sunagakure is currently disabled.")
				return
		if(winget(src,"create.Kirigakure","is-checked")=="true")
			if(kiri=="Disabled")
				skalert("Kirigakure is currently disabled.")
				return
			village="Kirigakure"
		if(winget(src,"create.Kirigakure","is-checked")=="false"&&winget(src,"create.Sunagakure","is-checked")=="false"&&winget(src,"create.Konohagakure","is-checked")=="false"&&winget(src,"create.IronTemple","is-checked")=="false")
			skalert("Select a village.")
			return
		if(village=="Konohagakure")
			src.Village = "Konohagakure"
			src.CVillage = "Konohagakure"
			src.MaxChakra += rand(5,150)/10
			//src.Exp += rand(3,120)/10
		if(village=="Kirigakure")
			src.Village = "Kirigakure"
			src.CVillage = "Kirigakure"
			//src.Exp += rand(3,200)/10
		if(village=="Sunagakure")
			src.Village = "Sunagakure"
			src.CVillage = "Sunagakure"
			src.MaxStamina += rand(5,150)/10
			//src.Exp += rand(3,100)/10
		if(village=="Northern Temple")
			src.Village = "Northern Temple"
			src.CVillage = "Northern Temple"
			src.MaxStamina += rand(5,150)/10
		//	src.Exp += rand(3,100)/10
		var/sex
		if(winget(src,"create.Male","is-checked")=="true")
			sex="Male"
		if(winget(src,"create.Female","is-checked")=="true")
			sex="Female"
		if(winget(src,"create.Male","is-checked")=="false"&&winget(src,"create.Female","is-checked")=="false")
			skalert("Select a gender.")
			return
		Gender="[lowertext(sex)]"
		var/texts=winget(src,"create.Profile","text")
		if(texts) profile={"<html>
<head><center><title>Character Profile</title></center></head>
<body><body bgcolor=#2C2C2C text=white>
[texts]
</body>
"}
		if(!Hoshigaki)
			switch(sex)
				if("Male")
					var/skin = src.CustomInput("Skin Selection","Please choose your skin color.",list("White","Tan","Dark","Pale"))
					if(skin&&skin:name)
						switch(skin:name)
							if("White")
								src.icon = 'Base_Pale.dmi'
								src.Pale=1
							if("Tan")
								src.icon = 'Base_Tan.dmi'
								src.Tan=1
							if("Dark")
								src.icon = 'Base_Black.dmi'
								src.Dark=1
							if("Pale")
								src.icon = 'Base_White.dmi'
								src.White=1
				if("Female")
					src.Female=1
					var/skin = src.CustomInput("Skin Selection","Please choose your skin color.",list("White","Tan","Dark","Pale"))
					if(skin&&skin:name)
						switch(skin:name)
							if("White")
								src.icon = 'Base_FemalePale.dmi'
								src.Pale=1
							if("Tan")
								src.icon = 'Base_FemaleTan.dmi'
								src.Tan=1
							if("Dark")
								src.icon = 'Base_FemaleBlack.dmi'
								src.Dark=1
							if("Pale")
								src.icon = 'Base_FemaleWhite.dmi'
								src.White=1
		else
			usr.icon= 'HosBase_White.dmi'
			if("Female")
				usr.icon= 'HosBase_FemalePale.dmi'
		Log_Year=Year
		if(src.Clan=="None")
			ClanWtf()
		Hair()
		Element()
		Traitsss()
		Racelol()
		Finalizee()
		//spawn() src.Age_Death()
		if(!name) del(src)
mob/proc
	Blood()
		var/random=rand(1,6)
		if(random==1)
			src.bloodtype="O-"
		if(random==2)
			src.bloodtype="O+"
		if(random==3)
			src.bloodtype="A+"
		if(random==4)
			src.bloodtype="B+"
		if(random==5)
			src.bloodtype="A-"
		if(random==6)
			src.bloodtype="B-"
mob/var/Gender="male"
mob/proc
	LoginProc()
		src.verbs+=/mob/LOL/verb/Send_File
		if(src.KO)
			src.move=0
			src.attacking=1
			src.icon_state="KO"
			spawn(1200)
				src.UnKo()
		if(src.swim)
			src.swim=0
			src.onwater=0
		src.KawaDelay=0
		src.ShunshinDelay=0
		src.attacking=0
		src.firing=0
		src.overlays -= 'Swim.dmi'
		src.fakeName="[src.name]"

		/*new/obj/hudMeters/Health_01(src.client)
		new/obj/hudMeters/Health_02(src.client)
		updateHealth()
		new/obj/hudMeters2/chakra_01(src.client)
		new/obj/hudMeters2/chakra_02(src.client)
		updateChakra()*/
		client.show_verb_panel=1
		src.stat=1
		src.attacking=0
		src.loc=locate(src.lx,src.ly,src.lz)
		spawn()src.Regenerate()
		spawn()src.Hunger()
		spawn()src.AutoSave()
		spawn()src.Age_Update()
		spawn()src.AdminCheck()
		spawn()src.Mute_Check()
		spawn()src.AutoAFK()
		spawn()src.RPCheck()
		spawn()src.WaterGain()
		spawn()src.CliffGain()
		spawn() Run()
		if(!usr.Headbands) usr.mouse_over_pointer=image('Symbols.dmi',"None")
		src.LoginUpdate()
		if(src.name==src.key)
			src.name=src.Oname
		if(src.name==src.key)
			src.name=src.fakeName
		/*if(src.loc==null&&src.Village=="Konohagakure")
			src.loc=locate(52,58,20)
		if(src.loc==null&&src.Village=="Kirigakure")
			src.loc=locate(123,179,3)
		if(src.loc==null&&src.Village=="Sunagakure")
			src.loc=locate(64,181,10)
		if(src.loc==null&&src.Village=="None")
			src.loc=locate(6,4,8)
		if(src.Dead)
			src.loc=locate(168,161,22)*/
/*Start()
		switch(input("What would you like to do?") in list ("Create a New Character","Continue an Existing Character","Visit the Forum"))
			if("Create a New Character")
				src.Creation()
				src.Oname=src.name
				world << {"<font color=yellow>Server Information:<font color="#CCCCCC">[src]([src.key]) has begun their adventure!"}
				/*new/obj/hudMeters/Health_01(src.client)
				new/obj/hudMeters/Health_02(src.client)
				updateHealth()
				new/obj/hudMeters2/chakra_01(src.client)
				new/obj/hudMeters2/chakra_02(src.client)
				updateChakra()*/
				src.fakeName="[src.name]"
			if("Continue an Existing Character")
				src.Load()
				world << {"<font color=yellow>Server Information:<font color="#CCCCCC">[src]([src.key]) has awoken!"}
				src.client.view="[src.width]x[src.height]"
				LoginProc()

			if("Visit the Forum")
				src << link("slbyond.forumotion.com")
				src.Start()*/


	Creation()
		winset(src,"create.Kirigakure","is-checked=false")
		winset(src,"create.Sunagakure","is-checked=false")
		winset(src,"create.IronTemple","is-checked=false")
		winset(src,"create.Konohagakure","is-checked=false")
		winset(src,"create.Male","is-checked=false")
		winset(src,"create.Female","is-checked=false")
		winset(src,"create.Clan","is-checked=false")
		winset(src,"startup.Creation","is-visible=true")
	//	src.Village()


		//src.Clan() in Village
		//src.Skin() in clan
		//src.Hair() in skin
		//src.Name() in hair
		//src.Age() in name
		//src.Element() in name
		//src.Traitsss() in elements
		//src.Racelol() in traits
		//src.Locate()
		//src.Savable=1
		//client.show_verb_panel=1
		//src.stat=1
		//src.Oicon=src.icon
		//src.Regenerate()
		//src.AutoSave()
		//src.Hunger()
	Finalizee()
	//	src.Locate()
		if(client.show_verb_panel) return
		src<<output("You are now on the tutorial island. Speak to the NPCs for more information, or run to the end to skip!","ICout")
		src.loc=locate(146,172,21)
		winset(src,"default","is-visible=true")
		winset(src, null, {"
						default.focus      = "true";
					"})
		winset(src,"default.Startup","is-visible=false")
		src.Savable=1
		client.show_verb_panel=1
		for(var/obj/items/I in src.contents)
			del(I)
		var/obj/items/Ryo/R=new(src)
		R.amount=rand(200,300)
		var/obj/items/Clothing/Shirt/S=new(src)
		S.worn = 1
		S.suffix = "Equipped"
		overlays += S.icon
		var/obj/items/Clothing/Pants/X=new(src)
		X.worn = 1
		X.suffix = "Equipped"
		overlays += X.icon
		var/obj/items/Clothing/Shoes/Y=new(src)
		Y.worn = 1
		Y.suffix = "Equipped"
		overlays += Y.icon
		src.stat=1
		src.Oicon=src.icon
		Oname=src.name
		notices = loginnotices
		see_in_dark=3
		if(!usr.Headbands) usr.mouse_over_pointer=image('Symbols.dmi',"None")
		winset(src,"default","can-resize=true")
		winset(src,"default","is-maximized=true")
		spawn() src.RPCheck()
		spawn() Run()
		src.verbs+=/mob/LOL/verb/Send_File
		if(client.IsByondMember())
			src<<output("Thanks for supporting BYOND. For your added support, you've recieved fifty extra starting cash, and a special hat!","ICout")
			R.amount+=50
			new/obj/items/Clothing/BYONDHat(src)
		OOCFont = "#009966"
		if(client.IsByondMember())
			OOCFont = "#00FFFF"
	//	if(Donator)
	//		OOCFont = "#990000"
		if(Admin)
			OOCFont="#FFFF00"
	Element()
		if(client.show_verb_panel) return
		var/random=rand(1,5)
		if(random==1)
			src.PrimaryElement="Fire"
		if(random==2)
			src.PrimaryElement="Wind"
		if(random==3)
			src.PrimaryElement="Lightning"
		if(random==4)
			src.PrimaryElement="Earth"
		if(random==5)
			src.PrimaryElement="Water"
		if(Hoshigaki||Hozuki)
			src.PrimaryElement="Water"
		if(prob(28))
			random=rand(1,5)
			if(random==1)
				src.SecondaryElement="Fire"
			if(random==2)
				src.SecondaryElement="Wind"
			if(random==3)
				src.SecondaryElement="Lightning"
			if(random==4)
				src.SecondaryElement="Earth"
			if(random==5)
				src.SecondaryElement="Water"
			if(src.PrimaryElement==src.SecondaryElement)
				src.SecondaryElement=""
		if(prob(10))
			random=rand(1,5)
			if(random==1)
				src.TrietaryElement="Fire"
				src.Has3rd=1
			if(random==2)
				src.TrietaryElement="Wind"
				src.Has3rd=1
			if(random==3)
				src.TrietaryElement="Lightning"
				src.Has3rd=1
			if(random==4)
				src.TrietaryElement="Earth"
				src.Has3rd=1
			if(random==5)
				src.TrietaryElement="Water"
				src.Has3rd=1
			if(src.PrimaryElement==src.TrietaryElement||src.SecondaryElement==src.TrietaryElement)
				src.TrietaryElement=""
				src.Has3rd=0
//if(skalert("Are you sure you want to boot [M] from the [village] village?","Confirm",list("No","Yes"))=="No") return
	/*Village()
		var/list/stuff=new/list
		if(kono=="Enabled")stuff+="Konohagakure"
		if(suna=="Enabled")stuff+="Sunagakure"
		//if(kiri=="Enabled")stuff+="Kirigakure"
		var/village = skalert("Which village do you belong to?","Village",stuff)
		if(village=="Konohagakure")
			src.Village = "Konohagakure"
			src.CVillage = "Konohagakure"
			src.MaxChakra += rand(5,150)/10
			src.Exp += rand(3,120)/10
		if(village=="Kirigakure")
			src.Village = "Kirigakure"
			src.CVillage = "Kirigakure"
			src.Exp += rand(3,200)/10
		if(village=="Sunagakure")
			src.Village = "Sunagakure"
			src.CVillage = "Sunagakure"
			src.MaxStamina += rand(5,150)/10
			src.Exp += rand(3,100)/10
		src.Clan()*///mob/proc/skinput2(prompt,title,initial,Number)*/
/*	Clan()*/
	/*	if(src.Village=="Konohagakure"||src.Village=="Sunagakure"||src.Village=="Kirigakure"||src.Village=="Iwagakure")
			src.Clan="None"
			if(skalert("Would you like to be the founder of your own clan?","Founder",list("Yes","No"))=="Yes")
				src.Clan = skinput2("Please choose a name for your clan.\n(This will also be your surname)","Clan Name")
				if(src.Clan=="")
					src.Clan="None"
				if(lentext(src.Clan)>30)
					src<<"Hah! Dun think so."
					src.Clan="None"
			else
				src.Clan="None"


				src.name=null*/
	/*	src.Clan="None"
		if(src.Village=="Konohagakure"||src.Village=="Sunagakure"||src.Village=="Kirigakure"||src.Village=="Iwagakure")
			//if(skalert("Would you like be a member of a non-canon clan?","Clan",list("Yes","No"))=="Yes")
			while(src.Clan=="None" && src.client)
				sleep(1)
				src.Clan = winget(src,"create.ClanName","text")//skinput2("What will your family name be? (No commas, one word only)", "Name")
				if(!src.client) return
				var/leng = lentext(src.Clan)
				if((leng>20) || (leng<3))
					skalert("The name must be between 3 and 20 characters.")
					src.Clan = "None"
					continue
				if(uppertext(src.Clan) == src.Clan)
					skalert("Your name may not consist entirely of capital letters.")
					src.Clan = "None"
					continue
				if(filter_characters(Clan)!=src.Clan)
					skalert("\"[src.Clan]\" contains an invalid character.  Allowed characters are:\n[allowed_characters_name]")
					Clan = "None"
					continue
				if(Clan==""||findtext(Clan,"\n"))
					skalert("You name contains an invalid character.")
					Clan="None"
					continue
			if(!src.client) return
			src.Clan = uppercase(src.Clan, 1)
		else
			Clan="None"*/

	//	src.Skin()
//var/r = M.CustomInput("Rank Selection","[name] currently has [Funds] Ryo in it's funds ([Funds]/[LevelFundsMax] to next level). Deposit, or Withdraw?", list("Deposit","Withdraw","Cancel"))
	/*Skin()
		var/sex = skalert("Which sex are you, a male or a female?","Which sex are you?",list("Male","Female"))
		Gender="[lowertext(sex)]"
		switch(sex)
			if("Male")
				var/skin = src.CustomInput("Skin Selection","Please choose your skin color.",list("White","Tan","Dark","Pale"))
				switch(skin:name)
					if("White")
						src.icon = 'Base_Pale.dmi'
						src.Pale=1

					if("Tan")
						src.icon = 'Base_Tan.dmi'
						src.Tan=1

					if("Dark")
						src.icon = 'Base_Black.dmi'
						src.Dark=1

					if("Pale")
						src.icon = 'Base_White.dmi'
						src.White=1
			if("Female")
				src.Female=1
				var/skin = src.CustomInput("Skin Selection","Please choose your skin color.",list("White","Tan","Dark","Pale"))
				switch(skin:name)
					if("White")
						usr.icon = 'Base_FemalePale.dmi'
						usr.Pale=1
					if("Tan")
						usr.icon = 'Base_FemaleTan.dmi'
						usr.Tan=1
					if("Dark")
						usr.icon = 'Base_FemaleBlack.dmi'
						usr.Dark=1
					if("Pale")
						usr.icon = 'Base_FemaleWhite.dmi'
						usr.White=1
		usr.Hair()
		usr.Name()*/

	Hair()
		src.overlays -= facialhair
		src.overlays -= hair
		src.hair = null
		src.facialhair=null
		src.overlays-=facialhair
		src.overlays -= hair
		var/hairstyle = src.CustomInput("Hair Selection","Please choose the hair style you'd like.",list("Bald","Rihanna","Lightning","Skrillex","Girl Next Door","Ski","Bowl Cut","Untidy","Unbrushed","Buns","Back Pigtail","Short-cut","Short Spikey","Slanted Top","Gelled Top","Topknot","Bangs 2","Bangs","Afro","Messy","Messy Afro","Mohawk","Buzzcut","Ski-jump","Orderly","Double Topknot Male","Long Ponytail","Loose","Loose Ponytail","Messy Gel","Double Topknot Female","Long","Balding","Ponytail","Spiked Back","Uncombed","Spikey","Topknot","Untidy","Trimmed Long","Wild Long","Bed Head","Side Spikey Pig Tail","Two Spikey Pig Tail","Tomboy","Cloud Strife"))
		if(!hairstyle) return
		switch(hairstyle:name)
			if("Bald")
				src.hair = null
			if("Girl Next Door")
				hair='hair1.dmi'
			if("Skrillex")
				hair='hair2.dmi'
			if("Lightning")
				hair='hair3.dmi'
			if("Untidy")
				hair='a.dmi'
			if("Back Pigtail")
				hair='b.dmi'
			if("Buns")
				hair='c.dmi'
				//"Short-cut","Short Spikey"
			if("Rihanna")
				hair='hair5.dmi'
			if("Bangs 2")
				hair='hair4.dmi'
			if("Bowl Cut")
				hair='Hair_Bowl.dmi'
			if("Orderly")
				hair='Hair_Hinata.dmi'
			if("Double Topknot Male")
				hair='Hair_Choji.dmi'
			if("Buzzcut")
				hair='Hair_Villager.dmi'
			if("Short Spikey")
				hair='Hair_Juugo.dmi'
			if("Long Ponytail")
				hair='Tsunade.dmi'
			if("Slanted Top")
				hair='Hair_Kakashi.dmi'
			if("Gelled Top")
				hair='Hair_Kisame.dmi'
			if("Short-cut")
				hair='Hair_Short.dmi'
			if("Topknot")
				hair='Hair_Chiyo.dmi'
			if("Wild Long")
				hair='Jiraiya.dmi'
			if("Bangs")
				hair='Hair_Emo.dmi'
			if("Trimmed Long")
				hair='Hair_Wild.dmi'
			if("Loose Ponytail")
				hair='Hair_Loose_Ponytail.dmi'
			if("Long")
				hair='Hair_Long.dmi'
			if("Balding")
				hair='Hair_Little.dmi'
			if("Ponytail")
				hair='Hair_Ponytail.dmi'
			if("Loose")
				hair='Hair_Sakura.dmi'
			if("Spiked Back")
				hair='Hair_Sasuke.dmi'
			if("Uncombed")
				hair='Hair_Naruto.dmi'
			if("Spikey")
				hair='Hair_Spikey.dmi'
			if("Messy Gel")
				hair='Hair_Spikey2.dmi'
			if("Ski-jump")
				hair='Hair_Spikey3.dmi'
			if("Topknot")
				hair='Hair_Topknot.dmi'
			if("Double Topknot Female")
				hair='Hair_Tenten.dmi'
			if("Mohawk")
				hair='Hair_Mohawk.dmi'
			if("Afro")
				hair='Afro.dmi'
			if("Messy Afro")
				hair='Hair_Crazy-Afro.dmi'
			if("Messy")
				hair='Hair_Crazy.dmi'
			if("Unbrushed")
				hair='Hair_Untidy.dmi'
			if("Bed Head")
				hair='a.dmi'
			if("Side Spikey Pig Tail")
				hair='b.dmi'
			if("Two Spikey Pig Tail")
				hair='c.dmi'
			if("Tomboy")
				hair='d.dmi'
			if("Cloud Strife")
				hair='e.dmi'
		if(src.hair)
			hair += input("Please select your Hair colour") as color
			overlays+=hair
		if(Gender=="male")
			var/facialhairs = src.CustomInput("Facial Hair Selection","Please choose the facial hair you'd like.",list("Beard","Goatee","None"))
			if(!facialhairs) return
			switch(facialhairs:name)
				if("Beard")
					src.facialhair = 'beard.dmi'
				if("Goatee")
					src.facialhair = 'goatee.dmi'
				if("None")
					src.facialhair=null
			if(src.facialhair)
				facialhair += input("Please select your facial hair colour") as color
				overlays+=facialhair

/*	Name()
		src.Age()
		usr.name=null
	//	var/tempname=skinput2("Please choose a name for your character.(20 letter limit)","Name")
	//	name=html_encode(copytext(tempname,1,20))
	//	var/spaces=findtext(name," "))
		while(!src.name && src.client)
			sleep(1)
			src.name = skinput2("What will your name be? (No commas, one word only)", "Name")
			if(!src.client) return
			var/leng = lentext(src.name)
			if((leng>20) || (leng<3))
				skalert("The name must be between 3 and 20 characters.")
				src.name = null
				continue
			if(uppertext(src.name) == src.name)
				skalert("Your name may not consist entirely of capital letters.")
				src.name = null
				continue
			if(filter_characters(name)!=src.name)
				skalert("\"[src.name]\" contains an invalid character.  Allowed characters are:\n[allowed_characters_name]")
				name = null
				continue
			if(name==""||findtext(name,"\n"))
				skalert("You name contains an invalid character.")
				name=null
				continue
		if(!src.client) return
		src.name = uppercase(src.name, 1)
		if(usr.Clan=="None")
			ClanWtf()
			usr.Element()
		else
			usr.name="[usr.Clan], [name]"
			usr.Element()*/

	Traitsss()
		if(client.show_verb_panel) return
		if(prob(75))
			src.Trait="Average"
			src.StaminaGain = rand(11.5,18.5)/10
			src.ChakraGain = rand(11.5,18.5)/10
			src.StrengthGain = rand(11.5,18.5)/10
			src.AgilityGain = rand(11.5,18.5)/10
			src.OffenceGain = rand(11.5,18.5)/10
			src.DefenceGain = rand(11.5,18.5)/10
			src.ControlGain = rand(11.5,18.5)/10
			src.ResistanceGain = rand(11.5,18.5)/10
			src.TaijutsuGain = rand(11.5,18.5)/10
			src.NinjutsuGain = rand(11.5,18.5)/10
			src.GenjutsuGain = rand(11.5,18.5)/10
		else
			var/random=rand(1,6)
			if(random==1)

				src.Trait="Hard Worker"
				src.StaminaGain = rand(18,22)/10
				src.ChakraGain = rand(11,15)/10
				src.StrengthGain = rand(12,18.5)/10
				src.AgilityGain = rand(11,15)/10
				src.OffenceGain = rand(15,20)/10
				src.DefenceGain = rand(12,19)/10
				src.ControlGain = rand(12,16)/10
				src.ResistanceGain = rand(11.5,18.5)/10
				src.TaijutsuGain = rand(15,20)/10
				src.NinjutsuGain = rand(9,15)/10
				src.GenjutsuGain = rand(9,15)/10

			if(random==2)
				src.Trait="Slacker"
				src.StaminaGain = rand(9,13)/10
				src.ChakraGain = rand(11.5,18.5)/10
				src.StrengthGain = rand(11.5,18.5)/10
				src.AgilityGain = rand(10,14)/10
				src.OffenceGain = rand(10,15.5)/10
				src.DefenceGain = rand(11.5,18.5)/10
				src.ControlGain = rand(18,21.5)/10
				src.ResistanceGain = rand(11.5,18.5)/10
				src.TaijutsuGain = rand(10,16)/10
				src.NinjutsuGain = rand(18,25)/10
				src.GenjutsuGain = rand(11.5,18.5)/10

			if(random==3)
				src.Trait="Genius"
				src.StaminaGain = rand(9.5,15)/10
				src.ChakraGain = rand(11.5,18.5)/10
				src.StrengthGain = rand(11.5,18.5)/10
				src.AgilityGain = rand(11.5,18.5)/10
				src.OffenceGain = rand(11.5,18.5)/10
				src.DefenceGain = rand(7,11.5)/10
				src.ControlGain = rand(11.5,18.5)/10
				src.ResistanceGain = rand(7,11.5)/10
				src.TaijutsuGain = rand(18,22)/10
				src.NinjutsuGain = rand(18,22)/10
				src.GenjutsuGain = rand(18,22)/10
			if(random==4)
				src.Trait="Pacifist"
				src.StaminaGain = rand(11.5,18.5)/10
				src.ChakraGain = rand(11.5,25)/10
				src.StrengthGain = rand(6,12)/10
				src.AgilityGain = rand(11.5,18.5)/10
				src.OffenceGain = rand(11.5,18.5)/10
				src.DefenceGain = rand(11.5,18.5)/10
				src.ControlGain = rand(11.5,25)/10
				src.ResistanceGain = rand(1.15,1.85)/10
				src.TaijutsuGain = rand(11.5,18.5)/10
				src.NinjutsuGain = rand(11.5,25)/10
				src.GenjutsuGain = rand(11.5,25.5)/10
			if(random==5)
				src.Trait="Powerful"
				src.StaminaGain = rand(11.5,18.5)/10
				src.ChakraGain = rand(11.5,25)/10
				src.StrengthGain = rand(11.5,18.5)/10
				src.OffenceGain = rand(11.5,18.5)/10
				src.AgilityGain = rand(11.5,18.5)/10
				src.DefenceGain = rand(11.5,18.5)/10
				src.ControlGain = rand(10.5,15)/10
				src.ResistanceGain = rand(11.5,18.5)/10
				src.TaijutsuGain = rand(11.5,18.5)/10
				src.NinjutsuGain = rand(11.5,20.5)/10
				src.GenjutsuGain = rand(11.5,12.5)/10

			if(random==6)
				src.Trait="Sadist"
				src.StaminaGain = rand(11.5,18.5)/10
				src.ChakraGain = rand(11.5,12)/10
				src.StrengthGain = rand(11.5,22.5)/10
				src.AgilityGain = rand(6.5,12.5)/10
				src.OffenceGain = rand(11.5,20.5)/10
				src.DefenceGain = rand(11.5,18.5)/10
				src.ControlGain = rand(11.5,18.5)/10
				src.ResistanceGain = rand(10.5,15.5)/10
				src.TaijutsuGain = rand(11.5,18.5)/10
				src.NinjutsuGain = rand(11.5,18.5)/10
				src.GenjutsuGain = rand(11.5,18.5)/10
		if(Senju)
			src.StaminaGain = rand(14.5,25.5)/10
			src.ChakraGain = rand(14.5,25.5)/10
	Racelol()
		if(client.show_verb_panel) return
		if(src.Uchiha)
			src.PrimaryElement="Fire"
		if(src.Village=="Sunagakure"&&prob(2))
			src.SecondaryElement="Magneticism"
		if(src.Hyuuga)
			src.overlays += 'Hyuuga.dmi'
		if(src.Kaguya)
			src.overlays += 'Kaguya.dmi'
		if(src.Inuzuka)
			src.Inuzuka=1//Add whatever you want for this clan to have or wutnot <- Thats there for a placement
		if(src.Akimichi)
			src.Akimichi=1 //^^^^ Same as above
		if(src.Aburame)
			src.Aburame=1 //^^^ Same
		if(src.Nara)
			Nara=1/////////^^Same
		if(src.Hozuki)
			Hozuki=1/////////////^^^^^^^^^^
	Locate()
		if(src.Village=="Konohagakure")
			KonohaFunds -= 100
			src.loc=locate(243,137,29)
			winset(src,"default","is-visible=true")
			winset(src, null, {"
						default.focus      = "true";
					"})
			winset(src,"default.Startup","is-visible=false")
			winset(src,"default","can-resize=true")
			if(autogenin==0)
				src.Class="Citizen"
				src.Grade="E"
				src.Cap=20
			if(autogenin==1)
				src.Class="Rookie Genin"
				src.Grade="D-"
				src.Cap=100
				src.contents += new/obj/items/Clothing/Headband
				var/obj/O = new/obj/Jutsu/Genjutsu
				O:presetname="Ninja Art: Henge"
				O:presetdescription="Given all the missions ninja are assigned to - battle, intelligence gathering, diversions - this is a priceless ninjutsu. It is typically used to change into people other than oneself, but one also has the ability to change into animals, plants, and even inanimate objects like weapons. This gives this technique an abundance of uses. The transformation of a skilled shinobi will be exactly like the genuine article, so it will be impossible to tell the two apart. On the other hand, a transformation performed by an inexperienced person will have obvious discrepancies. It will be impossible to deceive anyone with it. This is one of the most basic ninjutsu, as such most shinobi know how to perform it."
				O:presetnote="The User doesn't gain the power or strength of the person he/she is henging into"
				O:presetcolor="#8FBC8F"
				O:Ranking="E"
				O:Experience="Excellent"
				O:presettype="Genjutsu"
				O:presetuses="Ranges"
				src.contents +=O
				var/obj/P = new/obj/Jutsu/Genjutsu
				P:presetname="Ninja Art: Bunshin"
				P:presetdescription="A ninjutsu that creates an intangible copy of one's own body, without any substance. Since the clone itself doesn't have the ability to attack, and thus can only be used to confuse the enemy, it is mainly used in combination with other ninjutsu. It's a basic technique, but depending on one's ingenuity, it can be used effectively. The clones will dissipate when they come into contact with something."
				P:presetnote="This is a Genjustu Bunshin, cannot do any physical damage. Nor has any mass to cast a shadow."
				P:presetcolor="#8FBC8F"
				P:Ranking="E"
				P:Experience="Excellent"
				P:presettype="Genjutsu"
				P:presetuses="Ranges"
				src.contents +=P
				var/obj/L = new/obj/Jutsu/Ninjutsu
				L:presetname="Ninja Art: Kawarimi"
				L:presetdescription="With this technique, one replaces their own body with a block of wood or some other object, the moment an attack lands. This creates an optical illusion, making the enemy think the attack was successful. From this, the user can use the lapse in the enemy's attention to attack or flee from the battlefield. Explosive tags can be attached to the replacement for an added surprise. It's a basic ninjutsu even taught at the Academy, but it's a useful art that can be applied in variety of situations."
				L:presetnote="The user can reveal this jutsu AFTER he/she is hit. The user cannot use another jutsu when they have activated this Jutsu."
				L:presetcolor="#8FBC8F"
				L:Ranking="E"
				L:Experience="Excellent"
				L:presettype="Ninjutsu"
				L:presetuses="Ranges"
				src.contents +=L
				src.contents += new/obj/Genjutsu/Bunshin
				src.contents += new/obj/Ninjutsu/Kawarimi
				src.contents += new/obj/Genjutsu/Henge
		if(src.Village=="Sunagakure")
			SunaFunds -= 100
			src.loc=locate(144,161,11)
			winset(src,"default","is-visible=true")
			winset(src, null, {"
						default.focus      = "true";
					"})
			winset(src,"default.Startup","is-visible=false")
			if(autogenin==0)
				src.Class="Citizen"
				src.Grade="E"
				src.Cap=20
			if(autogenin==1)
				src.Class="Rookie Genin"
				src.Grade="D-"
				src.Cap=100
				src.contents += new/obj/items/Clothing/Headband
				var/obj/O = new/obj/Jutsu/Genjutsu
				O:presetname="Ninja Art: Henge"
				O:presetdescription="Given all the missions ninja are assigned to - battle, intelligence gathering, diversions - this is a priceless ninjutsu. It is typically used to change into people other than oneself, but one also has the ability to change into animals, plants, and even inanimate objects like weapons. This gives this technique an abundance of uses. The transformation of a skilled shinobi will be exactly like the genuine article, so it will be impossible to tell the two apart. On the other hand, a transformation performed by an inexperienced person will have obvious discrepancies. It will be impossible to deceive anyone with it. This is one of the most basic ninjutsu, as such most shinobi know how to perform it."
				O:presetnote="The User doesn't gain the power or strength of the person he/she is henging into"
				O:presetcolor="#8FBC8F"
				O:Ranking="E"
				O:Experience="Excellent"
				O:presettype="Genjutsu"
				O:presetuses="Ranges"
				src.contents +=O
				var/obj/P = new/obj/Jutsu/Genjutsu
				P:presetname="Ninja Art: Bunshin"
				P:presetdescription="A ninjutsu that creates an intangible copy of one's own body, without any substance. Since the clone itself doesn't have the ability to attack, and thus can only be used to confuse the enemy, it is mainly used in combination with other ninjutsu. It's a basic technique, but depending on one's ingenuity, it can be used effectively. The clones will dissipate when they come into contact with something."
				P:presetnote="This is a Genjustu Bunshin, cannot do any physical damage. Nor has any mass to cast a shadow."
				P:presetcolor="#8FBC8F"
				P:Ranking="E"
				P:Experience="Excellent"
				P:presettype="Genjutsu"
				P:presetuses="Ranges"
				src.contents +=P
				var/obj/L = new/obj/Jutsu/Ninjutsu
				L:presetname="Ninja Art: Kawarimi"
				L:presetdescription="With this technique, one replaces their own body with a block of wood or some other object, the moment an attack lands. This creates an optical illusion, making the enemy think the attack was successful. From this, the user can use the lapse in the enemy's attention to attack or flee from the battlefield. Explosive tags can be attached to the replacement for an added surprise. It's a basic ninjutsu even taught at the Academy, but it's a useful art that can be applied in variety of situations."
				L:presetnote="The user can reveal this jutsu AFTER he/she is hit. The user cannot use another jutsu when they have activated this Jutsu."
				L:presetcolor="#8FBC8F"
				L:Ranking="E"
				L:Experience="Excellent"
				L:presettype="Ninjutsu"
				L:presetuses="Ranges"
				src.contents +=L
				src.contents += new/obj/Genjutsu/Bunshin
				src.contents += new/obj/Ninjutsu/Kawarimi
				src.contents += new/obj/Genjutsu/Henge
		if(src.Village=="Northern Temple")
			src.loc=locate(52,135,20)
			winset(src,"default","is-visible=true")
			winset(src, null, {"
						default.focus      = "true";
					"})
			winset(src,"default.Startup","is-visible=false")
			src.Class="Citizen"
			src.Grade="E"
			src.Cap=20
		if(src.Village=="Kirigakure")
			KiriFunds -= 100
			src.loc=locate(246,203,8)
			winset(src,"default","is-visible=true")
			winset(src, null, {"
						default.focus      = "true";
					"})
			winset(src,"default.Startup","is-visible=false")
			if(autogenin==0)
				src.Class="Citizen"
				src.Grade="E"
				src.Cap=20
			if(autogenin==1)
				src.Class="Rookie Genin"
				src.Grade="D-"
				src.Cap=100
				var/obj/O = new/obj/Jutsu/Genjutsu
				O:presetname="Ninja Art: Henge"
				O:presetdescription="Given all the missions ninja are assigned to - battle, intelligence gathering, diversions - this is a priceless ninjutsu. It is typically used to change into people other than oneself, but one also has the ability to change into animals, plants, and even inanimate objects like weapons. This gives this technique an abundance of uses. The transformation of a skilled shinobi will be exactly like the genuine article, so it will be impossible to tell the two apart. On the other hand, a transformation performed by an inexperienced person will have obvious discrepancies. It will be impossible to deceive anyone with it. This is one of the most basic ninjutsu, as such most shinobi know how to perform it."
				O:presetnote="The User doesn't gain the power or strength of the person he/she is henging into"
				O:presetcolor="#8FBC8F"
				O:Ranking="E"
				O:Experience="Excellent"
				O:presettype="Genjutsu"
				O:presetuses="Ranges"
				src.contents +=O
				var/obj/P = new/obj/Jutsu/Genjutsu
				P:presetname="Ninja Art: Bunshin"
				P:presetdescription="A ninjutsu that creates an intangible copy of one's own body, without any substance. Since the clone itself doesn't have the ability to attack, and thus can only be used to confuse the enemy, it is mainly used in combination with other ninjutsu. It's a basic technique, but depending on one's ingenuity, it can be used effectively. The clones will dissipate when they come into contact with something."
				P:presetnote="This is a Genjustu Bunshin, cannot do any physical damage. Nor has any mass to cast a shadow."
				P:presetcolor="#8FBC8F"
				P:Ranking="E"
				P:Experience="Excellent"
				P:presettype="Genjutsu"
				P:presetuses="Ranges"
				src.contents +=P
				var/obj/L = new/obj/Jutsu/Ninjutsu
				L:presetname="Ninja Art: Kawarimi"
				L:presetdescription="With this technique, one replaces their own body with a block of wood or some other object, the moment an attack lands. This creates an optical illusion, making the enemy think the attack was successful. From this, the user can use the lapse in the enemy's attention to attack or flee from the battlefield. Explosive tags can be attached to the replacement for an added surprise. It's a basic ninjutsu even taught at the Academy, but it's a useful art that can be applied in variety of situations."
				L:presetnote="The user can reveal this jutsu AFTER he/she is hit. The user cannot use another jutsu when they have activated this Jutsu."
				L:presetcolor="#8FBC8F"
				L:Ranking="E"
				L:Experience="Excellent"
				L:presettype="Ninjutsu"
				L:presetuses="Ranges"
				src.contents +=L
				src.contents += new/obj/Genjutsu/Bunshin
				src.contents += new/obj/Ninjutsu/Kawarimi
				src.contents += new/obj/Genjutsu/Henge

mob/var/NotHuman=0
mob/proc/FixIcon(var/mob/M)
	if(M.NotHuman) return
	if(M.Female)
		Gender="female"
		if(M.Pale)
			M.icon = 'Base_FemalePale.dmi'
			M.Pale=1
		if(M.Tan)
			M.icon = 'Base_FemaleTan.dmi'
			M.Tan=1
		if(M.Dark)
			M.icon = 'Base_FemaleBlack.dmi'
			M.Dark=1
		if(M.White)
			M.icon = 'Base_FemaleWhite.dmi'
			M.White=1
		if(M.Hoshigaki)
			M.icon= 'HosBase_FemalePale.dmi'
	else
		Gender="male"
		if(M.Pale)
			M.icon = 'Base_Pale.dmi'
			M.Pale=1
		if(M.Tan)
			M.icon = 'Base_Tan.dmi'
			M.Tan=1
		if(M.Dark)
			M.icon = 'Base_Black.dmi'
			M.Dark=1
		if(M.White)
			M.icon = 'Base_White.dmi'
			M.White=1
		if(M.Hoshigaki)
			M.icon= 'HosBase_White.dmi'
	M.Oicon=M.icon


