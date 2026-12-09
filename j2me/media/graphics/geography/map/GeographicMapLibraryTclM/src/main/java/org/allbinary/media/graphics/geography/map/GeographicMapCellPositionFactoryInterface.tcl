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

if {[info object isa class ::GeographicMapCellPositionFactoryInterface]} {
    oo::define ::GeographicMapCellPositionFactoryInterface superclass ::JObject
} else {
oo::class create ::GeographicMapCellPositionFactoryInterface {
    superclass ::JObject
}
}

oo::define ::GeographicMapCellPositionFactoryInterface {
    method initDefaults_GeographicMapCellPositionFactoryInterface {} {
    }
    method initFields_GeographicMapCellPositionFactoryInterface {} {
        return
    }
    

    method getInstance {geographicMapInterface i_column i_row columns rows width height} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface} ::GeographicMapCellPositionFactoryInterface

namespace eval ::GeographicMapCellPositionFactoryInterface {
}


