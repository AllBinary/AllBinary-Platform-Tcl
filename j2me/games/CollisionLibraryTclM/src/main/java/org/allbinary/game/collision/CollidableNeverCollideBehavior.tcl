#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.collision
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CollidableBaseBehavior}

if {[info object isa class ::CollidableNeverCollideBehavior]} {
    oo::define ::CollidableNeverCollideBehavior superclass ::CollidableBaseBehavior
} else {
oo::class create ::CollidableNeverCollideBehavior {
    superclass ::CollidableBaseBehavior
}
}

oo::define ::CollidableNeverCollideBehavior {
    method initDefaults_CollidableNeverCollideBehavior {} {
    }
    method initFields_CollidableNeverCollideBehavior {} {
        return
    }
    
    constructor {isCollidable} {
        my initDefaults_CollidableNeverCollideBehavior
        next $isCollidable
        my initFields_CollidableNeverCollideBehavior
    }
    

    method isCollision {ownerLayer allbinaryCollidableLayer} {
        return false
    }
    

    method collide {ownerLayer allbinaryCollidableLayer} {
    }
    

    method collideInterface {ownerLayer collidableInterfaceCompositeInterface} {
    }
    

    method isCollisionInterface {ownerLayer collidableInterfaceCompositeInterface} {
        return false
    }
}
jregisterclass {org.allbinary.game.collision.CollidableNeverCollideBehavior} ::CollidableNeverCollideBehavior

namespace eval ::CollidableNeverCollideBehavior {
}


