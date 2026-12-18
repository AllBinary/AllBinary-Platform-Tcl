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

if {[info object isa class ::PathFindingNodeCostInfo]} {
    oo::define ::PathFindingNodeCostInfo superclass ::JObject
} else {
oo::class create ::PathFindingNodeCostInfo {
    superclass ::JObject
}
}

oo::define ::PathFindingNodeCostInfo {
    method initDefaults_PathFindingNodeCostInfo {} {
        my variable pathFindingNodeCostInfoData costFromStartP costToEndP totalCostP
        set pathFindingNodeCostInfoData {}
        set costFromStartP 0
        set costToEndP 0
        set totalCostP 0
    }
    method initFields_PathFindingNodeCostInfo {} {
        my jset pathFindingNodeCostInfoData [::PathFindingNodeCostInfoData::getInstance]
        
        
        
        return
    }
    
    constructor {costFromStart costToGoal} {
        my initDefaults_PathFindingNodeCostInfo
        next
        my initFields_PathFindingNodeCostInfo
        my jset costFromStartP $costFromStart
        my jset costToEndP $costToGoal
        my setCalculatedTotalCost
    }
    

    method setCostToEnd {costToEnd} {
        my jset costToEndP $costToEnd
    }
    

    method setTotalCost {totalCost} {
        my jset totalCostP $totalCost
    }
    

    method setCalculatedTotalCost {} {
        my variable totalCostP
        my jset totalCostP [jlong [expr {[my jget costFromStartP] + [my jget costToEndP]}]]
        if {[expr {$totalCostP > [[my jget pathFindingNodeCostInfoData] jget MAX_NODE_COST]}]} {
            ::error [jexception Exception "Max Cost Exceeded"]
        }
    }
    

    method setCostFromStart {cost} {
        my jset costFromStartP $cost
    }
    

    method addCostFromStart {cost} {
        my jset costFromStartP [jlong [expr {[my jget costFromStartP] + $cost}]]
    }
    

    method compareTo {pathFindingNodeCostInfo} {
        my variable totalCostP
        if {[expr {$totalCostP < [$pathFindingNodeCostInfo jget totalCostP]}]} {
            return [expr {-1}]
        } elseif {[expr {$totalCostP > [$pathFindingNodeCostInfo jget totalCostP]}]} {
            return 1
        }
        return 0
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [jclassname [self]]
        $stringBuffer append [[::CommonLabels::getInstance] jget COLON_SEP]
        $stringBuffer append "CostFromStart: "
        $stringBuffer appendlong [my jget costFromStartP]
        $stringBuffer append " CostToEnd: "
        $stringBuffer appendlong [my jget costToEndP]
        $stringBuffer append " TotalCost: "
        $stringBuffer appendlong [my jget totalCostP]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo} ::PathFindingNodeCostInfo {::Comparable}

namespace eval ::PathFindingNodeCostInfo {
}


