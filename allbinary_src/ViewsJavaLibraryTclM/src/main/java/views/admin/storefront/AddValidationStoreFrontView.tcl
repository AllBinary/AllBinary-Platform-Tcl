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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpContextView}

if {[info object isa class ::AddValidationStoreFrontView]} {
    oo::define ::AddValidationStoreFrontView superclass ::HttpContextView
} else {
oo::class create ::AddValidationStoreFrontView {
    superclass ::HttpContextView
}
}

oo::define ::AddValidationStoreFrontView {
    method initDefaults_AddValidationStoreFrontView {} {
        my variable logUtil newStoreFrontInterface
        set logUtil {}
        set newStoreFrontInterface {}
    }
    method initFields_AddValidationStoreFrontView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_AddValidationStoreFrontView
        next $transformInfoInterface
        my initFields_AddValidationStoreFrontView
        my jset newStoreFrontInterface [::StoreFront new [[my getPageContext] getRequest]]
        if {[expr {[[my jget newStoreFrontInterface] getName] eq {}}]} {
            [my jget newStoreFrontInterface] setName [[my getWeblisketSession] getStoreName]
        }
    }
    
    method isValid {args} {
        if {[llength $args] == 0} {
        my variable newStoreFrontInterface
        try {
            set valid true
            if {[expr {[$newStoreFrontInterface isValid] == false}]} {
                set valid false
            }
            if {[expr {[::StoreFrontFactory::getInstance [$newStoreFrontInterface getName]] ne {}}]} {
                set valid false
            }
            if {[[::AbFile::createAbFileFromAbPath [::AbPath new [my getStoreViewsPath] [[::StringUtil::getInstance] jget EMPTY_STRING]]] isFile]} {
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
            return
        }
        return [next {*}$args]
    }
    

    method getStoreViewsPath {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [::URLGLOBALS::getMainPath]
        $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]
        $stringBuffer append [[my jget newStoreFrontInterface] getName]
        return [jstr $stringBuffer]
    }
    

    method validationInfo {} {
        my variable newStoreFrontInterface
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {[$newStoreFrontInterface isValid] == false}]} {
                $stringBuffer append [$newStoreFrontInterface validationInfo]
            }
            if {[expr {[::StoreFrontFactory::getInstance [$newStoreFrontInterface getName]] ne {}}]} {
                $stringBuffer append "Store name already used<br/>"
            }
            if {[[::AbFile::createAbFileFromAbPath [::AbPath new [my getStoreViewsPath] [[::StringUtil::getInstance] jget EMPTY_STRING]]] isFile]} {
                $stringBuffer append "Store name clashes with template name<br/>"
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
    
    method view {args} {
        if {[llength $args] == 0} {
        return [[::ValidationOnlyTempUtil::getInstance] view [self]]
            return
        }
        return [next {*}$args]
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.admin.storefront.AddValidationStoreFrontView} ::AddValidationStoreFrontView {::ValidationComponentInterface}

namespace eval ::AddValidationStoreFrontView {
}


