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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ProcessPaintable}

if {[info object isa class ::GameCanvasPaintHelper]} {
    oo::define ::GameCanvasPaintHelper superclass ::ProcessPaintable
} else {
oo::class create ::GameCanvasPaintHelper {
    superclass ::ProcessPaintable
}
}

oo::define ::GameCanvasPaintHelper {
    method initDefaults_GameCanvasPaintHelper {} {
        my jset gameCanvas {}
    }
    method initFields_GameCanvasPaintHelper {} {
        
        return
    }
    
    constructor {gameCanvas} {
        my initDefaults_GameCanvasPaintHelper
        next
        my initFields_GameCanvasPaintHelper
        my jset gameCanvas $gameCanvas
    }
    
    method process {args} {
        if {[llength $args] == 0} {
            return
        }
        return [next {*}$args]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        [my jget gameCanvas] draw $graphics
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.GameCanvasPaintHelper} ::GameCanvasPaintHelper

namespace eval ::GameCanvasPaintHelper {
}


