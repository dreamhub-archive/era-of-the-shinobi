/*mob/proc
	Age()
		var/Age=skinput2("Please enter your Age from 5-30.","Age",null,1)
		if(!isnum(Age))
			usr.Age()
			return
		if(Age<=4)
			usr.Age()
			return

		if(Age>=31)
			usr.Age()
			return
		usr.Age=(Age)
		usr.Age_Death()*/

/*mob/proc
	Age_Death()
		if(usr.Dead)
			return
		if(usr.Age>=80)
			if(prob(35))
				viewers(16) << output("<font color=silver>[usr] died of old age!","ICout")
				usr.Death()
		if(usr.Age>=90)
			if(prob(50))
				viewers(16) << output("<font color=silver>[usr] died of old age!","ICout")
				usr.Death()
		if(usr.Age>=95)
			if(prob(60))
				viewers(16) << output("<font color=silver>[usr] died of old age!","ICout")
				usr.Death()
		spawn(rand(2000,3000))
			Age_Death()
*/
mob
	verb
		GM_Help()
			if(RecentVerbCheck("GM", 350,1)) return
			if(skalert("This will send an alert to all GMs. If you use this verb without a valid reason, Era Of The Shinobi's staff may punish you. Are you sure you want to alert the staff?","Alert",list("Yes","No"))=="Yes")
				var/msg=skinput2("Please voice your message","Alert")
				if(length(msg)>500) return
				if(msg=="1") return
				if(isnum(msg)&&msg==1) return
				src<<output("Your message has been broadcasted to the staff.","ICout")
				for(var/mob/M in world)
					if(M.Admin)
						M << output("<b><font color = lime>ALERT: [usr] ([usr.key]): [html_encode(msg)] ","ICout")
						recentverbs["GM"]=world.realtime









atom/Topic(href,href_list[])
	if(!usr:Admin) return
	switch(href_list["action"])
	//	world<<"1.22312"
//	<a href=?src=\ref[M];action=Reward;mob=[src.key]>Reward</a>
		if("Reward")
			var/N = href_list["mob"]
			var/mob/M
			for(var/mob/X in world)
				if(X.ckey==N)
					M=X
			if(!M.client) return
			var/Boost=input(usr,"How much would you like to reward them? (BOOST IS NUMBER ADDITION IN EVERY STAT)") as num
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

			if(M.MaxStamina<1000) M.MaxStamina=1000
			if(M.MaxChakra<1000) M.MaxChakra=1000
			if(M.MaxStrength<1000) M.MaxStrength=1000
			if(M.MaxAgility<10) M.MaxAgility=10
			if(M.MaxOffence<10) M.MaxOffence=10
			if(M.MaxDefence<10) M.MaxDefence=10
			if(M.MaxControl<10) M.MaxControl=10
			if(M.MaxResistance<10) M.MaxResistance=10
			if(M.MaxTaijutsu<10) M.MaxTaijutsu=10
			if(M.MaxNinjutsu<10) M.MaxNinjutsu=10
			if(M.MaxGenjutsu<10) M.MaxGenjutsu=10
			Admin_Logs+="<br>[usr]([usr.key]) gave [M] a boost."
			for(var/mob/MM in world) if(MM.Admin) MM<< {"<font color=#F88017>[usr] has boosted [M]."}
			SaveLogs()
	.=..()

























