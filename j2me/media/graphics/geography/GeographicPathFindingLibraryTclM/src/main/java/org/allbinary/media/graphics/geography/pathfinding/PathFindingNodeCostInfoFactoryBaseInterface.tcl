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
# package org.allbinary.media.graphics.geography.pathfinding

if {[info object isa class ::PathFindingNodeCostInfoFactoryBaseInterface]} {
    oo::define ::PathFindingNodeCostInfoFactoryBaseInterface superclass ::JObject
} else {
oo::class create ::PathFindingNodeCostInfoFactoryBaseInterface {
    superclass ::JObject
}
}

oo::define ::PathFindingNodeCostInfoFactoryBaseInterface {
    method initDefaults_PathFindingNodeCostInfoFactoryBaseInterface {} {
    }
    method initFields_PathFindingNodeCostInfoFactoryBaseInterface {} {
        return
    }
    

    method create {geographicMapInterface comingFromGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd} {
        ::error [jexception AbstractMethodError create]
    }
    

    method getTotalCost {geographicMapInterface comingFromGeographicMapCellPosition geographicMapCellPosition} {
        ::error [jexception AbstractMethodError getTotalCost]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBaseInterface} ::PathFindingNodeCostInfoFactoryBaseInterface

namespace eval ::PathFindingNodeCostInfoFactoryBaseInterface {
}


