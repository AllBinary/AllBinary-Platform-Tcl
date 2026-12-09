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

if {[info object isa class ::LaptopGameInputMapping]} {
    oo::define ::LaptopGameInputMapping superclass ::PCGameInputMapping
} else {
oo::class create ::LaptopGameInputMapping {
    superclass ::PCGameInputMapping
}
}

oo::define ::LaptopGameInputMapping {
    method initDefaults_LaptopGameInputMapping {} {
    }
    method initFields_LaptopGameInputMapping {} {
        return
    }

    constructor {} {
        my initDefaults_LaptopGameInputMapping
        next
        my initFields_LaptopGameInputMapping
    }
    

    method getDefault {} {
        return [[::LaptopDefaultGameInputMapping new] getInputMapping]
    }
}
jregisterclass {org.allbinary.game.input.LaptopGameInputMapping} ::LaptopGameInputMapping

namespace eval ::LaptopGameInputMapping {
}


