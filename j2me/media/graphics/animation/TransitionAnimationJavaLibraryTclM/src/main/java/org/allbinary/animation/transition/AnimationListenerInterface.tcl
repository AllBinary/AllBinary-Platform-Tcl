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

if {[info object isa class ::AnimationListenerInterface]} {
    oo::define ::AnimationListenerInterface superclass ::JObject
} else {
oo::class create ::AnimationListenerInterface {
    superclass ::JObject
}
}

oo::define ::AnimationListenerInterface {
    method initDefaults_AnimationListenerInterface {} {
    }
    method initFields_AnimationListenerInterface {} {
        return
    }
    

    method onPlatformAnimationStart {} {
        ::error [jexception AbstractMethodError onPlatformAnimationStart]
    }
    

    method onPlatformAnimationEnd {} {
        ::error [jexception AbstractMethodError onPlatformAnimationEnd]
    }
    

    method onPlatformAnimationRepeat {} {
        ::error [jexception AbstractMethodError onPlatformAnimationRepeat]
    }
}
jregisterclass {org.allbinary.animation.transition.AnimationListenerInterface} ::AnimationListenerInterface

namespace eval ::AnimationListenerInterface {
}


