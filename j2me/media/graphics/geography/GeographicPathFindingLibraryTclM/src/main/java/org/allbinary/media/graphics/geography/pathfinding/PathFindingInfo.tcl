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

if {[info object isa class ::PathFindingInfo]} {
    oo::define ::PathFindingInfo superclass ::JObject
} else {
oo::class create ::PathFindingInfo {
    superclass ::JObject
}
}

oo::define ::PathFindingInfo {
    method initDefaults_PathFindingInfo {} {
        my variable pathFinder startPathFindingNodeList endPathFindingNodeList pathFindingNodeCostInfoFactoryInterface
        set pathFinder {}
        set startPathFindingNodeList {}
        set endPathFindingNodeList {}
        set pathFindingNodeCostInfoFactoryInterface {}
    }
    method initFields_PathFindingInfo {} {
        my jset pathFinder [::GeographicPathFinderBase::staticGet_NULL_GEOGRAPHIC_PATH_FINDER_BASE]
        
        
        
        return
    }
    
    constructor {pathFindingNodeCostInfoFactoryInterface startPathFindingNodeList endPathFindingNodeList} {
        my initDefaults_PathFindingInfo
        next
        my initFields_PathFindingInfo
        my jset pathFindingNodeCostInfoFactoryInterface $pathFindingNodeCostInfoFactoryInterface
        my jset startPathFindingNodeList $startPathFindingNodeList
        my jset endPathFindingNodeList $endPathFindingNodeList
    }
    

    method getStartPathFindingNodeList {} {
        return [my jget startPathFindingNodeList]
    }
    

    method getEndPathFindingNodeList {} {
        return [my jget endPathFindingNodeList]
    }
    

    method getPathFinder {} {
        return [my jget pathFinder]
    }
    

    method addStartPathFindingNode {startPathFindingNode} {
        [my jget startPathFindingNodeList] add $startPathFindingNode
    }
    

    method addEndPathFindingNode {endPathFindingNode} {
        [my jget endPathFindingNodeList] add $endPathFindingNode
    }
    

    method setPathFinder {pathFinder} {
        my jset pathFinder $pathFinder
    }
    

    method getPathFindingNodeCostInfoFactoryInterface {} {
        return [my jget pathFindingNodeCostInfoFactoryInterface]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo} ::PathFindingInfo {::PathFindingInfoInterface}

namespace eval ::PathFindingInfo {
    variable NULL_PATH_FINDING_INFOValue {}
    variable NULL_PATH_FINDING_INFOSet 0
    proc staticGet_NULL_PATH_FINDING_INFO {} {
        variable NULL_PATH_FINDING_INFOValue
        variable NULL_PATH_FINDING_INFOSet
        if {!$NULL_PATH_FINDING_INFOSet} {
            set NULL_PATH_FINDING_INFOSet 1
            set NULL_PATH_FINDING_INFOValue [::PathFindingInfo new [::PathFindingNodeCostInfoFactoryBase::staticGet_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE] [[::BasicArrayListUtil::getInstance] getImmutableInstance] [[::BasicArrayListUtil::getInstance] getImmutableInstance]]
        }
        return $NULL_PATH_FINDING_INFOValue
    }
    proc staticSet_NULL_PATH_FINDING_INFO {value} {
        variable NULL_PATH_FINDING_INFOValue
        variable NULL_PATH_FINDING_INFOSet
        set NULL_PATH_FINDING_INFOSet 1
        set NULL_PATH_FINDING_INFOValue $value
    }
}


