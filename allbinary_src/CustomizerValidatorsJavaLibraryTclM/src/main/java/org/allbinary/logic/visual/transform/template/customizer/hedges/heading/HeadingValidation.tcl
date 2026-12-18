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
# package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Validation}

if {[info object isa class ::HeadingValidation]} {
    oo::define ::HeadingValidation superclass ::Validation
} else {
oo::class create ::HeadingValidation {
    superclass ::Validation
}
}

oo::define ::HeadingValidation {
    method initDefaults_HeadingValidation {} {
        my variable logUtil title logo
        set logUtil {}
        set title {}
        set logo {}
    }
    method initFields_HeadingValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_HeadingValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_HeadingValidation_1 {*}$jctorArgs]
                next 
                my initFields_HeadingValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Document}]} {
                lassign $jctorArgs document
                lappend jctorCalls [list jctor_HeadingValidation_2 {*}$jctorArgs]
                next 
                my initFields_HeadingValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_HeadingValidation_3 {*}$jctorArgs]
                next 
                my initFields_HeadingValidation
                break
            }
            ::error "No matching HeadingValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_HeadingValidation_1 {} {
        my jset title [::TitleValidation new]
        my jset logo [::LogoValidation new]
    }
    
    method jctor_HeadingValidation_2 {document} {
        set headingNodeList [$document getElementsByTagName [::HeadingData::staticGet_NAME]]
        set titleNode [::DomSearchHelper::getNode [[::TitleData::getInstance] jget NAME] [[$headingNodeList item 0] getChildNodes]]
        set logoNode [::DomSearchHelper::getNode [[::LogoData::getInstance] jget NAME] [[$headingNodeList item 0] getChildNodes]]
        my jset title [::TitleValidation new $titleNode]
        my jset logo [::LogoValidation new $logoNode]
    }
    
    method jctor_HeadingValidation_3 {hashMap} {
        my getFormData $hashMap
    }
    

    method getFormData {hashMap} {
        my jset title [::TitleValidation new $hashMap]
        my jset logo [::LogoValidation new $hashMap]
    }
    

    method isValid {} {
        my variable logUtil logo
        try {
            set valid true
            set titleValid true
            set logoValid true
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget IS_VALID]
            }
            if {[expr {![junbox [[my jget title] isValid] booleanValue]}]} {
                set titleValid false
            }
            if {[expr {![junbox [$logo isValid] booleanValue]}]} {
                set logoValid false
            } else {
                $logo processLogoFile
            }
            if {[expr {[expr {![junbox $titleValid booleanValue]}] && [expr {![junbox $logoValid booleanValue]}]}]} {
                set valid false
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "HeadingValidation: " [jstr $valid]] [self] [[my jget commonStrings] jget IS_VALID]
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
        try {
            set valid true
            set titleValid true
            set logoValid true
            set stringBuffer [::StringMaker new]
            if {[expr {![junbox [[my jget title] isValid] booleanValue]}]} {
                set titleValid false
            }
            if {[expr {![junbox [[my jget logo] isValid] booleanValue]}]} {
                set logoValid false
            }
            if {[expr {[expr {![junbox $titleValid booleanValue]}] && [expr {![junbox $logoValid booleanValue]}]}]} {
                set valid false
            }
            if {[expr {![junbox $valid booleanValue]}]} {
                $stringBuffer append "Include a title and/or logo for the header."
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
        set node [$document createElement [::HeadingData::staticGet_NAME]]
        $node appendChild [[my jget logo] toXmlNode $document]
        $node appendChild [[my jget title] toXmlNode $document]
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation} ::HeadingValidation {::DomNodeInterface}

namespace eval ::HeadingValidation {
}


