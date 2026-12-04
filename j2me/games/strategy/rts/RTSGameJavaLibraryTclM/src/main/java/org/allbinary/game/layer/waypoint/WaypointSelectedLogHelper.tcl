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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::WaypointLogHelper}

if {[info object isa class ::WaypointSelectedLogHelper]} {
    oo::define ::WaypointSelectedLogHelper superclass ::WaypointLogHelper
} else {
oo::class create ::WaypointSelectedLogHelper {
    superclass ::WaypointLogHelper
}
}

oo::define ::WaypointSelectedLogHelper {
    method initFields_WaypointSelectedLogHelper {} {
        my jset logUtil {}
        my jset commonSeps {}
        my jset stringUtil {}
        my jset logUtil [::LogUtil::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        my jset stringUtil [::StringUtil::getInstance]
        return
    }

    constructor {} {
        next
        my initFields_WaypointSelectedLogHelper
    }
    
    

    method onWaypointEvent {associatedAdvancedRTSGameLayer advancedRTSGameLayer} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append " onWaypointEvent: "
        $stringBuffer append [$advancedRTSGameLayer getName]
        if {[expr {[$advancedRTSGameLayer getParentLayer] ne {}}]} {
            $stringBuffer append " With Parent: "
            $stringBuffer append [[$advancedRTSGameLayer getParentLayer] getName]
        }
        [my jget logUtil] putF [$stringBuffer toString] [self] "onWaypointEvent"
    }
    

    method addWaypointFromBuilding {associatedAdvancedRTSGameLayer advancedRTSGameLayer} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append " Adding Waypoint: "
        $stringBuffer append [$advancedRTSGameLayer getName]
        if {[expr {[$advancedRTSGameLayer getParentLayer] ne {}}]} {
            $stringBuffer append " With Parent: "
            $stringBuffer append [[$advancedRTSGameLayer getParentLayer] getName]
        }
        [my jget logUtil] putF [$stringBuffer toString] [self] "selected: onWaypointEvent"
    }
    

    method addWaypointFromBuildingList {associatedAdvancedRTSGameLayer advancedRTSGameLayer list} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append " Waypoints: "
        $stringBuffer append [[my jget stringUtil] toString1 $list]
        [my jget logUtil] putF [$stringBuffer toString] [self] "selected: onWaypointEvent"
    }
    

    method insertWaypoint {associatedAdvancedRTSGameLayer index rtsLayer waypointName} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append $waypointName
        $stringBuffer append " Insert: "
        $stringBuffer append [$rtsLayer getName]
        $stringBuffer append " for Waypoint: "
        [my jget logUtil] putF [$stringBuffer toString] [self] "selected: insertWaypoint"
    }
    

    method insertWaypointList {associatedAdvancedRTSGameLayer index rtsLayer waypointName list} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append $waypointName
        $stringBuffer append " Insert: "
        $stringBuffer append [$rtsLayer getName]
        $stringBuffer append " Waypoints: "
        $stringBuffer append [[my jget stringUtil] toString1 $list]
        [my jget logUtil] putF [$stringBuffer toString] [self] "selected: insertWaypoint"
    }
    

    method setRandomGeographicMapCellHistoryList {associatedAdvancedRTSGameLayer pathsList} {
        set size [$pathsList size]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append [[::CommonLabels::getInstance] jget START]
        $stringBuffer appendint $size
        $stringBuffer append " -> "
        $stringBuffer append [[my jget stringUtil] toString1 $pathsList]
        [my jget logUtil] putF [$stringBuffer toString] [self] "selected: setRandomGeographicMapCellHistory"
    }
    

    method moveAwayFromBuilding {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " Trying to move away from building"] toString] [self] "selected: moveAwayFromBuilding"
    }
    

    method needToMove {associatedAdvancedRTSGameLayer unitWaypointBehavior} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append [$unitWaypointBehavior getMovementLogicAsString]] toString] [self] "needToMove"
    }
    

    method setRandomGeographicMapCellHistory {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " pathsList is null"] toString] [self] "setRandomGeographicMapCellHistory"
    }
    

    method setCurrentPathGeographicMapCellPosition {associatedAdvancedRTSGameLayer existingCurrentPathGeographicMapCellPosition currentPathGeographicMapCellPosition} {
        if {[expr {$existingCurrentPathGeographicMapCellPosition eq {}}]} {
            [my jget logUtil] putF [[[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " currentPathGeographicMapCellPosition: "] append [[my jget stringUtil] toString1 $currentPathGeographicMapCellPosition]] toString] [self] "setCurrentPathGeographicMapCellPosition"
        }
    }
    

    method setNextUnvisitedPathGeographicMapCellPosition {associatedAdvancedRTSGameLayer existingNextUnvisitedPathGeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition} {
        if {[expr {$existingNextUnvisitedPathGeographicMapCellPosition ne $nextUnvisitedPathGeographicMapCellPosition}]} {
            [my jget logUtil] putF [[[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " nextUnvisitedPathGeographicMapCellPosition: "] append [[my jget stringUtil] toString1 $nextUnvisitedPathGeographicMapCellPosition]] toString] [self] "setNextUnvisitedPathGeographicMapCellPosition"
        }
    }
}

namespace eval ::WaypointSelectedLogHelper {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::WaypointSelectedLogHelper new]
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
        return [::WaypointSelectedLogHelper::staticGet_instanceC]
    }
}


