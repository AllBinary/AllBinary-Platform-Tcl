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
# package org.allbinary.logic.java.bool

if {[info object isa class ::BooleanFactory]} {
    oo::define ::BooleanFactory superclass ::JObject
} else {
oo::class create ::BooleanFactory {
    superclass ::JObject
}
}

oo::define ::BooleanFactory {
    method initDefaults_BooleanFactory {} {
        my variable TRUE FALSE TRUE_STRING FALSE_STRING YES NO
        set TRUE {}
        set FALSE {}
        set TRUE_STRING {}
        set FALSE_STRING {}
        set YES {}
        set NO {}
    }
    method initFields_BooleanFactory {} {
        my jset TRUE true
        my jset FALSE false
        my jset TRUE_STRING [jstr [my jget TRUE]]
        my jset FALSE_STRING [jstr [my jget FALSE]]
        my jset YES "yes"
        my jset NO "no"
        return
    }

    constructor {} {
        my initDefaults_BooleanFactory
        next
        my initFields_BooleanFactory
    }
    
    

    method toStringb {bool} {
        if {$bool} {
            return [my jget TRUE_STRING]
        } else {
            return [my jget FALSE_STRING]
        }
    }
}
jregisterclass {org.allbinary.logic.java.bool.BooleanFactory} ::BooleanFactory

namespace eval ::BooleanFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BooleanFactory new]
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
        return [::BooleanFactory::staticGet_instance]
    }
}


