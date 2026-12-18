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
# package views.admin.storefront
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreFrontComponent}

if {[info object isa class ::UpdateValidationStoreFrontView]} {
    oo::define ::UpdateValidationStoreFrontView superclass ::StoreFrontComponent
} else {
oo::class create ::UpdateValidationStoreFrontView {
    superclass ::StoreFrontComponent
}
}

oo::define ::UpdateValidationStoreFrontView {
    method initDefaults_UpdateValidationStoreFrontView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_UpdateValidationStoreFrontView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_UpdateValidationStoreFrontView
        next $transformInfoInterface
        my initFields_UpdateValidationStoreFrontView
    }
    

    method isValid {} {
        try {
            set valid true
            if {[expr {[[my jget newStoreFrontInterface] isValid] == false}]} {
                set valid false
            }
            if {[expr {[::StoreFrontFactory::getInstance [[my jget newStoreFrontInterface] getName]] eq {}}]} {
                set valid false
            }
            return $valid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to validate form" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {[[my jget newStoreFrontInterface] isValid] == false}]} {
                $stringBuffer append [[my jget newStoreFrontInterface] validationInfo]
            }
            if {[expr {[::StoreFrontFactory::getInstance [[my jget newStoreFrontInterface] getName]] eq {}}]} {
                $stringBuffer append "Store does not exist<br>"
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
jregisterclass {views.admin.storefront.UpdateValidationStoreFrontView} ::UpdateValidationStoreFrontView {::ValidationComponentInterface}

namespace eval ::UpdateValidationStoreFrontView {
}


