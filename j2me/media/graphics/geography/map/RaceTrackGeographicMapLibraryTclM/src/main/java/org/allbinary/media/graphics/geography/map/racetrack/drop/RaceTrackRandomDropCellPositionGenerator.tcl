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
# package org.allbinary.media.graphics.geography.map.racetrack.drop
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RaceTrackDropCellPositionGenerator}

if {[info object isa class ::RaceTrackRandomDropCellPositionGenerator]} {
    oo::define ::RaceTrackRandomDropCellPositionGenerator superclass ::RaceTrackDropCellPositionGenerator
} else {
oo::class create ::RaceTrackRandomDropCellPositionGenerator {
    superclass ::RaceTrackDropCellPositionGenerator
}
}

oo::define ::RaceTrackRandomDropCellPositionGenerator {
    method initDefaults_RaceTrackRandomDropCellPositionGenerator {} {
        my variable myRandomFactory cellsPerRowOrColumn totalCells rowArray columnArray cellWidth cellHeight
        set myRandomFactory {}
        set cellsPerRowOrColumn 0
        set totalCells 0
        set rowArray {}
        set columnArray {}
        set cellWidth 0
        set cellHeight 0
    }
    method initFields_RaceTrackRandomDropCellPositionGenerator {} {
        my jset myRandomFactory [::MyRandomFactory::getInstance]
        my jset cellsPerRowOrColumn 3
        my jset totalCells [jint [expr {[my jget cellsPerRowOrColumn] * [my jget cellsPerRowOrColumn]}]]
        my jset rowArray [jarrayfrom [list 0 1 2 0 1 2 0 1 2] {INT}]
        my jset columnArray [jarrayfrom [list 0 0 0 1 1 1 2 2 2] {INT}]
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_RaceTrackRandomDropCellPositionGenerator
        next
        my initFields_RaceTrackRandomDropCellPositionGenerator
    }
    
    method update {args} {
        if {[llength $args] == 2} {
            lassign $args allBinaryGameLayerManager geographicMapInterface
        my variable cellsPerRowOrColumn
        my [jsupermethod [self class] update] $allBinaryGameLayerManager $geographicMapInterface
        set tiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        my jset cellWidth [jdiv [$tiledLayer getCellWidth] $cellsPerRowOrColumn]
        my jset cellHeight [jdiv [$tiledLayer getCellHeight] $cellsPerRowOrColumn]
            return
        }
        return [next {*}$args]
    }
    

    method drop {allBinaryLayerManager index} {
        set geographicMapCellPosition [[my jget list] get $index]
        set point [$geographicMapCellPosition getPoint]
        set randomCell [[my jget myRandomFactory] getAbsoluteNextInt [my jget totalCells]]
        set row [[my jget rowArray] get $randomCell]
        set column [[my jget columnArray] get $randomCell]
        set x [jint [expr {[$point getX] + [jint [expr {$row * [my jget cellWidth]}]]}]]
        set y [jint [expr {[$point getY] + [jint [expr {$column * [my jget cellHeight]}]]}]]
        set pickedUpLayerInterfaceFactory [[::DropLayerFactory::getInstance] getRandomInstance]
        set tiledLayer [[my jget raceTrackGeographicMap] getAllBinaryTiledLayer]
        set pickupLayer [[::PickupLayerCircularStaticPool::getInstance] getInstanceXYZ $pickedUpLayerInterfaceFactory $x $y [jint [expr {[$tiledLayer getZP] + 3}]]]
        $pickupLayer setTiledLayer $tiledLayer
        $allBinaryLayerManager append $pickupLayer
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackRandomDropCellPositionGenerator} ::RaceTrackRandomDropCellPositionGenerator

namespace eval ::RaceTrackRandomDropCellPositionGenerator {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::RaceTrackRandomDropCellPositionGenerator new]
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
        return [::RaceTrackRandomDropCellPositionGenerator::staticGet_SINGLETON]
    }
}


