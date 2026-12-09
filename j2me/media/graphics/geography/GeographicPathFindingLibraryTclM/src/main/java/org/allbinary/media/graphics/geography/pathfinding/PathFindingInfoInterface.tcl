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

if {[info object isa class ::PathFindingInfoInterface]} {
    oo::define ::PathFindingInfoInterface superclass ::JObject
} else {
oo::class create ::PathFindingInfoInterface {
    superclass ::JObject
}
}

oo::define ::PathFindingInfoInterface {
    method initDefaults_PathFindingInfoInterface {} {
    }
    method initFields_PathFindingInfoInterface {} {
        return
    }
    

    method getStartPathFindingNodeList {} {
        ::error [jexception AbstractMethodError getStartPathFindingNodeList]
    }
    

    method getEndPathFindingNodeList {} {
        ::error [jexception AbstractMethodError getEndPathFindingNodeList]
    }
    

    method getPathFinder {} {
        ::error [jexception AbstractMethodError getPathFinder]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathFindingInfoInterface} ::PathFindingInfoInterface

namespace eval ::PathFindingInfoInterface {
}


