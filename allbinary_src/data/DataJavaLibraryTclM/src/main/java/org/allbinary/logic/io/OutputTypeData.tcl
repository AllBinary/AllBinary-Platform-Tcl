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

if {[info object isa class ::OutputTypeData]} {
    oo::define ::OutputTypeData superclass ::JObject
} else {
oo::class create ::OutputTypeData {
    superclass ::JObject
}
}

oo::define ::OutputTypeData {
    method initDefaults_OutputTypeData {} {
        my variable NAME
        set NAME {}
    }
    method initFields_OutputTypeData {} {
        my jset NAME "OUTPUT_TYPE_NAME"
        return
    }
    
    constructor {} {
        my initDefaults_OutputTypeData
        next
        my initFields_OutputTypeData
    }
    
}
jregisterclass {org.allbinary.logic.io.OutputTypeData} ::OutputTypeData

namespace eval ::OutputTypeData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OutputTypeData new]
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
        return [::OutputTypeData::staticGet_instance]
    }
}


