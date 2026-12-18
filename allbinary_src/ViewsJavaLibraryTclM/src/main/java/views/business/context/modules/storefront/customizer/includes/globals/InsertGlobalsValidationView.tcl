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
# package views.business.context.modules.storefront.customizer.includes.globals
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GlobalsView}

if {[info object isa class ::InsertGlobalsValidationView]} {
    oo::define ::InsertGlobalsValidationView superclass ::GlobalsView
} else {
oo::class create ::InsertGlobalsValidationView {
    superclass ::GlobalsView
}
}

oo::define ::InsertGlobalsValidationView {
    method initDefaults_InsertGlobalsValidationView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_InsertGlobalsValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_InsertGlobalsValidationView
        next $transformInfoInterface
        my initFields_InsertGlobalsValidationView
    }
    

    method toXmlDoc {} {
        return {}
    }
    

    method isValid {} {
        try {
            set isValid true
            [::CustomizerUtil::getInstance] insert [my getTransformInfoInterface] [self]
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
jregisterclass {views.business.context.modules.storefront.customizer.includes.globals.InsertGlobalsValidationView} ::InsertGlobalsValidationView {::ValidationComponentInterface}

namespace eval ::InsertGlobalsValidationView {
}


