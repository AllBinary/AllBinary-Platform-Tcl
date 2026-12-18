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
# package org.allbinary.game.paint
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ColorFillBasePaintable}

if {[info object isa class ::ColorFillPaintable]} {
    oo::define ::ColorFillPaintable superclass ::ColorFillBasePaintable
} else {
oo::class create ::ColorFillPaintable {
    superclass ::ColorFillBasePaintable
}
}

oo::define ::ColorFillPaintable {
    method initDefaults_ColorFillPaintable {} {
        my variable displayInfoSingleton
        set displayInfoSingleton {}
    }
    method initFields_ColorFillPaintable {} {
        my jset displayInfoSingleton [::DisplayInfoSingleton::getInstance]
        return
    }
    
    constructor {basicColor} {
        my initDefaults_ColorFillPaintable
        next $basicColor
        my initFields_ColorFillPaintable
    }
    

    method paint {graphics} {
        my variable displayInfoSingleton
        $graphics setColor [my jget colorP]
        $graphics fillRect 0 0 [$displayInfoSingleton getLastWidth] [$displayInfoSingleton getLastHeight]
    }
}
jregisterclass {org.allbinary.game.paint.ColorFillPaintable} ::ColorFillPaintable

namespace eval ::ColorFillPaintable {
}


