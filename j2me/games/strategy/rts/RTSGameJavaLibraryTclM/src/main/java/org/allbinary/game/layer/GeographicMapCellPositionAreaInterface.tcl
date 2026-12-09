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

if {[info object isa class ::GeographicMapCellPositionAreaInterface]} {
    oo::define ::GeographicMapCellPositionAreaInterface superclass ::JObject
} else {
oo::class create ::GeographicMapCellPositionAreaInterface {
    superclass ::JObject
}
}

oo::define ::GeographicMapCellPositionAreaInterface {
    method initDefaults_GeographicMapCellPositionAreaInterface {} {
    }
    method initFields_GeographicMapCellPositionAreaInterface {} {
        return
    }
    

    method getNextSurroundingGeographicMapCellPosition {} {
        ::error [jexception AbstractMethodError getNextSurroundingGeographicMapCellPosition]
    }
    

    method getOccupyingGeographicMapCellPositionList {} {
        ::error [jexception AbstractMethodError getOccupyingGeographicMapCellPositionList]
    }
    

    method getSurroundingGeographicMapCellPositionList {} {
        ::error [jexception AbstractMethodError getSurroundingGeographicMapCellPositionList]
    }
    

    method update {geographicMapInterface} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {org.allbinary.game.layer.GeographicMapCellPositionAreaInterface} ::GeographicMapCellPositionAreaInterface

namespace eval ::GeographicMapCellPositionAreaInterface {
}


