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
# package org.allbinary.logic.control.workflow

if {[info object isa class ::WorkFlowWrapper]} {
    oo::define ::WorkFlowWrapper superclass ::JObject
} else {
oo::class create ::WorkFlowWrapper {
    superclass ::JObject
}
}

oo::define ::WorkFlowWrapper {
    method initDefaults_WorkFlowWrapper {} {
        my variable logUtil commonStrings anyType
        set logUtil {}
        set commonStrings {}
        set anyType {}
    }
    method initFields_WorkFlowWrapper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {anyType} {
        my initDefaults_WorkFlowWrapper
        next
        my initFields_WorkFlowWrapper
        my jset anyType $anyType
    }
    

    method getWorkFlowObject {} {
        return [my jget anyType]
    }
    

    method getName {} {
        my variable anyType
        try {
            set helperClass [jclassname $anyType]
            set method [$helperClass getMethod "getName" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Reflection Exception"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getName()" $e
            }
            ::error [jexception Exception $error]
        }
    }
    

    method getStoreName {} {
        my variable anyType
        try {
            set helperClass [jclassname $anyType]
            set method [$helperClass getMethod "getStoreName" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Reflection Exception"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getStoreName()" $e
            }
            ::error [jexception Exception $error]
        }
    }
    

    method process {} {
        my variable commonStrings anyType
        try {
            set helperClass [jclassname $anyType]
            set method [$helperClass getMethod [$commonStrings jget PROCESS] {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Reflection Exception"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget PROCESS] $e
            }
            ::error [jexception Exception $error]
        }
    }
}
jregisterclass {org.allbinary.logic.control.workflow.WorkFlowWrapper} ::WorkFlowWrapper {::WorkFlowInterface}

namespace eval ::WorkFlowWrapper {
}


