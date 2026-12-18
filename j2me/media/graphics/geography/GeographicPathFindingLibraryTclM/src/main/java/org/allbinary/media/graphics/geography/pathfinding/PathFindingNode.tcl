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

if {[info object isa class ::PathFindingNode]} {
    oo::define ::PathFindingNode superclass ::JObject
} else {
oo::class create ::PathFindingNode {
    superclass ::JObject
}
}

oo::define ::PathFindingNode {
    method initDefaults_PathFindingNode {} {
        my variable parent geographicMapCellPosition
        set parent {}
        set geographicMapCellPosition {}
    }
    method initFields_PathFindingNode {} {
        my jset parent [[::NullUtil::getInstance] jget NULL_OBJECT]
        my jset geographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        return
    }
    
    constructor {parent geographicMapCellPosition} {
        my initDefaults_PathFindingNode
        next
        my initFields_PathFindingNode
        my jset parent $parent
        my setGeographicMapCellPositionP $geographicMapCellPosition
        if {[expr {[my jget geographicMapCellPosition] eq [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            ::error [jexception Exception "No GeographicMapCellPosition"]
        }
    }
    

    method getParentP {} {
        return [my jget parent]
    }
    

    method setGeographicMapCellPositionP {geographicMapCellPosition} {
        my jset geographicMapCellPosition $geographicMapCellPosition
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [jclassname [self]]
        $stringBuffer append [[::CommonLabels::getInstance] jget COLON_SEP]
        $stringBuffer append " Path: "
        $stringBuffer append [jstr [my jget geographicMapCellPosition]]
        set pathFindingNode [my getParentP]
        while {[expr {$pathFindingNode ne {}}]} {
            $stringBuffer append [jstr [$pathFindingNode jget geographicMapCellPosition]]
            $stringBuffer append [[::CommonSeps::getInstance] jget SPACE]
            set pathFindingNode [$pathFindingNode getParentP]
        }
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathFindingNode} ::PathFindingNode

namespace eval ::PathFindingNode {
}


