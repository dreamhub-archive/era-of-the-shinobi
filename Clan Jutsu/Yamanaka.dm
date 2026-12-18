mob/var/tmp/mob/MindTransfer
mob/var/tmp/MindAfflicted=0
obj/Ninjutsu/Shintenshin
	icon='Skillcard.dmi'
	icon_state="PLACEHOLDER"
	Click()
		if(src in usr.contents)
			if(!usr.Yamanaka)
				return
			if(!usr.MindTransfer)
				if(usr.Chakra<90)
					return
				if(prob(25/skill/skill/skill))
					if(skill>5)
						return
					skill+=1
				var/list/Mobs=list()
				for(var/mob/M in orange(10))
					if(M.client) Mobs+=M
				if(!Mobs.len)
					usr<<output("No avaliable targets!","ICout")
					return
				var/mob/Target=input("Who do you wish to mind transfer with?","Transfer Mind") in Mobs
				if(!Target) return
				if(usr.Ninjutsu < Target.Ninjutsu*1.25)
					usr<<output("[Target] is able to resist your mind heist!","ICout")
					Target<<output("You feel someone attempt to probe your mind, but you are able to resist!","ICout")
					return
				usr.MindTransfer=Target
				Target.MindAfflicted=1
				usr.Chakra-=90
				usr.client.eye=Target
				usr.client.perspective=EYE_PERSPECTIVE
				usr.<<output("You slowly feel your mind leak into [Target]'s consciousness.","ICout")
				return
			if(usr.MindTransfer)
				usr.MindTransfer<<output("You slowly feel the presence fade from your mind, and you regain control.","ICout")
				usr.MindTransfer.MindAfflicted=0
				usr.MindTransfer=null
				usr.client.eye=usr
				usr.client.perspective=EYE_PERSPECTIVE
				return