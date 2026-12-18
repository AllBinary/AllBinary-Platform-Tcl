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
        my variable logUtil tsUtil
        set logUtil {}
        set tsUtil {}
    }
    method initFields_HardwareFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tsUtil [::TsUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_HardwareFactory
        next
        my initFields_HardwareFactory
    }
    

    method getInstance {os} {
        my variable tsUtil
        try {
            set operatingSystems [::OperatingSystems::getInstance]
            if {[expr {[$tsUtil compareTo [$os getName] [$operatingSystems jget ANDROID]] == 0}]} {
                return [::AndroidHardware new]
            } elseif {[expr {[$tsUtil compareTo [$os getName] [$operatingSystems jget HARMONY]] == 0}]} {
                return [::AndroidHardware new]
            }
            ::error [jexception Exception [string cat "No Hardware Imp for: " [$os getName]]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put "Ignoring Exception Returning NoHardware" [self] [$commonStrings jget GET_INSTANCE] $e
            return [::NoHardware new]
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


