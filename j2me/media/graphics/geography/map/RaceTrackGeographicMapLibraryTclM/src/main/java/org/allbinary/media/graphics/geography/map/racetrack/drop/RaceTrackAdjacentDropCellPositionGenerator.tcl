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

if {[info object isa class ::RaceTrackAdjacentDropCellPositionGenerator]} {
    oo::define ::RaceTrackAdjacentDropCellPositionGenerator superclass ::RaceTrackDropCellPositionGenerator
} else {
oo::class create ::RaceTrackAdjacentDropCellPositionGenerator {
    superclass ::RaceTrackDropCellPositionGenerator
}
}

oo::define ::RaceTrackAdjacentDropCellPositionGenerator {
    method initDefaults_RaceTrackAdjacentDropCellPositionGenerator {} {
        my jset layerCoveringCellPositionsUtil {}
        my jset groupCommonFactory {}
        my jset surroundingCellPositions {}
        my jset hashtable {}
        my jset geographicMapDirectionUtil {}
    }
    method initFields_RaceTrackAdjacentDropCellPositionGenerator {} {
        my jset layerCoveringCellPositionsUtil [::LayerCoveringCellPositionsUtil::getInstance]
        my jset groupCommonFactory [::GroupCommonFactory::getInstance]
        my jset surroundingCellPositions [jarray 4 {} {ClassOrInterfaceType}]
        my jset hashtable [[::StdUtil::getInstance] createHashtable]
        my jset geographicMapDirectionUtil [::GeographicMapDirectionUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_RaceTrackAdjacentDropCellPositionGenerator
        next
        my initFields_RaceTrackAdjacentDropCellPositionGenerator
    }
    

    method getFirstNonRoadAdjacentCellPosition {column row} {
        set nonRoadGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        set geographicMapCellPositionFactory [[my jget raceTrackGeographicMap] getGeographicMapCellPositionFactory]
        [my jget surroundingCellPositions] set 0 [$geographicMapCellPositionFactory getAt $column [jint [expr {$row - 1}]]]
        [my jget surroundingCellPositions] set 1 [$geographicMapCellPositionFactory getAt $column [jint [expr {$row + 1}]]]
        [my jget surroundingCellPositions] set 2 [$geographicMapCellPositionFactory getAt [jint [expr {$column - 1}]] $row]
        [my jget surroundingCellPositions] set 3 [$geographicMapCellPositionFactory getAt [jint [expr {$column + 1}]] $row]
        set baseRaceTrackGeographicMap [my jget raceTrackGeographicMap]
        set raceTrackGeographicMapCellTypeFactory [$baseRaceTrackGeographicMap getGeographicMapCellTypeFactory]
        set geographicMapCellPosition {}
        set raceTrackGeographicMapCellType {}
        for {set index [[my jget surroundingCellPositions] length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set geographicMapCellPosition [[my jget surroundingCellPositions] get $index]
            set raceTrackGeographicMapCellType [[my jget raceTrackGeographicMap] getCellTypeAt $geographicMapCellPosition]
            if {[expr {![$raceTrackGeographicMapCellTypeFactory isPath $raceTrackGeographicMapCellType]}]} {
                set nonRoadGeographicMapCellPosition $geographicMapCellPosition
                break
            }
        }
        return $nonRoadGeographicMapCellPosition
    }
    
    method update {args} {
        if {[llength $args] == 2} {
            lassign $args allBinaryGameLayerManager geographicMapInterface
        [my jget hashtable] put [::AllBinaryGameLayerManager::staticGet_ID] $allBinaryGameLayerManager
        my [jsupermethod [self class] update] $allBinaryGameLayerManager $geographicMapInterface
            return
        }
        return [next {*}$args]
    }
    

    method drop {allBinaryLayerManager index} {
        set geographicMapCellPosition [[my jget list] get $index]
        set randomGeographicMapCellPosition [my getFirstNonRoadAdjacentCellPosition [$geographicMapCellPosition getColumn] [$geographicMapCellPosition getRow]]
        if {[expr {$randomGeographicMapCellPosition eq {}}]} {
            return
        }
        set dropCellPositionHistory [::DropCellPositionHistory::getInstance]
        if {[expr {![$dropCellPositionHistory isCellPositionWithDrop $geographicMapCellPosition]}]} {
            set direction [[my jget geographicMapDirectionUtil] getDirectionFromCellPositionToAdjacentCellPosition $randomGeographicMapCellPosition $geographicMapCellPosition]
            set objectCanBeNull [[my jget hashtable] get [[my jget groupCommonFactory] jget ID]]
            if {[expr {$objectCanBeNull ne {}}]} {
            } else {
                [my jget hashtable] put [[my jget groupCommonFactory] jget ID] [[::BasicGroupFactory::getInstance] jget NONE_ARRAY]
            }
            [my jget hashtable] put [[::DirectionFactory::getInstance] jget NAME] $direction
            set point [$randomGeographicMapCellPosition getPoint]
            set x [$point getX]
            set y [$point getY]
            set z [$point getZ]
            set layerInterface [[[::RaceTrackAdjacentDropLayerFactory::getInstance] getRandomInstance] getNextInstance [my jget hashtable] $x $y $z]
            set baseRaceTrackGeographicMap [my jget raceTrackGeographicMap]
            set list [[my jget layerCoveringCellPositionsUtil] getAll $baseRaceTrackGeographicMap $randomGeographicMapCellPosition $layerInterface [::BasicArrayListD new]]
            if {[$dropCellPositionHistory anyCellPositionWithDrop $list]} {
                return
            }
            set geographicMapCellType {}
            for {set index2 [$list size]} {[expr {[jpreincr index2 -1] >= 0}]} {} {
                set geographicMapCellType [[my jget raceTrackGeographicMap] getCellTypeAt [$list get $index2]]
                if {[[my jget raceTrackGeographicMapCellTypeFactory] isPath $geographicMapCellType]} {
                    return
                }
            }
            $dropCellPositionHistory addAll $list $layerInterface
            $allBinaryLayerManager append $layerInterface
        }
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropCellPositionGenerator} ::RaceTrackAdjacentDropCellPositionGenerator

namespace eval ::RaceTrackAdjacentDropCellPositionGenerator {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::RaceTrackAdjacentDropCellPositionGenerator new]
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
        return [::RaceTrackAdjacentDropCellPositionGenerator::staticGet_SINGLETON]
    }
}


