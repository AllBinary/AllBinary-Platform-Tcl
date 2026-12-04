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
    method initFields_WaypointLayer {} {
        return
    }
    

    constructor {remoteInfo parentLayer groupInterface rootName name animationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y} {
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
    

    method paint {graphics} {
        if {[my isVisible]} {
            next $graphics
        }
    }
    

    method processTick {allBinaryLayerManager} {
        try {
            [my jget indexedButShouldBeRotationAnimationInterface] nextFrame
        } on error {e} {
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "processTick" $e
        }
    }
    

    method damage {damage damageType} {
    }
    

    method getDamage {damageType} {
        return 0
    }
    

    method setDestroyed {destroyed} {
        next $destroyed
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

namespace eval ::WaypointLayer {
    proc getStaticType {} {
        return 4
    }
}


