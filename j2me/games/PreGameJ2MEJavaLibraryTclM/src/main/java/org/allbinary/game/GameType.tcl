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
# package org.allbinary.game

if {[info object isa class ::GameType]} {
    oo::define ::GameType superclass ::JObject
} else {
oo::class create ::GameType {
    superclass ::JObject
}
}

oo::define ::GameType {
    method initDefaults_GameType {} {
        my jset name {}
    }
    method initFields_GameType {} {
        
        return
    }
    
    constructor {name} {
        my initDefaults_GameType
        next
        my initFields_GameType
        my jset name $name
    }
    

    method toString {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.game.GameType} ::GameType

namespace eval ::GameType {
}


