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

if {[info object isa class ::SimpleGeographicMapCellPositionFactory]} {
    oo::define ::SimpleGeographicMapCellPositionFactory superclass ::JObject
} else {
oo::class create ::SimpleGeographicMapCellPositionFactory {
    superclass ::JObject
}
}

oo::define ::SimpleGeographicMapCellPositionFactory {
    method initDefaults_SimpleGeographicMapCellPositionFactory {} {
    }
    method initFields_SimpleGeographicMapCellPositionFactory {} {
        return
    }

    constructor {} {
        my initDefaults_SimpleGeographicMapCellPositionFactory
        next
        my initFields_SimpleGeographicMapCellPositionFactory
    }
    

    method getInstance {geographicMapInterface i_column i_row columns rows width height} {
        return [::GeographicMapCellPosition new $i_column $i_row $columns $rows $width $height]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory} ::SimpleGeographicMapCellPositionFactory {::GeographicMapCellPositionFactoryInterface}

namespace eval ::SimpleGeographicMapCellPositionFactory {
    variable NULL_GEOGRAPHIC_MAP_CELL_POSITIONValue {}
    variable NULL_GEOGRAPHIC_MAP_CELL_POSITIONSet 0
    proc staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION {} {
        variable NULL_GEOGRAPHIC_MAP_CELL_POSITIONValue
        variable NULL_GEOGRAPHIC_MAP_CELL_POSITIONSet
        if {!$NULL_GEOGRAPHIC_MAP_CELL_POSITIONSet} {
            set NULL_GEOGRAPHIC_MAP_CELL_POSITIONSet 1
            set NULL_GEOGRAPHIC_MAP_CELL_POSITIONValue [::GeographicMapCellPosition new [expr {-1}] [expr {-1}] [expr {-1}] [expr {-1}] [expr {-1}] [expr {-1}]]
        }
        return $NULL_GEOGRAPHIC_MAP_CELL_POSITIONValue
    }
    proc staticSet_NULL_GEOGRAPHIC_MAP_CELL_POSITION {value} {
        variable NULL_GEOGRAPHIC_MAP_CELL_POSITIONValue
        variable NULL_GEOGRAPHIC_MAP_CELL_POSITIONSet
        set NULL_GEOGRAPHIC_MAP_CELL_POSITIONSet 1
        set NULL_GEOGRAPHIC_MAP_CELL_POSITIONValue $value
    }
}


