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
# package org.allbinary.logic.visual.transform.template.customizer.page
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Validation}

if {[info object isa class ::PageValidation]} {
    oo::define ::PageValidation superclass ::Validation
} else {
oo::class create ::PageValidation {
    superclass ::Validation
}
}

oo::define ::PageValidation {
    method initDefaults_PageValidation {} {
        my variable logUtil title
        set logUtil {}
        set title {}
    }
    method initFields_PageValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_PageValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_PageValidation_1 {*}$jctorArgs]
                next 
                my initFields_PageValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Document}]} {
                lassign $jctorArgs document
                lappend jctorCalls [list jctor_PageValidation_2 {*}$jctorArgs]
                next 
                my initFields_PageValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_PageValidation_3 {*}$jctorArgs]
                next 
                my initFields_PageValidation
                break
            }
            ::error "No matching PageValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_PageValidation_1 {} {
        my jset title [::TitleValidation new]
    }
    
    method jctor_PageValidation_2 {document} {
        set node [::DomSearchHelper::getNode [[::TitleData::getInstance] jget NAME] [$document getElementsByTagName [[::PageData::getInstance] jget NAME]]]
        my jset title [::TitleValidation new $node]
    }
    
    method jctor_PageValidation_3 {hashMap} {
        my getFormData $hashMap
    }
    

    method getFormData {hashMap} {
        my jset title [::TitleValidation new $hashMap]
    }
    

    method isValid {} {
        my variable logUtil
        try {
            set valid true
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "PageValidation" [self] [[my jget commonStrings] jget IS_VALID]
            }
            if {[expr {![junbox [[my jget title] isValid] booleanValue]}]} {
                set valid false
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "PageValidation: " [jstr $valid]] [self] [[my jget commonStrings] jget IS_VALID]
            }
            return $valid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put "Failed to validate form" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        my variable title
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {![junbox [$title isValid] booleanValue]}]} {
                $stringBuffer append [$title validationInfo]
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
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
        set node [$document createElement [[::PageData::getInstance] jget NAME]]
        $node appendChild [[my jget title] toXmlNode $document]
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.page.PageValidation} ::PageValidation {::DomNodeInterface}

namespace eval ::PageValidation {
}


