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
# package org.allbinary.media.graphics.geography.map.drop

if {[info object isa class ::DropCellPositionHistory]} {
    oo::define ::DropCellPositionHistory superclass ::JObject
} else {
oo::class create ::DropCellPositionHistory {
    superclass ::JObject
}
}

oo::define ::DropCellPositionHistory {
    method initDefaults_DropCellPositionHistory {} {
        my variable cellPositionFactory positionList layerList
        set cellPositionFactory {}
        set positionList {}
        set layerList {}
    }
    method initFields_DropCellPositionHistory {} {
        my jset cellPositionFactory [::CellPositionFactory::getInstance]
        my jset positionList [::BasicArrayListD new]
        my jset layerList [::BasicArrayListD new]
        return
    }

    constructor {} {
        my initDefaults_DropCellPositionHistory
        next
        my initFields_DropCellPositionHistory
    }
    
    

    method add {cellPosition layerInterface} {
        [my jget positionList] add $cellPosition
        [my jget layerList] add $layerInterface
    }
    

    method addAll {list layerInterface} {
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
    

    method removeAll {layerInterface} {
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
    

    method getCellPositionWithDrop {list} {
        set cellPosition {}
        for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set cellPosition [$list get $index]
            if {[my isCellPositionWithDrop $cellPosition]} {
                return $cellPosition
            }
        }
        return [[my jget cellPositionFactory] jget NONE]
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
jregisterclass {org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory} ::DropCellPositionHistory

namespace eval ::DropCellPositionHistory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::DropCellPositionHistory new]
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
        return [::DropCellPositionHistory::staticGet_SINGLETON]
    }
}


