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

if {[info object isa class ::InsertHeaderValidationView]} {
    oo::define ::InsertHeaderValidationView superclass ::TopBarView
} else {
oo::class create ::InsertHeaderValidationView {
    superclass ::TopBarView
}
}

oo::define ::InsertHeaderValidationView {
    method initDefaults_InsertHeaderValidationView {} {
        my variable logUtil LOGOPATH
        set logUtil {}
        set LOGOPATH {}
    }
    method initFields_InsertHeaderValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset LOGOPATH "logo/"
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_InsertHeaderValidationView
        next $transformInfoInterface
        my initFields_InsertHeaderValidationView
        set multipartRequestHashMap [[::MultipartRequestParams new [my getPageContext]] toHashMap]
        set storeFrontInterface [::StoreFrontFactory::getInstance [[my getWeblisketSession] getStoreName]]
        set fullPath [string cat [string cat [::URLGLOBALS::getWebappPath] [$storeFrontInterface getCurrentHostNamePath]] [my jget LOGOPATH]]
        $multipartRequestHashMap put [[::LogoData::getInstance] jget IMAGEPATH] $fullPath
        my jset heading [::HeadingValidation new $multipartRequestHashMap]
    }
    

    method toXmlDoc {} {
        return {}
    }
    

    method isValid {} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "topbarValidation" [self] [[my jget commonStrings] jget IS_VALID]
            }
            set isValid [[my jget heading] isValid]
            if {[expr {$isValid eq true}]} {
                [::CustomizerUtil::getInstance] insert [my getTransformInfoInterface] [self]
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
jregisterclass {views.business.context.modules.storefront.customizer.hedges.header.InsertHeaderValidationView} ::InsertHeaderValidationView {::ValidationComponentInterface}

namespace eval ::InsertHeaderValidationView {
}


