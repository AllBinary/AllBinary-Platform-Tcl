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
# package views.business.context.modules.storefront.customizer.hedges.header
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TopBarView}

if {[info object isa class ::EditHeaderValidationView]} {
    oo::define ::EditHeaderValidationView superclass ::TopBarView
} else {
oo::class create ::EditHeaderValidationView {
    superclass ::TopBarView
}
}

oo::define ::EditHeaderValidationView {
    method initDefaults_EditHeaderValidationView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_EditHeaderValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_EditHeaderValidationView
        next $transformInfoInterface
        my initFields_EditHeaderValidationView
    }
    

    method isValid {} {
        try {
            my jset heading [::HeadingValidation new [[::CustomizerUtil::getInstance] getViewDataForComponentsInObjectConfig [my getTransformInfoInterface]]]
            set isValid [[my jget heading] isValid]
            return $isValid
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
            set stringBuffer [::StringMaker new]
            $stringBuffer append [[my jget heading] validationInfo]
            return [jstr $stringBuffer]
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
jregisterclass {views.business.context.modules.storefront.customizer.hedges.header.EditHeaderValidationView} ::EditHeaderValidationView {::ValidationComponentInterface}

namespace eval ::EditHeaderValidationView {
}


