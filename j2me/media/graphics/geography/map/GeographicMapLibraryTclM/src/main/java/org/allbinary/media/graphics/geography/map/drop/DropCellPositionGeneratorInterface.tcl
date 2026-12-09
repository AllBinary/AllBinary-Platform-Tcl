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
# package org.allbinary.media.graphics.geography.map.drop

if {[info object isa class ::DropCellPositionGeneratorInterface]} {
    oo::define ::DropCellPositionGeneratorInterface superclass ::JObject
} else {
oo::class create ::DropCellPositionGeneratorInterface {
    superclass ::JObject
}
}

oo::define ::DropCellPositionGeneratorInterface {
    method initDefaults_DropCellPositionGeneratorInterface {} {
    }
    method initFields_DropCellPositionGeneratorInterface {} {
        return
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method update {allBinaryGameLayerManager geographicMapInterface} {
        ::error [jexception AbstractMethodError update]
    }
    

    method processTick {allBinaryLayerManager} {
        ::error [jexception AbstractMethodError processTick]
    }
    

    method isDropAllowedAt {geographicMapCellPosition} {
        ::error [jexception AbstractMethodError isDropAllowedAt]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.drop.DropCellPositionGeneratorInterface} ::DropCellPositionGeneratorInterface

namespace eval ::DropCellPositionGeneratorInterface {
}


