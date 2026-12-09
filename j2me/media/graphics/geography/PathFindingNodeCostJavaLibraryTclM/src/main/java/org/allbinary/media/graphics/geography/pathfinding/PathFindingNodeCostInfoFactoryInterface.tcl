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
# package org.allbinary.media.graphics.geography.pathfinding

if {[info object isa class ::PathFindingNodeCostInfoFactoryInterface]} {
    oo::define ::PathFindingNodeCostInfoFactoryInterface superclass ::JObject
} else {
oo::class create ::PathFindingNodeCostInfoFactoryInterface {
    superclass ::JObject
}
}

oo::define ::PathFindingNodeCostInfoFactoryInterface {
    method initDefaults_PathFindingNodeCostInfoFactoryInterface {} {
    }
    method initFields_PathFindingNodeCostInfoFactoryInterface {} {
        return
    }
    
    method getInstance {args} {
        if {[llength $args] == 4} {
            lassign $args comingFromGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd
        ::error [jexception AbstractMethodError getInstance]
            return
        }
        if {[llength $args] == 2} {
            lassign $args comingFromGeographicMapCellPosition geographicMapCellPosition
        ::error [jexception AbstractMethodError getInstance]
            return
        }
        return [next {*}$args]
    }
    
    
    method getTotalCost {args} {
        if {[llength $args] == 2} {
            lassign $args comingFromGeographicMapCellPosition geographicMapCellPosition
        ::error [jexception AbstractMethodError getTotalCost]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryInterface} ::PathFindingNodeCostInfoFactoryInterface {::PathFindingNodeCostInfoFactoryBaseInterface}

namespace eval ::PathFindingNodeCostInfoFactoryInterface {
}


