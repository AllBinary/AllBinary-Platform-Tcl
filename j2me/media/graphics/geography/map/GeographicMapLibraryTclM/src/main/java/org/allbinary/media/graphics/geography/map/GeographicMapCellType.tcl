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

if {[info object isa class ::GeographicMapCellType]} {
    oo::define ::GeographicMapCellType superclass ::JObject
} else {
oo::class create ::GeographicMapCellType {
    superclass ::JObject
}
}

oo::define ::GeographicMapCellType {
    method initDefaults_GeographicMapCellType {} {
        my variable logUtil type
        set logUtil {}
        set type 0
    }
    method initFields_GeographicMapCellType {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {type reset} {
        my initDefaults_GeographicMapCellType
        next
        my initFields_GeographicMapCellType
        my jset type $type
        if {[expr {$type != [::Integer::staticGet_MIN_VALUE]}]} {
            set geographicMapCellTypeFactory [::GeographicMapCellTypeFactory::getInstance]
            set geographicMapCellTypeArray [$geographicMapCellTypeFactory getGeographicMapCellTypeArray]
            if {[expr {[expr {[$geographicMapCellTypeArray get $type] eq {}}] || [expr {$reset == 1}]}]} {
                $geographicMapCellTypeArray set $type [self]
            } else {
                if {[expr {$reset != [expr {-1}]}]} {
                    ::error [jexception RuntimeException {}]
                }
            }
        }
    }
    

    method getType {} {
        return [my jget type]
    }
    

    method toString {} {
        return [jstr [[::SmallIntegerSingletonFactory::getInstance] getAt [my jget type]]]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapCellType} ::GeographicMapCellType

namespace eval ::GeographicMapCellType {
    variable NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue {}
    variable NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet 0
    proc staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY {} {
        variable NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue
        variable NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet
        if {!$NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet} {
            set NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet 1
            set NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue [jarray 0 {} {ClassOrInterfaceType}]
        }
        return $NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue
    }
    proc staticSet_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY {value} {
        variable NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue
        variable NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet
        set NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet 1
        set NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue $value
    }
    variable NULL_GEOGRAPHIC_MAP_CELL_TYPEValue {}
    variable NULL_GEOGRAPHIC_MAP_CELL_TYPESet 0
    proc staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE {} {
        variable NULL_GEOGRAPHIC_MAP_CELL_TYPEValue
        variable NULL_GEOGRAPHIC_MAP_CELL_TYPESet
        if {!$NULL_GEOGRAPHIC_MAP_CELL_TYPESet} {
            set NULL_GEOGRAPHIC_MAP_CELL_TYPESet 1
            set NULL_GEOGRAPHIC_MAP_CELL_TYPEValue [::GeographicMapCellType new [::Integer::staticGet_MIN_VALUE] 0]
        }
        return $NULL_GEOGRAPHIC_MAP_CELL_TYPEValue
    }
    proc staticSet_NULL_GEOGRAPHIC_MAP_CELL_TYPE {value} {
        variable NULL_GEOGRAPHIC_MAP_CELL_TYPEValue
        variable NULL_GEOGRAPHIC_MAP_CELL_TYPESet
        set NULL_GEOGRAPHIC_MAP_CELL_TYPESet 1
        set NULL_GEOGRAPHIC_MAP_CELL_TYPEValue $value
    }
}


