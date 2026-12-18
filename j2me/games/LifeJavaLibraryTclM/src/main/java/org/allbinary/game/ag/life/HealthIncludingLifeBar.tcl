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
# package org.allbinary.game.ag.life
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::HealthIncludingLifeBar]} {
    oo::define ::HealthIncludingLifeBar superclass ::Paintable
} else {
oo::class create ::HealthIncludingLifeBar {
    superclass ::Paintable
}
}

oo::define ::HealthIncludingLifeBar {
    method initDefaults_HealthIncludingLifeBar {} {
        my variable animationInterface life healthInterface allbinaryLayer
        set animationInterface {}
        set life {}
        set healthInterface {}
        set allbinaryLayer {}
    }
    method initFields_HealthIncludingLifeBar {} {
        
        
        
        
        return
    }
    
    
    constructor {layerInterface life healthInterface animationInterface direction} {
        my initDefaults_HealthIncludingLifeBar
        next
        my jset allbinaryLayer $layerInterface
        my jset animationInterface $animationInterface
        my jset life $life
        my jset healthInterface $healthInterface
        [my jget healthInterface] addListener [self]
        my onHealthChange
    }
    
    method onHealthChange {args} {
        if {[llength $args] == 0} {
        my variable life healthInterface
        [my jget animationInterface] onHealthChange [jdiv [jint [expr {[jint [expr {[$healthInterface getHealth] + [jint [expr {[$healthInterface getMaxHealth] * [jint [$life get]]}]]}]] * [[my jget allbinaryLayer] getWidth]}]] [jint [expr {[$healthInterface getMaxHealth] + [jint [expr {[$healthInterface getMaxHealth] * [jint [$life getStartLives]]}]]}]]]
            return
        }
        return [next {*}$args]
    }
    

    method paint {graphics} {
        [my jget animationInterface] paintXY $graphics 0 0
    }
    

    method paintThreed {graphics} {
        [my jget animationInterface] paintThreedXYZ $graphics 0 0 0
    }
}
jregisterclass {org.allbinary.game.ag.life.HealthIncludingLifeBar} ::HealthIncludingLifeBar {::HealthListenerInterface}

namespace eval ::HealthIncludingLifeBar {
    proc createHealthIncludingLifeBar {layerInterface life healthInterface location direction} {
        return [::HealthIncludingLifeBar new $layerInterface $life $healthInterface [::HealthBarTwodAnimation new $layerInterface $location] $direction]
    }
}


