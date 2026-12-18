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
# package views.admin.user
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::UserView}

if {[info object isa class ::EditValidationUserView]} {
    oo::define ::EditValidationUserView superclass ::UserView
} else {
oo::class create ::EditValidationUserView {
    superclass ::UserView
}
}

oo::define ::EditValidationUserView {
    method initDefaults_EditValidationUserView {} {
        my variable logUtil userName
        set logUtil {}
        set userName {}
    }
    method initFields_EditValidationUserView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_EditValidationUserView
        next $transformInfoInterface
        my initFields_EditValidationUserView
        set httpServletRequest [[my getPageContext] getRequest]
        set hashMap [[::RequestParams new $httpServletRequest] toHashMap]
        my jset userName [[::UserName new $hashMap] get]
    }
    
    method isValid {args} {
        if {[llength $args] == 0} {
        my variable userName
        try {
            if {[expr {[[::UserName::getInstance] isValid $userName] == true}]} {
                my jset user [[::UserEntityFactory::getInstance] getUser $userName]
                if {[expr {[my jget user] eq {}}]} {
                    return false
                }
            } else {
                return false
            }
            return [[my jget user] isValid]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to validate form" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
            return
        }
        return [next {*}$args]
    }
    

    method validationInfo {} {
        my variable logUtil userName
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {[[::UserName::getInstance] isValid $userName] == true}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "User Name is valid" [self] "validationInfo()"
                }
                my jset user [[::UserEntityFactory::getInstance] getUser $userName]
                if {[expr {[my jget user] eq {}}]} {
                    $stringBuffer append "User does not exist.<br />"
                    return [jstr $stringBuffer]
                }
            } else {
                $stringBuffer append "User Name is not valid.<br />"
                return [jstr $stringBuffer]
            }
            if {[expr {[[my jget user] isValid] == false}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "User exists but is invalid - Probably manually modified" [self] "validationInfo()"
                }
                $stringBuffer append "User data is not valid - Please call administrator.<br />"
                $stringBuffer append [[my jget user] validationInfo]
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
jregisterclass {views.admin.user.EditValidationUserView} ::EditValidationUserView {::ValidationComponentInterface}

namespace eval ::EditValidationUserView {
}


