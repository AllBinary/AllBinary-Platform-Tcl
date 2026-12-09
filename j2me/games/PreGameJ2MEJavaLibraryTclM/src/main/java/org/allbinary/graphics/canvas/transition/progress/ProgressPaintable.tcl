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
# package org.allbinary.graphics.canvas.transition.progress
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::ProgressPaintable]} {
    oo::define ::ProgressPaintable superclass ::Paintable
} else {
oo::class create ::ProgressPaintable {
    superclass ::Paintable
}
}

oo::define ::ProgressPaintable {
    method initDefaults_ProgressPaintable {} {
        my jset progressCanvas {}
    }
    method initFields_ProgressPaintable {} {
        
        return
    }
    
    constructor {progressCanvas} {
        my initDefaults_ProgressPaintable
        next
        my initFields_ProgressPaintable
        my jset progressCanvas $progressCanvas
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        [my jget progressCanvas] paint2 $graphics
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.ProgressPaintable} ::ProgressPaintable

namespace eval ::ProgressPaintable {
}


