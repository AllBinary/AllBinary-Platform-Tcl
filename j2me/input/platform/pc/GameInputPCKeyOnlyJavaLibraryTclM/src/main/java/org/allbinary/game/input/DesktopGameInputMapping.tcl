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

if {[info object isa class ::DesktopGameInputMapping]} {
    oo::define ::DesktopGameInputMapping superclass ::PCGameInputMapping
} else {
oo::class create ::DesktopGameInputMapping {
    superclass ::PCGameInputMapping
}
}

oo::define ::DesktopGameInputMapping {
    method initDefaults_DesktopGameInputMapping {} {
    }
    method initFields_DesktopGameInputMapping {} {
        return
    }

    constructor {} {
        my initDefaults_DesktopGameInputMapping
        next
        my initFields_DesktopGameInputMapping
    }
    

    method getDefault {} {
        return [[::DesktopDefaultGameInputMapping new] getInputMapping]
    }
}
jregisterclass {org.allbinary.game.input.DesktopGameInputMapping} ::DesktopGameInputMapping

namespace eval ::DesktopGameInputMapping {
}


