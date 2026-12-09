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

if {[info object isa class ::InitUpdatePaintable]} {
    oo::define ::InitUpdatePaintable superclass ::Paintable
} else {
oo::class create ::InitUpdatePaintable {
    superclass ::Paintable
}
}

oo::define ::InitUpdatePaintable {
    method initDefaults_InitUpdatePaintable {} {
    }
    method initFields_InitUpdatePaintable {} {
        return
    }
    
    constructor {} {
        my initDefaults_InitUpdatePaintable
        next
        my initFields_InitUpdatePaintable
    }
    

    method init {} {
    }
    

    method update {} {
    }
}
jregisterclass {org.allbinary.graphics.paint.InitUpdatePaintable} ::InitUpdatePaintable {::InitUpdatePaintableInterface}

namespace eval ::InitUpdatePaintable {
}


