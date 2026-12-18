/*mob/var/CharacterID

mob/verb/RoleplayLog()
	var/msg=input("Type your message.","Message") as message
	if(!msg) return
	RewardLog(msg)

mob/proc/RewardLog(LoggedInformation)
	if(src.client)
		var/savefile/F=new("Era/RewardLogs/[src.ckey]/[src.ckey].sav")
		var/list/Dates=list()
		F["DateList"]>>Dates
		if(isnull(Dates["[time2text(world.timeofday)]"]))
			Dates["[time2text(world.timeofday)]"]="<br>[LoggedInformation]"
		else
			Dates["[time2text(world.timeofday)]"]+="<br>[LoggedInformation]"
		var/savefile/X=new("Era/RewardLogs/[src.ckey]/[src.ckey].sav")
		X["DateList"]<<Dates

mob/Admin1
	verb
		ViewRewardLog(client/M in world)
			set category="Admin"
			if(fexists("Era/RewardLogs/[src.ckey]/[src.ckey].sav"))
				var/savefile/F =new("Era/RewardLogs/[src.ckey]/[src.ckey].sav")
				var/list/Dates=list()
				F["DateList"]>>Dates

				var/View={"{"<html>
	<head><title></head></title><body>
	<body bgcolor="#000000"><font size=8><font color="#0099FF"><font size=-1><b><i>
	<font color="#00FFFF">[M]'s Roleplays from starting from [Dates[1]] to [Dates[Dates.len]]<br>
	</body><html>"}

				for(var/x=1,Dates.len,x++)
					View+="<br>[Dates[x]]"
					for(var/y=1,Dates[x],y++)
						View+="<br>[Dates[x][y]]"
			else
				src<<"No logs avaliable."
				return*/
/mob/verb/RewardRPX()
	set hidden=1
	winset(src,"RewardLog","is-visible=false")
/mob/verb/RewardRP()
	set hidden=1
	winset(src,"RewardLog","is-visible=true")
	var/list/dates = list()
	for(var/datum/roleplay_log/log in rplog)
		dates += log.date

	var/start_date = min(dates)
	var/end_date = max(dates)

	winset(src,"RewardLog.Date","text=\"Since: [time2text(start_date, "MMM DD YYYY")]\"")
	winset(src,"RewardLog.Last","text=\"Last Submission: [time2text(end_date, "MMM DD YYYY")]\"")
	winset(src,"RewardLog.Working","text=\"You are working towards: [rping_for]\"")
/mob/var/rping_for = "Nothing"

/mob/verb/rplog()
	set hidden=1
	if(rping_for=="Nothing")
		src<<"Designate what you're working towards first!"
		return
	if(skalert("Confirm submission?","Submissions",list("Yes","No"))=="No") return
	var/msg=winget(src,"RewardLog.Submission","text")
	if(msg) record_log(msg)

/mob/proc/record_log(msg)
	if(!rplog)
		rplog = list()
	var/datum/roleplay_log/log = new
	log.date = world.realtime
	log.data = html_encode(msg)
	rplog += log

	src << "Log recorded. [time2text(log.date, "MMM DD YYYY")]."
	winset(src,"RewardLog","is-visible=false")
	winset(src,"RewardLog.Submission","text=\"\"")
/mob/Admin1/verb/change_karma(mob/M as mob in world)
	set name="Add Karma"
	set category="Admin"
	var/karma=input("Specify change") as num
	if(!karma) return
	M.Karma+=karma
	for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[src] has increased [M.Oname]'s karma by [karma] points."}
	Admin_Logs+="<br>[src]([src.key]) has increased [M.Oname]([M.key])'s karma by [karma] points."
/mob/Admin1/verb/read_rp_logs(mob/M as mob in world)
	set name="View Reward Logs"
	set category="Admin"
	var/list/dates = list()
	for(var/datum/roleplay_log/log in M.rplog)
		dates += log.date

	var/start_date = min(dates)
	var/end_date = max(dates)

	var/data = "<title>[M.name] : [time2text(start_date, "MMM DD YYYY")] to [time2text(end_date, "MMM DD YYYY")] : [M.rping_for]</title>"
	data+="<b>Karma:</b> [M.Karma]"
	var/list/text_dates = list()

	for(var/datum/roleplay_log/log in M.rplog)
		var/text_date = time2text(log.date, "MMM DD YYYY")
		if(text_dates[text_date])
			text_dates[text_date] += log
		else
			text_dates[text_date] = list(log)

	for(var/text_date in text_dates)
		data += "<hr><b>[text_date]</b>"
		for(var/datum/roleplay_log/log in text_dates[text_date])
			data += "<hr><i>[log.data]</i>"

	src << browse(data, "window=logs")

/mob/verb/change_rp_target()
	set hidden=1
	if(skalert("Are you sure you want to change what you are working towards? This will erase all previous logs.","Submissions",list("Yes","No"))=="No") return
	var/msg=input("Change to?") as text
	if(!msg) return
	src << "You are now working towards [msg]."

	rping_for = msg
	for(var/datum/roleplay_log/log in rplog)
		del(log)
	var/list/dates = list()
	for(var/datum/roleplay_log/log in rplog)
		dates += log.date

	var/start_date = min(dates)
	var/end_date = max(dates)
	winset(src,"RewardLog.Date","text=\"Since: [time2text(start_date, "MMM DD YYYY")]\"")
	winset(src,"RewardLog.Last","text=\"Last Submission: [time2text(end_date, "MMM DD YYYY")]\"")
	winset(src,"RewardLog.Working","text=\"You are working towards: [rping_for]\"")
/mob/var/list/rplog = list()
/mob/var/Karma=0

/datum/roleplay_log
	var/date
	var/data

//don't need this part. is just so that this file works stand alone.