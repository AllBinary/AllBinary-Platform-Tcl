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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HealthBarAnimation}

if {[info object isa class ::HealthBarTwodAnimation]} {
    oo::define ::HealthBarTwodAnimation superclass ::HealthBarAnimation
} else {
oo::class create ::HealthBarTwodAnimation {
    superclass ::HealthBarAnimation
}
}

oo::define ::HealthBarTwodAnimation {
    method initDefaults_HealthBarTwodAnimation {} {
    }
    method initFields_HealthBarTwodAnimation {} {
        return
    }
    
    constructor {layerInterface location} {
        my initDefaults_HealthBarTwodAnimation
        next $layerInterface $location
        my initFields_HealthBarTwodAnimation
    }
    

    method paintXY {graphics x y} {
        set ax [[[my jget allbinaryLayer] getViewPosition] getX]
        [my jget basicSetColorUtil] setBasicColorP3 $graphics [my jget basicColor] [my jget colorP]
        $graphics fillRect $ax [jint [expr {[my getY] - 1}]] [my jget x2] [my jget thickness]
    }
}
jregisterclass {org.allbinary.game.health.HealthBarTwodAnimation} ::HealthBarTwodAnimation

namespace eval ::HealthBarTwodAnimation {
}


