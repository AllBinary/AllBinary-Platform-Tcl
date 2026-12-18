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
# package views.business.context.modules.storefront.customizer.bodies.generic.title
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TitleBodyCustomizerView}

if {[info object isa class ::EditTitleBodyValidationView]} {
    oo::define ::EditTitleBodyValidationView superclass ::TitleBodyCustomizerView
} else {
oo::class create ::EditTitleBodyValidationView {
    superclass ::TitleBodyCustomizerView
}
}

oo::define ::EditTitleBodyValidationView {
    method initDefaults_EditTitleBodyValidationView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_EditTitleBodyValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_EditTitleBodyValidationView
        next $transformInfoInterface
        my initFields_EditTitleBodyValidationView
    }
    

    method isValid {} {
        try {
            set document [[::CustomizerUtil::getInstance] getViewDataForComponentsInObjectConfig [my getTransformInfoInterface]]
            my jset titleBody [::TitleBodyValidation new $document]
            set isValid [[my jget titleBody] isValid]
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
            $stringBuffer append [[my jget titleBody] validationInfo]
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
jregisterclass {views.business.context.modules.storefront.customizer.bodies.generic.title.EditTitleBodyValidationView} ::EditTitleBodyValidationView {::ValidationComponentInterface}

namespace eval ::EditTitleBodyValidationView {
}


