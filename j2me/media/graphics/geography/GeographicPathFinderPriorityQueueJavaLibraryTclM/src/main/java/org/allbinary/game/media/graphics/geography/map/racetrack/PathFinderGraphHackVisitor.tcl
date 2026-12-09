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
# package org.allbinary.game.media.graphics.geography.map.racetrack
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasePathFinderGraphVisitor}

#1.4.2
if {[info object isa class ::PathFinderGraphHackVisitor]} {
    oo::define ::PathFinderGraphHackVisitor superclass ::BasePathFinderGraphVisitor
} else {
oo::class create ::PathFinderGraphHackVisitor {
    superclass ::BasePathFinderGraphVisitor
}
}

oo::define ::PathFinderGraphHackVisitor {
    method initDefaults_PathFinderGraphHackVisitor {} {
    }
    method initFields_PathFinderGraphHackVisitor {} {
        return
    }
    
    constructor {geographicMapInterface edgeMinimum minPathWeight maxPathWeight} {
        my initDefaults_PathFinderGraphHackVisitor
        next $geographicMapInterface $edgeMinimum $minPathWeight $maxPathWeight
        my initFields_PathFinderGraphHackVisitor
    }
    
    method visit {args} {
        if {[llength $args] == 3} {
            lassign $args graph startPathFindingNodeList endPathFindingNodeList
        my fixStart $graph $startPathFindingNodeList
        my fixEnd $graph $endPathFindingNodeList
        my fixOverPassEdges $graph
            return
        }
        return [next {*}$args]
    }
    

    method fixStart {graph startPathFindingNodeList} {
    }
    

    method fixEnd {graph endPathFindingNodeList} {
    }
    

    method fixOverPassEdges {graph} {
    }
    

    method fixPath {startPathFindingNodeList endPathFindingNodeList pathList} {
    }
    

    method removeOverPassEdges {pathList} {
    }
    

    method isValid {graphPath} {
        return false
    }
}
jregisterclass {org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor} ::PathFinderGraphHackVisitor

namespace eval ::PathFinderGraphHackVisitor {
}


