var/dmifont/Arial7pt/cinefont = new
obj/CinematicFollower
	layer=9999999
	New(var/mob/M)
		if(!ismob(M)) return
		M.client.screen+=src
		screen_loc = "CENTER,CENTER-3"
		src.loc=locate(0,0,0)
		..()
obj/FadingHUD
	icon = 'Misc Effects.dmi'
	screen_loc = "SOUTHWEST to NORTHEAST"
	icon_state = "Fade"
	layer = 9999999
	name = null
	mouse_opacity=0
	New(var/client/C)
		..()
		C.screen += src
		//spawn(21*2) del(src)
mob/var/tmp/CinematicGoing=0
mob/proc
	CinematicOpening()
	/*	var/mob/EYEBALL=new()
		EYEBALL.name="EYE"
		EYEBALL.loc=src.loc
		EYEBALL.density=0
		EYEBALL.invisibility=1
		src.move=0
		src.Fishing=1
		src.see_in_dark=25
		src.client.eye=EYEBALL
		src.client:perspective = EYE_PERSPECTIVE
		src.CinematicGoing=(500)
		var/obj/CinematicFollower/MS=new(src)
		spawn(2)
			while(CinematicGoing)
			//	new/obj/FadingHUD(src.client)
				src.client:perspective = EYE_PERSPECTIVE
				cinefont.QuickText2(MS,"Our story begins..","#fff",1)
				sleep(25*2)
				MS.overlays=null
			//	for(var/obj/FadingHUD/o in src.client.screen) del(o)
			//	new/obj/FadingHUD(src.client)
				cinefont.QuickText2(MS,"In a world ripe with discord, and chaos.","#fff",1)
				sleep(25*2)
				MS.overlays=null
			//	for(var/obj/FadingHUD/o in src.client.screen) del(o)
			//	new/obj/FadingHUD(src.client)
				cinefont.QuickText2(MS,"A world once thought to be safe from the reaches of evil.","#fff",1)
				sleep(25*2)
				MS.overlays=null
			//	for(var/obj/FadingHUD/o in src.client.screen) del(o)
			//	new/obj/FadingHUD(src.client)
				cinefont.QuickText2(MS,"A doomful dawn beckons from behind the white veil.","#fff",1)
				sleep(25*2)
				MS.overlays=null
			//	for(var/obj/FadingHUD/o in src.client.screen) del(o)
				//new/obj/FadingHUD(src.client)
				cinefont.QuickText2(MS,"Thirsting for power, and lusting for it's return.","#fff",1)
				sleep(25*2)
				MS.overlays=null
			//	for(var/obj/FadingHUD/o in src.client.screen) del(o)
			//	new/obj/FadingHUD(src.client)
				cinefont.QuickText2(MS,"You are the catalyst, one of many who will play a part in it's return.","#fff",1)
				sleep(25*2)
				MS.overlays=null
			//	for(var/obj/FadingHUD/o in src.client.screen) del(o)
			//	new/obj/FadingHUD(src.client)
				cinefont.QuickText2(MS,"You. One of the few who may control their own destiny.","#fff",1)
				sleep(25*2)
				MS.overlays=null
			//	for(var/obj/FadingHUD/o in src.client.screen) del(o)
			//	new/obj/FadingHUD(src.client)
				cinefont.QuickText2(MS,"It is your part to play, and your time to shine.","#fff",1)
				sleep(25*2)
				MS.overlays=null
			//	for(var/obj/FadingHUD/o in src.client.screen) del(o)
			//	new/obj/FadingHUD(src.client)
				cinefont.QuickText2(MS,"Awaken.","#fff",1)
				sleep(25*2)
				MS.overlays=null
			//	for(var/obj/FadingHUD/o in src.client.screen) del(o)
				CinematicGoing=0
		while(CinematicGoing>0) sleep(8)
		src.client.eye=src
		src.client:perspective = EYE_PERSPECTIVE
		del(MS)
		del(EYEBALL)
		src.see_in_dark = 2
		src.Fishing=0
		src.move=1*/













//////////////////////////////////////////////TUTORIAL/////////////////////////////////
//////////////////This will explain the basics of our systems, including sparring, aging, timeskips, basic rules and functions///////////////////
//////////////////What roleplay is, and how this universe is a sandbox./////////////////////////////////////////////////////////
//////////////////It will also explain what different roles and professions are avaliable, Samurai, Ninja..etc and their professions////////////
//////////////////The learn / teach system will also be expanded upon, as well as how to begin your journey////////////////////////////////////
///////////////////How clans and unique abilities are rolled, and gained///////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


mob/NPC
	Tutorial1
		name="Basic Helper"
		icon='NPCs.dmi'
		icon_state="Weapon"
		attackable=0
		Click()
			if(get_dist(src,usr)>2) return
			if(usr.skalert("<center><img src=http://i269.photobucket.com/albums/jj80/smilehappy360/a1-1.png></center><center>Hi there, I'm the basic helper. If you already know the basics of roleplay, you should simply skip this part!</center>","Tutorial",list("Ok","Skip"))=="Skip") return
			if(usr.skalert({"<center><img src=http://i269.photobucket.com/albums/jj80/smilehappy360/a2.png></center><center>Era of the Shinobi is a roleplaying game based loosely in the Naruto universe. Roleplaying simply means acting. You act like you are the character you are playing, you think, breathe, and behave like they would in the real world. This allows for a lot of awesome experiences that wouldn't be possible in any other types of videogames.</center>"},"Tutorial",list("Ok","Skip"))=="Skip") return
			if(usr.skalert({"<center><img src=http://i269.photobucket.com/albums/jj80/smilehappy360/a3.png></center><center>You could be a sword wielding psychopath, staring down the Hokage as the village burns around them. All sorts of amazing scenarios could be played out, and all with the power of creative writing. Within this game, you are able to become your own character, but restricted from roleplaying canon-characters. This means, you cannot be Iruka or Sasuke, for example; but are able to be whoever you are able to create yourself.</center>"},"Tutorial",list("Ok","Skip"))=="Skip") return
			if(usr.skalert({"<center><img src=http://i269.photobucket.com/albums/jj80/smilehappy360/a4.png></center><center>Naturally, since this is a roleplaying game, we prohibit any sort of in-character discussions that break immersion. This means if you'd like to discuss the game, or anything other than what's going on with your character, you can in the OOC (Out-Of-Character) channel. If there is a necessity where you need to explain something in character, please use brackets. For example, (I have to go AFK now.).</center>"},"Tutorial",list("Ok","Skip"))=="Skip") return
			if(usr.skalert("<center><img src=http://i269.photobucket.com/albums/jj80/smilehappy360/a5.png></center><center>Please continue on to the next helper, where he'll explain how our systems work.</center>","Tutorial",list("Ok","Skip"))=="Skip") return

	Tutorial2
		name="System Helper"
		icon='NPCs.dmi'
		icon_state="Weapon"
		attackable=0
		Click()
			if(get_dist(src,usr)>2) return
			if(usr.skalert("<center><img src=http://i269.photobucket.com/albums/jj80/smilehappy360/a1-1.png></center><center>Hey there, I'm the systems helper. I'm here to explain the fundamentals of how our game operates.</center>","Tutorial",list("Ok","Skip"))=="Skip") return
			if(usr.skalert({"<center><img src=http://i269.photobucket.com/albums/jj80/smilehappy360/b2.png></center><center>This game operates primarily on a roleplay basis. This means for fighting, and for every other action you do in game. However, that being said! If you happen to get into an argument with the person you're fighting in game, you are welcome to call 'verb'. This means, that the fight will drop to our combat systems to duke it out. After a brief countdown, you're free to use your techniques, and combat verbs in order to win that fight.</center>"},"Tutorial",list("Ok","Skip"))=="Skip") return
			if(usr.skalert({"<center><img src=http://i269.photobucket.com/albums/jj80/smilehappy360/b3.png></center><center>Also, in Era of the Shinobi, are rollable canon-clans. If you were luckily enough to roll one when you made this character, you are among the very few in the game that are members of a Naruto-verse canon-clan. This means, Uchiha, Inuzuka, Aburame.. etc. There is a very slim chance you'll be prompted to roll into these clans upon character creation. In doing so, you're able to access all these clan's techniques later on in life.</center>"},"Tutorial",list("Ok","Skip"))=="Skip") return
			if(usr.skalert({"<center><img src=http://i269.photobucket.com/albums/jj80/smilehappy360/b4.png></center><center>If you didn't roll one of these, don't worry! There is still plenty of other things to do here. While being in a canon-clan is pretty awesome. As a non-clan, you are able focus yourself elsewhere. Maybe you'd like to become a Samurai, or a Priestess. These are two very different classes from Ninja that are avaliable in Era of the Shinobi. Though, you'll have to discover through roleplay how to join these organizations. Overall, this universe is a sandbox. You can play how you want and anyway you'd like. Be it by being a fisherman, or a wandering merchant. It is up to you.</center>"},"Tutorial",list("Ok","Skip"))=="Skip") return

	Tutorial3
		name="Progression Helper"
		icon='NPCs.dmi'
		icon_state="Weapon"
		attackable=0
		Click()
			if(get_dist(src,usr)>2) return
			if(usr.skalert({"<center><img src=http://i269.photobucket.com/albums/jj80/smilehappy360/a5.png></center><center>Yo, I'm here to teach you about how to progress inside Era of the Shinobi. This includes rank ups, and stat gains.</center>"},"Tutorial",list("Ok","Skip"))=="Skip") return
			if(usr.skalert({"<center><img src=http://i269.photobucket.com/albums/jj80/smilehappy360/c2.png><center>Progression is done through many different ways, both in character, and through our combat system. In character, you can progress through roleplay ways, such as being taught by a teacher, or friend. Though, in other ways we have OOC elements that allow you to progress. In Era of the Shinobi we have a way of skipping a large portion of time, transporting the entire playerbase 'x' amount of years in the future. This lets us cover large spans of time easier.</center>"},"Tutorial",list("Ok","Skip"))=="Skip") return
			if(usr.skalert({"<center><img src=http://i269.photobucket.com/albums/jj80/smilehappy360/c3.png><center>With these skips comes the appropriate gains for each character. Over this span of time, you might have learned a few techniques, or expanded on some sort of knowledge you were working on. These are the primary ways of progression in Era of the Shinobi. However, other elements include sparring partners, and other combative training regiments. This means, if you were to want to learn Jutsu A from person B. You must simply have them use the technique a few times while they have their learn mode active.</center>"},"Tutorial",list("Ok","Skip"))=="Skip") return
			if(usr.skalert({"<center><img src=http://i269.photobucket.com/albums/jj80/smilehappy360/c4.png><center>Make no question about it, those that deserve something, -will- recieve it. If you are an active roleplayer, and an overall good player, you will get what you require on your character to keep this roleplay going. Players that are superb examples, or avatars of the community will be treated as such.</center>"},"Tutorial",list("Ok","Skip"))=="Skip") return

	Tutorial4
		name="End Helper"
		icon='NPCs.dmi'
		icon_state="Weapon"
		attackable=0
		Click()
			if(get_dist(src,usr)>2) return
			if(usr.skalert("<center><img src=http://i269.photobucket.com/albums/jj80/smilehappy360/d.png></center><center>Are you finished reading everything here in the tutorial? This will transport you out.</center>","Tutorial End",list("Yes","No"))=="No") return
			if(usr)
				usr.Locate()
				spawn() usr.Regenerate()
				spawn() usr.CliffGain()
				spawn() usr.WaterGain()
				spawn() usr.AutoSave()
				spawn() usr.Hunger()
				spawn() usr.Blood()