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
# package org.allbinary.game.layer.unit
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::WaypointBehaviorBase}

if {[info object isa class ::UnitWaypointBehavior]} {
    oo::define ::UnitWaypointBehavior superclass ::WaypointBehaviorBase
} else {
oo::class create ::UnitWaypointBehavior {
    superclass ::WaypointBehaviorBase
}
}

oo::define ::UnitWaypointBehavior {
    method initDefaults_UnitWaypointBehavior {} {
        my variable commonSeps unitWaypointStrings longWeaponRange sensorAction completeTimeDelayHelper currentGeographicMapCellHistoryP lastPathGeographicMapCellPosition currentPathGeographicMapCellPosition FAKE_WAYPOINT_LAYER targetList possibleTargetList associatedAdvancedRTSGameLayer moving movingFromStopped waypointPathsListP currentTargetDistance currentTargetLayerInterfaceP trackingWaypoint repeatedToLong
        set commonSeps {}
        set unitWaypointStrings {}
        set longWeaponRange 0
        set sensorAction {}
        set completeTimeDelayHelper {}
        set currentGeographicMapCellHistoryP {}
        set lastPathGeographicMapCellPosition {}
        set currentPathGeographicMapCellPosition {}
        set FAKE_WAYPOINT_LAYER {}
        set targetList {}
        set possibleTargetList {}
        set associatedAdvancedRTSGameLayer {}
        set moving false
        set movingFromStopped false
        set waypointPathsListP {}
        set currentTargetDistance 0
        set currentTargetLayerInterfaceP {}
        set trackingWaypoint false
        set repeatedToLong {}
    }
    method initFields_UnitWaypointBehavior {} {
        my jset commonSeps [::CommonSeps::getInstance]
        my jset unitWaypointStrings [::UnitWaypointStrings::getInstance]
        my jset longWeaponRange 0
        my jset sensorAction [[::SensorActionFactory::getInstance] jget ATTACK]
        
        
        my jset lastPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my jset currentPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        
        
        
        
        my jset moving false
        my jset movingFromStopped false
        my jset waypointPathsListP [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        my jset currentTargetDistance [::Integer::staticGet_MAX_VALUE]
        my jset currentTargetLayerInterfaceP [::CollidableDestroyableDamageableLayer::getNullInstance]
        
        my jset repeatedToLong [::TimeDelayHelper new 22000]
        return
    }
    
    constructor {associatedAdvancedRTSGameLayer fakeWaypoint} {
        my initDefaults_UnitWaypointBehavior
        next
        my initFields_UnitWaypointBehavior
        my jset associatedAdvancedRTSGameLayer $associatedAdvancedRTSGameLayer
        my jset completeTimeDelayHelper [::TimeDelayHelper new 30000]
        my jset targetList [::BasicArrayListD new]
        my jset possibleTargetList [::BasicArrayListD new]
        my setWaypointPathsList [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        my jset currentGeographicMapCellHistoryP [::GeographicMapCellHistory new]
        my jset FAKE_WAYPOINT_LAYER $fakeWaypoint
    }
    
    method initRange {args} {
        if {[llength $args] == 1} {
            lassign $args weaponRange
        my jset longWeaponRange [jdiv $weaponRange 2]
            return
        }
        return [next {*}$args]
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    
    method onWaypointEvent {args} {
        if {[llength $args] == 1} {
            lassign $args event
        my variable associatedAdvancedRTSGameLayer
        set advancedRTSGameLayer [$event getRtsLayer]
        [$associatedAdvancedRTSGameLayer jget waypointLogHelperP] onWaypointEvent $associatedAdvancedRTSGameLayer $advancedRTSGameLayer
        if {[$associatedAdvancedRTSGameLayer isSelected]} {
            my addWaypointFromUser $advancedRTSGameLayer
        } elseif {[$advancedRTSGameLayer shouldAddWaypointFromBuilding]} {
            my addWaypointFromBuilding $advancedRTSGameLayer
        }
            return
        }
        return [next {*}$args]
    }
    
    method addWaypointFromUser {args} {
        if {[llength $args] == 1} {
            lassign $args advancedRTSGameLayer
            return
        }
        return [next {*}$args]
    }
    
    method addWaypointFromBuilding {args} {
        if {[llength $args] == 1} {
            lassign $args advancedRTSGameLayer
        my variable targetList associatedAdvancedRTSGameLayer
        if {[expr {[expr {$advancedRTSGameLayer eq [[::PrimaryWaypointHelper::getInstance] getWaypointLayer]}] || [expr {[$advancedRTSGameLayer getParentLayer] == [$associatedAdvancedRTSGameLayer getParentLayer]}]}]} {
            if {[expr {![$targetList contains $advancedRTSGameLayer]}]} {
                [$associatedAdvancedRTSGameLayer jget waypointLogHelperP] addWaypointFromBuilding $associatedAdvancedRTSGameLayer $advancedRTSGameLayer
                if {[$advancedRTSGameLayer isDestroyed]} {
                    ::error [jexception Exception [string cat "Trying to add a dead: " [jstr $advancedRTSGameLayer]]]
                }
                $targetList add $advancedRTSGameLayer
                [$associatedAdvancedRTSGameLayer jget waypointLogHelperP] addWaypointFromBuildingList $associatedAdvancedRTSGameLayer $advancedRTSGameLayer $targetList
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method isWaypointListEmptyOrOnlyTargets {} {
        return false
    }
    
    method insertWaypoint {args} {
        if {[llength $args] == 2} {
            lassign $args index rtsLayer
        my variable targetList associatedAdvancedRTSGameLayer
        if {[my canInsertWaypoint $index $rtsLayer]} {
            [$associatedAdvancedRTSGameLayer jget waypointLogHelperP] insertWaypoint $associatedAdvancedRTSGameLayer $index $rtsLayer [my getName]
            if {[$rtsLayer isDestroyed]} {
                ::error [jexception Exception [string cat "Trying to add a dead: " [jstr $rtsLayer]]]
            }
            $targetList addAt $index $rtsLayer
            [$associatedAdvancedRTSGameLayer jget waypointLogHelperP] insertWaypointList $associatedAdvancedRTSGameLayer $index $rtsLayer [my getName] $targetList
            return true
        }
        return false
            return
        }
        return [next {*}$args]
    }
    
    method move {args} {
        if {[llength $args] == 0} {
        if {[my isMoving]} {
            my setMovingFromStopped false
        } else {
            my setMovingFromStopped true
        }
        my setMoving false
            return
        }
        return [next {*}$args]
    }
    

    method setRandomGeographicMapCellHistory {pathsList} {
        my variable associatedAdvancedRTSGameLayer
        set size [$pathsList size]
        [$associatedAdvancedRTSGameLayer jget waypointLogHelperP] setRandomGeographicMapCellHistoryList $associatedAdvancedRTSGameLayer $pathsList
        if {[expr {$size > 0}]} {
            set geographicMapCellPositionBasicArrayList [[::BasicArrayListUtil::getInstance] getRandom $pathsList]
            my setGeographicMapCellHistoryPath $geographicMapCellPositionBasicArrayList
        }
    }
    

    method setGeographicMapCellHistoryPath {geographicMapCellPositionBasicArrayList} {
        my variable currentGeographicMapCellHistoryP associatedAdvancedRTSGameLayer
        my jset lastPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        if {[$associatedAdvancedRTSGameLayer jget showMoreCaptionStates]} {
            [$associatedAdvancedRTSGameLayer getCaptionAnimationHelper] update [[my jget unitWaypointStrings] jget PATHING] [[::BasicColorFactory::getInstance] jget GREEN]
        }
        $currentGeographicMapCellHistoryP init
        $associatedAdvancedRTSGameLayer init $currentGeographicMapCellHistoryP $geographicMapCellPositionBasicArrayList
        my setTrackingWaypoint true
        [my getCompleteTimeDelayHelper] setStartTimeTNT
    }
    

    method canInsertWaypoint {index rtsLayer} {
        my variable targetList
        if {[expr {[$targetList size] > 4}]} {
        } elseif {[$targetList contains $rtsLayer]} {
        } else {
            return true
        }
        return false
    }
    

    method addBuildingChase {allbinaryLayer cellPosition} {
    }
    

    method moveAwayFromBuilding {buildingLayer} {
        my variable FAKE_WAYPOINT_LAYER associatedAdvancedRTSGameLayer
        set geographicMapCellPosition [$associatedAdvancedRTSGameLayer getCurrentGeographicMapCellPosition]
        set list [[$buildingLayer jget geographicMapCellPositionAreaBase] getOccupyingGeographicMapCellPositionList]
        if {[$list contains $geographicMapCellPosition]} {
            if {[my insertWaypoint 0 $FAKE_WAYPOINT_LAYER]} {
                [$associatedAdvancedRTSGameLayer jget waypointLogHelperP] moveAwayFromBuilding $associatedAdvancedRTSGameLayer
                my setCurrentTargetLayerInterface $FAKE_WAYPOINT_LAYER
                set pathsList [$buildingLayer getMoveOutOfBuildAreaPath $geographicMapCellPosition]
                $associatedAdvancedRTSGameLayer setClosestGeographicMapCellHistory $pathsList
            }
        }
    }
    
    method needToMove {args} {
        if {[llength $args] == 0} {
        my variable associatedAdvancedRTSGameLayer currentTargetLayerInterfaceP repeatedToLong
        [$associatedAdvancedRTSGameLayer jget waypointLogHelperP] needToMove $associatedAdvancedRTSGameLayer [self]
        if {[expr {[expr {[my isTrackingWaypoint] || [expr {[my jget sensorAction] eq [[::SensorActionFactory::getInstance] jget EVADE]}]}] || [expr {[expr {$currentTargetLayerInterfaceP ne [::CollidableDestroyableDamageableLayer::getNullInstance]}] && [expr {[my getCurrentTargetDistance] >= [jint [expr {[my jget longWeaponRange] + [$currentTargetLayerInterfaceP getHalfHeight]}]]}]}]}]} {
            $repeatedToLong setStartTimeTNT
            return true
        }
        if {[$repeatedToLong isTimeTNT]} {
            set message [string cat "Repeating too long: " [jstr [my getMovementLogicAsString]]]
            ::ForcedLogUtil::log $message $associatedAdvancedRTSGameLayer
        }
        return false
            return
        }
        return [next {*}$args]
    }
    

    method getMovementLogicAsString {} {
        my variable currentTargetLayerInterfaceP
        set stringBuffer [::StringMaker new]
        $stringBuffer append "isTrackingWaypoint: "
        $stringBuffer appendboolean [my isTrackingWaypoint]
        $stringBuffer append " sensorAction: "
        $stringBuffer append [[my jget sensorAction] jget name]
        $stringBuffer append " getCurrentTargetLayerInterface: "
        $stringBuffer append [[::StringUtil::getInstance] toString1 $currentTargetLayerInterfaceP]
        if {[expr {$currentTargetLayerInterfaceP ne [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
            $stringBuffer append " Target Range: "
            $stringBuffer appendint [my getCurrentTargetDistance]
            $stringBuffer append " >= "
            $stringBuffer appendint [jint [expr {[my jget longWeaponRange] + [$currentTargetLayerInterfaceP getHalfHeight]}]]
        }
        return [jstr $stringBuffer]
    }
    

    method isMovingFromStopped {} {
        return [my jget movingFromStopped]
    }
    

    method setMovingFromStopped {movingFromStopped} {
        my jset movingFromStopped $movingFromStopped
    }
    

    method setWaypointPathsList {waypointPathsList} {
        my jset waypointPathsListP $waypointPathsList
    }
    

    method getWaypointPathsList {} {
        return [my jget waypointPathsListP]
    }
    

    method isMoving {} {
        return [my jget moving]
    }
    

    method setMoving {moving} {
        my jset moving $moving
    }
    

    method isTrackingWaypoint {} {
        return [my jget trackingWaypoint]
    }
    

    method getPossibleTargetList {} {
        return [my jget possibleTargetList]
    }
    

    method setLastPathGeographicMapCellPosition {lastPathGeographicMapCellPosition} {
        my jset lastPathGeographicMapCellPosition $lastPathGeographicMapCellPosition
    }
    

    method getLastPathGeographicMapCellPosition {} {
        return [my jget lastPathGeographicMapCellPosition]
    }
    
    method setCurrentPathGeographicMapCellPosition {args} {
        if {[llength $args] == 1} {
            lassign $args currentPathGeographicMapCellPosition
        my jset currentPathGeographicMapCellPosition $currentPathGeographicMapCellPosition
            return
        }
        return [next {*}$args]
    }
    

    method getCurrentPathGeographicMapCellPosition {} {
        return [my jget currentPathGeographicMapCellPosition]
    }
    

    method setSensorAction {sensorAction} {
        my jset sensorAction $sensorAction
    }
    

    method getSensorAction {} {
        return [my jget sensorAction]
    }
    

    method setCurrentTargetLayerInterface {currentTargetLayerInterface} {
        my jset currentTargetLayerInterfaceP $currentTargetLayerInterface
    }
    

    method getCurrentTargetLayerInterface {} {
        return [my jget currentTargetLayerInterfaceP]
    }
    

    method setCurrentTargetDistance {currentTargetDistance} {
        my jset currentTargetDistance $currentTargetDistance
    }
    

    method getCurrentTargetDistance {} {
        return [my jget currentTargetDistance]
    }
    

    method getCompleteTimeDelayHelper {} {
        return [my jget completeTimeDelayHelper]
    }
    

    method getCurrentGeographicMapCellHistory {} {
        return [my jget currentGeographicMapCellHistoryP]
    }
    

    method setTrackingWaypoint {trackingWaypoint} {
        my jset trackingWaypoint $trackingWaypoint
    }
}
jregisterclass {org.allbinary.game.layer.unit.UnitWaypointBehavior} ::UnitWaypointBehavior {::WaypointEventListenerInterface}

namespace eval ::UnitWaypointBehavior {
}


