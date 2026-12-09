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
        my jset commonSeps {}
        my jset unitWaypointStrings {}
        my jset longWeaponRange 0
        my jset sensorAction {}
        my jset completeTimeDelayHelper {}
        my jset currentGeographicMapCellHistoryP {}
        my jset lastPathGeographicMapCellPosition {}
        my jset currentPathGeographicMapCellPosition {}
        my jset FAKE_WAYPOINT_LAYER {}
        my jset targetList {}
        my jset possibleTargetList {}
        my jset associatedAdvancedRTSGameLayer {}
        my jset moving false
        my jset movingFromStopped false
        my jset waypointPathsListP {}
        my jset currentTargetDistance 0
        my jset currentTargetLayerInterfaceP {}
        my jset trackingWaypoint false
        my jset repeatedToLong {}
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
        set advancedRTSGameLayer [$event getRtsLayer]
        [[my jget associatedAdvancedRTSGameLayer] jget waypointLogHelperP] onWaypointEvent [my jget associatedAdvancedRTSGameLayer] $advancedRTSGameLayer
        if {[[my jget associatedAdvancedRTSGameLayer] isSelected]} {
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
        if {[expr {[expr {$advancedRTSGameLayer eq [[::PrimaryWaypointHelper::getInstance] getWaypointLayer]}] || [expr {[$advancedRTSGameLayer getParentLayer] == [[my jget associatedAdvancedRTSGameLayer] getParentLayer]}]}]} {
            if {[expr {![[my jget targetList] contains $advancedRTSGameLayer]}]} {
                [[my jget associatedAdvancedRTSGameLayer] jget waypointLogHelperP] addWaypointFromBuilding [my jget associatedAdvancedRTSGameLayer] $advancedRTSGameLayer
                if {[$advancedRTSGameLayer isDestroyed]} {
                    ::error [jexception Exception [string cat "Trying to add a dead: " [jstr $advancedRTSGameLayer]]]
                }
                [my jget targetList] add $advancedRTSGameLayer
                [[my jget associatedAdvancedRTSGameLayer] jget waypointLogHelperP] addWaypointFromBuildingList [my jget associatedAdvancedRTSGameLayer] $advancedRTSGameLayer [my jget targetList]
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
        if {[my canInsertWaypoint $index $rtsLayer]} {
            [[my jget associatedAdvancedRTSGameLayer] jget waypointLogHelperP] insertWaypoint [my jget associatedAdvancedRTSGameLayer] $index $rtsLayer [my getName]
            if {[$rtsLayer isDestroyed]} {
                ::error [jexception Exception [string cat "Trying to add a dead: " [jstr $rtsLayer]]]
            }
            [my jget targetList] addAt $index $rtsLayer
            [[my jget associatedAdvancedRTSGameLayer] jget waypointLogHelperP] insertWaypointList [my jget associatedAdvancedRTSGameLayer] $index $rtsLayer [my getName] [my jget targetList]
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
        set size [$pathsList size]
        [[my jget associatedAdvancedRTSGameLayer] jget waypointLogHelperP] setRandomGeographicMapCellHistoryList [my jget associatedAdvancedRTSGameLayer] $pathsList
        if {[expr {$size > 0}]} {
            set geographicMapCellPositionBasicArrayList [[::BasicArrayListUtil::getInstance] getRandom $pathsList]
            my setGeographicMapCellHistoryPath $geographicMapCellPositionBasicArrayList
        }
    }
    

    method setGeographicMapCellHistoryPath {geographicMapCellPositionBasicArrayList} {
        my jset lastPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        if {[[my jget associatedAdvancedRTSGameLayer] jget showMoreCaptionStates]} {
            [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [[my jget unitWaypointStrings] jget PATHING] [[::BasicColorFactory::getInstance] jget GREEN]
        }
        [my jget currentGeographicMapCellHistoryP] init
        [my jget associatedAdvancedRTSGameLayer] init [my jget currentGeographicMapCellHistoryP] $geographicMapCellPositionBasicArrayList
        my setTrackingWaypoint true
        [my getCompleteTimeDelayHelper] setStartTimeTNT
    }
    

    method canInsertWaypoint {index rtsLayer} {
        if {[expr {[[my jget targetList] size] > 4}]} {
        } elseif {[[my jget targetList] contains $rtsLayer]} {
        } else {
            return true
        }
        return false
    }
    

    method addBuildingChase {allbinaryLayer cellPosition} {
    }
    

    method moveAwayFromBuilding {buildingLayer} {
        set geographicMapCellPosition [[my jget associatedAdvancedRTSGameLayer] getCurrentGeographicMapCellPosition]
        set list [[$buildingLayer jget geographicMapCellPositionAreaBase] getOccupyingGeographicMapCellPositionList]
        if {[$list contains $geographicMapCellPosition]} {
            if {[my insertWaypoint 0 [my jget FAKE_WAYPOINT_LAYER]]} {
                [[my jget associatedAdvancedRTSGameLayer] jget waypointLogHelperP] moveAwayFromBuilding [my jget associatedAdvancedRTSGameLayer]
                my setCurrentTargetLayerInterface [my jget FAKE_WAYPOINT_LAYER]
                set pathsList [$buildingLayer getMoveOutOfBuildAreaPath $geographicMapCellPosition]
                [my jget associatedAdvancedRTSGameLayer] setClosestGeographicMapCellHistory $pathsList
            }
        }
    }
    
    method needToMove {args} {
        if {[llength $args] == 0} {
        [[my jget associatedAdvancedRTSGameLayer] jget waypointLogHelperP] needToMove [my jget associatedAdvancedRTSGameLayer] [self]
        if {[expr {[expr {[my isTrackingWaypoint] || [expr {[my jget sensorAction] eq [[::SensorActionFactory::getInstance] jget EVADE]}]}] || [expr {[expr {[my jget currentTargetLayerInterfaceP] ne [::CollidableDestroyableDamageableLayer::getNullInstance]}] && [expr {[my getCurrentTargetDistance] >= [jint [expr {[my jget longWeaponRange] + [[my jget currentTargetLayerInterfaceP] getHalfHeight]}]]}]}]}]} {
            [my jget repeatedToLong] setStartTimeTNT
            return true
        }
        if {[[my jget repeatedToLong] isTimeTNT]} {
            set message [string cat "Repeating too long: " [jstr [my getMovementLogicAsString]]]
            ::ForcedLogUtil::log $message [my jget associatedAdvancedRTSGameLayer]
        }
        return false
            return
        }
        return [next {*}$args]
    }
    

    method getMovementLogicAsString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "isTrackingWaypoint: "
        $stringBuffer appendboolean [my isTrackingWaypoint]
        $stringBuffer append " sensorAction: "
        $stringBuffer append [[my jget sensorAction] jget name]
        $stringBuffer append " getCurrentTargetLayerInterface: "
        $stringBuffer append [[::StringUtil::getInstance] toString1 [my jget currentTargetLayerInterfaceP]]
        if {[expr {[my jget currentTargetLayerInterfaceP] ne [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
            $stringBuffer append " Target Range: "
            $stringBuffer appendint [my getCurrentTargetDistance]
            $stringBuffer append " >= "
            $stringBuffer appendint [jint [expr {[my jget longWeaponRange] + [[my jget currentTargetLayerInterfaceP] getHalfHeight]}]]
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


