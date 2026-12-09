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
# package org.allbinary.animation.transition.shake

if {[info object isa class ::ShakeEvent]} {
    oo::define ::ShakeEvent superclass ::JObject
} else {
oo::class create ::ShakeEvent {
    superclass ::JObject
}
}

oo::define ::ShakeEvent {
    method initDefaults_ShakeEvent {} {
    }
    method initFields_ShakeEvent {} {
        return
    }
    
    constructor {} {
        my initDefaults_ShakeEvent
        next
        my initFields_ShakeEvent
    }
}
jregisterclass {org.allbinary.animation.transition.shake.ShakeEvent} ::ShakeEvent

namespace eval ::ShakeEvent {
}


