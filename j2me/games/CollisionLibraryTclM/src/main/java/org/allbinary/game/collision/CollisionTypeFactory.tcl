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

if {[info object isa class ::CollisionTypeFactory]} {
    oo::define ::CollisionTypeFactory superclass ::JObject
} else {
oo::class create ::CollisionTypeFactory {
    superclass ::JObject
}
}

oo::define ::CollisionTypeFactory {
    method initDefaults_CollisionTypeFactory {} {
        my variable NONE DAMAGE PICKUP COLLISION
        set NONE {}
        set DAMAGE {}
        set PICKUP {}
        set COLLISION {}
    }
    method initFields_CollisionTypeFactory {} {
        my jset NONE [::CollisionType new "None"]
        my jset DAMAGE [::CollisionType new "Damage"]
        my jset PICKUP [::CollisionType new "Pickup"]
        my jset COLLISION [::CollisionType new "Collision"]
        return
    }

    constructor {} {
        my initDefaults_CollisionTypeFactory
        next
        my initFields_CollisionTypeFactory
    }
    
}
jregisterclass {org.allbinary.game.collision.CollisionTypeFactory} ::CollisionTypeFactory

namespace eval ::CollisionTypeFactory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::CollisionTypeFactory new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::CollisionTypeFactory::staticGet_SINGLETON]
    }
}


