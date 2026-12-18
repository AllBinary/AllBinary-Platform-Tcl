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
# package org.allbinary.animation.caption
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::IndexedAnimation}

if {[info object isa class ::CaptionIndexedAnimation]} {
    oo::define ::CaptionIndexedAnimation superclass ::IndexedAnimation
} else {
oo::class create ::CaptionIndexedAnimation {
    superclass ::IndexedAnimation
}
}

oo::define ::CaptionIndexedAnimation {
    method initDefaults_CaptionIndexedAnimation {} {
        my variable animationInterface movieIndexedAnimationInterface captionDx captionDy dx dy time END_EVENT timeDelayHelper player
        set animationInterface {}
        set movieIndexedAnimationInterface {}
        set captionDx 0
        set captionDy 0
        set dx 0
        set dy 0
        set time 0
        set END_EVENT {}
        set timeDelayHelper {}
        set player {}
    }
    method initFields_CaptionIndexedAnimation {} {
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {animationInterface movieIndexedAnimationInterface player captionDx captionDy dx dy time animationBehavior} {
        my initDefaults_CaptionIndexedAnimation
        next $animationBehavior
        my jset animationInterface $animationInterface
        my jset movieIndexedAnimationInterface $movieIndexedAnimationInterface
        my jset captionDx $captionDx
        my jset captionDy $captionDy
        my jset dx $dx
        my jset dy $dy
        my jset time $time
        my jset END_EVENT [::AllBinaryEventObject new [self]]
        set timePerFrame [jdiv [my jget time] [my getSize]]
        my jset timeDelayHelper [::TimeDelayHelper new $timePerFrame]
        my jset player $player
        [my jget player] start
    }
    

    method nextFrame {} {
        if {[[my jget timeDelayHelper] isTime [[::GameTickTimeDelayHelperFactory::getInstance] jget startTime]]} {
            [my jget movieIndexedAnimationInterface] nextFrame
        }
        if {[my isLastFrame]} {
            [::AnimationEventHandler::getInstance] fireEvent [my jget END_EVENT]
        }
    }
    

    method isLastFrame {} {
        if {[expr {[[my jget movieIndexedAnimationInterface] getFrame] == [jint [expr {[my getSize] - 1}]]}]} {
            return true
        } else {
            return false
        }
    }
    

    method previousFrame {} {
        [my jget movieIndexedAnimationInterface] previousFrame
    }
    

    method setFrame {index} {
        [my jget movieIndexedAnimationInterface] setFrame $index
    }
    

    method getFrame {} {
        return [[my jget movieIndexedAnimationInterface] getFrame]
    }
    

    method getSize {} {
        return [[my jget movieIndexedAnimationInterface] getSize]
    }
    

    method setSequence {sequence} {
    }
    

    method getSequence {} {
        return [::PrimitiveIntUtil::getArrayInstance]
    }
    

    method paintXY {graphics x y} {
        my variable captionDx captionDy
        [my jget animationInterface] paintXY $graphics [jint [expr {$x + $captionDx}]] [jint [expr {$y + $captionDy}]]
        [my jget movieIndexedAnimationInterface] paintXY $graphics [jint [expr {[jint [expr {$x + $captionDx}]] + [my jget dx]}]] [jint [expr {[jint [expr {$y + $captionDy}]] + [my jget dy]}]]
    }
    

    method paintThreedXYZ {graphics x y z} {
        my variable captionDx captionDy
        [my jget animationInterface] paintThreedXYZ $graphics [jint [expr {$x + $captionDx}]] [jint [expr {$y + $captionDy}]] $z
        [my jget movieIndexedAnimationInterface] paintThreedXYZ $graphics [jint [expr {[jint [expr {$x + $captionDx}]] + [my jget dx]}]] [jint [expr {[jint [expr {$y + $captionDy}]] + [my jget dy]}]] $z
    }
}
jregisterclass {org.allbinary.animation.caption.CaptionIndexedAnimation} ::CaptionIndexedAnimation

namespace eval ::CaptionIndexedAnimation {
}


