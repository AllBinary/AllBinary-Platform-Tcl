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
# package org.allbinary.graphics.j2me.workarea.canvas

if {[info object isa class ::Grid]} {
    oo::define ::Grid superclass ::JObject
} else {
oo::class create ::Grid {
    superclass ::JObject
}
}

oo::define ::Grid {
    method initDefaults_Grid {} {
        my variable grid isGridOn isGridPossible zoom isChanged
        set grid {}
        set isGridOn false
        set isGridPossible false
        set zoom 0
        set isChanged false
    }
    method initFields_Grid {} {
        
        my jset isGridOn true
        my jset isGridPossible false
        my jset zoom 3
        my jset isChanged true
        return
    }
    
    constructor {args} {
        my initDefaults_Grid
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_Grid_1 {*}$jctorArgs]
                next 
                my initFields_Grid
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs grid
                lappend jctorCalls [list jctor_Grid_2 {*}$jctorArgs]
                next 
                my initFields_Grid
                break
            }
            ::error "No matching Grid constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_Grid_1 {} {
    }
    
    method jctor_Grid_2 {grid} {
        my jset grid [$grid jget grid]
        my showGrid [$grid jget isGridOn]
        my jset isGridPossible [$grid jget isGridPossible]
        my setZoom [$grid getZoom]
    }
    

    method isGridOn {} {
        return [my jget isGridOn]
    }
    

    method isGridPossible {} {
        return [my jget isGridPossible]
    }
    

    method getGrid {} {
        return [my jget grid]
    }
    

    method getZoom {} {
        return [my jget zoom]
    }
    

    method showGrid {value} {
        my jset isGridOn $value
    }
    

    method setZoom {zoom} {
        my jset zoom $zoom
        if {[expr {[my jget zoom] < 1}]} {
            set zoom 1
        }
        my jset isChanged true
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.canvas.Grid} ::Grid

namespace eval ::Grid {
}


