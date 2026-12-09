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

if {[info object isa class ::ProcessPaintableSingletonFactory]} {
    oo::define ::ProcessPaintableSingletonFactory superclass ::JObject
} else {
oo::class create ::ProcessPaintableSingletonFactory {
    superclass ::JObject
}
}

oo::define ::ProcessPaintableSingletonFactory {
    method initDefaults_ProcessPaintableSingletonFactory {} {
    }
    method initFields_ProcessPaintableSingletonFactory {} {
        return
    }
    
    constructor {} {
        my initDefaults_ProcessPaintableSingletonFactory
        next
        my initFields_ProcessPaintableSingletonFactory
    }
    
}
jregisterclass {org.allbinary.graphics.paint.ProcessPaintableSingletonFactory} ::ProcessPaintableSingletonFactory

namespace eval ::ProcessPaintableSingletonFactory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::ProcessPaintable new]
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
        return [::ProcessPaintableSingletonFactory::staticGet_SINGLETON]
    }
}


