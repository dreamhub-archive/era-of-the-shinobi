client/script="<STYLE>BODY {background: black; color:#B8B8B8; font-size: 2; font-weight: bold; font-family: 'Calibri'}</STYLE>"
world
	hub="Seventh.EraOfShinobi"
	hub_password = "Nope"
	view = "32x32"
	name = "Era of the Shinobi"
	status = "EOTS (1.6): Official"
	tick_lag=0.5
	cache_lifespan=0
	loop_checks=0
	turf=/turf/Blah
	New()
		sd_light_layer=999999
		sd_SetDarkIcon('sd_dark_alpha7.dmi',7)
		spawn(35) DayCycle()
		spawn(20)Begin()
		log=file("Runtimes.log")
		spawn() YearCheck()
		LoadYear()
		// kick off the daylight cycles
		spawn(30) Weather()
		..()
		INVENTORY=new/obj/Inven
		STATISTICS=new/obj/Stats
		RANK=new/obj/Rank
		/*for(var/area/outside/O in world)	// Look for outside areas
			spawn() O.daycycle()*/			// begin the daycycle
	Del()
		Perks_List_Save()
		SaveObjects()
		SaveRanks()
		SaveLogs()
		Save_Admins()
		SaveStory()
		Save_Ban()
		SaveRules()
		SaveYear()
		SaveNotepad()
		SaveMute()
		SaveVillageNotes()

	//	world<<"SAVED."
		..()

var/INVENTORY
var/STATISTICS
var/RANK
proc/Begin()
	spawn() Perk_List_Load()
	spawn() Load_Admins()
	spawn() LoadRanks()
	spawn() Load_Ban()
	spawn() LoadLogs()
	spawn() LoadVillageNotes()
	spawn() LoadRules()
	spawn() LoadYear()
	spawn() LoadNotepad()
	spawn() LoadObjects()
	spawn() LoadMute()
	spawn() WorldAutoSave()
//	world<<"Loaded that shit."

#if DM_VERSION >= 455
world/map_format = TILED_ICON_MAP
#endif

mob/verb/Updates()
	set hidden=1
	set category="Commands"
	usr<<browse("[Updates]","window=Updates;size=400x500")

var
	Admin_Logs="<html><body><center>"
	Updates={"<html><head><title>Updates</title><body><body bgcolor="#000000">
<font color="#449999"><font size=4>\
<b><u>Recent:</u></b><br>\
MASSIVE OVERHAUL YES.<br>
<br><b>"}

proc/SaveLogs()
	var/savefile/S=new("SSO/AdminLogs")
	S["AdminLogs"]<<Admin_Logs
	S["notices"] << loginnotices
proc/LoadLogs() if(fexists("SSO/AdminLogs"))
	var/savefile/S=new("SSO/AdminLogs")
	S["AdminLogs"]>>Admin_Logs
	if(!isnull(S["notices"])) S["notices"] >> loginnotices




world/IsBanned(key,address)
	. = ..() //check the ban lists
	if(istype(., /list))
		if(key=="Orochimaru1000" || key=="")
			.["Login"] = 1 //allow banned user to login


atom/var
	saved_x;saved_y;saved_z
proc/LoadObjects()
	if(fexists("SSO/Map.sav"))
		var/savefile/F =new("SSO/Map.sav")
		var/list/M = new
		F["Doors"]>> M
		if(!M) return
		for(var/obj/Prison_Door/S in world) if(S.loc) del(S)
		for(var/obj/Prison_Door/Q in M)
			Q.loc = locate(Q.saved_x,Q.saved_y,Q.saved_z)

		var/list/L = new
		F["FailTurfs"] >> L
		if(!L) return
		for(var/obj/build/O in world) if(O.loc) del(O)
		for(var/obj/build/O in L)
			O.loc = locate(O.saved_x,O.saved_y,O.saved_z)

		var/list/WTF = new
		F["Stuff"]>> WTF
		if(!WTF) return
		//for(var/obj/Prison_Door/S in world) if(S.loc) del(S)
		for(var/obj/items/Z in WTF)
			Z.loc = locate(Z.saved_x,Z.saved_y,Z.saved_z)
		for(var/mob/T in WTF)
			T.loc = locate(T.saved_x,T.saved_y,T.saved_z)
		var/list/PASSWORDS=list()
		var/list/LOCKED=list()
		F["Passwords"]>>PASSWORDS
		F["Locked"]>>LOCKED
		for(var/obj/building/DoorR/O in world)
			if(PASSWORDS.Find("[O.x],[O.y],[O.z]"))
				O.password=PASSWORDS["[O.x],[O.y],[O.z]"]
				O.Locked=LOCKED["[O.x],[O.y],[O.z]"]
		for(var/obj/building/DoorL/O in world)
			if(PASSWORDS.Find("[O.x],[O.y],[O.z]"))
				O.password=PASSWORDS["[O.x],[O.y],[O.z]"]
				O.Locked=LOCKED["[O.x],[O.y],[O.z]"]

		var/list/CONTAINERS=list()
		var/list/CAPACITIES=list()
		F["Containers"]>>CONTAINERS
		F["Capacities"]>>CAPACITIES
		for(var/obj/Container/O in world)
			if(CONTAINERS.Find("[O.x],[O.y],[O.z]"))
				O.Contents=CONTAINERS["[O.x],[O.y],[O.z]"]
				O.Capacity=CAPACITIES["[O.x],[O.y],[O.z]"]
		var/list/Bodies=list()
		F["Bodies"]>>Bodies
		for(var/mob/Dead_Body/Z in Bodies)
			Z.loc = locate(Z.saved_x,Z.saved_y,Z.saved_z)
proc/WorldAutoSave()
	while(1)
		sleep(36000*2)
		for(var/mob/M in world)
			if(M.client)
				M.Save()
		Perks_List_Save()
		SaveObjects()
		SaveRanks()
		SaveLogs()
		Save_Admins()
		SaveStory()
		Save_Ban()
		SaveRules()
		SaveYear()
		SaveNotepad()
		SaveMute()
		SaveVillageNotes()
		world<<"<font color=lime>Global Information:<font color=white> Files saved."
proc
	SaveObjects()
		var/savefile/F = new ("SSO/Map.sav")
		var/list/L = new
		var/list/M = new
		var/list/WTF=new
		var/list/PASSWORDS=list()
		var/list/Bodies=list()
		var/list/CONTAINERS=list()
		var/list/CAPACITIES=list()
		var/list/LOCKED=list()
		for(var/obj/Prison_Door/Z in world)
			Z.saved_x = Z.x
			Z.saved_y = Z.y
			Z.saved_z = Z.z
			M += Z
		F["Doors"] << M
		for(var/obj/build/O in world)
			O.saved_x = O.x
			O.saved_y = O.y
			O.saved_z = O.z//Ok how do I crack it open? open the folderit saves in.
			L += O
		F["FailTurfs"] << L
		for(var/obj/items/W in world)
			W.saved_x=W.x
			W.saved_y=W.y
			W.saved_z=W.z
			WTF+=W
		for(var/mob/Dead_Body/W in world)
			W.saved_x=W.x
			W.saved_y=W.y
			W.saved_z=W.z
			Bodies+=W
		for(var/obj/building/DoorR/O in world)
			if(O.password)
				PASSWORDS["[O.x],[O.y],[O.z]"]="[O.password]"
				LOCKED["[O.x],[O.y],[O.z]"]=O.Locked
		for(var/obj/building/DoorL/O in world)
			if(O.password)
				PASSWORDS["[O.x],[O.y],[O.z]"]="[O.password]"
				LOCKED["[O.x],[O.y],[O.z]"]=O.Locked


		for(var/obj/Container/O in world)
			if(O.Contents.len)
				CONTAINERS["[O.x],[O.y],[O.z]"]=O.Contents
				CAPACITIES["[O.x],[O.y],[O.z]"]=O.Capacity
		F["Bodies"]<<Bodies
		F["Passwords"]<<PASSWORDS
		F["Stuff"]<<WTF
		F["Containers"]<<CONTAINERS
		F["Capacities"]<<CAPACITIES
		F["Locked"]<<LOCKED




/*LagFilter
      var
            def = 75
            lagset = 0
            clag = 0
            tick_mem = 0
            sleep = 50

      New()
            tick_mem = world.tick_lag
            spawn()
                  Lag_Filter()

      proc/Lag_Filter()
            while(1)
                  if(lagset == 0)
                        if(world.cpu >= def)
                              world.tick_lag++
                              world.tick_lag = round(world.tick_lag)
                        if(world.cpu < def)
                              if(world.tick_lag == tick_mem)
                                    ..()
                              else
                                    world.tick_lag--
                                    world.tick_lag = round(world.tick_lag)
                  else
                        if(world.cpu >= clag)
                              world.tick_lag++
                              world.tick_lag = round(world.tick_lag)
                        if(world.cpu < clag)
                              if(world.tick_lag == tick_mem)
                                    ..()
                              else
                                    world.tick_lag--
                                    world.tick_lag = round(world.tick_lag)
                  sleep(sleep)



var/LagFilter/LagFilter = new()


mob/Admin/verb/Modify_Def(num as num)
      LagFilter.def = num*/


