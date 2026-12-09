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
# package org.allbinary.canvas

if {[info object isa class ::Processor]} {
    oo::define ::Processor superclass ::JObject
} else {
oo::class create ::Processor {
    superclass ::JObject
}
}

oo::define ::Processor {
    method initDefaults_Processor {} {
    }
    method initFields_Processor {} {
        return
    }

    constructor {} {
        my initDefaults_Processor
        next
        my initFields_Processor
    }
    
    

    method process {} {
    }
    

    method processt {timeDelta} {
    }
}
jregisterclass {org.allbinary.canvas.Processor} ::Processor

namespace eval ::Processor {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::Processor new]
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
        return [::Processor::staticGet_SINGLETON]
    }
}


