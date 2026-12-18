mob/var/tmp/Cooking=0
obj/items/Food
	Water
		icon='Fish.dmi'
		icon_state="Bottle"
		Click()
			if(src in usr.contents)
				if(usr.Hunger<1)
					return
				usr.Hunger -=rand(4,6)
				del(src)
	Noodles
		icon='Fish.dmi'
		icon_state="Noodles"
obj/items/Cooking
	mouse_opacity=2
	var/InList=0
	var/list/Recipe=list()
	var/MINHUNGER=1
	var/MAXHUNGER=5
	Vegetable_Ramen
		icon='Ramen1.dmi'
		Recipe=list(/obj/items/Food/Noodles,/obj/items/Food/Water,/obj/items/Food/Tomato,/obj/items/Food/Turnip)
		MINHUNGER=20
		MAXHUNGER=37
	Miso_Ramen
		icon='Ramen1.dmi'
		Recipe=list(/obj/items/Food/Noodles,/obj/items/Food/Water,/obj/items/Food/Tomato)
		MINHUNGER=16
		MAXHUNGER=30
	Ramen_Noodles
		icon='Ramen1.dmi'
		Recipe=list(/obj/items/Food/Noodles,/obj/items/Food/Water,/obj/items/Food/Turnip)
		MINHUNGER=16
		MAXHUNGER=30
	Stew
		icon='Ramen1.dmi'
		Recipe=list(/obj/items/Food/Turnip,/obj/items/Food/Water,/obj/items/Food/Ramen)
		MINHUNGER=13
		MAXHUNGER=23
	Casserole
		icon='Casserole.dmi'
		Recipe=list(/obj/items/Food/Turnip,/obj/items/Food/Tomato,/obj/items/Food/Cabbage)
		MINHUNGER=16
		MAXHUNGER=30
	Click()
		if(usr.contents.Find(src))
			if(usr.Hunger<1)
				usr<<output("You're not hungry enough!","ICout")
				return
			usr.Hunger -=rand(MINHUNGER,MAXHUNGER)
			usr<<output("You eat the [src.name]","ICout")
			del(src)
			return
		if(CookCheck(usr))
			for(var/O in Recipe)
				var/obj/CO=new O
				for(var/obj/OOO in usr.contents)
					if(CO.type!=OOO.type) continue
					del(OOO)
					break
			var/obj/A=new src.type(usr)

			usr<<output("You successfully cooked a [A.name].","ICout")
			A.name="[usr.name]'s [A.name]"
		else
			usr<<output("You don't have the appropriate ingredients!","ICout")
			return
	proc/CookCheck(mob/M)
		if(!Recipe.len) return
		var/list/FakeRecipe=list()
		for(var/O in Recipe) FakeRecipe.Add(O)
		for(var/O in Recipe)
			var/obj/CO=new O
			for(var/obj/OOOO in M.contents)
				if(OOOO.type==CO.type)
					FakeRecipe-=OOOO.type
		if(!FakeRecipe.len) return 1
		else return 0

mob/verb/
	CookFinish()
		set hidden=1
		winset(usr,"CookGrid","is-visible=false")
		usr.Cooking=0
		usr.move=1
obj
	Campfire
		icon='campfire.dmi'
		layer=999999
		density=1
		mouse_opacity=2
		luminosity=6
		Click()
			if(get_dist(usr,src)>1) return
			if(usr.Cooking) return
			usr.Cooking=1
			usr.move=0
			if(usr.skalert("What would you like to do, cook from a recipe, or cook your food?","Cooking",list("Recipe","Cook"))=="Recipe")
				winset(usr,"CookGrid","is-visible=true")
				winset(usr,"CookGrid.Grid","cells=0x0")
				var/Row = 1
				usr<<output(" ","CookGrid.Grid:1,1")
				var/list/CookTypes=typesof(/obj/items/Cooking)
				CookTypes-=/obj/items/Cooking
				for(var/O in CookTypes)
					var/obj/items/Cooking/CO=new O
					Row++
					usr << output(CO,"CookGrid.Grid:1,[Row]")
					spawn()
						while(winget(usr,"CookGrid","is-visible")=="true")
							icon_state="cooking"
							sleep(10)
					var/newrecipe="Recipe: "
					for(var/OO in CO.Recipe)
						var/obj/CCO=new OO
						newrecipe+="[CCO.name] "
					usr << output("[newrecipe]","CookGrid.Grid:2,[Row]")
				icon_state=""






			if(locate(/obj/items/Food/Big_Fish,usr.contents))
				usr.Cooking=1
				usr.move=0
				icon_state="cooking"
				usr<<output("You slowly begin cooking your food.","ICout")
				sleep(rand(150,350))
				for(var/obj/items/Food/Big_Fish/B in usr.contents)
					del(B)
					usr.contents += new/obj/items/Food/Big_Fish_Fry
				usr<<output("You finish cooking your food.","ICout")
				icon_state=""
				usr.move=1
				usr.Cooking=0
				return
			if(locate(/obj/items/Food/Med_Fish,usr.contents))
				usr.Cooking=1
				usr.move=0
				icon_state="cooking"
				usr<<output("You slowly begin cooking your food.","ICout")
				sleep(rand(150,350))
				for(var/obj/items/Food/Med_Fish/B in usr.contents)
					del(B)
					usr.contents += new/obj/items/Food/Med_Fish_Fry
				usr<<output("You finish cooking your food.","ICout")
				icon_state=""
				usr.move=1
				usr.Cooking=0
				return
			if(locate(/obj/items/Food/Med_Fish2,usr.contents))
				usr.Cooking=1
				usr.move=0
				icon_state="cooking"
				usr<<output("You slowly begin cooking your food.","ICout")
				sleep(rand(150,350))
				for(var/obj/items/Food/Med_Fish2/B in usr.contents)
					del(B)
					usr.contents += new/obj/items/Food/Med_Fish2_Fry
				usr<<output("You finish cooking your food.","ICout")
				icon_state=""
				usr.move=1
				usr.Cooking=0
				return
			if(locate(/obj/items/Food/Med_Fish3,usr.contents))
				usr.Cooking=1
				usr.move=0
				icon_state="cooking"
				usr<<output("You slowly begin cooking your food.","ICout")
				sleep(rand(150,350))
				for(var/obj/items/Food/Med_Fish3/B in usr.contents)
					del(B)
					usr.contents += new/obj/items/Food/Med_Fish3_Fry
				usr<<output("You finish cooking your food.","ICout")
				icon_state=""
				usr.move=1
				usr.Cooking=0
				return
			if(locate(/obj/items/Food/Small_Fish,usr.contents))
				usr.Cooking=1
				usr.move=0
				icon_state="cooking"
				usr<<output("You slowly begin cooking your food.","ICout")
				sleep(rand(150,350))
				for(var/obj/items/Food/Small_Fish/B in usr.contents)
					del(B)
					usr.contents += new/obj/items/Food/Small_Fish_Fry
				usr<<output("You finish cooking your food.","ICout")
				icon_state=""
				usr.move=1
				usr.Cooking=0
				return
			usr.Cooking=0
			usr.move=1
			icon_state=""
turf
	CookNode
		name="Stove"
		icon='insideapps.dmi'
		icon_state="stove"
		layer=999999
		density=1
		mouse_opacity=2
		Click()
			if(get_dist(usr,src)>1) return
			if(usr.Cooking) return
			icon_state="stove"
			usr.Cooking=1
			usr.move=0
			if(usr.skalert("What would you like to do, cook from a recipe, or cook your food?","Cooking",list("Recipe","Cook"))=="Recipe")
				winset(usr,"CookGrid","is-visible=true")
				winset(usr,"CookGrid.Grid","cells=0x0")
				var/Row = 1
				usr<<output(" ","CookGrid.Grid:1,1")
				var/list/CookTypes=typesof(/obj/items/Cooking)
				CookTypes-=/obj/items/Cooking
				for(var/O in CookTypes)
					var/obj/items/Cooking/CO=new O
					Row++
					usr << output(CO,"CookGrid.Grid:1,[Row]")
					spawn()
						while(winget(usr,"CookGrid","is-visible")=="true")
							icon_state="stoveon"
							sleep(10)
					var/newrecipe="Recipe: "
					for(var/OO in CO.Recipe)
						var/obj/CCO=new OO
						newrecipe+="[CCO.name] "
					usr << output("[newrecipe]","CookGrid.Grid:2,[Row]")






			if(locate(/obj/items/Food/Big_Fish,usr.contents))
				usr.Cooking=1
				usr.move=0
				usr<<output("You slowly begin cooking your food.","ICout")
				icon_state="stoveon"
				sleep(rand(150,350))
				for(var/obj/items/Food/Big_Fish/B in usr.contents)
					del(B)
					usr.contents += new/obj/items/Food/Big_Fish_Fry
				usr<<output("You finish cooking your food.","ICout")
				icon_state="stove"
				usr.move=1
				usr.Cooking=0
				return
			if(locate(/obj/items/Food/Med_Fish,usr.contents))
				usr.Cooking=1
				usr.move=0
				usr<<output("You slowly begin cooking your food.","ICout")
				icon_state="stoveon"
				sleep(rand(150,350))
				for(var/obj/items/Food/Med_Fish/B in usr.contents)
					del(B)
					usr.contents += new/obj/items/Food/Med_Fish_Fry
				usr<<output("You finish cooking your food.","ICout")
				icon_state="stove"
				usr.move=1
				usr.Cooking=0
				return
			if(locate(/obj/items/Food/Med_Fish2,usr.contents))
				usr.Cooking=1
				usr.move=0
				usr<<output("You slowly begin cooking your food.","ICout")
				icon_state="stoveon"
				sleep(rand(150,350))
				for(var/obj/items/Food/Med_Fish2/B in usr.contents)
					del(B)
					usr.contents += new/obj/items/Food/Med_Fish2_Fry
				usr<<output("You finish cooking your food.","ICout")
				icon_state="stove"
				usr.move=1
				usr.Cooking=0
				return
			if(locate(/obj/items/Food/Med_Fish3,usr.contents))
				usr.Cooking=1
				usr.move=0
				usr<<output("You slowly begin cooking your food.","ICout")
				icon_state="stoveon"
				sleep(rand(150,350))
				for(var/obj/items/Food/Med_Fish3/B in usr.contents)
					del(B)
					usr.contents += new/obj/items/Food/Med_Fish3_Fry
				usr<<output("You finish cooking your food.","ICout")
				icon_state="stove"
				usr.move=1
				usr.Cooking=0
				return
			if(locate(/obj/items/Food/Small_Fish,usr.contents))
				usr.Cooking=1
				usr.move=0
				usr<<output("You slowly begin cooking your food.","ICout")
				icon_state="stoveon"
				sleep(rand(150,350))
				for(var/obj/items/Food/Small_Fish/B in usr.contents)
					del(B)
					usr.contents += new/obj/items/Food/Small_Fish_Fry
				usr<<output("You finish cooking your food.","ICout")
				icon_state="stove"
				usr.move=1
				usr.Cooking=0
				return
			usr.Cooking=0
			usr.move=1