mob/var/Grade = "E-"


var/RPing=0
var/OOC=1
var/Say=1
mob/var
	OOCFont = "#009966"
	SayFont = "#009966"
	OSayFont = "#009966"
	OOCon=0
	Atton=1
	height = 32
	width =32

mob/proc/File_Size(file)
	var/size=length(file)
	if(!size||!isnum(size)) return
	var/ending="Byte"
	if(size>=1024)
		size/=1024
		ending="KB"
		if(size>=1024)
			size/=1024
			ending="MB"
			if(size>=1024)
				size/=1024
				ending="GB"
	var/end=round(size)
	return "[Commas(end)] [ending]\s"

proc/Commas(A)
	var/Number=num2text(round(A,1),20)
	for(var/i=lentext(Number)-2,i>1,i-=3) Number="[copytext(Number,1,i)],[copytext(Number,i)]"
	return Number




mob/proc/ChatLog(var/Info)
	set background=1
	var/wtf=0
	if(length(Info)>=5000)
		Info="This entry was too long to be apended to the chat log."
	if(src.client)
		LOLWTF
		wtf+=1
		var/XXX=file("SSO/ChatLogs/[src.ckey]/[src.ckey][wtf].txt")
		if(fexists(XXX))
			var/size=length(XXX)
			if(size>(1024*100))
				goto LOLWTF
			else
				XXX<<"<br>[Info]"
		else
			XXX<<"<br>[Info]"


mob/verb
	Countdown()//output("Your score is [score].", "scorepane.output")
		if(RecentVerbCheck("Countdown", 350,1)) return
		recentverbs["Countdown"]=world.realtime
		hearers() << output("<font color=[usr.SayFont]>[usr] is counting down, 120 seconds will be given to react.","default.ICout")
		sleep(300)
		hearers() << output("<font color=[usr.SayFont]>[usr] has waited 30 seconds, 90 more will be given.","default.ICout")
		sleep(300)
		hearers() << output("<font color=[usr.SayFont]>[usr] has waited 60 seconds, 60 more.","default.ICout")
		sleep(300)
		hearers() << output("<font color=[usr.SayFont]>[usr] has waited 90 seconds, 30 more.","default.ICout")
		sleep(300)
		hearers() << output("<font color=[usr.SayFont]>[usr] has waited 120 seconds, [usr] may commence their action.","default.ICout")
	Options()
		set hidden=1
		//var/skin = src.CustomInput("Skin Selection","Please choose the skin color you would like",list("White","Tan","Dark","Pale"))
			//	switch(skin:name)
		var/option=CustomInput("What would you like to do?","Please choose an option.",list("IC Chat Color","Perk Long Descriptions","Profile","Screen size","Toggle OOC","Toggle OOC Say","Cancel"))
		if(!option) return
		if(!option:name) return
		switch(option:name)
			if("Cancel") return
			if("Toggle OOC Say")
				OOC_Say()
				return
			if("Perk Long Descriptions")
				PerkSpam=!PerkSpam
				src<<output("You can [PerkSpam ? "now" : "no longer"] hear the long descriptions of perks.","ICout")
			if("IC Chat Color")
				var/c = input ("Select a color to change your In Character chat to") as color
				SayFont="[c]"
				OSayFont="[c]"
			if("Profile")
				if(skalert("Edit physical attributes, or profile?","Prompt",list("Physical Attributes","Profile"))=="Physical Attributes")
					Weight=skinput2("Input weight.","Weight",Weight)
					sleep(3)
					Height=skinput2("Input height.","Height",Height)
					sleep(3)
					Injuries=skinputbig("Input a description for your side panel.","Injuries",Injuries)
					return
				else
					profile=input(usr,"Edit","Edit Profile",profile) as message
			if("Toggle OOC")
				if(OOCon)
					usr << "Your OOC has been disabled"
					OOCon=0
				else
					usr << "Your OOC has been enabled"
					OOCon=1
			/*if("Toggle Attack Text")
				if(Atton)
					usr << "Your Attack View has been disabled"
					Atton=0
				else
					usr << "Your Attack view has been enabled"
					Atton=1*/
					//var/Age=skinput2("Please enter your Age from 5-30.","Age",null,1)
			if("Screen size")
				var/width=skinput2("Enter the width of the screen, max is 50.","Screen Size",null,1)
				var/height=skinput2("Enter the height of the screen, max is 50.","Screen Size",null,1)
				if(width>50)
					usr.width=50
				if(width<1)
					usr.width=1
				if(height>50)
					usr.height=50
				if(height<1)
					usr.height=1
				usr.width = width
				usr.height = height
				client.view="[usr.width]x[usr.height]"
	OOC_Say()
		set hidden=1
		OOCSayOn=!OOCSayOn
		usr<<"You're now [OOCSayOn ? "listening" : "not listening"] to in-character OOCs."
	OOC(msg as text)
		usr.Mute_Check()
		if(!OOCon)
			src<<"Your OOC chat is off! You can toggle it on through the options menu."
			return
		if(length(msg)>400) return
		if(msg==""||!global.OOC)
			return
		if(usr.Muted)
			usr<<"You are muted."
			return
		if(findtext(msg,"byond://")) return
		var/thetext=copytext(msg,1,250)
	//	if(RecentVerbCheck("OOC", 3,1)&&!Admin) return
	//	recentverbs["OOC"] = world.realtime
		for(var/mob/M in world)
			if(M.OOCon&&!M.Admin)
				M << "[Donator ? "<b>" : ""]<font color=[usr.OOCFont]></b>[displaykey]</font><font color=white>: [html_encode(thetext)]"
		for(var/mob/M in world)
			if(M.OOCon&&M.Admin)
				M<<"[Donator ? "<b>" : ""]<font color=[usr.OOCFont]></b>([displaykey])</font><font color=white>[usr.Oname]: [html_encode(thetext)]"
				//M << "<font color=[usr.OOCFont]>(<font color = white>OOC<font color=[usr.OOCFont]>)<font color=[usr.OOCFont]>(<font color = white>[displaykey]<font color=[usr.OOCFont]>)[usr.Oname]<font color=white>: [html_encode(thetext)]"
	Say(msg as text)
		var/mob/ControlledMob=src
		if(MindAfflicted)
			src<<output("You can't seem to control your own body!","ICout")
			return
		if(Yamanaka&&MindTransfer)
			ControlledMob=MindTransfer
		if(msg==""||!global.Say)
			return
		if(findtext(msg,"(",1,2)||findtext(msg,"\[",1,2))
			for(var/mob/M in hearers(15,ControlledMob))
				if(M.OOCSayOn)
					M << output("<font color=[ControlledMob.SayFont]>[ControlledMob] OOCs<font color = white>: [html_encode(msg)]","default.ICout")
					M.ChatLog("<font color=teal>*[ControlledMob.name]([ControlledMob.key]) OOCs: [msg]")
			for(var/mob/M in world)
				if(M.Admin) M << output("<font color=[ControlledMob.SayFont]>[ControlledMob] OOCs<font color = white>: [html_encode(msg)]","spy.rp")
			return
		if(findtext(msg,"#",1,2))
			msg=copytext(msg,2,0)
			for(var/mob/M in hearers(15,ControlledMob))
				if(get_dist(M,ControlledMob)>2)
					M << output("<font color=[ControlledMob.SayFont]>[ControlledMob] whispers faintly.","default.ICout")
					M.ChatLog("<font color=teal>*[ControlledMob.name]([ControlledMob.key]) whispers faintly.")
				else
					M << output("<font color=[ControlledMob.SayFont]>[ControlledMob] whispers<font color = white>: [html_encode(msg)]","default.ICout")
					M.ChatLog("<font color=teal>*[ControlledMob.name]([ControlledMob.key]) whispers: [msg]")
			for(var/mob/M in world)
				if(M.Admin) M << output("<a href=?ControlledMob=\ref[M];action=Reward;mob=[ControlledMob.ckey]>Reward</a>-<font color=[ControlledMob.SayFont]>[ControlledMob] whispers<font color = white>: [html_encode(msg)]","spy.rp")
			return
		if(findtext(msg,"@",1,2))
			msg=copytext(msg,2,0)
			hearers(13,ControlledMob) << output("<b><span style=\"color:[ControlledMob.SayFont]\">[ControlledMob] thinks:</b><span style=\"color:[ControlledMob.SayFont]\"><font color = white><i> [html_encode(msg)]</i>","default.ICout")
			ChatLog("<font color=teal>*[ControlledMob.name]([ControlledMob.key]) thinks: [msg]")
			for(var/mob/M in world)
				if(M.Admin) M << output("<a href=?ControlledMob=\ref[M];action=Reward;mob=[ControlledMob.ckey]>Reward</a>-<font color=[ControlledMob.SayFont]>[ControlledMob] thinks<font color = white>: [html_encode(msg)]","spy.rp")
			return

		if(findtext(msg,"$",1,2))
			msg=copytext(msg,2,0)
			for(var/obj/items/Clothing/Radio_Comm/X in ControlledMob)
				if(!X) return
				if(!X.Toggled) return
				var/list/L=list()
				for(var/mob/M in world)
					for(var/obj/items/Clothing/Radio_Comm/C in M)
						if(C.Freq==X.Freq&&C.Toggled)
							L+=M
				for(var/mob/M in L)
					if(M.z!=ControlledMob.z)
						M<<output("<font color=green>There is a static buzz humming in your radio.","ICout")
						continue
					M << output("<font color= green>{Radio-[X.Freq]}[ControlledMob] says<font color = green>: [html_encode(msg)]","ICout")
					M.ChatLog("<font color=blue>[ControlledMob.name]([ControlledMob.key]): [msg]")
			for(var/mob/M in hearers(15,ControlledMob))
				if(get_dist(M,ControlledMob)>2)
					M << output("<font color=[ControlledMob.SayFont]>[ControlledMob] whispers faintly.","default.ICout")
					M.ChatLog("<font color=teal>*[ControlledMob.name]([ControlledMob.key]) whispers faintly.")
				else
					M << output("<font color=[ControlledMob.SayFont]>[ControlledMob] whispers<font color = white>: [html_encode(msg)]","default.ICout")
					M.ChatLog("<font color=teal>*[ControlledMob.name]([ControlledMob.key]) whispers: [msg]")
			for(var/mob/M in world)
				if(M.Admin) M << output("<a href=?ControlledMob=\ref[M];action=Reward;mob=[ControlledMob.ckey]>Reward</a>-<font color=[ControlledMob.SayFont]>[ControlledMob] whispers<font color = white>: [html_encode(msg)]","spy.rp")
			return


		if(findtext(msg,"!",length(msg),0))
			for(var/mob/M in world)
				if(M.Admin) M << output("<a href=?ControlledMob=\ref[M];action=Reward;mob=[ControlledMob.ckey]>Reward</a>-<b><span style=\"color:[ControlledMob.SayFont]\">[ControlledMob] yells:</b><span style=\"color:[ControlledMob.SayFont]\"><font color = white> [html_encode(msg)]","spy.rp")
			for(var/mob/M in hearers(17,ControlledMob))
				M << output("<b><span style=\"color:[ControlledMob.SayFont]\">[ControlledMob] yells:</b><span style=\"color:[ControlledMob.SayFont]\"><font color = white> [html_encode(msg)]","default.ICout")
				M.ChatLog("<font color=green>*[ControlledMob.name]([ControlledMob.key]) yells: [msg]")
			return

		if(findtext(msg,"?",length(msg),0))
			for(var/mob/M in world)
				if(M.Admin) M << output("<a href=?ControlledMob=\ref[M];action=Reward;mob=[ControlledMob.ckey]>Reward</a>-<b><span style=\"color:[ControlledMob.SayFont]\">[ControlledMob] asks:</b><span style=\"color:[ControlledMob.SayFont]\"><font color = white> [html_encode(msg)]","spy.rp")
			for(var/mob/M in hearers(17,ControlledMob))
				M << output("<b><span style=\"color:[ControlledMob.SayFont]\">[ControlledMob] asks:</b><span style=\"color:[ControlledMob.SayFont]\"><font color = white> [html_encode(msg)]","default.ICout")
				M.ChatLog("<font color=green>*[ControlledMob.name]([ControlledMob.key]) asks: [msg]")
			return

		for(var/mob/M in hearers(15,ControlledMob))
			M << output("<b><span style=\"color:[ControlledMob.SayFont]\">[ControlledMob] </font>says:</b><span style=\"color:[ControlledMob.SayFont]\"><font color = white> [html_encode(msg)]","default.ICout")
			M.ChatLog("<font color=green>*[ControlledMob.name]([ControlledMob.key]) says: [msg]")
		for(var/mob/M in world)
			if(M.Admin) M << output("<a href=?ControlledMob=\ref[M];action=Reward;mob=[ControlledMob.ckey]>Reward</a>-<b><span style=\"color:[ControlledMob.SayFont]\">[ControlledMob] says:</b><span style=\"color:[ControlledMob.SayFont]\"><font color = white> [html_encode(msg)]","spy.rp")

	Shout(msg as text)
		set hidden=1
		if(msg=="")
			return

	Think()
		set hidden=1
		src<<output("We're changing to a new system. Use @ before your message in the say bar to think!","ICout")
	Whisper()
		set hidden=1
		src<<output("We're changing to a new system. Use # before your message in the say bar to whisper!","ICout")
	Help()
		src<<output("Type the following before your messages to:","ICout")
		src<<output("@ - Think","ICout")
		src<<output("# - Whisper","ICout")
		src<<output("$ - Radio","ICout")
	Roleplay2(msg as message)
		set hidden=1
		if(msg=="")
			return
		for(var/mob/M in hearers(16))
			M << output("<font color = white>(*<font color=[src.SayFont]>[src] [html_encode(msg)]<font color = white>*)","ICout")
			M.ChatLog("<font color=yellow>*[src.name]([src.key]) [msg]*")
		for(var/mob/M in world)
			if(M.Admin) M << output("<font color = white>(*<font color=[src.SayFont]>[src] [html_encode(msg)]<font color = white>*)","spy.rp")
	Roll()
		if(RecentVerbCheck("Roll", 15,1)) return
		recentverbs["Roll"]=world.realtime
		var/sidedd=skinput2("Input number of sides.","Die",null,1)
		var/dice=rand(1,sidedd)
		range()<<"<font color=[src.OOCFont]>[src] has rolled a [dice] on a D[sidedd]!"

mob/var/PerkSpam=1
mob/var/InvisibleWho=0
mob/verb/Who()
	var/amount=0
	for(var/mob/m in world)
		if(m.client) amount++
	winset(usr,"Who","is-visible=true")
	winset(usr,"Who.Grid","cells=0x0")
	var/Row = 1
	usr<<output("[amount] player(s) online","Who.Grid:1,1")
	for(var/mob/M)
		if(M.client&&M.Admin!=5&&!M.InvisibleWho)
			if(src.Admin)
				Row++
				usr << output("[M.name] ([M.displaykey])","Who.Grid:1,[Row]")
			else
				Row++
				usr << output("[M.displaykey]","Who.Grid:1,[Row]")


/*
	Who+={"<html>
	<head><title></head></title><body>
	<body bgcolor="black"><font family='Verdana'><font size=1><font color=#C0C0C0><b>
	<br><br>[amount] player(s) online
	</body><html>"}
	for(var/mob/M)
		if(M.client&&M.Admin!=5)
			if(src.Admin)
				Who+={"<html>
<body bgcolor="black"><font family='Verdana'><font size=1><font color="#0099FF"><b>
<br><font color=white>[M.name] ([M.displaykey])
</body><html>"}
			else
				Who+={"<html>
<body bgcolor="black"><font family='Verdana'><font size=1><font color="#0099FF"><b>
<br><font color=white>[M.displaykey]
</body><html>"}
	winset(usr,"Who","is-visible=true")
	usr<<output("[Who]","Who.WhoOut")
	Who={"<html>
<body bgcolor="black"><font family='Verdana'><font size=1><font color="#0099FF"><b>
</body><html>"}*/