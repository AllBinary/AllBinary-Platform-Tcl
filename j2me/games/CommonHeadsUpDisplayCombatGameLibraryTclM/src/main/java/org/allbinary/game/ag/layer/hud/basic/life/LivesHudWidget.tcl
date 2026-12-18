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
# package org.allbinary.game.ag.layer.hud.basic.life
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicHud}

if {[info object isa class ::LivesHudWidget]} {
    oo::define ::LivesHudWidget superclass ::BasicHud
} else {
oo::class create ::LivesHudWidget {
    superclass ::BasicHud
}
}

oo::define ::LivesHudWidget {
    method initDefaults_LivesHudWidget {} {
        my variable lifeInterface xArray animationInterface
        set lifeInterface {}
        set xArray {}
        set animationInterface {}
    }
    method initFields_LivesHudWidget {} {
        
        
        
        return
    }
    
    constructor {animationInterface lifeInterface location direction} {
        my initDefaults_LivesHudWidget
        next $location $direction 2 [[::BasicColorFactory::getInstance] jget WHITE]
        my jset lifeInterface $lifeInterface
        set size [jint [[my getLifeInterface] getMaxlives]]
        my jset xArray [jarray $size 0 {INT}]
        my jset animationInterface $animationInterface
        my jset updateMaxWidth [jint [expr {[jint [[my jget lifeInterface] getMaxlives]] * 16}]]
        my jset updateMaxHeight 16
    }
    

    method updateMeasurement {graphics} {
        my [jsupermethod [self class] updateMeasurement] $graphics
        set maxLives [jint [[my getLifeInterface] getMaxlives]]
        for {set index 0} {[expr {$index < $maxLives}]} {jpostincr index 1} {
            [my jget xArray] set $index [jint [expr {[my getX] + [jint [expr {$index * 16}]]}]]
        }
    }
    

    method onDisplayChangeEvent {displayChangeEvent} {
        my [jsupermethod [self class] onDisplayChangeEvent] $displayChangeEvent
        my jset myFontProcessor [my jget updateMyFontProcessor]
    }
    

    method setX {x} {
        my [jsupermethod [self class] setX] $x
        my jset myFontProcessor [my jget updateMyFontProcessor]
    }
    

    method paint {graphics} {
        [my jget myFontProcessor] process $graphics
        for {set index [jint [[my getLifeInterface] get]]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [my jget animationInterface] paintXY $graphics [[my jget xArray] get $index] [my getY]
        }
    }
    

    method paintThreed {graphics} {
    }
    

    method getLifeInterface {} {
        return [my jget lifeInterface]
    }
}
jregisterclass {org.allbinary.game.ag.layer.hud.basic.life.LivesHudWidget} ::LivesHudWidget {::PaintableInterface}

namespace eval ::LivesHudWidget {
}


