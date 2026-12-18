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
# package org.allbinary.animation.transition.shake

if {[info object isa class ::ShakeEventFactory]} {
    oo::define ::ShakeEventFactory superclass ::JObject
} else {
oo::class create ::ShakeEventFactory {
    superclass ::JObject
}
}

oo::define ::ShakeEventFactory {
    method initDefaults_ShakeEventFactory {} {
        my variable MICRO SMALL MEDIUM LARGE
        set MICRO {}
        set SMALL {}
        set MEDIUM {}
        set LARGE {}
    }
    method initFields_ShakeEventFactory {} {
        my jset MICRO [::ShakeEvent new]
        my jset SMALL [::ShakeEvent new]
        my jset MEDIUM [::ShakeEvent new]
        my jset LARGE [::ShakeEvent new]
        return
    }

    constructor {} {
        my initDefaults_ShakeEventFactory
        next
        my initFields_ShakeEventFactory
    }
    
    

    method init {} {
    }
}
jregisterclass {org.allbinary.animation.transition.shake.ShakeEventFactory} ::ShakeEventFactory

namespace eval ::ShakeEventFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ShakeEventFactory new]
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
        return [::ShakeEventFactory::staticGet_instance]
    }
}


