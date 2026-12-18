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
# package org.allbinary.logic.math

if {[info object isa class ::ScaleFactorFactory]} {
    oo::define ::ScaleFactorFactory superclass ::JObject
} else {
oo::class create ::ScaleFactorFactory {
    superclass ::JObject
}
}

oo::define ::ScaleFactorFactory {
    method initDefaults_ScaleFactorFactory {} {
        my variable DEFAULT_SCALE_FACTOR DEFAULT_SCALE_VALUE
        set DEFAULT_SCALE_FACTOR 0
        set DEFAULT_SCALE_VALUE 0
    }
    method initFields_ScaleFactorFactory {} {
        my jset DEFAULT_SCALE_FACTOR 10
        my jset DEFAULT_SCALE_VALUE 1024
        return
    }

    constructor {} {
        my initDefaults_ScaleFactorFactory
        next
        my initFields_ScaleFactorFactory
    }
    
}
jregisterclass {org.allbinary.logic.math.ScaleFactorFactory} ::ScaleFactorFactory

namespace eval ::ScaleFactorFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ScaleFactorFactory new]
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
        return [::ScaleFactorFactory::staticGet_instance]
    }
}


