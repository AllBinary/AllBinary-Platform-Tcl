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

if {[info object isa class ::DeleteValidationUserView]} {
    oo::define ::DeleteValidationUserView superclass ::UserView
} else {
oo::class create ::DeleteValidationUserView {
    superclass ::UserView
}
}

oo::define ::DeleteValidationUserView {
    method initDefaults_DeleteValidationUserView {} {
        my variable logUtil userName
        set logUtil {}
        set userName {}
    }
    method initFields_DeleteValidationUserView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_DeleteValidationUserView
        next $transformInfoInterface
        my initFields_DeleteValidationUserView
        set httpServletRequest [[my getPageContext] getRequest]
        set hashMap [[::RequestParams new $httpServletRequest] toHashMap]
        my jset userName [[::UserName new $hashMap] get]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "User Name: " [my jget userName]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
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
            return true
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
        my variable userName
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {[[::UserName::getInstance] isValid $userName] == true}]} {
                my jset user [[::UserEntityFactory::getInstance] getUser $userName]
                if {[expr {[my jget user] eq {}}]} {
                    $stringBuffer append "User does not exist.<br />"
                }
            } else {
                $stringBuffer append "User Name is not valid.<br />"
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to generate validation error info" [self] "validationInfo()" $e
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
jregisterclass {views.generic.user.DeleteValidationUserView} ::DeleteValidationUserView {::ValidationComponentInterface}

namespace eval ::DeleteValidationUserView {
}


