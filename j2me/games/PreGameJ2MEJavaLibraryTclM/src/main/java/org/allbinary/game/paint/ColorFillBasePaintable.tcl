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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::ColorFillBasePaintable]} {
    oo::define ::ColorFillBasePaintable superclass ::Paintable
} else {
oo::class create ::ColorFillBasePaintable {
    superclass ::Paintable
}
}

oo::define ::ColorFillBasePaintable {
    method initDefaults_ColorFillBasePaintable {} {
        my variable basicColor colorP
        set basicColor {}
        set colorP 0
    }
    method initFields_ColorFillBasePaintable {} {
        my jset basicColor [[::BasicColorFactory::getInstance] jget WHITE]
        
        return
    }
    
    constructor {basicColor} {
        my initDefaults_ColorFillBasePaintable
        next
        my initFields_ColorFillBasePaintable
        my setBasicColorP $basicColor
    }
    

    method setBasicColorP {basicColor} {
        my jset basicColor $basicColor
        my setColor [junbox [my getBasicColorP] intValue]
    }
    

    method getBasicColorP {} {
        return [my jget basicColor]
    }
    

    method getColor {} {
        return [my jget colorP]
    }
    
    method setColor {args} {
        if {[llength $args] == 1} {
            lassign $args color
        my jset colorP $color
            return
        }
        return [next {*}$args]
    }
    

    method paint {graphics} {
    }
}
jregisterclass {org.allbinary.game.paint.ColorFillBasePaintable} ::ColorFillBasePaintable {::ColorCompositeInterface}

namespace eval ::ColorFillBasePaintable {
}


