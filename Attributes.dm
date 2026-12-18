obj/proc
	transfer(mob/M)
		M.contents += src

mob/var
	tmp/clicked=0
	Class = "Visitor"
	Prof = ""
	Clan = "None"
	Occupation = "None"
	Village = ""
	CVillage = ""
	Trait = ""
	PrimaryElement = ""
	SecondaryElement = ""
	TrietaryElement = ""
	Has3rd = 0
	tmp/Selected
	Yen = 1000
	displaykey = ""
	attackable = 1
	stat = 0
	Age=10
	Hunger = 0
	MaxHunger= 100
	Health = 100
	MaxHealth = 100
	HealthGain = 1.25
	Stamina = 100
	MaxStamina = 100
	StaminaGain = 2.50
	Student=0
	lx
	ly
	lz
	/*MaxCL=10
	CL = 10*/
	list/WHO=new
	Chakra = 100
	MaxChakra = 100
	ChakraGain = 1.5

//	faceicon = 'facedef.dmi'
//	Ofaceicon = 'facedef.dmi'
	Intelligence = 1
	MaxIntelligence = 1
	IntelligenceGain = 0.095
	Strength = 1
	MaxStrength = 1
	StrengthGain = 0.040
	Agility = 1
	MaxAgility = 1
	AgilityGain = 0.040
	Offence = 1
	MaxOffence = 1
	OffenceGain = 0.040
	Defence = 1
	MaxDefence = 1
	DefenceGain = 0.040
	Reflexes = 1
	MaxReflexes = 1
	ReflexesGain = 0.090
	Endurance = 1
	MaxEndurance = 1
	EnduranceGain = 0.070
	FirstElement = 1
	MaxFirstElement = 1
	FirstElementGain = 0.075
	SecondElement = 1
	MaxSecondElement = 1
	SecondElementGain = 0.020
	Control = 1
	ControlGain = 0.040
	MaxControl = 1
	Resistance = 1
	MaxResistance = 1
	ResistanceGain = 0.050
	Capacity = 1
	MaxCapacity = 1
	CapacityGain = 0.065
	Manipulation = 1
	MaxManipulation = 1
	ManipulationGain = 0.040
	Taijutsu = 1
	MaxTaijutsu = 1
	TaijutsuGain = 0.50
	Ninjutsu = 1
	MaxNinjutsu = 1
	NinjutsuGain = 0.50
	Genjutsu = 1
	MaxGenjutsu = 1
	GenjutsuGain = 0.50

	Squad = ""
	SquadName = ""
	SquadLeader = 0
	SquadMember = 0
	SquadM=0

	Profession = "None"

	Cap = 200
	tmp/ShowStats=0
	tmp/ShowInven=0

obj/Stats
	icon='Plus.dmi'
	name="Statistics (Click)"
	Click()
		usr.ShowStats=!usr.ShowStats
obj/Inven
	icon='Plus.dmi'
	name="Inventory (Click)"
	Click()
		usr.ShowInven=!usr.ShowInven
obj/Rank
	icon='Plus.dmi'
	name="Click to Display"
	Click()
		for(var/mob/M in hearers(usr))
			M<<output("<font color=[usr.SayFont]>[usr]'s rank:</font> [usr.Class]","ICOut")
mob/Stat()
	set background=1
	usr.lx=usr.x
	usr.ly=usr.y
	usr.lz=usr.z
	sleep(rand(1,12))
	if(usr.stat)
		if(usr.Selected)
			if(statpanel("-[usr.Selected]-"))
				for(var/mob/M in world)
					if(usr.Selected==M)
						stat("________________")
						stat("Items")
						for(var/obj/items/S in M.contents)
							stat(S)
						stat("________________")
						stat(" ")
						stat("Jutsus")

						stat(" ")
						for(var/obj/Fuuinjutsu/QQ in M.contents)
							stat(QQ)
						for(var/obj/Genjutsu/AA in M.contents)
							stat(AA)
						for(var/obj/Ninjutsu/SS in M.contents)
							stat(SS)
						for(var/obj/Senjutsu/DD in M.contents)
							stat(DD)
						for(var/obj/Doujutsu/WW in M.contents)
							stat(WW)
						for(var/obj/Taijutsu/TT in M.contents)
							stat(TT)
						for(var/obj/custom_jutsu/XX in M.contents)
							stat(XX)
						stat(" ")
						stat("________________")
						stat("Perks")
						for(var/obj/Perk/P in M.contents)
							stat(P)
						stat("________________")
						for(var/obj/O in M.contents)
							if(O.rank) stat(O)
		if(Admin)
			if(statpanel("Players"))
				sleep(4)
				for(var/mob/M)
					if(M.client)
						stat(M)
		if(Admin)
			if(statpanel("Server"))
				stat("CPU","[world.cpu]%")
				stat("Year","[Year]")
				stat("YearSpeed","[YearSpeed]")
				stat("Clan Probability:","[CLANCHANCE]")
				stat("World Gains:","[WORLDGAIN]")
				var/seconds = round(world.time % 300 / 5)
				var/minutes = round(world.time % 1800 / 300)
				var/hours = round(world.time / 18000)
				stat("Server Uptime:","[hours]:[minutes]:[seconds]")
		if(statpanel("[name]"))
			sleep(rand(4,6))
			stat("Name:",src)
			if(usr.Clan!="None") stat("Clan","You are a member of the [Clan] clan")
			stat("Status","You're a [Class] of [Village]")
			stat(RANK)
			stat("Occupation","You're a [Occupation]")
			stat("Age","You are [AgeReturn(Age)]")
			if(usr.Profession=="None"|usr.Profession=="")
			else stat("Profession","You are a [Profession]")
			stat("Vitality","You are [HealthText(round((usr.Health/usr.MaxHealth)*100))]")
			stat("Hunger","You are [HungerText(round((usr.Hunger/usr.MaxHunger)*100))]")
			stat("Fatigue","You are [StaminaText(round((Stamina/MaxStamina)*100))]")
			stat("Chakra","You are [ChakraText(round((Chakra/MaxChakra)*100))]")
			stat("Date:","[Day][Days(Day)] of [Months(Month)] in the year [Year+1]")
			stat("Time of Day:","[daytime]")
			stat("Karma:","[Karma]")
			if(src.loc&&src.loc.loc)
				var/area/WeatherType=src.loc.loc
				if(WeatherType.Weather) stat("Weather:","[WeatherType.Weather]")
			stat(STATISTICS)
			if(ShowStats)
				stat("You have [lowertext(TextPercent(round(strpcnt)))] Physical Strength")
				stat("You have [lowertext(TextPercent(round(agipcnt)))] Agility")
				stat("You have [lowertext(TextPercent(round(offpcnt)))] Offence Ability")
				stat("You have [lowertext(TextPercent(round(defpcnt)))] Defence Ability")
					//	stat("*Chakra Atrributes*","")
				stat("You have [lowertext(TextPercent(round(conpcnt)))] Chakra Control")
				stat("You have [lowertext(TextPercent(round(respcnt)))] Chakra Defense")
					//	stat("*Jutsu Atrributes*","")
				stat("You have [lowertext(TextPercent(round(taipcnt)))] Taijutsu")
				stat("You have [lowertext(TextPercent(round(ninpcnt)))] Ninjutsu")
				stat("You have [lowertext(TextPercent(round(genpcnt)))] Genjutsu")
			stat(INVENTORY)//stat(OOO)
			if(ShowInven)
				stat("--------")
				for(var/obj/items/O in usr.contents)
					stat(O)
				stat("--------")
		if(usr.Byakugan)
			if(statpanel("Byakugan"))
				ShowInven=0
				ShowStats=0
				var/obj/Doujutsu/Byakugan/O=locate(/obj/Doujutsu/Byakugan/) in src.contents
				if(O)
					for(var/mob/M in orange(O.skill*10))
						if(M.invisibility) continue
						stat(M)
						stat("Chakra:[round((M.Chakra/M.MaxChakra)*100)]%")
						stat("Chakra Levels:[round((M.Chakra/Chakra))]x")
						stat("Stamina:[round((M.Stamina/M.MaxStamina)*100)]%")
						stat("Location:([DirText(get_dir(src,M))])([get_dist(M,src)])")
						if(M.Henge) stat("Transformed Individual")
						if(istype(M,/mob/Bunshin/)) stat("Illusionary Clone")


		if(usr.Sharingan)
			if(statpanel("Sharingan"))
				ShowInven=0
				ShowStats=0
				for(var/mob/M in orange(7))
					if(M.invisibility) continue
					stat(M)
					stat("Chakra:[round((M.Chakra/M.MaxChakra)*100)]%")
					stat("Chakra Levels:[round((M.Chakra/Chakra))]x")
					if(M.Henge) stat("Transformed Individual")
					if(istype(M,/mob/Bunshin/)) stat("Illusionary Clone")

		if(usr.Akaigan)
			if(statpanel("Akaigan"))
				ShowInven=0
				ShowStats=0
				for(var/mob/M in orange(30))
					if(M.invisibility) continue
					stat("Health:[round((M.Health/M.MaxHealth)*100)]% ")
					stat("Chakra:[round((M.Chakra/M.MaxChakra)*100)]%")
					stat("Chakra Levels:[round((M.Chakra/Chakra))]x")
					stat("Stamina:[round((M.Stamina/M.MaxStamina)*100)]%")
					stat("Location:([DirText(get_dir(src,M))])")

		if(usr.Shingan)
			if(statpanel("Shingan"))
				ShowInven=0
				ShowStats=0
				var/obj/Ninjutsu/Kagura_Shingan/O=locate(/obj/Ninjutsu/Kagura_Shingan/) in src.contents
				for(var/mob/M in orange(O.skill*15))
					if(M.invisibility) continue
					stat(M)
					stat("Chakra:[round((M.Chakra/M.MaxChakra)*100)]%")
					stat("Chakra Levels:[round((M.Chakra/Chakra))]x")
					stat("Location:([DirText(get_dir(src,M))])([get_dist(M,src)])")
					if(M.Henge) stat("Transformed Individual")
					if(istype(M,/mob/Bunshin/)) stat("Illusionary Clone")

		if(statpanel("Jutsu"))
			sleep(rand(10,15))
			ShowInven=0
			ShowStats=0
			stat("------Jutsu------")
			for(var/obj/E in contents)
				if(istype(E,/obj/Custom/)) stat(E)
				if(istype(E,/obj/Doujutsu/)) stat(E)
				if(istype(E,/obj/Genjutsu/)) stat(E)
				if(istype(E,/obj/Ninjutsu/)) stat(E)
				if(istype(E,/obj/Taijutsu/)) stat(E)
				if(istype(E,/obj/Senjutsu/)) stat(E)
				if(istype(E,/obj/Fuuinjutsu/)) stat(E)
				if(istype(E,/obj/Kenjutsu/)) stat(E)
				if(istype(E,/obj/custom_jutsu/)) stat(E)
			stat("------Perk------")
			for(var/obj/B in contents)
				if(istype(B,/obj/Perk/)) stat(B)
proc/DirText(num)
	if(!isnum(num)) return
	if(num==NORTH) return "North"
	if(num==EAST) return "East"
	if(num==WEST) return "West"
	if(num==SOUTH) return "South"
	if(num==SOUTHEAST) return "South-east"
	if(num==SOUTHWEST) return "South-west"
	if(num==NORTHEAST) return "North-east"
	if(num==NORTHWEST) return "North-west"
	return "Unknown"
proc/TextPercent(num)
	if(!isnum(num)) return 0
	if(num<=5) return "Very Poor"
	if(num<=15&&num>5) return "Poor"
	if(num<=20&&num>15) return "Below Average"
	if(num<=35&&num>20) return "Average"
	if(num<=45&&num>35) return "Above Average"
	if(num<=55&&num>45) return "Good"
	if(num<=65&&num>55) return "Very Good"
	if(num<=75&&num>65) return "Exceptional"
	if(num>75) return "Incredible"

proc/HungerText(num)
	if(!isnum(num)) return 0
	if(num<=5) return "Bloated"
	if(num<=20&&num>5) return "Very Full"
	if(num<=30&&num>20) return "Full"
	if(num<=40&&num>30) return "Snackish"
	if(num<=50&&num>40) return "Barely Hungry"
	if(num<=60&&num>50) return "Fairly Hungry"
	if(num<=70&&num>60) return "Hungry"
	if(num<=80&&num>70) return "Very Hungry"
	if(num<=90&&num>80) return "Extremely Hungry"
	if(num<100&&num>90) return "Famished"
	if(num>=100) return "Starving to Death"

proc/ChakraText(num)
	if(!isnum(num)) return 0
	if(num<=5) return "Absolutely Drained"
	if(num<=15&&num>5) return "Near-empty"
	if(num<=20&&num>15) return "Very Drained"
	if(num<=35&&num>20) return "Drained"
	if(num<=45&&num>35) return "Halved"
	if(num<=55&&num>45) return "Fine"
	if(num<=65&&num>55) return "Plenty"
	if(num<=75&&num>65) return "Close-to full"
	if(num<=99&&num>75) return "Brimming"
	if(num>=100) return "Full"

proc/StaminaText(num)
	if(!isnum(num)) return 0
	if(num<=5) return "Passing Out"
	if(num<=15&&num>5) return "Exhausted"
	if(num<=20&&num>15) return "Very Fatigued"
	if(num<=35&&num>20) return "Fatigued"
	if(num<=45&&num>35) return "Weary"
	if(num<=55&&num>45) return "Tired"
	if(num<=65&&num>55) return "Drowsy"
	if(num<=75&&num>65) return "Rested"
	if(num<=99&&num>75) return "Well Rested"
	if(num>=100) return "Energetic"

proc/HealthText(num)
	if(!isnum(num)) return 0
	if(num<=5) return "Dying"
	if(num<=20&&num>5) return "Gravely Injured"
	if(num<=30&&num>20) return "Very Injured"
	if(num<=40&&num>30) return "Badly Injured"
	if(num<=50&&num>40) return "Injured"
	if(num<=60&&num>50) return "Wounded"
	if(num<=70&&num>60) return "Scratched"
	if(num<=80&&num>70) return "Fairly Healthy"
	if(num<=90&&num>80) return "Healthy"
	if(num<100&&num>90) return "Very Healthy"
	if(num>=100) return "in Perfect Condition"


proc/AgeReturn(num)
	if(!isnum(num)) return 0
	if(num==1) return "One"
	if(num==2) return "Two"
	if(num==3) return "Three"
	if(num==4) return "Four"
	if(num==5) return "Five"
	if(num==6) return "Six"
	if(num==7) return "Seven"
	if(num==8) return "Eight"
	if(num==9) return "Nine"
	if(num==10) return "Ten"
	if(num==11) return "Eleven"
	if(num==12) return "Twelve"
	if(num==13) return "Thirteen"
	if(num==14) return "Fourteen"
	if(num==15) return "Fifteen"
	if(num==16) return "Sixteen"
	if(num==17) return "Seventeen"
	if(num==18) return "Eighteen"
	if(num==19) return "Nineteen"
	if(num==20) return "Twenty"
	if(num==21) return "Twenty-one"
	if(num==22) return "Twenty-two"
	if(num==23) return "Twenty-three"
	if(num==24) return "Twenty-four"
	if(num==25) return "Twenty-five"
	if(num==26) return "Twenty-six"
	if(num==27) return "Twenty-seven"
	if(num==28) return "Twenty-eight"

	if(num==29) return "Twenty-nine"
	if(num==30) return "Thirty"
	if(num==31) return "Thirty-one"
	if(num==32) return "Thirty-two"
	if(num==33) return "Thirty-three"
	if(num==34) return "Thirty-four"
	if(num==35) return "Thirty-five"
	if(num==36) return "Thirty-six"
	if(num==37) return "Thirty-seven"

	if(num==38) return "Thirty-eight"
	if(num==39) return "Thirty-nine"
	if(num==40) return "Fourty"
	if(num==41) return "Fourty-one"
	if(num==42) return "Fourty-two"
	if(num==43) return "Fourty-three"
	if(num==44) return "Fourty-four"
	if(num==45) return "Fourty-five"
	if(num==46) return "Fourty-six"

	if(num==47) return "Fourty-seven"
	if(num==48) return "Fourty-eight"
	if(num==49) return "Fourty-nine"
	if(num==50) return "Fifty"
	if(num==51) return "Fifty-one"
	if(num==52) return "Fifty-two"
	if(num==53) return "Fifty-three"
	if(num==54) return "Fifty-four"
	if(num==55) return "Fifty-five"

	if(num==56) return "Fifty-six"
	if(num==57) return "Fifty-seven"
	if(num==58) return "Fifty-eight"
	if(num==59) return "Fifty-nine"
	if(num==60) return "Sixty"
	if(num==61) return "Sixty-one"
	if(num==62) return "Sixty-two"
	if(num==63) return "Sixty-three"
	if(num==64) return "Sixty-four"

	if(num==65) return "Sixty-five"
	if(num==66) return "Sixty-six"
	if(num==67) return "Sixty-seven"
	if(num==68) return "Sixty-eight"
	if(num==69) return "Sixty-nine"
	if(num==70) return "Seventy"
	if(num==71) return "Seventy-one"
	if(num==72) return "Seventy-two"
	if(num==73) return "Seventy-three"

	if(num==74) return "Seventy-four"
	if(num==75) return "Seventy-five"
	if(num==76) return "Seventy-six"
	if(num==77) return "Seventy-seven"
	if(num==78) return "Seventy-eight"
	if(num==79) return "Seventy-nine"
	if(num==80) return "Eighty"
	if(num==81) return "Eighty-one"
	if(num==82) return "Eighty-two"

	if(num==83) return "Eighty-three"
	if(num==84) return "Eighty-four"
	if(num==85) return "Eighty-five"
	if(num==86) return "Eighty-six"
	if(num==87) return "Eighty-seven"
	if(num==88) return "Eighty-eight"
	if(num==89) return "Eighty-nine"
	if(num==90) return "Ninety"
	if(num==91) return "Ninety-one"

	if(num==92) return "Ninety-two"
	if(num==93) return "Ninety-three"
	if(num==94) return "Ninety-four"
	if(num==95) return "Ninety-five"
	if(num==96) return "Ninety-six"
	if(num==97) return "Ninety-seven"
	if(num==98) return "Ninety-eight"
	if(num==99) return "Ninety-nine"
	if(num==100) return "One-hundred"