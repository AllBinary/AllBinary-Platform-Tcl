# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.graphics.canvas.transition.progress

if {[info object isa class ::ProgressEndListener]} {
    oo::define ::ProgressEndListener superclass ::JObject
} else {
oo::class create ::ProgressEndListener {
    superclass ::JObject
}
}

oo::define ::ProgressEndListener {
    method initDefaults_ProgressEndListener {} {
    }
    method initFields_ProgressEndListener {} {
        return
    }

    constructor {} {
        my initDefaults_ProgressEndListener
        next
        my initFields_ProgressEndListener
    }
    

    method onEndEvent {} {
    }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.ProgressEndListener} ::ProgressEndListener

namespace eval ::ProgressEndListener {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ProgressEndListener new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
}


