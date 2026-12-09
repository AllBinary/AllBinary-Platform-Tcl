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
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PCGameInputMapping}

if {[info object isa class ::MotionLaptopGameInputMapping]} {
    oo::define ::MotionLaptopGameInputMapping superclass ::PCGameInputMapping
} else {
oo::class create ::MotionLaptopGameInputMapping {
    superclass ::PCGameInputMapping
}
}

oo::define ::MotionLaptopGameInputMapping {
    method initDefaults_MotionLaptopGameInputMapping {} {
    }
    method initFields_MotionLaptopGameInputMapping {} {
        return
    }

    constructor {} {
        my initDefaults_MotionLaptopGameInputMapping
        next
        my initFields_MotionLaptopGameInputMapping
    }
    

    method getDefault {} {
        return [[::MotionLaptopDefaultGameInputMapping new] getInputMapping]
    }
}
jregisterclass {org.allbinary.game.input.MotionLaptopGameInputMapping} ::MotionLaptopGameInputMapping

namespace eval ::MotionLaptopGameInputMapping {
}


