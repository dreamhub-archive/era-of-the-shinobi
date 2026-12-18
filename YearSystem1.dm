mob/var/Log_Year=0
var/YearSpeed=10000

mob/var
	update2
	update1
var/Year=1
var/Month=1
var/Day=1

mob/proc/Aging()
	if(!client) return
	Age+=1
	Log_Year=Year
	src<<"<font color=red>You are now [lowertext(AgeReturn(Age))] years old"
mob/proc/Age_Update()
	Age+=Year-Log_Year
	Log_Year=Year


proc/LoadYear()
	if(fexists("SSO/Year.sav"))
		var/savefile/F=new("SSO/Year.sav")
		F["Year"]>>Year
		F["Month"]>>Month
		F["Day"]>>Day
		F["YearSpeed"]>>YearSpeed

proc/SaveYear()
	var/savefile/F=new("SSO/Year.sav")
	F["Year"]<<Year
	F["Month"]<<Month
	F["Day"]<<Day
	F["YearSpeed"]<<YearSpeed

mob/Admin3
	verb
		DaySpeed()
			set category="Admin"
			YearSpeed=input("Adjust year speed.","[YearSpeed]")as num
			if(YearSpeed<=1000)
				alert("Fuck you Rich")
				YearSpeed=1000
			Admin_Logs+="<br>[usr]([usr.key]) adjusted the year speed to [YearSpeed]."
			SaveYear()
			SaveLogs()