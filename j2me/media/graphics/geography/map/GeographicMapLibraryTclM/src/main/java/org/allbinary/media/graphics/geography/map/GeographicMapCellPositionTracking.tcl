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
# package org.allbinary.media.graphics.geography.map

if {[info object isa class ::GeographicMapCellPositionTracking]} {
    oo::define ::GeographicMapCellPositionTracking superclass ::JObject
} else {
oo::class create ::GeographicMapCellPositionTracking {
    superclass ::JObject
}
}

oo::define ::GeographicMapCellPositionTracking {
    method initDefaults_GeographicMapCellPositionTracking {} {
        my variable currentGeographicMapCellPosition previousGeographicMapCellPosition newGeographicMapCellPosition currentCellType
        set currentGeographicMapCellPosition {}
        set previousGeographicMapCellPosition {}
        set newGeographicMapCellPosition {}
        set currentCellType {}
    }
    method initFields_GeographicMapCellPositionTracking {} {
        my jset currentGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my jset previousGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my jset newGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my jset currentCellType [::GeographicMapCellType::staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE]
        return
    }
    
    constructor {} {
        my initDefaults_GeographicMapCellPositionTracking
        next
        my initFields_GeographicMapCellPositionTracking
    }
    

    method getCurrentOverCellType {geographicMap} {
        my variable currentCellType
        set geographicMapCellPosition [my jget currentGeographicMapCellPosition]
        if {[expr {$geographicMapCellPosition ne [my jget previousGeographicMapCellPosition]}]} {
            my jset currentCellType [$geographicMap getCellTypeAt $geographicMapCellPosition]
        }
        return $currentCellType
    }
    

    method updateStart {gameCanvasInterface layer} {
        my variable currentGeographicMapCellPosition newGeographicMapCellPosition
        if {[expr {$gameCanvasInterface ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            set geographicMapCompositeInterface [$gameCanvasInterface getLayerManager]
            set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
            my jset newGeographicMapCellPosition [$geographicMapInterface getCellPositionAtXY [jint [expr {[$layer getXP] + [$layer getHalfWidth]}]] [jint [expr {[$layer getYP] + [$layer getHalfHeight]}]]]
            if {[expr {$newGeographicMapCellPosition ne $currentGeographicMapCellPosition}]} {
                my jset currentGeographicMapCellPosition $newGeographicMapCellPosition
                return true
            }
        }
        return false
    }
    

    method updateEnd {} {
        my variable currentGeographicMapCellPosition previousGeographicMapCellPosition
        if {[expr {$currentGeographicMapCellPosition ne $previousGeographicMapCellPosition}]} {
            my jset previousGeographicMapCellPosition $currentGeographicMapCellPosition
            return true
        }
        return false
    }
    

    method getPreviousGeographicMapCellPosition {} {
        return [my jget previousGeographicMapCellPosition]
    }
    

    method getCurrentGeographicMapCellPosition {} {
        return [my jget currentGeographicMapCellPosition]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking} ::GeographicMapCellPositionTracking

namespace eval ::GeographicMapCellPositionTracking {
}


