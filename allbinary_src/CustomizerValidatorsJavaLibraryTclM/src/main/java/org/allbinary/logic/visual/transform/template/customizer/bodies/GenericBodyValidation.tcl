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
# package org.allbinary.logic.visual.transform.template.customizer.bodies
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Validation}

if {[info object isa class ::GenericBodyValidation]} {
    oo::define ::GenericBodyValidation superclass ::Validation
} else {
oo::class create ::GenericBodyValidation {
    superclass ::Validation
}
}

oo::define ::GenericBodyValidation {
    method initDefaults_GenericBodyValidation {} {
        my variable logUtil body
        set logUtil {}
        set body {}
    }
    method initFields_GenericBodyValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_GenericBodyValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_GenericBodyValidation_1 {*}$jctorArgs]
                next 
                my initFields_GenericBodyValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Document}]} {
                lassign $jctorArgs document
                lappend jctorCalls [list jctor_GenericBodyValidation_2 {*}$jctorArgs]
                next 
                my initFields_GenericBodyValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_GenericBodyValidation_3 {*}$jctorArgs]
                next 
                my initFields_GenericBodyValidation
                break
            }
            ::error "No matching GenericBodyValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_GenericBodyValidation_1 {} {
        my jset body [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
    
    method jctor_GenericBodyValidation_2 {document} {
        set nodeList [$document getElementsByTagName [[::BodyData::getInstance] jget NAME]]
        for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
            set aBodyNode [$nodeList item $index]
            set aBodyValueNode [::DomSearchHelper::getNode [::DomData::staticGet_VALUE] [$aBodyNode getChildNodes]]
            my jset body [::DomNodeHelper::getTextNodeValue $aBodyValueNode]
        }
    }
    
    method jctor_GenericBodyValidation_3 {hashMap} {
        my getFormData $hashMap
    }
    

    method getFormData {hashMap} {
        my jset body [$hashMap get [[::BodyData::getInstance] jget NAME]]
    }
    

    method isValid {} {
        my variable logUtil
        try {
            set isValid true
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget IS_VALID]
            }
            if {[expr {![[::StringValidationUtil::getInstance] isValidNotRequired [my jget body] [[::BodyData::getInstance] jget MIN] [::AbSqlData::staticGet_MAXBLOB]]}]} {
                set isValid false
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "BodyValidation: " [jstr $isValid]] [self] [[my jget commonStrings] jget IS_VALID]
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
            if {1} {
                $stringBuffer append "Error: Data submitted is < "
                $stringBuffer appendint [[::BodyData::getInstance] jget MIN]
                $stringBuffer append " or > "
                $stringBuffer appendint [::AbSqlData::staticGet_MAXBLOB]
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
        set node [::ModDomHelper::createNameValueNodes $document [[::BodyData::getInstance] jget NAME] [my jget body]]
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.bodies.GenericBodyValidation} ::GenericBodyValidation {::DomNodeInterface}

namespace eval ::GenericBodyValidation {
}


