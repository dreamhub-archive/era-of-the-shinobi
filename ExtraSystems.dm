/////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////
///////////////////Fishing/Swimming//////////////////////
/////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////

turf/nature/FishDirt
	icon='Turf.dmi';icon_state="dirtz"

obj/nature/WaterOpac
	icon='Turf.dmi';icon_state="wateropac";layer=1000;screen_loc="SOUTHWEST TO NORTHEAST"

mob/var/dead=0
mob/Move(loc,dir)
	if(src.dead==1)
		return 0
	if(roped)
		return 0
	else ..()

mob/var/roped=0
mob/var/Null=0

/////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////
////////////////////////Suggestions//////////////////////
/////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////
var/Suggestions="<body bgcolor=black>"
mob/verb/Post_Suggestion(msg as message)
	if(lentext(msg)>5000)
		usr<<"Far too Long!"
		return
	if(lentext(msg)<5)
		usr<<"Far too Short!"
		return
	Suggestions+="<font color=[usr.OOCFont]>[usr]: <font color=white>[msg]<br>"


////////////////////////////////////////////////////
////////////////////////////////////////////////////
///////////////Village Disable//////////////////////
////////////////////////////////////////////////////
////////////////////////////////////////////////////
var/kono="Enabled"
var/suna="Enabled"
var/kiri="Enabled"
var/iwa="Enabled"
mob/Admin3/verb/Toggle_Village()
	set category="Admin"
	var/choice=input("Kono=[kono] *|* Suna=[suna] *|* Kiri=[kiri] *|* Iwa=[iwa]")in list("Enable","Disable")
	if(choice=="Enable")
		var/village=input("Enable what village?")in list("Konoha","Sunagakure","Kirigakure","Northern Temple")
		if(village=="Konoha")
			kono="Enabled"
			world<<"<font color=red>Server Information:<font color=yellow> Konoha enabled!"
		if(village=="Sunagakure")
			suna="Enabled"
			world<<"<font color=red>Server Information:<font color=yellow> Sunagakure enabled!"
		if(village=="Kirigakure")
			kiri="Enabled"
			world<<"<font color=red>Server Information:<font color=yellow> Kirigakure enabled!"
		if(village=="Northern Temple")
			iwa="Enabled"
			world<<"<font color=red>Server Information:<font color=yellow> Northern Temple enabled!"
	if(choice=="Disable")
		var/village=input("Disable what village?")in list("Konoha","Sunagakure","Kirigakure","Northern Temple")
		if(village=="Konoha")
			kono="Disabled"
			world<<"<font color=red>Server Information:<font color=yellow> Konoha Disabled!"
		if(village=="Sunagakure")
			suna="Disabled"
			world<<"<font color=red>Server Information:<font color=yellow> Sunagakure Disabled!"
		if(village=="Kirigakure")
			kiri="Disabled"
			world<<"<font color=red>Server Information:<font color=yellow> Kirigakure Disabled!"
		if(village=="Northern Temple")
			iwa="Disabled"
			world<<"<font color=red>Server Information:<font color=yellow> Northern Temple Disabled!"
////////////////////////////////////////////////////
////////////////////////////////////////////////////
///////////////Popup Stats Crap/////////////////////
////////////////////////////////////////////////////
////////////////////////////////////////////////////
client/Command(T)
	..()
	if(findtextEx(T,".Up",1,9))
		winshow(usr,"Inv",1)
		winshow(usr,"default.InvUp",0)
		winshow(usr,"default.InvDown",1)
	if(findtextEx(T,".Down",1,9))
		winshow(usr,"Inv",0)
		winshow(usr,"default.InvUp",1)
		winshow(usr,"default.InvDown",0)
