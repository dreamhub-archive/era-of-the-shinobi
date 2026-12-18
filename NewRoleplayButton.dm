




obj/RPing
	icon='Bubble.dmi'
	layer=99






mob/verb
	CancelRoleplay()
		set hidden = 1
		var/mob/ControlledMob=src
		if(Yamanaka&&MindTransfer)
			ControlledMob=MindTransfer
		winset(src,"skinputbig","is-visible=false")
		winset(src,"skinputbig.skinputbar","text=\"\"")
		ControlledMob.overlays -= 'Bubble.dmi'
		src.overlays-='Bubble.dmi'
	Roleplay()
		set hidden = 1
		var/mob/ControlledMob=src
		if(MindAfflicted)
			src<<output("You can't seem to control your own body!","ICout")
			return
		if(Yamanaka&&MindTransfer)
			ControlledMob=MindTransfer
		ControlledMob.overlays += 'Bubble.dmi'
		//skinputbig(prompt,title,initial,Number)
		//var/msg = skinputbig("Type your message!","Type nothing to cancel.")// as null|message
	//	if(msg=="1")
	//		msg=winget(src,"skinputbig.skinputbar","text")
	//		winset(src,"skinputbig.skinputbar","text=\"\"")
	//	if(isnum(msg)&&msg==1)
	//		msg=winget(src,"skinputbig.skinputbar","text")
		//	winset(src,"skinputbig.skinputbar","text=\"\"")
		var/msg=input("Type your message.","Message") as message
		if(!msg)
//			winset(src,"skinputbig","is-visible=false")
			ControlledMob.overlays -= 'Bubble.dmi'
			return
		if(RecentVerbCheck("Roleplay", 100,1))
			ControlledMob.overlays -= 'Bubble.dmi'
			return

		recentverbs["Roleplay"]=world.realtime
		if(msg)
			for(var/mob/M in hearers(13,ControlledMob))
				M << output("<font color = white>(*<font color=[ControlledMob.SayFont]>[ControlledMob] [html_encode(msg)]<font color = white>*)","default.ICout")
				M.ChatLog("<font color=yellow>*[ControlledMob.name]([ControlledMob.key]) [msg]*")
			ControlledMob.overlays -= 'Bubble.dmi'
			for(var/mob/M in world)
				if(M.Admin)
					M << output("<a href=?ControlledMob=\ref[M];action=Reward;mob=[ControlledMob.ckey]>Reward</a>-<font color = white>(*<font color=[ControlledMob.SayFont]>[ControlledMob] [html_encode(msg)]<font color = white>*)","spy.rp")

//mob/verb
//	Remove()
//		set name = "Fix RP Bubble"
//		src.overlays -= /obj/RPing
//		src.overlays -= /obj/RPing
//Ths should do...s


//REMAEMABABRAR to add the new RP BUBBLE


/*mob/verb
	Change_Face_Icon(F as file)
		set hidden=1
		switch(alert(usr,"[usr].  Do you want this face icon?","Face Icon","Yes","No"))
			if("Yes")
				usr.faceicon = F
				usr.Ofaceicon = F
			if("No")
				alert(usr,"You have not changed your face icon!")*/