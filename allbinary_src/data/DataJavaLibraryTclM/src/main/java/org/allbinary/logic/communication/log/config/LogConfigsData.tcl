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

if {[info object isa class ::LogConfigsData]} {
    oo::define ::LogConfigsData superclass ::JObject
} else {
oo::class create ::LogConfigsData {
    superclass ::JObject
}
}

oo::define ::LogConfigsData {
    method initDefaults_LogConfigsData {} {
        my variable NAME
        set NAME {}
    }
    method initFields_LogConfigsData {} {
        my jset NAME "LOG_CONFIGS_NAME"
        return
    }

    constructor {} {
        my initDefaults_LogConfigsData
        next
        my initFields_LogConfigsData
    }
    
}
jregisterclass {org.allbinary.logic.communication.log.config.LogConfigsData} ::LogConfigsData

namespace eval ::LogConfigsData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LogConfigsData new]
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
        return [::LogConfigsData::staticGet_instance]
    }
}


