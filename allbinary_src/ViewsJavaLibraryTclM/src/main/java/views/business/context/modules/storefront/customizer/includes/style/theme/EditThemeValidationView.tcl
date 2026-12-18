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

if {[info object isa class ::EditThemeValidationView]} {
    oo::define ::EditThemeValidationView superclass ::ThemeCustomizerView
} else {
oo::class create ::EditThemeValidationView {
    superclass ::ThemeCustomizerView
}
}

oo::define ::EditThemeValidationView {
    method initDefaults_EditThemeValidationView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_EditThemeValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_EditThemeValidationView
        next $transformInfoInterface
        my initFields_EditThemeValidationView
    }
    

    method isValid {} {
        my variable logUtil
        try {
            set isValid true
            set categoryFactoryInterface [::StoreThemeCategoryFactory new [my getTransformInfoInterface]]
            set categoryLoaderInterface [::CategoryLoaderFactory::getInstance $categoryFactoryInterface]
            set rootStoreThemeCategoryInterface [$categoryFactoryInterface getRootInstance]
            set storeThemeCategoryInterface [$categoryLoaderInterface getAll $rootStoreThemeCategoryInterface]
            my jset validationInterface [::StoreThemeCategoryPathValidationView new $storeThemeCategoryInterface]
            set isValid [[my jget validationInterface] isValid]
            set domNodeInterface [my jget validationInterface]
            set document [::DomDocumentHelper::create]
            $document appendChild [$domNodeInterface toXmlNode $document]
            set documentString [::XmlDocumentHelper::toString1 $document]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil putF [string cat "Setting Data: " $documentString] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            }
            [my getTransformInfoInterface] setData $documentString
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
            $stringBuffer append [[my jget validationInterface] validationInfo]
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
jregisterclass {views.business.context.modules.storefront.customizer.includes.style.theme.EditThemeValidationView} ::EditThemeValidationView {::ValidationComponentInterface}

namespace eval ::EditThemeValidationView {
}


