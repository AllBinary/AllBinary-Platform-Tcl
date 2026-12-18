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
# package org.allbinary.logic.system.os

if {[info object isa class ::OperatingSystemFactory]} {
    oo::define ::OperatingSystemFactory superclass ::JObject
} else {
oo::class create ::OperatingSystemFactory {
    superclass ::JObject
}
}

oo::define ::OperatingSystemFactory {
    method initDefaults_OperatingSystemFactory {} {
        my variable logUtil genericOperatingSystem
        set logUtil {}
        set genericOperatingSystem {}
    }
    method initFields_OperatingSystemFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset genericOperatingSystem [::NoOperatingSystem::staticGet_NO_OPERATING_SYSTEM]
        return
    }
    
    
    constructor {} {
        my initDefaults_OperatingSystemFactory
        next
        my initFields_OperatingSystemFactory
    }
    

    method getOperatingSystemInstance {} {
        my variable logUtil genericOperatingSystem
        set commonStrings [::CommonStrings::getInstance]
        try {
            set osString [jstr [[[::StringMaker new] append "OperatingSystem Info: "] append [jstr $genericOperatingSystem]]]
            puts [jstr $osString]
            $logUtil putF $osString [self] [$commonStrings jget GET_INSTANCE]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
        }
        return $genericOperatingSystem
    }
}
jregisterclass {org.allbinary.logic.system.os.OperatingSystemFactory} ::OperatingSystemFactory

namespace eval ::OperatingSystemFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OperatingSystemFactory new]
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
        return [::OperatingSystemFactory::staticGet_instance]
    }
}


