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
# package org.allbinary.logic.system.os.windows

if {[info object isa class ::WindowsOperatingSystemFactory]} {
    oo::define ::WindowsOperatingSystemFactory superclass ::JObject
} else {
oo::class create ::WindowsOperatingSystemFactory {
    superclass ::JObject
}
}

oo::define ::WindowsOperatingSystemFactory {
    method initDefaults_WindowsOperatingSystemFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_WindowsOperatingSystemFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_WindowsOperatingSystemFactory
        next
        my initFields_WindowsOperatingSystemFactory
    }
    

    method getOperatingSystemInstance {} {
        try {
            set operatingSystems [::OperatingSystems::getInstance]
            set osName [[::SystemProperties::getInstance] getName]
            set operatingSystemInterface {}
            if {[expr {[jcompareto $osName [$operatingSystems jget WINDOWS_NT]] == 0}]} {
                set operatingSystemInterface [::WindowsOS new]
            } elseif {[expr {[jcompareto $osName [$operatingSystems jget WINDOWS_10]] == 0}]} {
                set operatingSystemInterface [::WindowsOS new]
            } elseif {[expr {[jcompareto $osName [$operatingSystems jget WINDOWS_11]] == 0}]} {
                set operatingSystemInterface [::WindowsOS new]
            } elseif {[expr {[jcompareto $osName [$operatingSystems jget WINDOWS2000]] == 0}]} {
                set operatingSystemInterface [::WindowsOS new]
            } elseif {[expr {[jcompareto $osName [$operatingSystems jget WINDOWS_XP]] == 0}]} {
                set operatingSystemInterface [::WindowsOS new]
            } elseif {[expr {[jcompareto $osName [$operatingSystems jget WINDOWS_VISTA]] == 0}]} {
                set operatingSystemInterface [::WindowsOS new]
            } else {
                if {[$operatingSystems isUnknownSpecificOSAllowed]} {
                    set operatingSystemInterface [::WindowsOS new]
                } else {
                    ::error [jexception Exception [string cat "Specific Windows OS Not Supported: " $osName]]
                }
            }
            return $operatingSystemInterface
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget FACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            return [::NoOperatingSystem::staticGet_NO_OPERATING_SYSTEM]
        }
    }
}
jregisterclass {org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory} ::WindowsOperatingSystemFactory

namespace eval ::WindowsOperatingSystemFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::WindowsOperatingSystemFactory new]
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
        return [::WindowsOperatingSystemFactory::staticGet_instance]
    }
}


