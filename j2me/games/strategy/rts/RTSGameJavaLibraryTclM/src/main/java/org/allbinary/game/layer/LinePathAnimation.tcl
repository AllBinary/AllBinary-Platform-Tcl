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

if {[info object isa class ::LinePathAnimation]} {
    oo::define ::LinePathAnimation superclass ::JObject
} else {
oo::class create ::LinePathAnimation {
    superclass ::JObject
}
}

oo::define ::LinePathAnimation {
    method initDefaults_LinePathAnimation {} {
    }
    method initFields_LinePathAnimation {} {
        return
    }

    constructor {} {
        my initDefaults_LinePathAnimation
        next
        my initFields_LinePathAnimation
    }
    
    

    method paint {graphics point nextPoint tiledLayer} {
        $graphics drawLine [$nextPoint getX] [$nextPoint getY] [$point getX] [$point getY]
    }
}
jregisterclass {org.allbinary.game.layer.LinePathAnimation} ::LinePathAnimation

namespace eval ::LinePathAnimation {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LinePathAnimation new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::LinePathAnimation::staticGet_instance]
    }
}


