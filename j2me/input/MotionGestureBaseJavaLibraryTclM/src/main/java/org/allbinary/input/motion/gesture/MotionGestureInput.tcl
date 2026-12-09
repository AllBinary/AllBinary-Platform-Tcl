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
# package org.allbinary.input.motion.gesture
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Input}

if {[info object isa class ::MotionGestureInput]} {
    oo::define ::MotionGestureInput superclass ::Input
} else {
oo::class create ::MotionGestureInput {
    superclass ::Input
}
}

oo::define ::MotionGestureInput {
    method initDefaults_MotionGestureInput {} {
    }
    method initFields_MotionGestureInput {} {
        return
    }
    
    constructor {id name} {
        my initDefaults_MotionGestureInput
        next $id $name
        my initFields_MotionGestureInput
        set inputFactory [::InputFactory::getInstance]
        $inputFactory add [my getId] [self]
    }
}
jregisterclass {org.allbinary.input.motion.gesture.MotionGestureInput} ::MotionGestureInput

namespace eval ::MotionGestureInput {
}


