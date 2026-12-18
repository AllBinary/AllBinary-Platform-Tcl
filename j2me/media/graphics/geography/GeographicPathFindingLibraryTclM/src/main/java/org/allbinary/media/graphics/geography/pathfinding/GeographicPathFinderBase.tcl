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

if {[info object isa class ::GeographicPathFinderBase]} {
    oo::define ::GeographicPathFinderBase superclass ::JObject
} else {
oo::class create ::GeographicPathFinderBase {
    superclass ::JObject
}
}

oo::define ::GeographicPathFinderBase {
    method initDefaults_GeographicPathFinderBase {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_GeographicPathFinderBase {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_GeographicPathFinderBase
        next
        my initFields_GeographicPathFinderBase
    }
    

    method searchTotalPath {startPathFindingNodeList endPathFindingNodeList totalPaths} {
        ::error [jexception RuntimeException {}]
    }
    

    method searchTotalPathN {startPathFindingNodeList endPathFindingNodeList totalPaths multipassState} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase} ::GeographicPathFinderBase

namespace eval ::GeographicPathFinderBase {
    variable NULL_GEOGRAPHIC_PATH_FINDER_BASEValue {}
    variable NULL_GEOGRAPHIC_PATH_FINDER_BASESet 0
    proc staticGet_NULL_GEOGRAPHIC_PATH_FINDER_BASE {} {
        variable NULL_GEOGRAPHIC_PATH_FINDER_BASEValue
        variable NULL_GEOGRAPHIC_PATH_FINDER_BASESet
        if {!$NULL_GEOGRAPHIC_PATH_FINDER_BASESet} {
            set NULL_GEOGRAPHIC_PATH_FINDER_BASESet 1
            set NULL_GEOGRAPHIC_PATH_FINDER_BASEValue [::GeographicPathFinderBase new]
        }
        return $NULL_GEOGRAPHIC_PATH_FINDER_BASEValue
    }
    proc staticSet_NULL_GEOGRAPHIC_PATH_FINDER_BASE {value} {
        variable NULL_GEOGRAPHIC_PATH_FINDER_BASEValue
        variable NULL_GEOGRAPHIC_PATH_FINDER_BASESet
        set NULL_GEOGRAPHIC_PATH_FINDER_BASESet 1
        set NULL_GEOGRAPHIC_PATH_FINDER_BASEValue $value
    }
}


