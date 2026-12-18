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
# package org.allbinary.animation
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AnimationBehavior}

if {[info object isa class ::IndexedAnimationBehavior]} {
    oo::define ::IndexedAnimationBehavior superclass ::AnimationBehavior
} else {
oo::class create ::IndexedAnimationBehavior {
    superclass ::AnimationBehavior
}
}

oo::define ::IndexedAnimationBehavior {
    method initDefaults_IndexedAnimationBehavior {} {
        my variable frameDelayTime loopTotal elapsedTime loopIndex
        set frameDelayTime 0
        set loopTotal 0
        set elapsedTime 0
        set loopIndex 0
    }
    method initFields_IndexedAnimationBehavior {} {
        
        
        
        
        return
    }
    
    constructor {loopTotal frameDelayTime} {
        my initDefaults_IndexedAnimationBehavior
        next
        my jset loopTotal $loopTotal
        my jset frameDelayTime $frameDelayTime
    }
    

    method reset {} {
        my jset loopIndex 0
    }
}
jregisterclass {org.allbinary.animation.IndexedAnimationBehavior} ::IndexedAnimationBehavior

namespace eval ::IndexedAnimationBehavior {
}


