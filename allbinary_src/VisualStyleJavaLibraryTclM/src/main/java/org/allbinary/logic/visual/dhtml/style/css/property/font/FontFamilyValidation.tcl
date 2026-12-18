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
# package org.allbinary.logic.visual.dhtml.style.css.property.font
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::FontFamilyView}

if {[info object isa class ::FontFamilyValidation]} {
    oo::define ::FontFamilyValidation superclass ::FontFamilyView
} else {
oo::class create ::FontFamilyValidation {
    superclass ::FontFamilyView
}
}

oo::define ::FontFamilyValidation {
    method initDefaults_FontFamilyValidation {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_FontFamilyValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_FontFamilyValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_FontFamilyValidation_1 {*}$jctorArgs]
                next 
                my initFields_FontFamilyValidation
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_FontFamilyValidation_2 {*}$jctorArgs]
                next $node
                my initFields_FontFamilyValidation
                break
            }
            ::error "No matching FontFamilyValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_FontFamilyValidation_1 {} {
        
    }
    
    method jctor_FontFamilyValidation_2 {node} {
        
    }
    

    method isValid {} {
        my variable logUtil
        try {
            set valid true
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "FontFamilyValidation" [self] [[my jget commonStrings] jget IS_VALID]
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "CssValidation: " [jstr $valid]] [self] [[my jget commonStrings] jget IS_VALID]
            }
            return $valid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put "Failed to validate data" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        try {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Css Font Family Property Validation Error"
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to generate validation info error" [self] "validationInfo()" $e
            }
            return "Error Validating Data"
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyValidation} ::FontFamilyValidation {::ValidationInterface}

namespace eval ::FontFamilyValidation {
}


