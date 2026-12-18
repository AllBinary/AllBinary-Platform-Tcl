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
# package org.allbinary.logic.communication.log.config

if {[info object isa class ::LogConfigData]} {
    oo::define ::LogConfigData superclass ::JObject
} else {
oo::class create ::LogConfigData {
    superclass ::JObject
}
}

oo::define ::LogConfigData {
    method initDefaults_LogConfigData {} {
        my variable NAME DESCRIPTION FILE
        set NAME {}
        set DESCRIPTION {}
        set FILE {}
    }
    method initFields_LogConfigData {} {
        my jset NAME "LOG_CONFIG_NAME"
        my jset DESCRIPTION "LOG_CONFIG_DESCRIPTION"
        my jset FILE "LOG_CONFIG_FILE"
        return
    }
    
    
    constructor {} {
        my initDefaults_LogConfigData
        next
        my initFields_LogConfigData
    }
}
jregisterclass {org.allbinary.logic.communication.log.config.LogConfigData} ::LogConfigData

namespace eval ::LogConfigData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LogConfigData new]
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
        return [::LogConfigData::staticGet_instance]
    }
}


