# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.graphics.geography.pathfinding

if {[info object isa class ::MultipassState]} {
    oo::define ::MultipassState superclass ::JObject
} else {
oo::class create ::MultipassState {
    superclass ::JObject
}
}

oo::define ::MultipassState {
    method initDefaults_MultipassState {} {
        my variable step iteration iteration2
        set step 0
        set iteration 0
        set iteration2 0
    }
    method initFields_MultipassState {} {
        
        
        
        return
    }

    constructor {} {
        my initDefaults_MultipassState
        next
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.MultipassState} ::MultipassState

namespace eval ::MultipassState {
}


