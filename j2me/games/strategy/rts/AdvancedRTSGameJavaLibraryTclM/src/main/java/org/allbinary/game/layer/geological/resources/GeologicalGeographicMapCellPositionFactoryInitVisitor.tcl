# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.geological.resources

if {[info object isa class ::GeologicalGeographicMapCellPositionFactoryInitVisitor]} {
    oo::define ::GeologicalGeographicMapCellPositionFactoryInitVisitor superclass ::JObject
} else {
oo::class create ::GeologicalGeographicMapCellPositionFactoryInitVisitor {
    superclass ::JObject
}
}

oo::define ::GeologicalGeographicMapCellPositionFactoryInitVisitor {
    method initDefaults_GeologicalGeographicMapCellPositionFactoryInitVisitor {} {
    }
    method initFields_GeologicalGeographicMapCellPositionFactoryInitVisitor {} {
        return
    }

    constructor {} {
        my initDefaults_GeologicalGeographicMapCellPositionFactoryInitVisitor
        next
        my initFields_GeologicalGeographicMapCellPositionFactoryInitVisitor
    }
    

    method visit {tiledLayer cellPosition} {
        set geologicalGeographicMapCellPosition $cellPosition
        [$geologicalGeographicMapCellPosition getGeologicalResource] init
    }
}
jregisterclass {org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactoryInitVisitor} ::GeologicalGeographicMapCellPositionFactoryInitVisitor {::GeographicMapCellPositionFactoryInitVisitorInterface}

namespace eval ::GeologicalGeographicMapCellPositionFactoryInitVisitor {
}


