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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::WorkFlowWrapper}

if {[info object isa class ::StoreWorkFlowWrapper]} {
    oo::define ::StoreWorkFlowWrapper superclass ::WorkFlowWrapper
} else {
oo::class create ::StoreWorkFlowWrapper {
    superclass ::WorkFlowWrapper
}
}

oo::define ::StoreWorkFlowWrapper {
    method initDefaults_StoreWorkFlowWrapper {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_StoreWorkFlowWrapper {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {anyType} {
        my initDefaults_StoreWorkFlowWrapper
        next $anyType
        my initFields_StoreWorkFlowWrapper
    }
    

    method getStoreName {} {
        try {
            set helperClass [jclassname [my getWorkFlowObject]]
            set method [$helperClass getMethod "getStoreName" {}]
            set result [$method invoke [my getWorkFlowObject] {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Reflection Exception"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "getStoreName()" $e
            }
            ::error [jexception Exception $error]
        }
    }
}
jregisterclass {org.allbinary.logic.control.workflow.StoreWorkFlowWrapper} ::StoreWorkFlowWrapper

namespace eval ::StoreWorkFlowWrapper {
}


