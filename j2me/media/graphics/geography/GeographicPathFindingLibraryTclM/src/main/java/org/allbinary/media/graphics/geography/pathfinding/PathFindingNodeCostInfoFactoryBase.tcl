# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

if {[info object isa class ::PathFindingNodeCostInfoFactoryBase]} {
    oo::define ::PathFindingNodeCostInfoFactoryBase superclass ::JObject
} else {
oo::class create ::PathFindingNodeCostInfoFactoryBase {
    superclass ::JObject
}
}

oo::define ::PathFindingNodeCostInfoFactoryBase {
    method initDefaults_PathFindingNodeCostInfoFactoryBase {} {
    }
    method initFields_PathFindingNodeCostInfoFactoryBase {} {
        return
    }

    constructor {} {
        my initDefaults_PathFindingNodeCostInfoFactoryBase
        next
        my initFields_PathFindingNodeCostInfoFactoryBase
    }
    

    method create {geographicMapInterface comingFromGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd} {
        ::error [jexception RuntimeException {}]
    }
    

    method getTotalCost {geographicMapInterface comingFromGeographicMapCellPosition geographicMapCellPosition} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase} ::PathFindingNodeCostInfoFactoryBase {::PathFindingNodeCostInfoFactoryBaseInterface}

namespace eval ::PathFindingNodeCostInfoFactoryBase {
    variable NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEValue {}
    variable NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASESet 0
    proc staticGet_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE {} {
        variable NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEValue
        variable NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASESet
        if {!$NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASESet} {
            set NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASESet 1
            set NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEValue [::PathFindingNodeCostInfoFactoryBase new]
        }
        return $NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEValue
    }
    proc staticSet_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE {value} {
        variable NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEValue
        variable NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASESet
        set NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASESet 1
        set NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEValue $value
    }
}


