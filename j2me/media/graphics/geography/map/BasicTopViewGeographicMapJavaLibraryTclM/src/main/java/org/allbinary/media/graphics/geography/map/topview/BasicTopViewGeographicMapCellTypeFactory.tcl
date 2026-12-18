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
# package org.allbinary.media.graphics.geography.map.topview
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GeographicMapCellTypeFactory}

if {[info object isa class ::BasicTopViewGeographicMapCellTypeFactory]} {
    oo::define ::BasicTopViewGeographicMapCellTypeFactory superclass ::GeographicMapCellTypeFactory
} else {
oo::class create ::BasicTopViewGeographicMapCellTypeFactory {
    superclass ::GeographicMapCellTypeFactory
}
}

oo::define ::BasicTopViewGeographicMapCellTypeFactory {
    method initDefaults_BasicTopViewGeographicMapCellTypeFactory {} {
        my variable BLOCK_CELL_TYPE OFF_MAP_CELL_TYPE FLOOR_CELL_TYPE DOOR_CELL_TYPE STAIRS_UP_CELL_TYPE STAIRS_DOWN_CELL_TYPE OTHER_CELL_TYPE maxTileId
        set BLOCK_CELL_TYPE {}
        set OFF_MAP_CELL_TYPE {}
        set FLOOR_CELL_TYPE {}
        set DOOR_CELL_TYPE {}
        set STAIRS_UP_CELL_TYPE {}
        set STAIRS_DOWN_CELL_TYPE {}
        set OTHER_CELL_TYPE {}
        set maxTileId 0
    }
    method initFields_BasicTopViewGeographicMapCellTypeFactory {} {
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {tileTypeToTileIdsMap maxTileId} {
        my initDefaults_BasicTopViewGeographicMapCellTypeFactory
        next
        set commonStrings [::CommonStrings::getInstance]
        [my jget logUtil] putF [$commonStrings jget START] [self] [$commonStrings jget CONSTRUCTOR]
        my jset maxTileId $maxTileId
        set basicTopViewGeographicMapStrings [::BasicTopViewGeographicMapStrings::getInstance]
        set geographicMapCellTypeFactory [::GeographicMapCellTypeFactory::getInstance]
        set geographicMapCellTypeArray [$geographicMapCellTypeFactory getGeographicMapCellTypeArray]
        set type 0
        if {[expr {[$geographicMapCellTypeArray get $type] eq {}}]} {
            ::RaceTrackGeographicMapCellType new [[::CommonStrings::getInstance] jget UNKNOWN] $type 999 0
        } else {
        }
        set BLOCK_CELL_TYPE [::BasicTopViewGeographicMapCellType::createType [$basicTopViewGeographicMapStrings jget DEFAULT] 1 1]
        set OFF_MAP_CELL_TYPE $BLOCK_CELL_TYPE
        set FLOOR_CELL_TYPE $BLOCK_CELL_TYPE
        set DOOR_CELL_TYPE $BLOCK_CELL_TYPE
        set STAIRS_UP_CELL_TYPE $BLOCK_CELL_TYPE
        set STAIRS_DOWN_CELL_TYPE $BLOCK_CELL_TYPE
        set OTHER_CELL_TYPE $BLOCK_CELL_TYPE
        set keyArray [[::HashtableUtil::getInstance] getKeysAsArray $tileTypeToTileIdsMap]
        set size [$keyArray length]
        set idsWithTypeList {}
        set key {}
        set basicPlatormGeographicMapCellType {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set key [$keyArray get $index]
            set idsWithTypeList [$tileTypeToTileIdsMap get $key]
            if {[jequals $key [$basicTopViewGeographicMapStrings jget WALL]]} {
                set basicPlatormGeographicMapCellType [::BasicTopViewGeographicMapCellType new [$basicTopViewGeographicMapStrings jget WALL] $idsWithTypeList 1000]
                set BLOCK_CELL_TYPE $basicPlatormGeographicMapCellType
            } elseif {[jequals $key [$basicTopViewGeographicMapStrings jget OFF_MAP]]} {
                set basicPlatormGeographicMapCellType [::BasicTopViewGeographicMapCellType new [$basicTopViewGeographicMapStrings jget OFF_MAP] $idsWithTypeList 1001]
                set OFF_MAP_CELL_TYPE $basicPlatormGeographicMapCellType
            } elseif {[jequals $key [$basicTopViewGeographicMapStrings jget FLOOR]]} {
                set basicPlatormGeographicMapCellType [::BasicTopViewGeographicMapCellType new [$basicTopViewGeographicMapStrings jget FLOOR] $idsWithTypeList 1]
                set FLOOR_CELL_TYPE $basicPlatormGeographicMapCellType
            } elseif {[jequals $key [$basicTopViewGeographicMapStrings jget DOOR]]} {
                set basicPlatormGeographicMapCellType [::BasicTopViewGeographicMapCellType new [$basicTopViewGeographicMapStrings jget DOOR] $idsWithTypeList 1]
                set DOOR_CELL_TYPE $basicPlatormGeographicMapCellType
            } elseif {[jequals $key [$basicTopViewGeographicMapStrings jget STAIRS_UP]]} {
                set basicPlatormGeographicMapCellType [::BasicTopViewGeographicMapCellType new [$basicTopViewGeographicMapStrings jget STAIRS_UP] $idsWithTypeList 1]
                set STAIRS_UP_CELL_TYPE $basicPlatormGeographicMapCellType
            } elseif {[jequals $key [$basicTopViewGeographicMapStrings jget STAIRS_DOWN]]} {
                set basicPlatormGeographicMapCellType [::BasicTopViewGeographicMapCellType new [$basicTopViewGeographicMapStrings jget STAIRS_DOWN] $idsWithTypeList 1]
                set STAIRS_DOWN_CELL_TYPE $basicPlatormGeographicMapCellType
            } elseif {[jequals $key [$basicTopViewGeographicMapStrings jget OTHER]]} {
                set basicPlatormGeographicMapCellType [::BasicTopViewGeographicMapCellType new [$basicTopViewGeographicMapStrings jget OTHER] $idsWithTypeList 1]
                set OTHER_CELL_TYPE $basicPlatormGeographicMapCellType
            }
        }
        my jset BLOCK_CELL_TYPE $BLOCK_CELL_TYPE
        my jset OFF_MAP_CELL_TYPE $OFF_MAP_CELL_TYPE
        my jset FLOOR_CELL_TYPE $FLOOR_CELL_TYPE
        my jset DOOR_CELL_TYPE $DOOR_CELL_TYPE
        my jset STAIRS_UP_CELL_TYPE $STAIRS_UP_CELL_TYPE
        my jset STAIRS_DOWN_CELL_TYPE $STAIRS_DOWN_CELL_TYPE
        my jset OTHER_CELL_TYPE $OTHER_CELL_TYPE
        set type [jint [expr {[my jget maxTileId] - 1}]]
        if {[expr {[$geographicMapCellTypeArray get $type] eq {}}]} {
            ::RaceTrackGeographicMapCellType new [$commonStrings jget START] $type 1 0
        } else {
        }
        set type [jint [expr {[my jget maxTileId] - 2}]]
        if {[expr {[$geographicMapCellTypeArray get $type] eq {}}]} {
            ::RaceTrackGeographicMapCellType new [$commonStrings jget START] $type 1 0
        } else {
        }
    }
    

    method getStartType {} {
        return [jint [expr {[my jget maxTileId] - 1}]]
    }
    

    method getEndType {} {
        return [jint [expr {[my jget maxTileId] - 2}]]
    }
    

    method getEmptyType {} {
        return [[[my jget FLOOR_CELL_TYPE] getTypes] get 0]
    }
    

    method isPath {cellType} {
        if {[[my jget FLOOR_CELL_TYPE] isType $cellType]} {
            return true
        }
        return false
    }
    

    method toString {} {
        return [jstr [[[[[[[[[[[[[[[::StringMaker new] append "key: WALL/BLOCK_CELL_TYPE: "] append [jstr [my jget BLOCK_CELL_TYPE]]] append "key: FLOOR_CELL_TYPE: "] append [jstr [my jget FLOOR_CELL_TYPE]]] append "key: OTHER_CELL_TYPE: "] append [jstr [my jget OTHER_CELL_TYPE]]] append "key: OFF_MAP_CELL_TYPE: "] append [jstr [my jget OFF_MAP_CELL_TYPE]]] append "key: DOOR_CELL_TYPE: "] append [jstr [my jget DOOR_CELL_TYPE]]] append "key: STAIRS_DOWN_CELL_TYPE: "] append [jstr [my jget STAIRS_DOWN_CELL_TYPE]]] append "key: STAIRS_UP_CELL_TYPE: "] append [jstr [my jget STAIRS_UP_CELL_TYPE]]]]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory} ::BasicTopViewGeographicMapCellTypeFactory

namespace eval ::BasicTopViewGeographicMapCellTypeFactory {
}


