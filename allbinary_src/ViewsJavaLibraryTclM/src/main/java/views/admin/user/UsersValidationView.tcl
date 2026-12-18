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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::UsersView}

if {[info object isa class ::UsersValidationView]} {
    oo::define ::UsersValidationView superclass ::UsersView
} else {
oo::class create ::UsersValidationView {
    superclass ::UsersView
}
}

oo::define ::UsersValidationView {
    method initDefaults_UsersValidationView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_UsersValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_UsersValidationView
        next $transformInfoInterface
        my initFields_UsersValidationView
        set httpTransformInfoInterface [my getTransformInfoInterface]
        set role [[$httpTransformInfoInterface getPropertiesHashMap] get [jstr [::UserRoleData::staticGet_NAME]]]
        set userRole [::UserRoleB::getRole $role]
        my jset userVector [[::UserEntityFactory::getInstance] getUsersWithRole $userRole]
    }
    

    method isValid {} {
        try {
            if {[expr {[[my jget userVector] size] > 0}]} {
                return true
            } else {
                return false
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to validate" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        try {
            return "No Users"
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to generate validation error info" [self] "validationInfo()" $e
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
jregisterclass {views.admin.user.UsersValidationView} ::UsersValidationView {::ValidationComponentInterface}

namespace eval ::UsersValidationView {
}


