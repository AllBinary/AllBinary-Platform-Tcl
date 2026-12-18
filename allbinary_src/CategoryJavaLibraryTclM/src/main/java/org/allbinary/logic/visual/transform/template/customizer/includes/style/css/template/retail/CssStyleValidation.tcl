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
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Validation}

if {[info object isa class ::CssStyleValidation]} {
    oo::define ::CssStyleValidation superclass ::Validation
} else {
oo::class create ::CssStyleValidation {
    superclass ::Validation
}
}

oo::define ::CssStyleValidation {
    method initDefaults_CssStyleValidation {} {
        my variable logUtil cssStyleElementVector
        set logUtil {}
        set cssStyleElementVector {}
    }
    method initFields_CssStyleValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_CssStyleValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_CssStyleValidation_1 {*}$jctorArgs]
                next 
                my initFields_CssStyleValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Document}]} {
                lassign $jctorArgs document
                lappend jctorCalls [list jctor_CssStyleValidation_2 {*}$jctorArgs]
                next 
                my initFields_CssStyleValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_CssStyleValidation_3 {*}$jctorArgs]
                next 
                my initFields_CssStyleValidation
                break
            }
            ::error "No matching CssStyleValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_CssStyleValidation_1 {} {
        my jset cssStyleElementVector [::BasicArrayListD new]
    }
    
    method jctor_CssStyleValidation_2 {document} {
        my jset cssStyleElementVector [[::StylesValidationFactory::getInstance] getInstance $document]
    }
    
    method jctor_CssStyleValidation_3 {hashMap} {
        my jset cssStyleElementVector [::StylesValidationFactory::getInstance $hashMap]
    }
    

    method isValid {} {
        my variable logUtil cssStyleElementVector
        try {
            set isValid true
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget IS_VALID]
            }
            set size [$cssStyleElementVector size]
            for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
                set styleValidationInterface [$cssStyleElementVector get $i]
                if {[expr {![junbox [$styleValidationInterface isValid] booleanValue]}]} {
                    set isValid false
                }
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
        my variable cssStyleElementVector
        set node [$document createElement [[::StylesData::getInstance] jget NAME]]
        set styleNode [$document createElement [[::StyleData::getInstance] jget NAME]]
        $node appendChild $styleNode
        set size [$cssStyleElementVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set styleDomNodeInterface [$cssStyleElementVector get $i]
            $styleNode appendChild [$styleDomNodeInterface toXmlNode $document]
        }
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation} ::CssStyleValidation {::DomNodeInterface}

namespace eval ::CssStyleValidation {
}


