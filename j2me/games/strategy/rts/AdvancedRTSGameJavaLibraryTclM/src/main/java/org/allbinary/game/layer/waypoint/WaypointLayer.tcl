# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.waypoint
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AdvancedRTSGameLayer}

if {[info object isa class ::WaypointLayer]} {
    oo::define ::WaypointLayer superclass ::AdvancedRTSGameLayer
} else {
oo::class create ::WaypointLayer {
    superclass ::AdvancedRTSGameLayer
}
}

oo::define ::WaypointLayer {
    method initDefaults_WaypointLayer {} {
    }
    method initFields_WaypointLayer {} {
        return
    }
    
    constructor {remoteInfo parentLayer groupInterface rootName name animationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y} {
        my initDefaults_WaypointLayer
        next $remoteInfo $parentLayer [::AdvancedRTSProperties::createProperties] $groupInterface $rootName $name [::Health new 1000] [::NullRTSFormInputFactory::getInstance] $animationInterfaceFactoryInterface $animationInterfaceFactoryInterface $animationInterfaceFactoryInterface $animationInterfaceFactoryInterface $animationInterfaceFactoryInterface $proceduralAnimationInterfaceFactoryInterface $rectangle $x $y [::TileLayerPositionIntoViewPosition new]
        my initFields_WaypointLayer
        my setCollidableInferface [::CollidableWaypointBehavior new true]
        [my getWaypointBehavior] setWaypoint [::Waypoint new [self] [::AttackSound::getInstance]]
        my setAnimationInterface [my jget indexedButShouldBeRotationAnimationInterface]
    }
    

    method construct {rtsPlayerLayerInterface} {
        my jset percentCompleteP 100
        my initVisibility $rtsPlayerLayerInterface
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        if {[my isVisible]} {
            my [jsupermethod [self class] paint] $graphics
        }
            return
        }
        return [next {*}$args]
    }
    
    method processTick {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryLayerManager
        try {
            [my jget indexedButShouldBeRotationAnimationInterface] nextFrame
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "processTick" $e
        }
            return
        }
        return [next {*}$args]
    }
    
    method damage {args} {
        if {[llength $args] == 2} {
            lassign $args damage damageType
            return
        }
        return [next {*}$args]
    }
    

    method getDamage {damageType} {
        return 0
    }
    

    method setDestroyed {destroyed} {
        my [jsupermethod [self class] setDestroyed] $destroyed
        if {[my isDestroyed]} {
            [::WaypointCellPositionHistory::getInstance] removeLayer [self]
        }
    }
    

    method getType {} {
        return [::WaypointLayer::getStaticType]
    }
    
    

    method isSelfUpgradeable {} {
        return false
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.WaypointLayer} ::WaypointLayer

namespace eval ::WaypointLayer {
    proc getStaticType {} {
        return 4
    }
}


