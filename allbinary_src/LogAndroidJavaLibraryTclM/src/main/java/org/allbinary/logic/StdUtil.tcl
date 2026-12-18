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
if {[info object isa class ::StdUtil]} {
    oo::define ::StdUtil superclass ::JObject
} else {
oo::class create ::StdUtil {
    superclass ::JObject
}
}

oo::define ::StdUtil {
    method initDefaults_StdUtil {} {
        my variable EMPTY_VECTOR NULL_TABLE NULL_MAP
        set EMPTY_VECTOR {}
        set NULL_TABLE {}
        set NULL_MAP {}
    }
    method initFields_StdUtil {} {
        my jset EMPTY_VECTOR [my createVector]
        my jset NULL_TABLE [my createHashtable]
        my jset NULL_MAP [my createHashMap]
        return
    }

    constructor {} {
        my initDefaults_StdUtil
        next
        my initFields_StdUtil
    }
    
    

    method createStack {} {
        return [::ABStack new]
    }
    

    method createVector {} {
        return [::ABVector new]
    }
    

    method createHashtable {} {
        return [::ABHashtable new]
    }
    

    method createHashMap {} {
        return [::ABHashMap new]
    }
}
jregisterclass {org.allbinary.logic.StdUtil} ::StdUtil

namespace eval ::StdUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StdUtil new]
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
        return [::StdUtil::staticGet_instance]
    }
}


