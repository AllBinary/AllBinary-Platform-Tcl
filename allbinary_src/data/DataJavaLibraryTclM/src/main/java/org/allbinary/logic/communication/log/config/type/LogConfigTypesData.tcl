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

if {[info object isa class ::LogConfigTypesData]} {
    oo::define ::LogConfigTypesData superclass ::JObject
} else {
oo::class create ::LogConfigTypesData {
    superclass ::JObject
}
}

oo::define ::LogConfigTypesData {
    method initDefaults_LogConfigTypesData {} {
        my variable NAME DESCRIPTION
        set NAME {}
        set DESCRIPTION {}
    }
    method initFields_LogConfigTypesData {} {
        my jset NAME "LOG_CONFIG_TYPES_NAME"
        my jset DESCRIPTION "LOG_CONFIG_TYPES_DESCRIPTION"
        return
    }

    constructor {} {
        my initDefaults_LogConfigTypesData
        next
        my initFields_LogConfigTypesData
    }
    
}
jregisterclass {org.allbinary.logic.communication.log.config.type.LogConfigTypesData} ::LogConfigTypesData

namespace eval ::LogConfigTypesData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LogConfigTypesData new]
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
        return [::LogConfigTypesData::staticGet_instance]
    }
}


