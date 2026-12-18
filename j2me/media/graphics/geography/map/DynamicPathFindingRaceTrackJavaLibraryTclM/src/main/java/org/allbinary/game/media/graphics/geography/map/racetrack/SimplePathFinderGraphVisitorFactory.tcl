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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PathFinderGraphVisitorFactoryBase}

if {[info object isa class ::SimplePathFinderGraphVisitorFactory]} {
    oo::define ::SimplePathFinderGraphVisitorFactory superclass ::PathFinderGraphVisitorFactoryBase
} else {
oo::class create ::SimplePathFinderGraphVisitorFactory {
    superclass ::PathFinderGraphVisitorFactoryBase
}
}

oo::define ::SimplePathFinderGraphVisitorFactory {
    method initDefaults_SimplePathFinderGraphVisitorFactory {} {
        my variable edgeMinimum minPathWeight maxPathWeight
        set edgeMinimum 0
        set minPathWeight 0
        set maxPathWeight 0
    }
    method initFields_SimplePathFinderGraphVisitorFactory {} {
        
        
        
        return
    }
    
    constructor {edgeMinimum minPathWeight maxPathWeight} {
        my initDefaults_SimplePathFinderGraphVisitorFactory
        next
        my jset edgeMinimum $edgeMinimum
        my jset minPathWeight $minPathWeight
        my jset maxPathWeight $maxPathWeight
    }
    
    method getInstance {args} {
        if {[llength $args] == 1} {
            lassign $args geographicMapInterface
        return [::BasePathFinderGraphVisitor new $geographicMapInterface [my jget edgeMinimum] [my jget minPathWeight] [my jget maxPathWeight]]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.media.graphics.geography.map.racetrack.SimplePathFinderGraphVisitorFactory} ::SimplePathFinderGraphVisitorFactory

namespace eval ::SimplePathFinderGraphVisitorFactory {
}


