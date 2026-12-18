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

if {[info object isa class ::TitleValidation]} {
    oo::define ::TitleValidation superclass ::TitleView
} else {
oo::class create ::TitleValidation {
    superclass ::TitleView
}
}

oo::define ::TitleValidation {
    method initDefaults_TitleValidation {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TitleValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_TitleValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_TitleValidation_1 {*}$jctorArgs]
                next 
                my initFields_TitleValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_TitleValidation_2 {*}$jctorArgs]
                next $node
                my initFields_TitleValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_TitleValidation_3 {*}$jctorArgs]
                next $hashMap
                my initFields_TitleValidation
                break
            }
            ::error "No matching TitleValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TitleValidation_1 {} {
        
    }
    
    method jctor_TitleValidation_2 {node} {
        
    }
    
    method jctor_TitleValidation_3 {hashMap} {
        
    }
    

    method isValid {} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "TitleValidation" [self] [[my jget commonStrings] jget IS_VALID]
            }
            set valid true
            if {[expr {![[::StringValidationUtil::getInstance] isValidRequired [my getTitle] 1 [[::TitleData::getInstance] jget MAXLEN]]}]} {
                set valid false
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "TitleValidation: " [jstr $valid]] [self] [[my jget commonStrings] jget IS_VALID]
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
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation} ::TitleValidation {::ValidationInterface}

namespace eval ::TitleValidation {
}


