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

if {[info object isa class ::AddValidationView]} {
    oo::define ::AddValidationView superclass ::WorkFlowView
} else {
oo::class create ::AddValidationView {
    superclass ::WorkFlowView
}
}

oo::define ::AddValidationView {
    method initDefaults_AddValidationView {} {
        my variable logUtil abeClientInformation
        set logUtil {}
        set abeClientInformation {}
    }
    method initFields_AddValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_AddValidationView
        next $transformInfoInterface
        my initFields_AddValidationView
        my jset workFlowInterface [[::NewWorkFlowFactory::getInstance] getInstance [my jget abeClientInformation] [my getPropertiesHashMap] [my getPageContext]]
    }
    

    method isValid {} {
        try {
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to validate" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        my variable logUtil
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {[[[::WorkFlowEntityFactory::getInstance] create2] get [[my jget workFlowInterface] getName] [[my getTransformInfoInterface] getStoreName]] ne {}}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "Workflow already exist" [self] "validationInfo()"
                }
                $stringBuffer append "The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />"
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put "Failed to generate validation error info" [self] "validationInfo()" $e
            }
            return "Error Getting Validation Info"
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
jregisterclass {views.admin.workflow.AddValidationView} ::AddValidationView {::ValidationComponentInterface}

namespace eval ::AddValidationView {
}


