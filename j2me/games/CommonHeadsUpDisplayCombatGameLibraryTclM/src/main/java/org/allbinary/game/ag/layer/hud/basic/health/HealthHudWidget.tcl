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
# package org.allbinary.game.ag.layer.hud.basic.health
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicHud}

if {[info object isa class ::HealthHudWidget]} {
    oo::define ::HealthHudWidget superclass ::BasicHud
} else {
oo::class create ::HealthHudWidget {
    superclass ::BasicHud
}
}

oo::define ::HealthHudWidget {
    method initDefaults_HealthHudWidget {} {
        my variable healthScale animationInterface healthInterface max xArray gameTickTimeDelayHelper timeDelayHelper slowBeatTimeDelayHelper mediumBeatTimeDelayHelper fastBeatTimeDelayHelper
        set healthScale 0
        set animationInterface {}
        set healthInterface {}
        set max 0
        set xArray {}
        set gameTickTimeDelayHelper {}
        set timeDelayHelper {}
        set slowBeatTimeDelayHelper {}
        set mediumBeatTimeDelayHelper {}
        set fastBeatTimeDelayHelper {}
    }
    method initFields_HealthHudWidget {} {
        
        
        
        
        
        my jset gameTickTimeDelayHelper [::GameTickTimeDelayHelperFactory::getInstance]
        my jset timeDelayHelper [::NoTimeDelayHelper::staticGet_SINGLETON]
        my jset slowBeatTimeDelayHelper [::TimeDelayHelper new 1280]
        my jset mediumBeatTimeDelayHelper [::TimeDelayHelper new 640]
        my jset fastBeatTimeDelayHelper [::TimeDelayHelper new 320]
        return
    }
    
    constructor {animationInterface healthInterface location direction} {
        my initDefaults_HealthHudWidget
        next $location $direction 2 [[::BasicColorFactory::getInstance] jget WHITE]
        my initFields_HealthHudWidget
        my jset animationInterface $animationInterface
        my jset healthInterface $healthInterface
        [my jget healthInterface] addListener [self]
        my jset healthScale [jint [expr {[jdiv [[my jget healthInterface] getMaxHealth] 6] + 1}]]
        my onHealthChange
        my jset updateMaxWidth [jint [expr {[$healthInterface getMaxHealth] * 16}]]
        my jset updateMaxHeight 16
        my jset xArray [jarray 30 0 {INT}]
        my update
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my variable xArray
        if {[expr {$xArray ne {}}]} {
            for {set index 0} {[expr {$index < [$xArray length]}]} {jpostincr index 1} {
                $xArray set $index [jint [expr {[my getX] + [jint [expr {$index * 16}]]}]]
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method setX {x} {
        my [jsupermethod [self class] setX] $x
        my update
    }
    

    method onHealthChange {} {
        my variable healthScale healthInterface max timeDelayHelper
        my jset max [jdiv [$healthInterface getHealth] $healthScale]
        my jset timeDelayHelper [::NoTimeDelayHelper::staticGet_SINGLETON]
        if {[expr {[expr {$max <= 1}] && [$healthInterface isAlive]}]} {
            my jset max 1
            if {[expr {[jint [expr {$healthScale - [$healthInterface getHealth]}]] > [jdiv [jint [expr {$healthScale * 2}]] 3]}]} {
                my jset timeDelayHelper [my jget slowBeatTimeDelayHelper]
            } elseif {[expr {[jint [expr {$healthScale - [$healthInterface getHealth]}]] > [jdiv $healthScale 3]}]} {
                my jset timeDelayHelper [my jget mediumBeatTimeDelayHelper]
            } else {
                my jset timeDelayHelper [my jget fastBeatTimeDelayHelper]
            }
        }
    }
    

    method paint {graphics} {
        [my jget myFontProcessor] process $graphics
        for {set index 0} {[expr {$index < [my jget max]}]} {jpostincr index 1} {
            if {[[my jget timeDelayHelper] isTime [[my jget gameTickTimeDelayHelper] jget startTime]]} {
                [my jget animationInterface] paintXY $graphics [[my jget xArray] get $index] [my getY]
            }
        }
    }
    

    method paintThreed {graphics} {
    }
}
jregisterclass {org.allbinary.game.ag.layer.hud.basic.health.HealthHudWidget} ::HealthHudWidget {::PaintableInterface ::HealthListenerInterface}

namespace eval ::HealthHudWidget {
}


