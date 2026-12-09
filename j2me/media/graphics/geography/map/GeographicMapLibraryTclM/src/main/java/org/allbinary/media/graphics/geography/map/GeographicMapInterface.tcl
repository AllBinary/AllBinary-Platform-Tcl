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

if {[info object isa class ::GeographicMapInterface]} {
    oo::define ::GeographicMapInterface superclass ::JObject
} else {
oo::class create ::GeographicMapInterface {
    superclass ::JObject
}
}

oo::define ::GeographicMapInterface {
    method initDefaults_GeographicMapInterface {} {
    }
    method initFields_GeographicMapInterface {} {
        return
    }
    

    method getId {} {
        ::error [jexception AbstractMethodError getId]
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method reset {} {
        ::error [jexception AbstractMethodError reset]
    }
    

    method getAllBinaryTiledLayer {} {
        ::error [jexception AbstractMethodError getAllBinaryTiledLayer]
    }
    

    method getCellPositionsAt {layer currentCellPositionArray cellPositionArray} {
        ::error [jexception AbstractMethodError getCellPositionsAt]
    }
    

    method getCellPositionAtXY {x y} {
        ::error [jexception AbstractMethodError getCellPositionAtXY]
    }
    

    method getCellPositionAtXYNoThrow {x y} {
        ::error [jexception AbstractMethodError getCellPositionAtXYNoThrow]
    }
    

    method getCellTypeFromMapCellTypeInt {cellTypeId} {
        ::error [jexception AbstractMethodError getCellTypeFromMapCellTypeInt]
    }
    

    method getCellTypeAtXY {x y} {
        ::error [jexception AbstractMethodError getCellTypeAtXY]
    }
    

    method getCellTypeAt {geographicMapCellPosition} {
        ::error [jexception AbstractMethodError getCellTypeAt]
    }
    

    method getGeographicMapCellPositionFactory {} {
        ::error [jexception AbstractMethodError getGeographicMapCellPositionFactory]
    }
    

    method getGeographicMapCellPositionFactoryInterface {} {
        ::error [jexception AbstractMethodError getGeographicMapCellPositionFactoryInterface]
    }
    

    method getForegroundBasicColor {} {
        ::error [jexception AbstractMethodError getForegroundBasicColor]
    }
    

    method getBackgroundBasicColor {} {
        ::error [jexception AbstractMethodError getBackgroundBasicColor]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapInterface} ::GeographicMapInterface

namespace eval ::GeographicMapInterface {
}


