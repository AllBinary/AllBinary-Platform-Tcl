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

if {[info object isa class ::InsertTitleBodyValidationView]} {
    oo::define ::InsertTitleBodyValidationView superclass ::TitleBodyCustomizerView
} else {
oo::class create ::InsertTitleBodyValidationView {
    superclass ::TitleBodyCustomizerView
}
}

oo::define ::InsertTitleBodyValidationView {
    method initDefaults_InsertTitleBodyValidationView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_InsertTitleBodyValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_InsertTitleBodyValidationView
        next $transformInfoInterface
        my initFields_InsertTitleBodyValidationView
        set requestHashMap [[::RequestParams new [my getPageContext]] toHashMap]
        my jset titleBody [::TitleBodyValidation new $requestHashMap]
    }
    

    method toXmlDoc {} {
        return {}
    }
    

    method isValid {} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "Started Validation" [self] [[my jget commonStrings] jget IS_VALID]
            }
            set isValid [[my jget titleBody] isValid]
            if {[expr {$isValid eq true}]} {
                [::CustomizerUtil::getInstance] insert [my getTransformInfoInterface] [my jget titleBody]
            }
            return $isValid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put "Failed to validate" [self] [[my jget commonStrings] jget IS_VALID] $e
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
    

    method view {} {
        try {
            return [[::StoreCustomizerComponentUtil::getInstance] generate [my jget abeClientInformation] [my getTransformInfoInterface]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.business.context.modules.storefront.customizer.bodies.generic.title.InsertTitleBodyValidationView} ::InsertTitleBodyValidationView {::ValidationComponentInterface}

namespace eval ::InsertTitleBodyValidationView {
}


