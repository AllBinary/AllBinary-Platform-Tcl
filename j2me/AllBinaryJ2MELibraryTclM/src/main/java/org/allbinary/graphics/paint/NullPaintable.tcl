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

if {[info object isa class ::NullPaintable]} {
    oo::define ::NullPaintable superclass ::Paintable
} else {
oo::class create ::NullPaintable {
    superclass ::Paintable
}
}

oo::define ::NullPaintable {
    method initDefaults_NullPaintable {} {
    }
    method initFields_NullPaintable {} {
        return
    }
    
    constructor {} {
        my initDefaults_NullPaintable
        next
        my initFields_NullPaintable
    }
    
}
jregisterclass {org.allbinary.graphics.paint.NullPaintable} ::NullPaintable

namespace eval ::NullPaintable {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::NullPaintable new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::NullPaintable::staticGet_SINGLETON]
    }
}


