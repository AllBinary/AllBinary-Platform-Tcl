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
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Validation}

if {[info object isa class ::GenericCssStyleValidation]} {
    oo::define ::GenericCssStyleValidation superclass ::Validation
} else {
oo::class create ::GenericCssStyleValidation {
    superclass ::Validation
}
}

oo::define ::GenericCssStyleValidation {
    method initDefaults_GenericCssStyleValidation {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_GenericCssStyleValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_GenericCssStyleValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_GenericCssStyleValidation_1 {*}$jctorArgs]
                next 
                my initFields_GenericCssStyleValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Document}]} {
                lassign $jctorArgs document
                lappend jctorCalls [list jctor_GenericCssStyleValidation_2 {*}$jctorArgs]
                next 
                my initFields_GenericCssStyleValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_GenericCssStyleValidation_3 {*}$jctorArgs]
                next 
                my initFields_GenericCssStyleValidation
                break
            }
            ::error "No matching GenericCssStyleValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_GenericCssStyleValidation_1 {} {
    }
    
    method jctor_GenericCssStyleValidation_2 {document} {
        set nodeList [$document getElementsByTagName [[::StylesData::getInstance] jget NAME]]
    }
    
    method jctor_GenericCssStyleValidation_3 {hashMap} {
        my getFormData $hashMap
    }
    

    method getFormData {hashMap} {
    }
    

    method isValid {} {
        my variable logUtil
        try {
            set isValid true
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget IS_VALID]
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "End: " [jstr $isValid]] [self] [[my jget commonStrings] jget IS_VALID]
            }
            return $isValid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put "Failed to validate form" [self] [[my jget commonStrings] jget IS_VALID] $e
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
            return "Error Validating Form"
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method toXmlNode {document} {
        set node [::ModDomHelper::createNameValueNodes $document [[::BodyData::getInstance] jget NAME] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.includes.style.css.GenericCssStyleValidation} ::GenericCssStyleValidation {::DomNodeInterface}

namespace eval ::GenericCssStyleValidation {
}


