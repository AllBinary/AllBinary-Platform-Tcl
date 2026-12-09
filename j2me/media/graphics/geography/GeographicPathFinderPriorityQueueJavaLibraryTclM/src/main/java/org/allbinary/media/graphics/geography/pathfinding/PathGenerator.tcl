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

if {[info object isa class ::PathGenerator]} {
    oo::define ::PathGenerator superclass ::JObject
} else {
oo::class create ::PathGenerator {
    superclass ::JObject
}
}

oo::define ::PathGenerator {
    method initDefaults_PathGenerator {} {
    }
    method initFields_PathGenerator {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_PathGenerator
        next
        my initFields_PathGenerator
    }
    

    method init {geographicMapInterface totalPaths} {
    }
    

    method getInstanceNoCache {geographicMapInterface pathFindingInfo totalPaths} {
        set geographicMapCellPositionBasicArrayList [my create $geographicMapInterface $pathFindingInfo $totalPaths]
        return $geographicMapCellPositionBasicArrayList
    }
    

    method createList {geographicMapInterface geographicMapCellHistory pathFindingInfo totalPaths} {
        ::error [jexception RuntimeException {}]
    }
    

    method create {geographicMapInterface pathFindingInfo totalPaths} {
        set startPathFindingNodeList [$pathFindingInfo getStartPathFindingNodeList]
        set endPathFindingNodeList [$pathFindingInfo getEndPathFindingNodeList]
        set geographicPathFinderInterface [$pathFindingInfo getPathFinder]
        set geographicMapCellPositionBasicArrayList [$geographicPathFinderInterface searchTotalPath $startPathFindingNodeList $endPathFindingNodeList $totalPaths]
        return $geographicMapCellPositionBasicArrayList
    }
    

    method createN {geographicMapInterface pathFindingInfo totalPaths multipassState} {
        set startPathFindingNodeList [$pathFindingInfo getStartPathFindingNodeList]
        set endPathFindingNodeList [$pathFindingInfo getEndPathFindingNodeList]
        set geographicPathFinderInterface [$pathFindingInfo getPathFinder]
        set geographicMapCellPositionBasicArrayList [$geographicPathFinderInterface searchTotalPathN $startPathFindingNodeList $endPathFindingNodeList $totalPaths $multipassState]
        return $geographicMapCellPositionBasicArrayList
    }
    

    method isValid {pathList geographicMapCellHistory} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathGenerator} ::PathGenerator {::PathGeneratorInterface}

namespace eval ::PathGenerator {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::PathGenerator new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::PathGenerator::staticGet_SINGLETON]
    }
}


