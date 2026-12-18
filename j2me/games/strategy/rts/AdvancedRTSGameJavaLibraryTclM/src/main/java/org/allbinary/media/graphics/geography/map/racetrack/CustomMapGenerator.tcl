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
# package org.allbinary.media.graphics.geography.map.racetrack
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CustomMapGeneratorBase}

if {[info object isa class ::CustomMapGenerator]} {
    oo::define ::CustomMapGenerator superclass ::CustomMapGeneratorBase
} else {
oo::class create ::CustomMapGenerator {
    superclass ::CustomMapGeneratorBase
}
}

oo::define ::CustomMapGenerator {
    method initDefaults_CustomMapGenerator {} {
        my variable customMapArray raceTrackGeographicMap geographicMapCellTypeFactory dropCellPositionHistory
        set customMapArray {}
        set raceTrackGeographicMap {}
        set geographicMapCellTypeFactory {}
        set dropCellPositionHistory {}
    }
    method initFields_CustomMapGenerator {} {
        
        
        
        my jset dropCellPositionHistory [::DropCellPositionHistory::getInstance]
        return
    }
    
    constructor {raceTrackGeographicMap} {
        my initDefaults_CustomMapGenerator
        next
        my initFields_CustomMapGenerator
        my jset raceTrackGeographicMap $raceTrackGeographicMap
        my jset geographicMapCellTypeFactory [[my jget raceTrackGeographicMap] getGeographicMapCellTypeFactory]
        set mapArray [[$raceTrackGeographicMap getRaceTrackData] getMapArray]
        set size2 [[$mapArray get 0] length]
        my jset customMapArray [jmatrix 0 {INT} [$mapArray length] $size2]
        if {[expr {[expr {[$mapArray length] != [[my jget customMapArray] length]}] || [expr {[[$mapArray get 0] length] != [[[my jget customMapArray] get 0] length]}]}]} {
            ::error [jexception Exception "Array Incorrect"]
        }
    }
    

    method copyMapIntoCustomMap {} {
        set mapArray [[[my jget raceTrackGeographicMap] getRaceTrackData] getMapArray]
        set startIndex2 [jint [expr {[[$mapArray get 0] length] - 1}]]
        for {set index [jint [expr {[$mapArray length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            for {set index2 $startIndex2} {[expr {$index2 >= 0}]} {jpostincr index2 -1} {
                {*}[[my jget customMapArray] rowCommand $index] set $index2 [my getCustomType $index2 $index [{*}[$mapArray rowCommand $index] get $index2]]
            }
        }
    }
    

    method getCustomType {column row currentType} {
        my variable dropCellPositionHistory
        set emptyType [[my jget geographicMapCellTypeFactory] getEmptyType]
        set geographicMapCellPositionFactory [[my jget raceTrackGeographicMap] getGeographicMapCellPositionFactory]
        set cellPosition [$geographicMapCellPositionFactory getAt $column $row]
        if {[$dropCellPositionHistory isCellPositionWithDrop $cellPosition]} {
            set layer [$dropCellPositionHistory getLayerInterface $cellPosition]
            if {[expr {$layer eq [::AllBinaryLayer::staticGet_NULL_ALLBINARY_LAYER]}]} {
                return $emptyType
            }
            set rtsLayer $layer
            if {[expr {![expr {[$rtsLayer getType] == [::WaypointLayer::getStaticType]}]}]} {
                return $emptyType
            }
        }
        return $currentType
    }
    

    method getCustomMapArray {} {
        return [my jget customMapArray]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator} ::CustomMapGenerator

namespace eval ::CustomMapGenerator {
}


