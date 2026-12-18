var/daytime="Day"
area/var/Weather="Clear"






area
	mouse_opacity=0
	Caves
		luminosity=0
	Interior
		luminosity=1
		sd_lighting=0
		NoShunshin
			luminosity=1
			sd_lighting=0
	Exterior
		var/Climate="Temperate"
		sd_outside=1
		SunaDesert
			Climate="Arid"
			sd_outside=1
		KiriOutside
			Climate="Tropical"
			sd_outside=1
		SnowOutside
			Climate="Frozen"
			sd_outside=1
area/proc/StripWeather()
	overlays-=image('Weather.dmi',icon_state="Raining",layer=90000)
	overlays-=image('Weather.dmi',icon_state="Drizzling",layer=90000)
	overlays-=image('Weather.dmi',icon_state="Pouring",layer=90000)
	overlays-=image('Weather.dmi',icon_state="Storming",layer=90000)
	overlays-=image('Weather.dmi',icon_state="Misty",layer=90000)
	overlays-=image('Weather.dmi',icon_state="Blizzarding",layer=90000)
	overlays-=image('Weather.dmi',icon_state="Snowing",layer=90000)
	overlays-=image('Weather.dmi',icon_state="Sandstorm",layer=90000)
proc/Weather()
	set background=1

	while(1)
		for(var/area/Exterior/A in world)
			A.StripWeather()
			A.Weather="Clear"
		sleep(30000)
		var/list/TWeather=list("Raining"=20,"Drizzling"=30,"Pouring"=15)
		var/TWeatherChosen=pick(TWeather)
		if(prob(TWeather[TWeatherChosen]))
			for(var/area/Exterior/A in world)
				if(A.Climate=="Temperate")
					A.overlays+=image('Weather.dmi',icon_state="[TWeatherChosen]",layer=90000)
					A.Weather=TWeatherChosen
			if(TWeatherChosen=="Pouring"&&prob(50))
				for(var/area/Exterior/A in world)
					if(A.Climate=="Temperate")
						A.overlays+=image('Weather.dmi',icon_state="Storming",layer=90000)
						A.Weather="Storming"
		var/list/DWeather=list("Sandstorm"=10)
		var/DWeatherChosen=pick(DWeather)
		if(prob(DWeather[DWeatherChosen]))
			for(var/area/Exterior/A in world)
				if(A.Climate=="Arid")
					A.overlays+=image('Weather.dmi',icon_state="[DWeatherChosen]",layer=90000)
					A.Weather=DWeatherChosen
		var/list/TRWeather=list("Raining"=20,"Drizzling"=30,"Pouring"=15,"Misty"=25)
		var/TRWeatherChosen=pick(TRWeather)
		if(prob(TRWeather[TRWeatherChosen]))
			for(var/area/Exterior/A in world)
				if(A.Climate=="Tropical")
					A.overlays+=image('Weather.dmi',icon_state="[TRWeatherChosen]",layer=90000)
					A.Weather=TRWeatherChosen
			if(TWeatherChosen=="Pouring"&&prob(50))
				for(var/area/Exterior/A in world)
					if(A.Climate=="Tropical")
						A.overlays+=image('Weather.dmi',icon_state="Storming",layer=90000)
						A.Weather="Storming"
		var/list/FWeather=list("Snowing"=25,"Blizzarding"=10)
		var/FWeatherChosen=pick(FWeather)
		if(prob(FWeather[FWeatherChosen]))
			for(var/area/Exterior/A in world)
				if(A.Climate=="Frozen")
					A.overlays+=image('Weather.dmi',icon_state="[TRWeatherChosen]",layer=90000)
					A.Weather=TRWeatherChosen
		sleep(30000)

proc/DayCycle()
	var
		time = 10
		light = 7
		d = 1
	while(1)
		sd_OutsideLight(light)
		time=YearSpeed/2
		sleep(time)
		time = YearSpeed/2
		light += d
		if((light < 0) || (light > 7))
			d = -d
			light += d
			time = YearSpeed
		switch(d*light)
			if(-7,7)
				daytime = "Day"
			if(-6,-5,-4,-3,-2,-1)
				daytime = "Dusk"
			if(0)
				daytime = "Night"
				Day+=1
			//	CurrentDay=Days[CurrentDay+1]
				YearCheck()
			if(1,2,3,4,5,6)
				daytime = "Dawn"
/*
	switch(d*light)
			if(-4,4)
				daytime = "Day"
			if(-3,-2,-1)
				daytime = "Dusk"
			if(0)
				daytime = "Night"
			if(1,2,3)
				daytime = "Dawn"
				Day+=1
*/
proc/YearCheck()
	if(Day>=31)
		Day=1
		Month+=1
	if(Month>12)
		Month=1
		Year+=1
		for(var/mob/P in world)
			if(P.client) P.Aging()
	world<<"<font size=-1>Current date is the [Day][Days(Day)] of [Months(Month)] in the year [Year+684]"
//	global.OOC=!global.OOC
//	world<<"<font size=-1>The OOC channel has been [global.OOC ? "enabled" : "disabled"] during this day."
	SaveYear()
mob
	see_in_dark=3
proc/Days(var/num)
	var/stringnum=num2text(num)
	if(findtext(stringnum,"1")&&length(stringnum)==1) return "st"
	if(findtext(stringnum,"2")&&length(stringnum)==1) return "nd"
	if(findtext(stringnum,"3")&&length(stringnum)==1) return "rd"
	if(findtext(stringnum,"1",2)&&length(stringnum)==2&&stringnum!="11"&&stringnum!="12"&&stringnum!="13") return "st"
	if(findtext(stringnum,"2",2)&&length(stringnum)==2&&stringnum!="11"&&stringnum!="12"&&stringnum!="13") return "nd"
	if(findtext(stringnum,"3",2)&&length(stringnum)==2&&stringnum!="11"&&stringnum!="12"&&stringnum!="13") return "rd"
	return "th"
proc/Months(var/num)
	if(num==1) return "January"
	if(num==2) return "February"
	if(num==3) return "March"
	if(num==4) return "April"
	if(num==5) return "May"
	if(num==6) return "June"
	if(num==7) return "July"
	if(num==8) return "August"
	if(num==9) return "September"
	if(num==10) return "October"
	if(num==11) return "November"
	if(num==12) return "December"
/*proc/Years()

	sleep(YearSpeed/2)
	Day+=0.5
	sleep(YearSpeed/2)
	Day+=0.5
proc/YearCheck
	if(Day==31)
		Day=0
		Month+=1
		if(Month==12)
			Month=0
			Year+=1
			for(var/mob/P in world)
				P.Aging()
	world<<"<center>(Current date is Day:[Day] Month:[Month] Year:[Year])</center>"
	Years()
	SaveYear()
	*/