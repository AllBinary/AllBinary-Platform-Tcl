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
# package views.generic.user
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::UserView}

if {[info object isa class ::EditValidationView]} {
    oo::define ::EditValidationView superclass ::UserView
} else {
oo::class create ::EditValidationView {
    superclass ::UserView
}
}

oo::define ::EditValidationView {
    method initDefaults_EditValidationView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_EditValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_EditValidationView
        next $transformInfoInterface
        my initFields_EditValidationView
    }
    
    method isValid {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            if {[expr {[[::UserName::getInstance] isValid [[my getWeblisketSession] getUserName]] == false}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "Failed to validate username" [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            my jset user [[::UserEntityFactory::getInstance] getUser [[my getWeblisketSession] getUserName]]
            if {[expr {[my jget user] eq {}}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "User does not exist" [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            if {[expr {[[my jget user] isValid] == false}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "User exists but is invalid - Probably manually modified" [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put "Failed to validate" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
            return
        }
        return [next {*}$args]
    }
    

    method validationInfo {} {
        my variable logUtil
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {[[::UserName::getInstance] isValid [[my getWeblisketSession] getUserName]] == false}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "Failed to validate username" [self] "validationInfo()"
                }
                $stringBuffer append "Session User Name is not valid - Your session data has been logged!"
            }
            if {[expr {[my jget user] eq {}}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "User does not exist" [self] [[my jget commonStrings] jget IS_VALID]
                }
                $stringBuffer append "User profile does not exist - Your session data has been logged!"
            }
            if {[expr {[[my jget user] isValid] == false}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "User exists but is invalid - Probably manually modified" [self] [[my jget commonStrings] jget IS_VALID]
                }
                $stringBuffer append [[my jget user] validationInfo]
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
jregisterclass {views.generic.user.EditValidationView} ::EditValidationView {::ValidationComponentInterface}

namespace eval ::EditValidationView {
}


