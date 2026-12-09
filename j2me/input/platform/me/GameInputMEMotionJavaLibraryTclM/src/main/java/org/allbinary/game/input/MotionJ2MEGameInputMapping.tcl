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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::J2MEGameInputMapping}

if {[info object isa class ::MotionJ2MEGameInputMapping]} {
    oo::define ::MotionJ2MEGameInputMapping superclass ::J2MEGameInputMapping
} else {
oo::class create ::MotionJ2MEGameInputMapping {
    superclass ::J2MEGameInputMapping
}
}

oo::define ::MotionJ2MEGameInputMapping {
    method initDefaults_MotionJ2MEGameInputMapping {} {
    }
    method initFields_MotionJ2MEGameInputMapping {} {
        return
    }

    constructor {} {
        my initDefaults_MotionJ2MEGameInputMapping
        next
        my initFields_MotionJ2MEGameInputMapping
    }
    

    method getDefault {} {
        return [[::MotionJ2MEDefaultGameInputMapping new] getInputMapping]
    }
}
jregisterclass {org.allbinary.game.input.MotionJ2MEGameInputMapping} ::MotionJ2MEGameInputMapping

namespace eval ::MotionJ2MEGameInputMapping {
}


