# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer

if {[info object isa class ::GeographicMapCellPositionAreaBase]} {
    oo::define ::GeographicMapCellPositionAreaBase superclass ::JObject
} else {
oo::class create ::GeographicMapCellPositionAreaBase {
    superclass ::JObject
}
}

oo::define ::GeographicMapCellPositionAreaBase {
    method initDefaults_GeographicMapCellPositionAreaBase {} {
    }
    method initFields_GeographicMapCellPositionAreaBase {} {
        return
    }

    constructor {} {
        my initDefaults_GeographicMapCellPositionAreaBase
        next
        my initFields_GeographicMapCellPositionAreaBase
    }
    

    method getNextSurroundingGeographicMapCellPosition {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getOccupyingGeographicMapCellPositionList {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getSurroundingGeographicMapCellPositionList {} {
        ::error [jexception RuntimeException {}]
    }
    

    method update {geographicMapInterface} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.game.layer.GeographicMapCellPositionAreaBase} ::GeographicMapCellPositionAreaBase {::GeographicMapCellPositionAreaInterface}

namespace eval ::GeographicMapCellPositionAreaBase {
    variable NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEValue {}
    variable NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASESet 0
    proc staticGet_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE {} {
        variable NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEValue
        variable NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASESet
        if {!$NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASESet} {
            set NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASESet 1
            set NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEValue [::GeographicMapCellPositionAreaBase new]
        }
        return $NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEValue
    }
    proc staticSet_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE {value} {
        variable NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEValue
        variable NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASESet
        set NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASESet 1
        set NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEValue $value
    }
}


