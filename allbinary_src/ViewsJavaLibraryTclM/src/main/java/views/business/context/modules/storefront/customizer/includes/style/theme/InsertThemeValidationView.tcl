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
# package views.business.context.modules.storefront.customizer.includes.style.theme
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ThemeCustomizerView}

if {[info object isa class ::InsertThemeValidationView]} {
    oo::define ::InsertThemeValidationView superclass ::ThemeCustomizerView
} else {
oo::class create ::InsertThemeValidationView {
    superclass ::ThemeCustomizerView
}
}

oo::define ::InsertThemeValidationView {
    method initDefaults_InsertThemeValidationView {} {
        my variable logUtil requestHashMap
        set logUtil {}
        set requestHashMap {}
    }
    method initFields_InsertThemeValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_InsertThemeValidationView
        next $transformInfoInterface
        my initFields_InsertThemeValidationView
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget CONSTRUCTOR] [self] "started"
        }
        my jset requestHashMap [[::NameSpaceRequestParams new [my getPageContext]] toHashMap]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget CONSTRUCTOR] [self] "begin loading theme"
        }
    }
    

    method toXmlDoc {} {
        return {}
    }
    

    method isValid {} {
        my variable logUtil
        try {
            set isValid true
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "Started Validation" [self] [[my jget commonStrings] jget IS_VALID]
            }
            set themeValidation [::ThemeValidation new [my getTransformInfoInterface] [my jget requestHashMap]]
            if {[expr {[$themeValidation isValid] == false}]} {
                set isValid false
            }
            my jset validationInterface [$themeValidation getCssStyleValidation]
            set isValid [[my jget validationInterface] isValid]
            if {[expr {$isValid eq true}]} {
                [::CustomizerUtil::getInstance] insert [my getTransformInfoInterface] [my jget validationInterface]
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
jregisterclass {views.business.context.modules.storefront.customizer.includes.style.theme.InsertThemeValidationView} ::InsertThemeValidationView {::ValidationComponentInterface}

namespace eval ::InsertThemeValidationView {
}


