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

if {[info object isa class ::ShakeAnimationListener]} {
    oo::define ::ShakeAnimationListener superclass ::JObject
} else {
oo::class create ::ShakeAnimationListener {
    superclass ::JObject
}
}

oo::define ::ShakeAnimationListener {
    method initDefaults_ShakeAnimationListener {} {
    }
    method initFields_ShakeAnimationListener {} {
        return
    }

    constructor {} {
        my initDefaults_ShakeAnimationListener
        next
        my initFields_ShakeAnimationListener
    }
    

    method onSmallShakeEvent {} {
    }
    

    method onMediumShakeEvent {} {
    }
    

    method onLargeShakeEvent {} {
    }
    

    method onShakeEvent {shakeEvent} {
    }
    

    method getType {} {
        return 0
    }
}
jregisterclass {org.allbinary.animation.transition.shake.ShakeAnimationListener} ::ShakeAnimationListener

namespace eval ::ShakeAnimationListener {
}


