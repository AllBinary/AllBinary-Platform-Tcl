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
# package org.allbinary.media.graphics.geography.map

if {[info object isa class ::CurrentGeographicMapCellPositionInterface]} {
    oo::define ::CurrentGeographicMapCellPositionInterface superclass ::JObject
} else {
oo::class create ::CurrentGeographicMapCellPositionInterface {
    superclass ::JObject
}
}

oo::define ::CurrentGeographicMapCellPositionInterface {
    method initDefaults_CurrentGeographicMapCellPositionInterface {} {
    }
    method initFields_CurrentGeographicMapCellPositionInterface {} {
        return
    }
    

    method getCurrentGeographicMapCellPosition {} {
        ::error [jexception AbstractMethodError getCurrentGeographicMapCellPosition]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.CurrentGeographicMapCellPositionInterface} ::CurrentGeographicMapCellPositionInterface

namespace eval ::CurrentGeographicMapCellPositionInterface {
}


