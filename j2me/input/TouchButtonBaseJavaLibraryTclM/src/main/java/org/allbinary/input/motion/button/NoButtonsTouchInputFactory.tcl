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
# package org.allbinary.input.motion.button

if {[info object isa class ::NoButtonsTouchInputFactory]} {
    oo::define ::NoButtonsTouchInputFactory superclass ::JObject
} else {
oo::class create ::NoButtonsTouchInputFactory {
    superclass ::JObject
}
}

oo::define ::NoButtonsTouchInputFactory {
    method initDefaults_NoButtonsTouchInputFactory {} {
    }
    method initFields_NoButtonsTouchInputFactory {} {
        return
    }

    constructor {} {
        my initDefaults_NoButtonsTouchInputFactory
        next
        my initFields_NoButtonsTouchInputFactory
    }
    
}
jregisterclass {org.allbinary.input.motion.button.NoButtonsTouchInputFactory} ::NoButtonsTouchInputFactory

namespace eval ::NoButtonsTouchInputFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BaseTouchInput new]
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
        return [::NoButtonsTouchInputFactory::staticGet_instance]
    }
}


