#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# III
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.meta
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Validation}

if {[info object isa class ::MetaValidation]} {
    oo::define ::MetaValidation superclass ::Validation
} else {
oo::class create ::MetaValidation {
    superclass ::Validation
}
}

oo::define ::MetaValidation {
    method initDefaults_MetaValidation {} {
        my variable logUtil label name httpEquiv content
        set logUtil {}
        set label {}
        set name {}
        set httpEquiv {}
        set content {}
    }
    method initFields_MetaValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_MetaValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 4} {
                lassign $jctorArgs htmlMetaAttributeData label attributeValue contentValue
                lappend jctorCalls [list jctor_MetaValidation_1 {*}$jctorArgs]
                next 
                my initFields_MetaValidation
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs document
                lappend jctorCalls [list jctor_MetaValidation_2 {*}$jctorArgs]
                next 
                my initFields_MetaValidation
                break
            }
            ::error "No matching MetaValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_MetaValidation_1 {htmlMetaAttributeData label attributeValue contentValue} {
        my jset label $label
        if {[jequals $htmlMetaAttributeData [[::HtmlMetaAttributeDataFactory::getInstance] jget HTTP_EQUIV]]} {
            my jset httpEquiv $attributeValue
        } elseif {[jequals $htmlMetaAttributeData [[::HtmlMetaAttributeDataFactory::getInstance] jget NAME]]} {
            my jset name $attributeValue
        }
        my jset content $contentValue
    }
    
    method jctor_MetaValidation_2 {document} {
        ::error [jexception Exception [[::CommonStrings::getInstance] jget NOT_IMPLEMENTED]]
    }
    

    method isValid {} {
        try {
            set valid true
            return $valid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put "Failed to validate form" [self] [[my jget commonStrings] jget IS_VALID] $e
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
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        set htmlMetaAttributeDataFactory [::HtmlMetaAttributeDataFactory::getInstance]
        $hashMap put [jstr [[::HtmlMetaData::getInstance] jget LABEL]] [my jget label]
        $hashMap put [jstr [$htmlMetaAttributeDataFactory jget NAME]] [my jget name]
        $hashMap put [jstr [$htmlMetaAttributeDataFactory jget HTTP_EQUIV]] [my jget httpEquiv]
        $hashMap put [jstr [$htmlMetaAttributeDataFactory jget CONTENT]] [my jget content]
        return $hashMap
    }
    

    method toXmlNode {document} {
        set node [::ModDomHelper::createNameValueNodes $document [jstr [[::HtmlMetaData::getInstance] jget NAME]] [my toHashMap]]
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetaValidation} ::MetaValidation {::DomNodeInterface}

namespace eval ::MetaValidation {
}


