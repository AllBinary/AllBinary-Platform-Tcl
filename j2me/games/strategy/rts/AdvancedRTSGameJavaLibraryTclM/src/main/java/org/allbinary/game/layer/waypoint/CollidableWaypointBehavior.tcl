# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CollidableRTSBehavior}

if {[info object isa class ::CollidableWaypointBehavior]} {
    oo::define ::CollidableWaypointBehavior superclass ::CollidableRTSBehavior
} else {
oo::class create ::CollidableWaypointBehavior {
    superclass ::CollidableRTSBehavior
}
}

oo::define ::CollidableWaypointBehavior {
    method initDefaults_CollidableWaypointBehavior {} {
    }
    method initFields_CollidableWaypointBehavior {} {
        return
    }
    
    constructor {collidable} {
        my initDefaults_CollidableWaypointBehavior
        next $collidable
        my initFields_CollidableWaypointBehavior
    }
    

    method isCollision {ownerLayer collisionLayer} {
        return false
    }
    

    method collide {ownerLayer collisionLayer} {
    }
    

    method isCollisionInterface {ownerLayer collidableInterface} {
        return false
    }
    

    method collideInterface {ownerLayer collidableInterface} {
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.CollidableWaypointBehavior} ::CollidableWaypointBehavior

namespace eval ::CollidableWaypointBehavior {
}


