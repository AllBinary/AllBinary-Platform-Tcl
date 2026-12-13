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
# package org.allbinary.animation.vector
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Animation}

if {[info object isa class ::LineAnimation]} {
    oo::define ::LineAnimation superclass ::Animation
} else {
oo::class create ::LineAnimation {
    superclass ::Animation
}
}

oo::define ::LineAnimation {
    method initDefaults_LineAnimation {} {
        my jset newLine {}
        my jset tempLine {}
        my jset line {}
    }
    method initFields_LineAnimation {} {
        my jset newLine [jmatrix 0 {INT} 2 2]
        my jset tempLine [[::NullUtil::getInstance] jget NULL_INT_ARRAY_ARRAY]
        my jset line [jmatrix 0 {INT} 2 2]
        return
    }
    
    constructor {basicColor} {
        my initDefaults_LineAnimation
        next
        my initFields_LineAnimation
        my setBasicColorP $basicColor
    }
    
    method init {args} {
        if {[llength $args] == 2} {
            lassign $args x y
        {*}[[my jget newLine] rowCommand 0] set 0 $x
        {*}[[my jget newLine] rowCommand 0] set 1 $y
        {*}[[my jget newLine] rowCommand 1] set 0 $x
        {*}[[my jget newLine] rowCommand 1] set 1 $y
        my jset tempLine [my jget line]
        my jset line [my jget newLine]
        my jset newLine [my jget tempLine]
            return
        }
        return [next {*}$args]
    }
    

    method setPosition {x y z} {
        {*}[[my jget newLine] rowCommand 0] set 0 [{*}[[my jget line] rowCommand 1] get 0]
        {*}[[my jget newLine] rowCommand 0] set 1 [{*}[[my jget line] rowCommand 1] get 1]
        {*}[[my jget newLine] rowCommand 1] set 0 $x
        {*}[[my jget newLine] rowCommand 1] set 1 $y
        my jset tempLine [my jget line]
        my jset line [my jget newLine]
        my jset newLine [my jget tempLine]
    }
    

    method paintXY {graphics x y} {
        set currentLine [my jget line]
        [my jget basicSetColorUtil] setBasicColorP3 $graphics [my getBasicColorP] [my getColor]
        $graphics drawLine [{*}[$currentLine rowCommand 0] get 0] [{*}[$currentLine rowCommand 0] get 1] [{*}[$currentLine rowCommand 1] get 0] [{*}[$currentLine rowCommand 1] get 1]
    }
    

    method nextFrame {} {
    }
    

    method getBasicColorP {} {
        return [my [jsupermethod [self class] getBasicColorP]]
    }
    
    method setBasicColorP {args} {
        if {[llength $args] == 1} {
            lassign $args basicColor
        my [jsupermethod [self class] setBasicColorP] $basicColor
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.animation.vector.LineAnimation} ::LineAnimation {::ColorCompositeInterface ::PositionInterface}

namespace eval ::LineAnimation {
}


