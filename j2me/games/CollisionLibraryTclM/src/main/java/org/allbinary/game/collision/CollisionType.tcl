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

if {[info object isa class ::CollisionType]} {
    oo::define ::CollisionType superclass ::JObject
} else {
oo::class create ::CollisionType {
    superclass ::JObject
}
}

oo::define ::CollisionType {
    method initDefaults_CollisionType {} {
        my jset name {}
    }
    method initFields_CollisionType {} {
        
        return
    }
    
    constructor {name} {
        my initDefaults_CollisionType
        next
        my initFields_CollisionType
        my jset name $name
    }
    

    method toString {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.game.collision.CollisionType} ::CollisionType

namespace eval ::CollisionType {
}


