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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PathFindingNode}

if {[info object isa class ::PathFindingNodeCost]} {
    oo::define ::PathFindingNodeCost superclass ::PathFindingNode
} else {
oo::class create ::PathFindingNodeCost {
    superclass ::PathFindingNode
}
}

oo::define ::PathFindingNodeCost {
    method initDefaults_PathFindingNodeCost {} {
        my variable commonSeps pathFindingNodeCostInfoP
        set commonSeps {}
        set pathFindingNodeCostInfoP {}
    }
    method initFields_PathFindingNodeCost {} {
        my jset commonSeps [::CommonSeps::getInstance]
        
        return
    }
    
    constructor {parent geographicMapCellPosition pathFindingNodeCostInfo} {
        my initDefaults_PathFindingNodeCost
        next $parent $geographicMapCellPosition
        my initFields_PathFindingNodeCost
        my jset pathFindingNodeCostInfoP $pathFindingNodeCostInfo
        if {[expr {[my jget geographicMapCellPosition] eq {}}]} {
            ::error [jexception Exception "No GeographicMapCellPosition"]
        }
        if {[expr {[my getPathFindingNodeCostInfo] eq {}}]} {
            ::error [jexception Exception "No PathFindingNodeCostInfo"]
        }
    }
    

    method getPathFindingNodeCostInfo {} {
        return [my jget pathFindingNodeCostInfoP]
    }
    

    method setPathFindingNodeCostInfo {pathFindingNodeCostInfo} {
        my jset pathFindingNodeCostInfoP $pathFindingNodeCostInfo
    }
    

    method compareTo {pathFindingNodeCost} {
        return [[my jget pathFindingNodeCostInfoP] compareTo [$pathFindingNodeCost jget pathFindingNodeCostInfoP]]
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [jclassname [self]]
        $stringBuffer append [[::CommonLabels::getInstance] jget COLON_SEP]
        $stringBuffer append [jstr [my getPathFindingNodeCostInfo]]
        $stringBuffer append " Path: "
        $stringBuffer append [jstr [my jget geographicMapCellPosition]]
        set pathFindingNode [my jget parent]
        while {[expr {$pathFindingNode ne {}}]} {
            $stringBuffer append [jstr [$pathFindingNode jget geographicMapCellPosition]]
            $stringBuffer append [[my jget commonSeps] jget SPACE]
            set pathFindingNode [$pathFindingNode jget parent]
        }
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCost} ::PathFindingNodeCost {::Comparable}

namespace eval ::PathFindingNodeCost {
    variable NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYValue {}
    variable NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYSet 0
    proc staticGet_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY {} {
        variable NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYValue
        variable NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYSet
        if {!$NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYSet} {
            set NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYSet 1
            set NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYValue [jarrayof 0 {jarray 0 {}}]
        }
        return $NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYValue
    }
    proc staticSet_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY {value} {
        variable NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYValue
        variable NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYSet
        set NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYSet 1
        set NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYValue $value
    }
}


