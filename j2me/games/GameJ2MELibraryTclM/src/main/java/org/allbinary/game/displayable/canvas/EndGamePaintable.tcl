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
    method initFields_EndGamePaintable {} {
        my jset gameCanvas {}
        
        return
    }
    

    constructor {gameCanvas} {
        next
        my initFields_EndGamePaintable
        my jset gameCanvas $gameCanvas
    }
    

    method paint {graphics} {
        [my jget gameCanvas] paintGameOver $graphics
    }
}

namespace eval ::EndGamePaintable {
}


