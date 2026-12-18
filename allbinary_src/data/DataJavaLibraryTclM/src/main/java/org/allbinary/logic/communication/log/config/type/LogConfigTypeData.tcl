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
# package org.allbinary.logic.communication.log.config.type

if {[info object isa class ::LogConfigTypeData]} {
    oo::define ::LogConfigTypeData superclass ::JObject
} else {
oo::class create ::LogConfigTypeData {
    superclass ::JObject
}
}

oo::define ::LogConfigTypeData {
    method initDefaults_LogConfigTypeData {} {
        my variable NAME DESCRIPTION
        set NAME {}
        set DESCRIPTION {}
    }
    method initFields_LogConfigTypeData {} {
        my jset NAME "LOG_CONFIG_TYPE_NAME"
        my jset DESCRIPTION "LOG_CONFIG_TYPE_DESCRIPTION"
        return
    }
    
    
    constructor {} {
        my initDefaults_LogConfigTypeData
        next
        my initFields_LogConfigTypeData
    }
}
jregisterclass {org.allbinary.logic.communication.log.config.type.LogConfigTypeData} ::LogConfigTypeData

namespace eval ::LogConfigTypeData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LogConfigTypeData new]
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
        return [::LogConfigTypeData::staticGet_instance]
    }
}


