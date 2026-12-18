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
# package views.business.context.modules.storefront.customizer.includes.meta
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MetaView}

if {[info object isa class ::NewMetaValidationView]} {
    oo::define ::NewMetaValidationView superclass ::MetaView
} else {
oo::class create ::NewMetaValidationView {
    superclass ::MetaView
}
}

oo::define ::NewMetaValidationView {
    method initDefaults_NewMetaValidationView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_NewMetaValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_NewMetaValidationView
        next $transformInfoInterface
        my initFields_NewMetaValidationView
    }
    

    method toXmlDoc {} {
        return {}
    }
    

    method isValid {} {
        try {
            if {1} {
                [::CustomizerUtil::getInstance] insert [my getTransformInfoInterface] [self]
            }
            return true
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
jregisterclass {views.business.context.modules.storefront.customizer.includes.meta.NewMetaValidationView} ::NewMetaValidationView {::ValidationComponentInterface}

namespace eval ::NewMetaValidationView {
}


