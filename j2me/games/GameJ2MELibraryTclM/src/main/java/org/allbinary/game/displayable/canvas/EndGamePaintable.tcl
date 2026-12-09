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

if {[info object isa class ::EndGamePaintable]} {
    oo::define ::EndGamePaintable superclass ::Paintable
} else {
oo::class create ::EndGamePaintable {
    superclass ::Paintable
}
}

oo::define ::EndGamePaintable {
    method initDefaults_EndGamePaintable {} {
        my jset gameCanvas {}
    }
    method initFields_EndGamePaintable {} {
        
        return
    }
    
    constructor {gameCanvas} {
        my initDefaults_EndGamePaintable
        next
        my initFields_EndGamePaintable
        my jset gameCanvas $gameCanvas
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        [my jget gameCanvas] paintGameOver $graphics
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.EndGamePaintable} ::EndGamePaintable

namespace eval ::EndGamePaintable {
}


