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

if {[info object isa class ::WaypointCellPositionHistory]} {
    oo::define ::WaypointCellPositionHistory superclass ::JObject
} else {
oo::class create ::WaypointCellPositionHistory {
    superclass ::JObject
}
}

oo::define ::WaypointCellPositionHistory {
    method initDefaults_WaypointCellPositionHistory {} {
        my variable positionList layerList
        set positionList {}
        set layerList {}
    }
    method initFields_WaypointCellPositionHistory {} {
        my jset positionList [::BasicArrayListD new]
        my jset layerList [::BasicArrayListD new]
        return
    }

    constructor {} {
        my initDefaults_WaypointCellPositionHistory
        next
        my initFields_WaypointCellPositionHistory
    }
    
    

    method add {cellPosition layerInterface} {
        [my jget positionList] add $cellPosition
        [my jget layerList] add $layerInterface
    }
    

    method addList {list layerInterface} {
        for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            my add [$list get $index] $layerInterface
        }
    }
    

    method remove {cellPosition} {
        my variable positionList
        set index [$positionList indexOf $cellPosition]
        if {[expr {$index >= 0}]} {
            $positionList removeAt $index
            [my jget layerList] removeAt $index
        }
    }
    

    method removeLayer {layerInterface} {
        my variable layerList
        set index 0
        while {[expr {$index != [expr {-1}]}]} {
            set index [$layerList indexOf $layerInterface]
            if {[expr {$index >= 0}]} {
                [my jget positionList] removeAt $index
                $layerList removeAt $index
            }
        }
    }
    

    method clear {} {
        [my jget positionList] clear
        [my jget layerList] clear
    }
    

    method isCellPositionWithDrop {cellPosition} {
        return [[my jget positionList] contains $cellPosition]
    }
    

    method anyCellPositionWithDrop {list} {
        for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            if {[my isCellPositionWithDrop [$list get $index]]} {
                return true
            }
        }
        return false
    }
    

    method getLayerInterface {cellPosition} {
        set index [[my jget positionList] indexOf $cellPosition]
        if {[expr {$index >= 0}]} {
            return [[my jget layerList] get $index]
        } else {
            return [::AllBinaryLayer::staticGet_NULL_ALLBINARY_LAYER]
        }
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.WaypointCellPositionHistory} ::WaypointCellPositionHistory

namespace eval ::WaypointCellPositionHistory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::WaypointCellPositionHistory new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::WaypointCellPositionHistory::staticGet_SINGLETON]
    }
}


