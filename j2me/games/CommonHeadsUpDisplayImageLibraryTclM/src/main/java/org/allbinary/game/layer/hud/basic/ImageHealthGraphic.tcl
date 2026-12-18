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
# package org.allbinary.game.layer.hud.basic
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HealthGraphic}

if {[info object isa class ::ImageHealthGraphic]} {
    oo::define ::ImageHealthGraphic superclass ::HealthGraphic
} else {
oo::class create ::ImageHealthGraphic {
    superclass ::HealthGraphic
}
}

oo::define ::ImageHealthGraphic {
    method initDefaults_ImageHealthGraphic {} {
        my variable image
        set image {}
    }
    method initFields_ImageHealthGraphic {} {
        
        return
    }
    
    constructor {animationInterface healthInterface location direction} {
        my initDefaults_ImageHealthGraphic
        next $animationInterface $healthInterface $location $direction
        my jset image [jarray [[my jget healthInterface] getMaxHealth] {} {ClassOrInterfaceType}]
        set imageCacheFactory [::ImageCacheFactory::getInstance]
        for {set numOfHealth 0} {[expr {$numOfHealth <= [my jget max]}]} {jpostincr numOfHealth 1} {
            [my jget image] set $numOfHealth [$imageCacheFactory get [self] [jint [expr {$numOfHealth + [jint [expr {1 * 10}]]}]] 10]
        }
        for {set numOfHealth 0} {[expr {$numOfHealth <= [my jget max]}]} {jpostincr numOfHealth 1} {
            for {set index 0} {[expr {$index < $numOfHealth}]} {jpostincr index 1} {
                [my jget animationInterface] paint [[[my jget image] get $numOfHealth] getGraphics] [jint [expr {$numOfHealth * 10}]] 0
            }
        }
    }
    

    method paint {graphics} {
        $graphics drawImage [[my jget image] get [my jget max]] [my jget x] [my jget y] [::Anchor::staticGet_TOP_LEFT]
    }
}
jregisterclass {org.allbinary.game.layer.hud.basic.ImageHealthGraphic} ::ImageHealthGraphic

namespace eval ::ImageHealthGraphic {
}


