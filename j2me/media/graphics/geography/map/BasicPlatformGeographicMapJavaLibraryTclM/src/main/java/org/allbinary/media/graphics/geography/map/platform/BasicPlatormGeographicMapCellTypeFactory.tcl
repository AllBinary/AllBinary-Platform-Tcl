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
# package org.allbinary.media.graphics.geography.map.platform
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GeographicMapCellTypeFactory}

if {[info object isa class ::BasicPlatormGeographicMapCellTypeFactory]} {
    oo::define ::BasicPlatormGeographicMapCellTypeFactory superclass ::GeographicMapCellTypeFactory
} else {
oo::class create ::BasicPlatormGeographicMapCellTypeFactory {
    superclass ::GeographicMapCellTypeFactory
}
}

oo::define ::BasicPlatormGeographicMapCellTypeFactory {
    method initDefaults_BasicPlatormGeographicMapCellTypeFactory {} {
        my variable enumerationUtil BLOCK_CELL_TYPE JUMP_THRU_CELL_TYPE LADDER_CELL_TYPE maxTileId
        set enumerationUtil {}
        set BLOCK_CELL_TYPE {}
        set JUMP_THRU_CELL_TYPE {}
        set LADDER_CELL_TYPE {}
        set maxTileId 0
    }
    method initFields_BasicPlatormGeographicMapCellTypeFactory {} {
        my jset enumerationUtil [::EnumerationUtil::getInstance]
        
        
        
        
        return
    }
    
    constructor {tileTypeToTileIdsMap maxTileId} {
        my initDefaults_BasicPlatormGeographicMapCellTypeFactory
        next
        my initFields_BasicPlatormGeographicMapCellTypeFactory
        set commonStrings [::CommonStrings::getInstance]
        [my jget logUtil] putF [$commonStrings jget START] [self] [$commonStrings jget INIT]
        my jset maxTileId $maxTileId
        ::GeographicMapCellType new 0 0
        set BLOCK_CELL_TYPE [::BasicPlatormGeographicMapCellType::createType 1]
        set JUMP_THRU_CELL_TYPE $BLOCK_CELL_TYPE
        set LADDER_CELL_TYPE $BLOCK_CELL_TYPE
        set PLATFORM "Platform"
        set JUMP_TRHU "JumpThru"
        set LADDER "Ladder"
        set enumeration [$tileTypeToTileIdsMap keys]
        set idsWithTypeList {}
        set key {}
        set basicPlatormGeographicMapCellType {}
        while {[[my jget enumerationUtil] hasMoreElements $enumeration]} {
            set key [[my jget enumerationUtil] nextElement $enumeration]
            [my jget logUtil] putF $key [self] [$commonStrings jget INIT]
            set idsWithTypeList [$tileTypeToTileIdsMap get $key]
            set basicPlatormGeographicMapCellType [::BasicPlatormGeographicMapCellType new $idsWithTypeList]
            if {[jequals $key $PLATFORM]} {
                set BLOCK_CELL_TYPE $basicPlatormGeographicMapCellType
            }
            if {[jequals $key $JUMP_TRHU]} {
                set JUMP_THRU_CELL_TYPE $basicPlatormGeographicMapCellType
            }
            if {[jequals $key $LADDER]} {
                set LADDER_CELL_TYPE $basicPlatormGeographicMapCellType
            }
        }
        my jset BLOCK_CELL_TYPE $BLOCK_CELL_TYPE
        my jset JUMP_THRU_CELL_TYPE $JUMP_THRU_CELL_TYPE
        my jset LADDER_CELL_TYPE $LADDER_CELL_TYPE
        ::GeographicMapCellType new [jint [expr {[my jget maxTileId] - 1}]] 0
        ::GeographicMapCellType new [jint [expr {[my jget maxTileId] - 2}]] 0
    }
    

    method getStartType {} {
        return [jint [expr {[my jget maxTileId] - 1}]]
    }
    

    method getEndType {} {
        return [jint [expr {[my jget maxTileId] - 2}]]
    }
    

    method getEmptyType {} {
        return 0
    }
    

    method isPath {cellType} {
        if {[expr {[$cellType getType] == 0}]} {
            return true
        }
        return false
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellTypeFactory} ::BasicPlatormGeographicMapCellTypeFactory

namespace eval ::BasicPlatormGeographicMapCellTypeFactory {
}


