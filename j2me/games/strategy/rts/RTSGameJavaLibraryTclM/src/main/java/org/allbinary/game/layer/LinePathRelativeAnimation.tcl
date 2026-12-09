# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LinePathAnimation}

if {[info object isa class ::LinePathRelativeAnimation]} {
    oo::define ::LinePathRelativeAnimation superclass ::LinePathAnimation
} else {
oo::class create ::LinePathRelativeAnimation {
    superclass ::LinePathAnimation
}
}

oo::define ::LinePathRelativeAnimation {
    method initDefaults_LinePathRelativeAnimation {} {
    }
    method initFields_LinePathRelativeAnimation {} {
        return
    }

    constructor {} {
        my initDefaults_LinePathRelativeAnimation
        next
        my initFields_LinePathRelativeAnimation
    }
    
    
    method paint {args} {
        if {[llength $args] == 4} {
            lassign $args graphics point nextPoint tiledLayer
        $graphics drawLine [jint [expr {[$nextPoint getX] - [$tiledLayer getXP]}]] [jint [expr {[$nextPoint getY] - [$tiledLayer getYP]}]] [jint [expr {[$point getX] - [$tiledLayer getXP]}]] [jint [expr {[$point getY] - [$tiledLayer getYP]}]]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.layer.LinePathRelativeAnimation} ::LinePathRelativeAnimation

namespace eval ::LinePathRelativeAnimation {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::LinePathRelativeAnimation new]
        }
        return $instanceCValue
    }
    proc staticSet_instanceC {value} {
        variable instanceCValue
        variable instanceCSet
        set instanceCSet 1
        set instanceCValue $value
    }
    proc getInstance {} {
        return [::LinePathRelativeAnimation::staticGet_instanceC]
    }
}


