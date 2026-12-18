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
# package views.admin.customizers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CustomizersView}

if {[info object isa class ::CustomizersValidationView]} {
    oo::define ::CustomizersValidationView superclass ::CustomizersView
} else {
oo::class create ::CustomizersValidationView {
    superclass ::CustomizersView
}
}

oo::define ::CustomizersValidationView {
    method initDefaults_CustomizersValidationView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_CustomizersValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_CustomizersValidationView
        next $transformInfoInterface
        my initFields_CustomizersValidationView
    }
    

    method isValid {} {
        try {
            if {[expr {[[my jget customizersVector] size] > 0}]} {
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
            return "No Customizers"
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
jregisterclass {views.admin.customizers.CustomizersValidationView} ::CustomizersValidationView {::ValidationComponentInterface}

namespace eval ::CustomizersValidationView {
}


