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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::AddValidationUserView]} {
    oo::define ::AddValidationUserView superclass ::HttpStoreComponentView
} else {
oo::class create ::AddValidationUserView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::AddValidationUserView {
    method initDefaults_AddValidationUserView {} {
        my variable logUtil user
        set logUtil {}
        set user {}
    }
    method initFields_AddValidationUserView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_AddValidationUserView
        next $transformInfoInterface
        my initFields_AddValidationUserView
        my jset user [::NewUserFactory::getInstance $transformInfoInterface]
    }
    

    method isValid {} {
        my variable logUtil user
        try {
            if {[expr {[[::UserEntityFactory::getInstance] getUser [$user getUserName]] ne {}}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "User already in existance." [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            if {[expr {[$user isValid] == false}]} {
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
    }
    

    method validationInfo {} {
        my variable logUtil user
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {[[::UserEntityFactory::getInstance] getUser [$user getUserName]] ne {}}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "User already exists" [self] "validationInfo()"
                }
                $stringBuffer append "The User Name you selected is already in use.<br/>  Please select another User Name.<br />"
            }
            if {[expr {[$user isValid] == false}]} {
                $stringBuffer append [$user validationInfo]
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
    
    method view {args} {
        if {[llength $args] == 0} {
        return [[::ValidationOnlyTempUtil::getInstance] view [self]]
            return
        }
        return [next {*}$args]
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.generic.user.AddValidationUserView} ::AddValidationUserView {::ValidationComponentInterface}

namespace eval ::AddValidationUserView {
}


