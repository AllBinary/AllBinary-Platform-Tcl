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

if {[info object isa class ::BaseDropCellPositionGenerator]} {
    oo::define ::BaseDropCellPositionGenerator superclass ::JObject
} else {
oo::class create ::BaseDropCellPositionGenerator {
    superclass ::JObject
}
}

oo::define ::BaseDropCellPositionGenerator {
    method initDefaults_BaseDropCellPositionGenerator {} {
    }
    method initFields_BaseDropCellPositionGenerator {} {
        return
    }

    constructor {} {
        my initDefaults_BaseDropCellPositionGenerator
        next
        my initFields_BaseDropCellPositionGenerator
    }
    

    method getName {} {
        return [jclassname [self]]
    }
    

    method update {allBinaryGameLayerManager geographicMapInterface} {
    }
    

    method isDropAllowedAt {geographicMapCellPosition} {
        return true
    }
    

    method processTick {allBinaryLayerManager} {
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator} ::BaseDropCellPositionGenerator {::DropCellPositionGeneratorInterface}

namespace eval ::BaseDropCellPositionGenerator {
}


