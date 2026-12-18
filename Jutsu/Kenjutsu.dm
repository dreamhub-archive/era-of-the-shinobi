obj/Kenjutsu/Kaiseiba_Gijutsu
	var/Kaiseiba=0
	icon='Skillcard.dmi'
	icon_state="Oukashou"
	Click()
		if(src in usr.contents)
			if(!Kaiseiba)
				if(usr.Chakra<usr.MaxChakra*(0.70/skill))
					return
				if(prob(10/skill/skill/skill))
					usr<<output("Your understanding of the Kaiseiba Gijutsu increased.","ICout")
					skill+=1
					Update()
				usr<<output("You draw Chi to your blade to increase it's power.","ICout")
				usr.MaxTaijutsu += (1 *0.005)
				usr.Chakra-=usr.MaxChakra*(0.70/skill)
				usr.Taijutsu *= 1.5*(0.70*skill)
				usr.Strength *= 2*(0.70*skill)
				src.Active=1
				Kaiseiba=1
			else
				usr<<output("You withdraw the Chi from your blade and return to normal.","ICout")
				usr.Strength = usr.MaxStrength
				usr.Taijutsu = usr.MaxTaijutsu
				Kaiseiba=0
				src.Active=0

obj/Kenjutsu/Raigeki_no_Yoroi
	var/Raigeki=0
	icon='Skillcard.dmi'
	icon_state="Raiton Yoroi"
	Click()
		if(src in usr.contents)
			if(!Raigeki)
				if(usr.Chakra<50)
					return
				if(prob(10/skill/skill/skill))
					usr<<output("Your understanding of the Raiton: Yoroi no Jutsu has increased.","ICout")
					skill+=1
					Update()
				usr.MaxTaijutsu += (1 *0.001)
				usr.Chakra-=50
				usr.Taijutsu *= 3
				usr.Agility *= 2
				usr.Defence *= 2
				usr.overlays += 'Yoroi.dmi'
				src.Active=1
				Raigeki=1
			else
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Agility = usr.MaxAgility
				usr.Defence = usr.MaxDefence
				usr.overlays -= 'Yoroi.dmi'
				Raigeki=0
				src.Active=0