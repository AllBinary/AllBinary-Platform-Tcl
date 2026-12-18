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

if {[info object isa class ::DeleteValidationStoreFrontView]} {
    oo::define ::DeleteValidationStoreFrontView superclass ::StoreFrontComponent
} else {
oo::class create ::DeleteValidationStoreFrontView {
    superclass ::StoreFrontComponent
}
}

oo::define ::DeleteValidationStoreFrontView {
    method initDefaults_DeleteValidationStoreFrontView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_DeleteValidationStoreFrontView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_DeleteValidationStoreFrontView
        next $transformInfoInterface
        my initFields_DeleteValidationStoreFrontView
    }
    

    method isValid {} {
        try {
            set valid true
            if {[expr {[[my jget newStoreFrontInterface] isNameValid] == false}]} {
                set valid false
            }
            if {[expr {[::StoreFrontFactory::getInstance [[my jget newStoreFrontInterface] getName]] eq {}}]} {
                set valid false
            }
            my jset newStoreFrontInterface [::StoreFrontFactory::getInstance [[my jget newStoreFrontInterface] getName]]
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
            if {[expr {[[my jget newStoreFrontInterface] isNameValid] == false}]} {
                $stringBuffer append [[my jget newStoreFrontInterface] nameValidationInfo]
            }
            if {[expr {[::StoreFrontFactory::getInstance [[my jget newStoreFrontInterface] getName]] eq {}}]} {
                $stringBuffer append [string cat [jstr [my jget newStoreFrontInterface]] " does not exist.<br>"]
            }
            return "Unkown Error"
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
jregisterclass {views.admin.storefront.DeleteValidationStoreFrontView} ::DeleteValidationStoreFrontView {::ValidationComponentInterface}

namespace eval ::DeleteValidationStoreFrontView {
}


