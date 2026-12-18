mob/var/tmp/Mining=0
obj/Craftables/Mineral
	icon='rock.dmi'
	icon_state="rock"
	density=1
	var/Minerals
	New()
		..()
		Minerals=rand(200,600)
		var/state=num2text(Minerals)
		icon_state="rock [copytext(state,1,2)]"
		if(prob(45)) del(src)
	proc/Depleted()
		if(Minerals<=0)
			mouse_opacity=0
			var/Location=loc
			src.loc=locate(0,0,0)
			spawn(600*(rand(10,15))) src.loc=Location
			Minerals=rand(200,600)
			var/state=num2text(Minerals)
			icon_state="rock [copytext(state,1,2)]"
			mouse_opacity=1
	Click()
		if(get_dist(src,usr)>1) return
		var/haspick=0
		if(usr.RecentVerbCheck("Mining", 150,1)) return
		for(var/obj/items/Weapon/Pickaxe/P in usr.contents)
			if(P&&P.worn) haspick=1
		if(usr.afk) return
		if(usr.autoafk) return
		if(!haspick)
			usr<<output("You require a pickaxe equipped to mine this!","ICout")
			return
		if(usr.Mining)
			usr<<output("You stop mining.","ICout")
			usr.Mining=0
			usr.move=1
			usr.icon_state=""
			return
		usr.Mining=1
		usr.move=0
		usr<<output("You begin to mine.","ICout")
		usr.recentverbs["Mining"] = world.realtime
		usr.dir=get_dir(usr,src)
		usr.icon_state="Weapon"
		while(usr.Mining)
			sleep(1)
			if(!usr.Mining) return
			if(usr.afk)
				usr.Mining=0
				usr.move=1
				usr.icon_state=""
				return
			if(usr.autoafk)
				usr.Mining=0
				usr.move=1
				usr.icon_state=""
				return
			var/random=rand(1,4)
			if(prob(10))
				Minerals-=random
				usr<<output("You manage to mine [random] minerals.","ICout")
				var/hasmineral=0
				for(var/obj/items/Bars/R in usr.contents)
					hasmineral=R
				if(hasmineral)
					hasmineral:amount+=random
				else
					var/obj/items/Bars/R=new(usr)
					R.amount+=random
			if(Minerals<=0)
				spawn() Depleted()
				usr.Mining=0
				usr.move=1
				usr.icon_state=""
				return
			sleep(150)
			if(!usr.Mining) return


/*
if(usr.RecentVerbCheck("Fishing", 100,1)) return
		if(get_dist(src,usr)>1)
			usr<<output("You're not close enough to fish here.","ICout")
			return
		if(usr.Fishing)
			usr<<output("You stop fishing.","ICout")
			usr.Fishing=0
			usr.move=1
			usr.icon_state=""
			src.overlays-=image('fisherpole.dmi',icon_state = "bobber")
			return
		for(var/obj/items/Weapon/Fishing_Rod/F in usr.contents)
			if(F.worn) HasFishingPole=1
		if(!HasFishingPole)
			usr<<output("You must have a fishing rod equipped to fish!","ICout")
			return
		usr.Fishing=1
		src.overlays=null
		src.overlays+=image('fisherpole.dmi',icon_state = "bobber")
		usr<<output("You begin to fish.","ICout")
		usr.recentverbs["Fishing"] = world.realtime
		usr.dir=get_dir(usr,src)
		usr.move=0
		usr.icon_state="Attack"
		while(usr.Fishing)
			sleep(1)
			if(!usr.Fishing) return
			var/random=rand(1,35)
*/
obj/items/Bars
	icon='resources.dmi'
	icon_state="bs"
	name="Minerals"
	var/amount=0
	var/ipowner
	var/tmp/owner
	proc/Update()
		set background=1
		suffix="[amount]"
		if(amount<=0) del(src)
	New()
		..()
		spawn(3) Update()
obj/items/Weapon
	Pickaxe
		icon='pickaxe.dmi'
		icon_state="Inv"
		Click()
			if(src in usr.contents)
				if(!src.worn)
					if(usr.Weapon) return
					src.worn = 1
					src.suffix = "Equipped"
					usr.Weapon=1
					usr.overlays += src.icon
					usr.Taijutsu *= 1.7
					usr.Agility *= 0.4
				else
					if(usr.Mining)
						usr<<"You cannot unequip this while you're mining!"
						return
					src.worn = 0
					src.suffix=""
					usr.Weapon=0
					usr.overlays -= src.icon
					usr.Taijutsu = usr.MaxTaijutsu
					usr.Agility = usr.MaxAgility