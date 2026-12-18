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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TitleView}

if {[info object isa class ::TitleNotRequiredValidation]} {
    oo::define ::TitleNotRequiredValidation superclass ::TitleView
} else {
oo::class create ::TitleNotRequiredValidation {
    superclass ::TitleView
}
}

oo::define ::TitleNotRequiredValidation {
    method initDefaults_TitleNotRequiredValidation {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TitleNotRequiredValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_TitleNotRequiredValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_TitleNotRequiredValidation_1 {*}$jctorArgs]
                next 
                my initFields_TitleNotRequiredValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_TitleNotRequiredValidation_2 {*}$jctorArgs]
                next $node
                my initFields_TitleNotRequiredValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_TitleNotRequiredValidation_3 {*}$jctorArgs]
                next $hashMap
                my initFields_TitleNotRequiredValidation
                break
            }
            ::error "No matching TitleNotRequiredValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TitleNotRequiredValidation_1 {} {
        
    }
    
    method jctor_TitleNotRequiredValidation_2 {node} {
        
    }
    
    method jctor_TitleNotRequiredValidation_3 {hashMap} {
        
    }
    

    method isValid {} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget IS_VALID]
            }
            set valid true
            if {[expr {![[::StringValidationUtil::getInstance] isValidNotRequired [my getTitle] 0 [[::TitleData::getInstance] jget MAXLEN]]}]} {
                set valid false
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Title: "
                $stringBuffer append [my getTitle]
                $stringBuffer append "End: "
                $stringBuffer appendboolean $valid
                $logUtil putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget IS_VALID]
            }
            return $valid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put "Failed to validate form" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        try {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Title is not valid."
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
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleNotRequiredValidation} ::TitleNotRequiredValidation {::ValidationInterface}

namespace eval ::TitleNotRequiredValidation {
}


