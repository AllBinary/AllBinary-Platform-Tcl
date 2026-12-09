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
# package org.allbinary.media.graphics.geography.map

if {[info object isa class ::MultiGeographicMapBehavior]} {
    oo::define ::MultiGeographicMapBehavior superclass ::JObject
} else {
oo::class create ::MultiGeographicMapBehavior {
    superclass ::JObject
}
}

oo::define ::MultiGeographicMapBehavior {
    method initDefaults_MultiGeographicMapBehavior {} {
    }
    method initFields_MultiGeographicMapBehavior {} {
        return
    }

    constructor {} {
        my initDefaults_MultiGeographicMapBehavior
        next
        my initFields_MultiGeographicMapBehavior
    }
    

    method getCellTypeAt {geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition} {
        set size [$geographicMapInterfaceArray length]
        set cellType [::GeographicMapCellType::staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE]
        for {set index $size} {[expr {[jpreincr index -1] >= 0}]} {} {
            set cellType [[$geographicMapInterfaceArray get $index] getCellTypeAt $geographicMapCellPosition]
            $geographicMapCellTypeArray set $index $cellType
        }
        return $geographicMapCellTypeArray
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior} ::MultiGeographicMapBehavior

namespace eval ::MultiGeographicMapBehavior {
}


