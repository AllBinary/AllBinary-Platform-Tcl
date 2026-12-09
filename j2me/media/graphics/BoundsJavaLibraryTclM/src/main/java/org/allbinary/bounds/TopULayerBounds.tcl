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
# package org.allbinary.bounds
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LayerBounds}

if {[info object isa class ::TopULayerBounds]} {
    oo::define ::TopULayerBounds superclass ::LayerBounds
} else {
oo::class create ::TopULayerBounds {
    superclass ::LayerBounds
}
}

oo::define ::TopULayerBounds {
    method initDefaults_TopULayerBounds {} {
    }
    method initFields_TopULayerBounds {} {
        return
    }
    
    constructor {rectangle} {
        my initDefaults_TopULayerBounds
        next $rectangle
        my initFields_TopULayerBounds
    }
    

    method visit {boundsVisitorInterface} {
        if {[expr {[$boundsVisitorInterface getX] > [[my jget rectangle] getMaxX]}]} {
            $boundsVisitorInterface maxX
        }
        if {[expr {[$boundsVisitorInterface getX] < [[[my jget rectangle] getPoint] getX]}]} {
            $boundsVisitorInterface minX
        }
        if {[expr {[$boundsVisitorInterface getY] < [[[my jget rectangle] getPoint] getY]}]} {
            $boundsVisitorInterface minY
        }
    }
}
jregisterclass {org.allbinary.bounds.TopULayerBounds} ::TopULayerBounds

namespace eval ::TopULayerBounds {
}


