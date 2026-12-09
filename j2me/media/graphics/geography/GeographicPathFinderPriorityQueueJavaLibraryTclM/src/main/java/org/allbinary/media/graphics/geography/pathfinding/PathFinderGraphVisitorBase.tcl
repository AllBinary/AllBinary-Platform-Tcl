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

#1.4.2
if {[info object isa class ::PathFinderGraphVisitorBase]} {
    oo::define ::PathFinderGraphVisitorBase superclass ::JObject
} else {
oo::class create ::PathFinderGraphVisitorBase {
    superclass ::JObject
}
}

oo::define ::PathFinderGraphVisitorBase {
    method initDefaults_PathFinderGraphVisitorBase {} {
    }
    method initFields_PathFinderGraphVisitorBase {} {
        return
    }

    constructor {} {
        my initDefaults_PathFinderGraphVisitorBase
        next
        my initFields_PathFinderGraphVisitorBase
    }
    

    method visit {graph startPathFindingNodeList endPathFindingNodeList} {
        ::error [jexception RuntimeException {}]
    }
    

    method fixPath {startPathFindingNodeList endPathFindingNodeList pathList} {
        ::error [jexception RuntimeException {}]
    }
    

    method isValid {graphPath} {
        ::error [jexception RuntimeException {}]
    }
    

    method getInvalidReason {graphPath} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorBase} ::PathFinderGraphVisitorBase

namespace eval ::PathFinderGraphVisitorBase {
}


