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
# package org.allbinary.game.health
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Animation}

if {[info object isa class ::HealthBarAnimation]} {
    oo::define ::HealthBarAnimation superclass ::Animation
} else {
oo::class create ::HealthBarAnimation {
    superclass ::Animation
}
}

oo::define ::HealthBarAnimation {
    method initDefaults_HealthBarAnimation {} {
        my variable basicColorFactory x2 thickness location allbinaryLayer
        set basicColorFactory {}
        set x2 0
        set thickness 0
        set location 0
        set allbinaryLayer {}
    }
    method initFields_HealthBarAnimation {} {
        my jset basicColorFactory [::BasicColorFactory::getInstance]
        
        
        
        
        return
    }
    
    constructor {layerInterface location} {
        my initDefaults_HealthBarAnimation
        next
        my initFields_HealthBarAnimation
        my jset allbinaryLayer $layerInterface
        my jset location $location
        set basicHudFactory [::BasicHudFactory::getInstance]
        if {[expr {[expr {[my jget location] != [$basicHudFactory jget TOPLEFT]}] && [expr {[my jget location] != [$basicHudFactory jget BOTTOMLEFT]}]}]} {
            ::error [jexception Exception "Location Not Valid"]
        }
        if {[expr {[$layerInterface getWidth] > 40}]} {
            my jset thickness 3
        } elseif {[expr {[$layerInterface getWidth] > 20}]} {
            my jset thickness 2
        } else {
            my jset thickness 1
        }
    }
    

    method onHealthChange {newX2} {
        my variable basicColorFactory x2
        my jset x2 $newX2
        set quarter [expr {[[my jget allbinaryLayer] getWidth] >> 2}]
        if {[expr {$x2 > [jint [expr {$quarter * 3}]]}]} {
            my jset basicColor [$basicColorFactory jget GREEN]
            my jset colorP [junbox [my jget basicColor] intValue]
        } elseif {[expr {$x2 > [jint [expr {$quarter * 2}]]}]} {
            my jset basicColor [$basicColorFactory jget YELLOW]
            my jset colorP [junbox [my jget basicColor] intValue]
        } elseif {[expr {$x2 > $quarter}]} {
            my jset basicColor [$basicColorFactory jget ORANGE]
            my jset colorP [junbox [my jget basicColor] intValue]
        } else {
            my jset basicColor [$basicColorFactory jget RED]
            my jset colorP [junbox [my jget basicColor] intValue]
        }
    }
    

    method getY {} {
        my variable location allbinaryLayer
        set basicHudFactory [::BasicHudFactory::getInstance]
        if {[expr {$location == [$basicHudFactory jget TOPLEFT]}]} {
            return [expr {[[$allbinaryLayer getViewPosition] getY] - 4}]
        } elseif {[expr {$location == [$basicHudFactory jget BOTTOMLEFT]}]} {
            return [jint [expr {[[$allbinaryLayer getViewPosition] getY2] + 4}]]
        }
        return [expr {-1}]
    }
}
jregisterclass {org.allbinary.game.health.HealthBarAnimation} ::HealthBarAnimation

namespace eval ::HealthBarAnimation {
}


