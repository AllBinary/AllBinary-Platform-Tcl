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
# package org.allbinary.animation.transition

if {[info object isa class ::RunAtEndAnimationListener]} {
    oo::define ::RunAtEndAnimationListener superclass ::JObject
} else {
oo::class create ::RunAtEndAnimationListener {
    superclass ::JObject
}
}

oo::define ::RunAtEndAnimationListener {
    method initDefaults_RunAtEndAnimationListener {} {
        my jset runnable {}
    }
    method initFields_RunAtEndAnimationListener {} {
        
        return
    }
    
    constructor {runnable} {
        my initDefaults_RunAtEndAnimationListener
        next
        my initFields_RunAtEndAnimationListener
        my jset runnable $runnable
    }
    

    method onPlatformAnimationStart {} {
    }
    

    method onPlatformAnimationEnd {} {
    }
    

    method onPlatformAnimationRepeat {} {
    }
}
jregisterclass {org.allbinary.animation.transition.RunAtEndAnimationListener} ::RunAtEndAnimationListener {::AnimationListenerInterface}

namespace eval ::RunAtEndAnimationListener {
}


