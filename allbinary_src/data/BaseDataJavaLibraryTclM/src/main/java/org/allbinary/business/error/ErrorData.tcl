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
# package org.allbinary.business.error

if {[info object isa class ::ErrorData]} {
    oo::define ::ErrorData superclass ::JObject
} else {
oo::class create ::ErrorData {
    superclass ::JObject
}
}

oo::define ::ErrorData {
    method initDefaults_ErrorData {} {
        my variable NAME TEXT
        set NAME {}
        set TEXT {}
    }
    method initFields_ErrorData {} {
        my jset NAME "ERROR_NAME"
        my jset TEXT "ERROR_TEXT"
        return
    }
    
    
    constructor {} {
        my initDefaults_ErrorData
        next
        my initFields_ErrorData
    }
}
jregisterclass {org.allbinary.business.error.ErrorData} ::ErrorData

namespace eval ::ErrorData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ErrorData new]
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
        return [::ErrorData::staticGet_instance]
    }
}


