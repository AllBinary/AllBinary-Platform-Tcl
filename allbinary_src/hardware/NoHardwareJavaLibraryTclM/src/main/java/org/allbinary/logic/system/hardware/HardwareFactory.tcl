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
# package org.allbinary.logic.system.hardware

if {[info object isa class ::HardwareFactory]} {
    oo::define ::HardwareFactory superclass ::JObject
} else {
oo::class create ::HardwareFactory {
    superclass ::JObject
}
}

oo::define ::HardwareFactory {
    method initDefaults_HardwareFactory {} {
        my variable SINGLETON
        set SINGLETON {}
    }
    method initFields_HardwareFactory {} {
        my jset SINGLETON [::NoHardware::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_HardwareFactory
        next
        my initFields_HardwareFactory
    }
    

    method getInstance {os} {
        try {
            return [my jget SINGLETON]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.system.hardware.HardwareFactory} ::HardwareFactory

namespace eval ::HardwareFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::HardwareFactory new]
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
        return [::HardwareFactory::staticGet_instance]
    }
}


