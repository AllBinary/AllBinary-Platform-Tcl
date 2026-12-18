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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameCommandCanvas}

if {[info object isa class ::BasicPaintablesCanvas]} {
    oo::define ::BasicPaintablesCanvas superclass ::GameCommandCanvas
} else {
oo::class create ::BasicPaintablesCanvas {
    superclass ::GameCommandCanvas
}
}

oo::define ::BasicPaintablesCanvas {
    method initDefaults_BasicPaintablesCanvas {} {
        my variable paintableArray colorFillPaintable
        set paintableArray {}
        set colorFillPaintable {}
    }
    method initFields_BasicPaintablesCanvas {} {
        
        
        return
    }
    
    constructor {cmdListener name allBinaryGameLayerManager paintableArray} {
        my initDefaults_BasicPaintablesCanvas
        next $cmdListener $name [$allBinaryGameLayerManager getBackgroundBasicColor] [$allBinaryGameLayerManager getForegroundBasicColor]
        my jset paintableArray $paintableArray
        my jset colorFillPaintable [[::ColorFillPaintableFactory::getInstance] getInstance [$allBinaryGameLayerManager getBackgroundBasicColor] false]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        my variable paintableArray
        [my jget colorFillPaintable] paint $graphics
        $graphics setColor [my jget foregroundColor]
        for {set index [jint [expr {[$paintableArray length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            [$paintableArray get $index] paint $graphics
        }
        my [jsupermethod [self class] paint] $graphics
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.BasicPaintablesCanvas} ::BasicPaintablesCanvas

namespace eval ::BasicPaintablesCanvas {
}


