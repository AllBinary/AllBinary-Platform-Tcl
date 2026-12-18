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
# package org.allbinary.business.context.configuration

if {[info object isa class ::ContextConfigurationData]} {
    oo::define ::ContextConfigurationData superclass ::JObject
} else {
oo::class create ::ContextConfigurationData {
    superclass ::JObject
}
}

oo::define ::ContextConfigurationData {
    method initDefaults_ContextConfigurationData {} {
        my variable NAME UNCRYPTED_EXTENSION ENCRYPTED_EXTENSION
        set NAME {}
        set UNCRYPTED_EXTENSION {}
        set ENCRYPTED_EXTENSION {}
    }
    method initFields_ContextConfigurationData {} {
        my jset NAME "CONTEXT_CONFIGURATION_NAME"
        my jset UNCRYPTED_EXTENSION [[::CommonDataFileStrings::getInstance] jget UNCRYPTED_EXTENSION]
        my jset ENCRYPTED_EXTENSION [[::CommonDataFileStrings::getInstance] jget ENCRYPTED_EXTENSION]
        return
    }
    
    
    constructor {} {
        my initDefaults_ContextConfigurationData
        next
        my initFields_ContextConfigurationData
    }
}
jregisterclass {org.allbinary.business.context.configuration.ContextConfigurationData} ::ContextConfigurationData

namespace eval ::ContextConfigurationData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ContextConfigurationData new]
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
        return [::ContextConfigurationData::staticGet_instance]
    }
}


