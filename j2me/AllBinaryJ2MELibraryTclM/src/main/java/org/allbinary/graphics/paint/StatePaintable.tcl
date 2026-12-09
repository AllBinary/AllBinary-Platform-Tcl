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
# package org.allbinary.graphics.paint
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::StatePaintable]} {
    oo::define ::StatePaintable superclass ::Paintable
} else {
oo::class create ::StatePaintable {
    superclass ::Paintable
}
}

oo::define ::StatePaintable {
    method initDefaults_StatePaintable {} {
    }
    method initFields_StatePaintable {} {
        return
    }
    
    constructor {} {
        my initDefaults_StatePaintable
        next
        my initFields_StatePaintable
    }
    

    method setState {state} {
    }
}
jregisterclass {org.allbinary.graphics.paint.StatePaintable} ::StatePaintable {::StateControlledInterface}

namespace eval ::StatePaintable {
}


