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
# package org.allbinary.input.motion.button

if {[info object isa class ::TouchScreenTypesFactory]} {
    oo::define ::TouchScreenTypesFactory superclass ::JObject
} else {
oo::class create ::TouchScreenTypesFactory {
    superclass ::JObject
}
}

oo::define ::TouchScreenTypesFactory {
    method initDefaults_TouchScreenTypesFactory {} {
        my variable FINGER NOTOUCH STYLUS UNDEFINED
        set FINGER {}
        set NOTOUCH {}
        set STYLUS {}
        set UNDEFINED {}
    }
    method initFields_TouchScreenTypesFactory {} {
        my jset FINGER [::TouchScreenType new "Finger"]
        my jset NOTOUCH [::TouchScreenType new "No Touch"]
        my jset STYLUS [::TouchScreenType new "Stylus"]
        my jset UNDEFINED [::TouchScreenType new "Undefined"]
        return
    }

    constructor {} {
        my initDefaults_TouchScreenTypesFactory
        next
        my initFields_TouchScreenTypesFactory
    }
    
}
jregisterclass {org.allbinary.input.motion.button.TouchScreenTypesFactory} ::TouchScreenTypesFactory

namespace eval ::TouchScreenTypesFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TouchScreenTypesFactory new]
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
        return [::TouchScreenTypesFactory::staticGet_instance]
    }
}


