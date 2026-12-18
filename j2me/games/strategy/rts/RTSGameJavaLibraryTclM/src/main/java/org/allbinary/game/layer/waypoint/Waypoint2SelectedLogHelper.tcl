# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Waypoint2LogHelper}

if {[info object isa class ::Waypoint2SelectedLogHelper]} {
    oo::define ::Waypoint2SelectedLogHelper superclass ::Waypoint2LogHelper
} else {
oo::class create ::Waypoint2SelectedLogHelper {
    superclass ::Waypoint2LogHelper
}
}

oo::define ::Waypoint2SelectedLogHelper {
    method initDefaults_Waypoint2SelectedLogHelper {} {
        my variable logUtil commonSeps positionStrings stringUtil ENEMY_POSSIBLE_TARGET CLOSE_RANGE SENSOR_RANGE ONLY_TARGETS SHORTER_THAN_CURRENT_TARGET_DISTANCE CURRENT_TARGET_DESTROYED CURRENT_TARGET_NOT_AVAILABLE PROCESS_POSSIBLE_TARGET
        set logUtil {}
        set commonSeps {}
        set positionStrings {}
        set stringUtil {}
        set ENEMY_POSSIBLE_TARGET {}
        set CLOSE_RANGE {}
        set SENSOR_RANGE {}
        set ONLY_TARGETS {}
        set SHORTER_THAN_CURRENT_TARGET_DISTANCE {}
        set CURRENT_TARGET_DESTROYED {}
        set CURRENT_TARGET_NOT_AVAILABLE {}
        set PROCESS_POSSIBLE_TARGET {}
    }
    method initFields_Waypoint2SelectedLogHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        my jset positionStrings [::PositionStrings::getInstance]
        my jset stringUtil [::StringUtil::getInstance]
        my jset ENEMY_POSSIBLE_TARGET " Enemy Possible Target: "
        my jset CLOSE_RANGE "closeRange: "
        my jset SENSOR_RANGE " sensorRange: "
        my jset ONLY_TARGETS " Only Targets: "
        my jset SHORTER_THAN_CURRENT_TARGET_DISTANCE " isShorterThanCurrentTargetDistance: "
        my jset CURRENT_TARGET_DESTROYED " isCurrentTargetDestroyed: "
        my jset CURRENT_TARGET_NOT_AVAILABLE " isCurrentTargetNotAvailable: "
        my jset PROCESS_POSSIBLE_TARGET "selected: processPossibleTarget1"
        return
    }

    constructor {} {
        my initDefaults_Waypoint2SelectedLogHelper
        next
        my initFields_Waypoint2SelectedLogHelper
    }
    
    

    method initRange {associatedAdvancedRTSGameLayer closeRange sensorRange} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append [my jget CLOSE_RANGE]
        $stringBuffer appendint $closeRange
        $stringBuffer append [my jget SENSOR_RANGE]
        $stringBuffer appendint $sensorRange
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selected: initRange"
    }
    

    method processPossibleTarget {associatedAdvancedRTSGameLayer waypointBehaviorBase layerInterface anotherTargetDistance isShorterThanCurrentTargetDistance isCurrentTargetDestroyed} {
        if {[expr {[$waypointBehaviorBase isWaypointListEmptyOrOnlyTargets] && [$waypointBehaviorBase isInSensorRange $layerInterface $anotherTargetDistance]}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
            $stringBuffer append [my jget ONLY_TARGETS]
            $stringBuffer appendboolean [$waypointBehaviorBase isWaypointListEmptyOrOnlyTargets]
            $stringBuffer append [my jget SHORTER_THAN_CURRENT_TARGET_DISTANCE]
            $stringBuffer appendboolean $isShorterThanCurrentTargetDistance
            $stringBuffer append [my jget CURRENT_TARGET_DESTROYED]
            $stringBuffer appendboolean $isCurrentTargetDestroyed
            $stringBuffer append [my jget CURRENT_TARGET_NOT_AVAILABLE]
            $stringBuffer appendboolean [expr {[$waypointBehaviorBase getCurrentTargetLayerInterface] eq {}}]
            [my jget logUtil] putF [jstr $stringBuffer] [self] [my jget PROCESS_POSSIBLE_TARGET]
        }
    }
    

    method processSetTarget {associatedAdvancedRTSGameLayer waypointBehaviorBase layerInterface anotherTargetDistance} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append [$waypointBehaviorBase getCurrentTargetingStateString]
        $stringBuffer append [my jget ENEMY_POSSIBLE_TARGET]
        $stringBuffer append [$layerInterface getName]
        $stringBuffer append " anotherTargetDistance: "
        $stringBuffer appendint $anotherTargetDistance
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selected: processPossibleTarget2"
    }
    

    method processPossibleTargetCloser {associatedAdvancedRTSGameLayer waypointBehaviorBase layerInterface anotherTargetDistance} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append [$waypointBehaviorBase getCurrentTargetingStateString]
        $stringBuffer append [my jget ENEMY_POSSIBLE_TARGET]
        $stringBuffer append [$layerInterface getName]
        $stringBuffer append " anotherTargetDistance: "
        $stringBuffer appendint $anotherTargetDistance
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selected: processPossibleTarget3"
    }
    
    method setTarget {args} {
        if {[llength $args] == 4} {
            lassign $args associatedAdvancedRTSGameLayer waypointBehaviorBase layerInterface anotherTargetDistance
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append [$waypointBehaviorBase getName]
        $stringBuffer append " targeting: "
        $stringBuffer append [$layerInterface getName]
        $stringBuffer append " at: "
        $stringBuffer appendint $anotherTargetDistance
        $stringBuffer append " instead of: "
        $stringBuffer append [$waypointBehaviorBase getCurrentTargetingStateString]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selected: setTarget"
            return
        }
        return [next {*}$args]
    }
    

    method setTargetPath {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF "Target Destroyed" [self] "selected: setTargetPath"
    }
    

    method setTargetPathIgnoreNewPath {associatedAdvancedRTSGameLayer waypointBehaviorBase} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append " Set Path To Target: "
        $stringBuffer append [[$waypointBehaviorBase getCurrentTargetLayerInterface] getName]
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append [[my jget stringUtil] toString1 [$waypointBehaviorBase getCurrentTargetLayerInterface]]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selected: setTargetPath"
    }
    

    method processWaypoint {associatedAdvancedRTSGameLayer waypointBehaviorBase targetLayer size} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append " Size: "
        $stringBuffer appendint $size
        $stringBuffer append " Waypoint: "
        $stringBuffer append [$targetLayer getName]
        $stringBuffer append " Target: "
        $stringBuffer append [[my jget stringUtil] toString1 [$waypointBehaviorBase getCurrentTargetLayerInterface]]
        $stringBuffer append " isTrackingWaypoint: "
        $stringBuffer appendboolean [$waypointBehaviorBase isTrackingWaypoint]
        $stringBuffer append " WaypointOverridesAttacking: "
        $stringBuffer appendboolean [$waypointBehaviorBase isWaypointOverridesAttacking]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selected: processWaypoint"
    }
    

    method processWaypointTracked {associatedAdvancedRTSGameLayer waypointBehaviorBase} {
        my variable stringUtil
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append " currentPathGeographicMapCellPosition: "
        $stringBuffer append [$stringUtil toString1 [$waypointBehaviorBase getCurrentPathGeographicMapCellPosition]]
        $stringBuffer append " nextUnvisitedPathGeographicMapCellPosition: "
        $stringBuffer append [$stringUtil toString1 [$waypointBehaviorBase getNextUnvisitedPathGeographicMapCellPosition]]
        $stringBuffer append " Tracked: "
        $stringBuffer append [$stringUtil toString1 [[$waypointBehaviorBase getCurrentGeographicMapCellHistory] getTracked]]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selected: processWaypoint"
    }
    

    method processWaypointTrackedVisit {associatedAdvancedRTSGameLayer geographicMapCellPosition} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append " Visited: "
        $stringBuffer append [[my jget stringUtil] toString1 $geographicMapCellPosition]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selected: processWaypoint"
    }
    

    method processWaypointTrackedWithoutProgress {associatedAdvancedRTSGameLayer reason} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append $reason]] [self] "turnTo"
    }
    

    method wander {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [$associatedAdvancedRTSGameLayer getName] [self] "wander"
    }
    

    method targetDestroyed {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " Target Destroyed"]] [self] "selected: processTargeting"
    }
    

    method processTargeting {associatedAdvancedRTSGameLayer dx dy} {
        my variable commonSeps positionStrings
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append [$positionStrings jget DX_LABEL]
        $stringBuffer appendint $dx
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append [$positionStrings jget DY_LABEL]
        $stringBuffer appendint $dy
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selected: processTargeting"
    }
    

    method processTargetingNonWayPoint {associatedAdvancedRTSGameLayer dx dy} {
        my variable positionStrings
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append " Targeting Non Waypoint "
        $stringBuffer append [$positionStrings jget DX_LABEL]
        $stringBuffer appendint $dx
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append [$positionStrings jget DY_LABEL]
        $stringBuffer appendint $dy
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selected: processTargeting"
    }
    

    method removeWaypoint {associatedAdvancedRTSGameLayer unitWaypointBehavior2 waypointLayer reason} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append [$unitWaypointBehavior2 getName]
        $stringBuffer append " remove: "
        $stringBuffer append [$waypointLayer getName]
        $stringBuffer append " because: "
        $stringBuffer append $reason
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selected: removeWaypoint"
    }
    

    method removeWaypointList {associatedAdvancedRTSGameLayer unitWaypointBehavior2 list} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append [$unitWaypointBehavior2 getName]
        $stringBuffer append " Waypoints: "
        $stringBuffer append [[my jget stringUtil] toString1 $list]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selected: removeWaypoint"
    }
    

    method removeWaypointClear {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " Clearing removed waypoint"]] [self] "selected: removeWaypoint"
    }
    
    method clearTarget {args} {
        if {[llength $args] == 1} {
            lassign $args associatedAdvancedRTSGameLayer
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " Cleared Target"]] [self] "selected: clearTarget"
            return
        }
        return [next {*}$args]
    }
    

    method addWaypointFromUser {associatedAdvancedRTSGameLayer advancedRTSGameLayer} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append " Adding Waypoint to Selected: "
        $stringBuffer append [$advancedRTSGameLayer getName]
        if {[expr {[$advancedRTSGameLayer getParentLayer] ne {}}]} {
            $stringBuffer append " With Parent: "
            $stringBuffer append [[$advancedRTSGameLayer getParentLayer] getName]
        }
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selected: onWaypointEvent"
    }
    

    method targetMovedSoRetarget {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " - target moved so retargeting"]] [self] "turnTo"
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper} ::Waypoint2SelectedLogHelper

namespace eval ::Waypoint2SelectedLogHelper {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::Waypoint2SelectedLogHelper new]
        }
        return $instanceCValue
    }
    proc staticSet_instanceC {value} {
        variable instanceCValue
        variable instanceCSet
        set instanceCSet 1
        set instanceCValue $value
    }
    proc getInstance {} {
        return [::Waypoint2SelectedLogHelper::staticGet_instanceC]
    }
}


