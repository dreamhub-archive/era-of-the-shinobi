/*mob/var
    tmp/moving = 0
    rundelay = 3    //Set this to different settings to control how slow the mob walks.
client/var/list/movequeue
client/Move(NewLoc,dir)
    if(!movequeue||!movequeue.len)movequeue=list()
    movequeue+=dir
    if(!mob.moving)
        mob.moving=1
        while(movequeue.len)
            mob.Move(get_step(mob,movequeue[1]))
            movequeue-=movequeue[1]
            var/d=mob.rundelay
            if(movequeue.len>d){mob.icon_state="Run";d-=2}	//"run" = Running icon state, 2 is how much delay is taken off when running
            else mob.icon_state=""	//normal icon state the mob has
            sleep(max(1,d))
    if(!movequeue.len)
        movequeue=null
        mob.moving=0*/