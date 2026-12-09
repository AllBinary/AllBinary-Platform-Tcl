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

if {[info object isa class ::GeographicMapCellPositionFactoryInitVisitorInterface]} {
    oo::define ::GeographicMapCellPositionFactoryInitVisitorInterface superclass ::JObject
} else {
oo::class create ::GeographicMapCellPositionFactoryInitVisitorInterface {
    superclass ::JObject
}
}

oo::define ::GeographicMapCellPositionFactoryInitVisitorInterface {
    method initDefaults_GeographicMapCellPositionFactoryInitVisitorInterface {} {
    }
    method initFields_GeographicMapCellPositionFactoryInitVisitorInterface {} {
        return
    }
    

    method visit {tiledLayer cellPosition} {
        ::error [jexception AbstractMethodError visit]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface} ::GeographicMapCellPositionFactoryInitVisitorInterface

namespace eval ::GeographicMapCellPositionFactoryInitVisitorInterface {
}


