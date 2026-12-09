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
# package org.allbinary.physics.movement

if {[info object isa class ::Movement]} {
    oo::define ::Movement superclass ::JObject
} else {
oo::class create ::Movement {
    superclass ::JObject
}
}

oo::define ::Movement {
    method initDefaults_Movement {} {
    }
    method initFields_Movement {} {
        return
    }
    
    constructor {} {
        my initDefaults_Movement
        next
        my initFields_Movement
    }
    

    method init {speedBasicDecimal angle otherAngle} {
    }
    

    method process {layer} {
    }
    

    method stop {} {
    }
}
jregisterclass {org.allbinary.physics.movement.Movement} ::Movement {::MovementInterface}

namespace eval ::Movement {
}


