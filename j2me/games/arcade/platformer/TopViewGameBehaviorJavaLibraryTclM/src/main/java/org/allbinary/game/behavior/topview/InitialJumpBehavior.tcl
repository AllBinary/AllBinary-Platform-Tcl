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
# package org.allbinary.game.behavior.topview

if {[info object isa class ::InitialJumpBehavior]} {
    oo::define ::InitialJumpBehavior superclass ::JObject
} else {
oo::class create ::InitialJumpBehavior {
    superclass ::JObject
}
}

oo::define ::InitialJumpBehavior {
    method initDefaults_InitialJumpBehavior {} {
    }
    method initFields_InitialJumpBehavior {} {
        return
    }

    constructor {} {
        my initDefaults_InitialJumpBehavior
        next
        my initFields_InitialJumpBehavior
    }
    

    method process {} {
    }
}
jregisterclass {org.allbinary.game.behavior.topview.InitialJumpBehavior} ::InitialJumpBehavior

namespace eval ::InitialJumpBehavior {
}


