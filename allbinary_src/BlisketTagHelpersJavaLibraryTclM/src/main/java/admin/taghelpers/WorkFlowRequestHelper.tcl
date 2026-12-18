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
# package admin.taghelpers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ModifyTable}

if {[info object isa class ::WorkFlowRequestHelper]} {
    oo::define ::WorkFlowRequestHelper superclass ::ModifyTable
} else {
oo::class create ::WorkFlowRequestHelper {
    superclass ::ModifyTable
}
}

oo::define ::WorkFlowRequestHelper {
    method initDefaults_WorkFlowRequestHelper {} {
        my variable logUtil abeClientInformation workFlowInterface
        set logUtil {}
        set abeClientInformation {}
        set workFlowInterface {}
    }
    method initFields_WorkFlowRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_WorkFlowRequestHelper
        next
        my initFields_WorkFlowRequestHelper
        my jset workFlowInterface [[::NewWorkFlowFactory::getInstance] getInstance [my jget abeClientInformation] $hashMap $pageContext]
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        my variable logUtil workFlowInterface
        try {
            set stringUtil [::StringUtil::getInstance]
            [[::WorkFlowEntityFactory::getInstance] create2] delete [$workFlowInterface getName] [$stringUtil jget EMPTY_STRING]
            set success [string cat [string cat [string cat [string cat "Successfully Removed the workflow with " [[::WorkFlowData::getInstance] jget NAME]] "= "] [$workFlowInterface getName]] " from "]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "delete()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            try {
                set error [string cat [string cat [string cat [string cat "Failed to remove workflow with " [[::WorkFlowData::getInstance] jget NAME]] "= "] [$workFlowInterface getName]] " from "]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                    $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "delete()" $e
                }
                ::error [jexception Exception $e]
            } on error {e2 jcatchOptions} {
            set e2 [jcaughtThrowable $e2 $jcatchOptions]
                set error "Failed to get data from workflowinterface to set error string"
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                    $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "delete()" $e2
                }
                return $error
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    method insert {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success "New User Successfully added to the Users Table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "add()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to add User"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "add()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success "Updated WorkFlow Successfully"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "update()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to update WorkFlow"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "update()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {admin.taghelpers.WorkFlowRequestHelper} ::WorkFlowRequestHelper

namespace eval ::WorkFlowRequestHelper {
}


