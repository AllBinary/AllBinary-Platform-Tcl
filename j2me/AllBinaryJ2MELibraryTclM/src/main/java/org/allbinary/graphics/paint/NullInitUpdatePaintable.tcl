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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InitUpdatePaintable}

if {[info object isa class ::NullInitUpdatePaintable]} {
    oo::define ::NullInitUpdatePaintable superclass ::InitUpdatePaintable
} else {
oo::class create ::NullInitUpdatePaintable {
    superclass ::InitUpdatePaintable
}
}

oo::define ::NullInitUpdatePaintable {
    method initDefaults_NullInitUpdatePaintable {} {
    }
    method initFields_NullInitUpdatePaintable {} {
        return
    }
    
    constructor {} {
        my initDefaults_NullInitUpdatePaintable
        next
        my initFields_NullInitUpdatePaintable
    }
    
}
jregisterclass {org.allbinary.graphics.paint.NullInitUpdatePaintable} ::NullInitUpdatePaintable

namespace eval ::NullInitUpdatePaintable {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::NullInitUpdatePaintable new]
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
        return [::NullInitUpdatePaintable::staticGet_SINGLETON]
    }
}


