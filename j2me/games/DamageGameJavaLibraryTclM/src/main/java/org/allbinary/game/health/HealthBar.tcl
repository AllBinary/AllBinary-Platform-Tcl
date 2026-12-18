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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::HealthBar]} {
    oo::define ::HealthBar superclass ::Paintable
} else {
oo::class create ::HealthBar {
    superclass ::Paintable
}
}

oo::define ::HealthBar {
    method initDefaults_HealthBar {} {
        my variable animationInterface healthInterface allbinaryLayer
        set animationInterface {}
        set healthInterface {}
        set allbinaryLayer {}
    }
    method initFields_HealthBar {} {
        
        
        
        return
    }
    
    constructor {layerInterface healthInterface animationInterface direction} {
        my initDefaults_HealthBar
        next
        my jset allbinaryLayer $layerInterface
        my jset animationInterface $animationInterface
        my jset healthInterface $healthInterface
        [my jget healthInterface] addListener [self]
        my onHealthChange
    }
    
    method onHealthChange {args} {
        if {[llength $args] == 0} {
        my variable healthInterface
        [my jget animationInterface] onHealthChange [jdiv [jint [expr {[$healthInterface getHealth] * [[my jget allbinaryLayer] getWidth]}]] [$healthInterface getMaxHealth]]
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
jregisterclass {org.allbinary.game.health.HealthBar} ::HealthBar {::HealthListenerInterface}

namespace eval ::HealthBar {
}


