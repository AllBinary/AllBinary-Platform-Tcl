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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ColorFillPaintable}

if {[info object isa class ::OverScanColorFillPaintable]} {
    oo::define ::OverScanColorFillPaintable superclass ::ColorFillPaintable
} else {
oo::class create ::OverScanColorFillPaintable {
    superclass ::ColorFillPaintable
}
}

oo::define ::OverScanColorFillPaintable {
    method initDefaults_OverScanColorFillPaintable {} {
    }
    method initFields_OverScanColorFillPaintable {} {
        return
    }
    
    constructor {basicColor} {
        my initDefaults_OverScanColorFillPaintable
        next $basicColor
        my initFields_OverScanColorFillPaintable
    }
    

    method paint {graphics} {
        $graphics setColor [my jget colorP]
        $graphics fillRect [expr {-[$graphics getClipX]}] [expr {-[$graphics getClipY]}] [jint [expr {[[my jget displayInfoSingleton] getLastWidth] + [jint [expr {[$graphics getClipX] * 2}]]}]] [jint [expr {[[my jget displayInfoSingleton] getLastHeight] + [jint [expr {[$graphics getClipY] * 2}]]}]]
    }
}
jregisterclass {org.allbinary.game.paint.OverScanColorFillPaintable} ::OverScanColorFillPaintable

namespace eval ::OverScanColorFillPaintable {
}


