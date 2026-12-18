# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.logic

#ActualPlatform
if {[info object isa class ::NullUtil]} {
    oo::define ::NullUtil superclass ::JObject
} else {
oo::class create ::NullUtil {
    superclass ::JObject
}
}

oo::define ::NullUtil {
    method initDefaults_NullUtil {} {
        my variable NULL_OBJECT NULL_CLASS NULL_OBJECT_ARRAY NULL_CHAR_ARRAY NULL_BYTE_ARRAY NULL_SHORT_ARRAY_ARRAY NULL_INT_ARRAY NULL_INT_ARRAY_ARRAY NULL_INT_ARRAY_ARRAY_ARRAY NULL_FLOAT_ARRAY
        set NULL_OBJECT {}
        set NULL_CLASS {}
        set NULL_OBJECT_ARRAY {}
        set NULL_CHAR_ARRAY {}
        set NULL_BYTE_ARRAY {}
        set NULL_SHORT_ARRAY_ARRAY {}
        set NULL_INT_ARRAY {}
        set NULL_INT_ARRAY_ARRAY {}
        set NULL_INT_ARRAY_ARRAY_ARRAY {}
        set NULL_FLOAT_ARRAY {}
    }
    method initFields_NullUtil {} {
        my jset NULL_OBJECT [::JObject new]
        my jset NULL_CLASS [jclassname [my jget NULL_OBJECT]]
        my jset NULL_OBJECT_ARRAY [jarray 0 {} {ClassOrInterfaceType}]
        my jset NULL_CHAR_ARRAY [jarray 0 0 {CHAR}]
        my jset NULL_BYTE_ARRAY [jarray 0 0 {BYTE}]
        my jset NULL_SHORT_ARRAY_ARRAY [jmatrix 0 {SHORT} 0 0]
        my jset NULL_INT_ARRAY [jarray 0 0 {INT}]
        my jset NULL_INT_ARRAY_ARRAY [jmatrix 0 {INT} 0 0]
        my jset NULL_INT_ARRAY_ARRAY_ARRAY [jmatrix 0 {INT} 0 0 0]
        my jset NULL_FLOAT_ARRAY [jarray 0 0.0 {FLOAT}]
        return
    }

    constructor {} {
        my initDefaults_NullUtil
        next
        my initFields_NullUtil
    }
    
}
jregisterclass {org.allbinary.logic.NullUtil} ::NullUtil

namespace eval ::NullUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::NullUtil new]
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
        return [::NullUtil::staticGet_instance]
    }
}


