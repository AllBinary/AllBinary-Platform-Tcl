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
# package org.allbinary.logic.system.os.android

if {[info object isa class ::AndroidOperatingSystemFactory]} {
    oo::define ::AndroidOperatingSystemFactory superclass ::JObject
} else {
oo::class create ::AndroidOperatingSystemFactory {
    superclass ::JObject
}
}

oo::define ::AndroidOperatingSystemFactory {
    method initDefaults_AndroidOperatingSystemFactory {} {
        my variable logUtil tsUtil
        set logUtil {}
        set tsUtil {}
    }
    method initFields_AndroidOperatingSystemFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tsUtil [::TsUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_AndroidOperatingSystemFactory
        next
        my initFields_AndroidOperatingSystemFactory
    }
    

    method getOperatingSystemInstance {} {
        try {
            set GenericOperatingSystem {}
            set systemProperties [::SystemProperties::getInstance]
            set osName [$systemProperties getName]
            if {[expr {[[my jget tsUtil] compareTo $osName [[::OperatingSystems::getInstance] jget ANDROID]] == 0}]} {
                set GenericOperatingSystem [::AndroidOS new]
            } else {
                if {[[::OperatingSystems::getInstance] isUnknownSpecificOSAllowed]} {
                    set GenericOperatingSystem [::AndroidOS new]
                } else {
                    ::error [jexception Exception [string cat "Specific Android OS Not Supported: " $osName]]
                }
            }
            return $GenericOperatingSystem
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put "Failed to get OperatingSystem returning NoOperatingSystem" [self] [$commonStrings jget GET_INSTANCE] $e
            return [::NoOperatingSystem::staticGet_NO_OPERATING_SYSTEM]
        }
    }
}
jregisterclass {org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory} ::AndroidOperatingSystemFactory

namespace eval ::AndroidOperatingSystemFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AndroidOperatingSystemFactory new]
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
        return [::AndroidOperatingSystemFactory::staticGet_instance]
    }
}


