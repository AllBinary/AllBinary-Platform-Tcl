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
# package org.allbinary.media.graphics.geography.map.racetrack

if {[info object isa class ::RaceTrackStartPointUtil]} {
    oo::define ::RaceTrackStartPointUtil superclass ::JObject
} else {
oo::class create ::RaceTrackStartPointUtil {
    superclass ::JObject
}
}

oo::define ::RaceTrackStartPointUtil {
    method initDefaults_RaceTrackStartPointUtil {} {
    }
    method initFields_RaceTrackStartPointUtil {} {
        return
    }

    constructor {} {
        my initDefaults_RaceTrackStartPointUtil
        next
        my initFields_RaceTrackStartPointUtil
    }
    
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.RaceTrackStartPointUtil} ::RaceTrackStartPointUtil

namespace eval ::RaceTrackStartPointUtil {
    proc get {geographicMapInterface pathFindingInfo index} {
        set list [$pathFindingInfo getStartPathFindingNodeList]
        set startPathFindingNode [$list get $index]
        set geographicMapCellPosition [$startPathFindingNode jget geographicMapCellPosition]
        set point [$geographicMapCellPosition getPoint]
        return [[::PointFactory::getInstance] createXY [$point getX] [jint [expr {[$point getY] + [[$geographicMapInterface getAllBinaryTiledLayer] getHalfCellHeight]}]]]
    }
}


