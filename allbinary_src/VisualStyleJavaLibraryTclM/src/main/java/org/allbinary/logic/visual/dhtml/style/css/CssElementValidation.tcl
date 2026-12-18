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
# package org.allbinary.logic.visual.dhtml.style.css
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CssElementView}

if {[info object isa class ::CssElementValidation]} {
    oo::define ::CssElementValidation superclass ::CssElementView
} else {
oo::class create ::CssElementValidation {
    superclass ::CssElementView
}
}

oo::define ::CssElementValidation {
    method initDefaults_CssElementValidation {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_CssElementValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_CssElementValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_CssElementValidation_1 {*}$jctorArgs]
                next 
                my initFields_CssElementValidation
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_CssElementValidation_2 {*}$jctorArgs]
                next $node
                my initFields_CssElementValidation
                break
            }
            ::error "No matching CssElementValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_CssElementValidation_1 {} {
        
    }
    
    method jctor_CssElementValidation_2 {node} {
        
    }
    

    method isValid {} {
        my variable logUtil
        try {
            set valid true
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "CssElementValidation" [self] [[my jget commonStrings] jget IS_VALID]
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "CssElementValidation: " [jstr $valid]] [self] [[my jget commonStrings] jget IS_VALID]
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
            $stringBuffer append [my getValue]
            $stringBuffer append " Css Style is not valid."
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
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.CssElementValidation} ::CssElementValidation {::ValidationInterface}

namespace eval ::CssElementValidation {
}


