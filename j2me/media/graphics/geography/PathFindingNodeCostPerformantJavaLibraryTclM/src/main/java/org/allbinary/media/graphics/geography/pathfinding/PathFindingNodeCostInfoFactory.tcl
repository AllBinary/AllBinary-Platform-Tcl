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
# package org.allbinary.media.graphics.geography.pathfinding
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PathFindingNodeCostInfoFactoryBase}

if {[info object isa class ::PathFindingNodeCostInfoFactory]} {
    oo::define ::PathFindingNodeCostInfoFactory superclass ::PathFindingNodeCostInfoFactoryBase
} else {
oo::class create ::PathFindingNodeCostInfoFactory {
    superclass ::PathFindingNodeCostInfoFactoryBase
}
}

oo::define ::PathFindingNodeCostInfoFactory {
    method initDefaults_PathFindingNodeCostInfoFactory {} {
    }
    method initFields_PathFindingNodeCostInfoFactory {} {
        return
    }
    
    constructor {max} {
        my initDefaults_PathFindingNodeCostInfoFactory
        next
        my initFields_PathFindingNodeCostInfoFactory
    }
    

    method create {geographicMapInterface goingToGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd} {
    }
    

    method getTotalCost {geographicMapInterface comingFromGeographicMapCellPosition geographicMapCellPosition} {
        set geographicMapCellType [$geographicMapInterface getCellTypeAt $comingFromGeographicMapCellPosition]
        set geographicMapCellType2 [$geographicMapInterface getCellTypeAt $geographicMapCellPosition]
        set raceTrackGeographicMapCellType $geographicMapCellType
        set raceTrackGeographicMapCellType2 $geographicMapCellType2
        return [jlong [expr {[$raceTrackGeographicMapCellType getTravelCost] + [$raceTrackGeographicMapCellType2 getTravelCost]}]]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory} ::PathFindingNodeCostInfoFactory

namespace eval ::PathFindingNodeCostInfoFactory {
}


