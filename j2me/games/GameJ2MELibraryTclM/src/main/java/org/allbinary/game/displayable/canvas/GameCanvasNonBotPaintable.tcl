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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::GameCanvasNonBotPaintable]} {
    oo::define ::GameCanvasNonBotPaintable superclass ::Paintable
} else {
oo::class create ::GameCanvasNonBotPaintable {
    superclass ::Paintable
}
}

oo::define ::GameCanvasNonBotPaintable {
    method initDefaults_GameCanvasNonBotPaintable {} {
        my jset gameCanvas {}
    }
    method initFields_GameCanvasNonBotPaintable {} {
        
        return
    }
    
    constructor {gameCanvas} {
        my initDefaults_GameCanvasNonBotPaintable
        next
        my initFields_GameCanvasNonBotPaintable
        my jset gameCanvas $gameCanvas
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        [my jget gameCanvas] nonBotPaint $graphics
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.GameCanvasNonBotPaintable} ::GameCanvasNonBotPaintable

namespace eval ::GameCanvasNonBotPaintable {
}


