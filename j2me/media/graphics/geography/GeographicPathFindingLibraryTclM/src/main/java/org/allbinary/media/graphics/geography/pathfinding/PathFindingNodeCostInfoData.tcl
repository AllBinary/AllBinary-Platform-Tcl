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

if {[info object isa class ::PathFindingNodeCostInfoData]} {
    oo::define ::PathFindingNodeCostInfoData superclass ::JObject
} else {
oo::class create ::PathFindingNodeCostInfoData {
    superclass ::JObject
}
}

oo::define ::PathFindingNodeCostInfoData {
    method initDefaults_PathFindingNodeCostInfoData {} {
        my variable MAX_TOTAL_COST MAX_NODE_COST
        set MAX_TOTAL_COST 0
        set MAX_NODE_COST 0
    }
    method initFields_PathFindingNodeCostInfoData {} {
        my jset MAX_TOTAL_COST [::Integer::staticGet_MAX_VALUE]
        my jset MAX_NODE_COST [jdiv [::Integer::staticGet_MAX_VALUE] 10000]
        return
    }
    
    
    constructor {} {
        my initDefaults_PathFindingNodeCostInfoData
        next
        my initFields_PathFindingNodeCostInfoData
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData} ::PathFindingNodeCostInfoData

namespace eval ::PathFindingNodeCostInfoData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PathFindingNodeCostInfoData new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::PathFindingNodeCostInfoData::staticGet_instance]
    }
}


