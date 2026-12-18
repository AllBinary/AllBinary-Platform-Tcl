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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PathFinderGraphVisitorBase}

if {[info object isa class ::BasePathFinderGraphVisitor]} {
    oo::define ::BasePathFinderGraphVisitor superclass ::PathFinderGraphVisitorBase
} else {
oo::class create ::BasePathFinderGraphVisitor {
    superclass ::PathFinderGraphVisitorBase
}
}

oo::define ::BasePathFinderGraphVisitor {
    method initDefaults_BasePathFinderGraphVisitor {} {
        my variable geographicMapInterface edgeMinimum minPathWeight maxPathWeight
        set geographicMapInterface {}
        set edgeMinimum 0
        set minPathWeight 0
        set maxPathWeight 0
    }
    method initFields_BasePathFinderGraphVisitor {} {
        
        
        
        
        return
    }
    
    constructor {geographicMapInterface edgeMinimum minPathWeight maxPathWeight} {
        my initDefaults_BasePathFinderGraphVisitor
        next
        my jset geographicMapInterface $geographicMapInterface
        my jset edgeMinimum $edgeMinimum
        my jset minPathWeight $minPathWeight
        my jset maxPathWeight $maxPathWeight
    }
    
    method visit {args} {
        if {[llength $args] == 3} {
            lassign $args graph startPathFindingNodeList endPathFindingNodeList
            return
        }
        return [next {*}$args]
    }
    

    method fixPath {startPathFindingNodeList endPathFindingNodeList pathList} {
        for {set index [jint [expr {[$startPathFindingNodeList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set startPathFindingNode [$startPathFindingNodeList get $index]
            $pathList remove [$startPathFindingNode jget geographicMapCellPosition]
            $pathList addAt 0 [$startPathFindingNode jget geographicMapCellPosition]
        }
    }
    

    method isValid {graphPath} {
        if {[expr {[expr {[expr {[[$graphPath getEdgeList] size] > [my jget edgeMinimum]}] && [expr {[$graphPath getWeight] < [my jget maxPathWeight]}]}] && [expr {[$graphPath getWeight] > [my jget minPathWeight]}]}]} {
            return true
        } else {
            return false
        }
    }
    

    method getInvalidReason {graphPath} {
        set stringBuffer [::StringMaker new]
        if {[expr {[[$graphPath getEdgeList] size] < [my jget edgeMinimum]}]} {
            $stringBuffer append [string cat "Ignoring Small: " [jstr [[$graphPath getEdgeList] size]]]
        }
        if {[expr {[$graphPath getWeight] <= [my jget minPathWeight]}]} {
            $stringBuffer append [string cat " Low Weighted Path: " [jstr [$graphPath getWeight]]]
        }
        if {[expr {[$graphPath getWeight] >= [my jget maxPathWeight]}]} {
            $stringBuffer append [string cat " To High Weighted Path: " [jstr [$graphPath getWeight]]]
        }
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.game.media.graphics.geography.map.racetrack.BasePathFinderGraphVisitor} ::BasePathFinderGraphVisitor

namespace eval ::BasePathFinderGraphVisitor {
}


