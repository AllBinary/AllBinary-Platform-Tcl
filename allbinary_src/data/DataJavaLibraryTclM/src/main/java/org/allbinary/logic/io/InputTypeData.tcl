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
# package org.allbinary.logic.io

if {[info object isa class ::InputTypeData]} {
    oo::define ::InputTypeData superclass ::JObject
} else {
oo::class create ::InputTypeData {
    superclass ::JObject
}
}

oo::define ::InputTypeData {
    method initDefaults_InputTypeData {} {
        my variable NAME
        set NAME {}
    }
    method initFields_InputTypeData {} {
        my jset NAME "INPUT_TYPE_NAME"
        return
    }
    
    
    constructor {} {
        my initDefaults_InputTypeData
        next
        my initFields_InputTypeData
    }
}
jregisterclass {org.allbinary.logic.io.InputTypeData} ::InputTypeData

namespace eval ::InputTypeData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InputTypeData new]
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
        return [::InputTypeData::staticGet_instance]
    }
}


