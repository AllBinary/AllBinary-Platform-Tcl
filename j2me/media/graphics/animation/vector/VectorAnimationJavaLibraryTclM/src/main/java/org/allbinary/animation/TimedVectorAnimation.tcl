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
# package org.allbinary.animation
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::VectorAnimation}

if {[info object isa class ::TimedVectorAnimation]} {
    oo::define ::TimedVectorAnimation superclass ::VectorAnimation
} else {
oo::class create ::TimedVectorAnimation {
    superclass ::VectorAnimation
}
}

oo::define ::TimedVectorAnimation {
    method initDefaults_TimedVectorAnimation {} {
        my variable timeElapsedHelper
        set timeElapsedHelper {}
    }
    method initFields_TimedVectorAnimation {} {
        my jset timeElapsedHelper [::TimeDelayHelper new 200]
        return
    }
    
    constructor {currentPoints basicColor animationBehavior} {
        my initDefaults_TimedVectorAnimation
        next $currentPoints $basicColor $animationBehavior
        my initFields_TimedVectorAnimation
    }
    

    method nextFrame {} {
        if {[[my jget timeElapsedHelper] isTime [[::GameTickTimeDelayHelperFactory::getInstance] jget startTime]]} {
            my [jsupermethod [self class] nextFrame]
        }
    }
}
jregisterclass {org.allbinary.animation.TimedVectorAnimation} ::TimedVectorAnimation

namespace eval ::TimedVectorAnimation {
}


