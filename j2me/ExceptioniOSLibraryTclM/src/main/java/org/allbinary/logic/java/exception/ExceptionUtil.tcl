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
# package org.allbinary.logic.java.exception

#ActualPlatform
if {[info object isa class ::ExceptionUtil]} {
    oo::define ::ExceptionUtil superclass ::JObject
} else {
oo::class create ::ExceptionUtil {
    superclass ::JObject
}
}

oo::define ::ExceptionUtil {
    method initDefaults_ExceptionUtil {} {
        my variable PRETEND_EXCEPTION NONE
        set PRETEND_EXCEPTION {}
        set NONE {}
    }
    method initFields_ExceptionUtil {} {
        my jset PRETEND_EXCEPTION [jexception Exception "Not Really An Exception"]
        my jset NONE "No Stack Trace"
        return
    }
    
    
    constructor {} {
        my initDefaults_ExceptionUtil
        next
        my initFields_ExceptionUtil
    }
    

    method getStackTrace {e} {
        set bs [::ByteArrayOutputStream new]
        $e printStackTrace
        set output [jstr $bs]
        if {[expr {$output ne {}}]} {
            return [jstringfrom $output]
        }
        return [my jget NONE]
    }
}
jregisterclass {org.allbinary.logic.java.exception.ExceptionUtil} ::ExceptionUtil

namespace eval ::ExceptionUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ExceptionUtil new]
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
        return [::ExceptionUtil::staticGet_instance]
    }
}


