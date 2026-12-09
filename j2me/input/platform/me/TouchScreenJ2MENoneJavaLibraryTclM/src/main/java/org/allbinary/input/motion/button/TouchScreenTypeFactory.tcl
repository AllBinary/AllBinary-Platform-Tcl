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

if {[info object isa class ::TouchScreenTypeFactory]} {
    oo::define ::TouchScreenTypeFactory superclass ::JObject
} else {
oo::class create ::TouchScreenTypeFactory {
    superclass ::JObject
}
}

oo::define ::TouchScreenTypeFactory {
    method initDefaults_TouchScreenTypeFactory {} {
    }
    method initFields_TouchScreenTypeFactory {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_TouchScreenTypeFactory
        next
        my initFields_TouchScreenTypeFactory
        set touchScreenFactory [::TouchScreenFactory::getInstance]
        $touchScreenFactory setTouch false
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchScreenTypeFactory} ::TouchScreenTypeFactory

namespace eval ::TouchScreenTypeFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TouchScreenTypeFactory new]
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
        return [::TouchScreenTypeFactory::staticGet_instance]
    }
}


