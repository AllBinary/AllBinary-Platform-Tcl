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
# package views.admin.workflow
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::WorkFlowView}

if {[info object isa class ::EditValidationView]} {
    oo::define ::EditValidationView superclass ::WorkFlowView
} else {
oo::class create ::EditValidationView {
    superclass ::WorkFlowView
}
}

oo::define ::EditValidationView {
    method initDefaults_EditValidationView {} {
        my variable logUtil workFlowName
        set logUtil {}
        set workFlowName {}
    }
    method initFields_EditValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_EditValidationView
        next $transformInfoInterface
        my initFields_EditValidationView
        set httpTransformInfoInterface [my getTransformInfoInterface]
        my jset workFlowName [[[$httpTransformInfoInterface getPageContext] getRequest] getParameter [[::WorkFlowData::getInstance] jget NAME]]
    }
    

    method isValid {} {
        my variable logUtil workFlowName
        try {
            if {[expr {$workFlowName eq {}}]} {
                return false
            }
            if {[expr {[[[::WorkFlowEntityFactory::getInstance] create2] get $workFlowName [[my getTransformInfoInterface] getStoreName]] eq {}}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "WorkFlow does not exist." [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put "Failed to validate form" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        my variable logUtil workFlowName
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {$workFlowName eq {}}]} {
                $stringBuffer append "WorkFlow name is invalid<br />"
            }
            if {[expr {[[[::WorkFlowEntityFactory::getInstance] create2] get $workFlowName [[my getTransformInfoInterface] getStoreName]] eq {}}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "WorkFlow does not exist." [self] "validationInfo()"
                }
                $stringBuffer append "WorkFlow does not exist<br />"
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put "Failed to generate validation error info" [self] "validationInfo()" $e
            }
            return "Error Validating Form"
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.admin.workflow.EditValidationView} ::EditValidationView {::ValidationComponentInterface}

namespace eval ::EditValidationView {
}


