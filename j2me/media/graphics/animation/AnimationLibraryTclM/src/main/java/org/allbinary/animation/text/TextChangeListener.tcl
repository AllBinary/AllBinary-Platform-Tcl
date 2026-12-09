# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.animation.text

if {[info object isa class ::TextChangeListener]} {
    oo::define ::TextChangeListener superclass ::JObject
} else {
oo::class create ::TextChangeListener {
    superclass ::JObject
}
}

oo::define ::TextChangeListener {
    method initDefaults_TextChangeListener {} {
    }
    method initFields_TextChangeListener {} {
        return
    }

    constructor {} {
        my initDefaults_TextChangeListener
        next
        my initFields_TextChangeListener
    }
    
    

    method onMeasure {} {
    }
}
jregisterclass {org.allbinary.animation.text.TextChangeListener} ::TextChangeListener

namespace eval ::TextChangeListener {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TextChangeListener new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::TextChangeListener::staticGet_instance]
    }
}


