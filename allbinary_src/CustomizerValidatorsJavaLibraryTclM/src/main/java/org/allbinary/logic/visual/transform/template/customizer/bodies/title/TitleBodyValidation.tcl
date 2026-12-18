#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 leIIgal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.bodies.title
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Validation}

if {[info object isa class ::TitleBodyValidation]} {
    oo::define ::TitleBodyValidation superclass ::Validation
} else {
oo::class create ::TitleBodyValidation {
    superclass ::Validation
}
}

oo::define ::TitleBodyValidation {
    method initDefaults_TitleBodyValidation {} {
        my variable logUtil body titleValidation
        set logUtil {}
        set body {}
        set titleValidation {}
    }
    method initFields_TitleBodyValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_TitleBodyValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_TitleBodyValidation_1 {*}$jctorArgs]
                next 
                my initFields_TitleBodyValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Document}]} {
                lassign $jctorArgs document
                lappend jctorCalls [list jctor_TitleBodyValidation_2 {*}$jctorArgs]
                next 
                my initFields_TitleBodyValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_TitleBodyValidation_3 {*}$jctorArgs]
                next 
                my initFields_TitleBodyValidation
                break
            }
            ::error "No matching TitleBodyValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TitleBodyValidation_1 {} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        set stringUtil [::StringUtil::getInstance]
        my jset body [$stringUtil jget EMPTY_STRING]
        my jset titleValidation [::TitleNotRequiredValidation new]
    }
    
    method jctor_TitleBodyValidation_2 {document} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget CONSTRUCTOR] [self] "Constructor(document)"
        }
        set nodeList [$document getElementsByTagName [[::BodyData::getInstance] jget NAME]]
        for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
            set aBodyNode [$nodeList item $index]
            set aBodyValueNode [::DomSearchHelper::getNode [::DomData::staticGet_VALUE] [$aBodyNode getChildNodes]]
            my jset body [::DomNodeHelper::getTextNodeValue $aBodyValueNode]
            set titleNode [::DomSearchHelper::getNode [[::TitleData::getInstance] jget NAME] [$aBodyNode getChildNodes]]
            my jset titleValidation [::TitleNotRequiredValidation new $titleNode]
            if {[expr {$index > 1}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    [my jget logUtil] putF "To Many Body Nodes" [self] [[my jget commonStrings] jget CONSTRUCTOR]
                }
            }
        }
    }
    
    method jctor_TitleBodyValidation_3 {hashMap} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "Constructor(hashmap)"
        }
        my getFormData $hashMap
    }
    

    method getFormData {hashMap} {
        my jset body [$hashMap get [[::BodyData::getInstance] jget NAME]]
        my jset titleValidation [::TitleNotRequiredValidation new $hashMap]
    }
    

    method isValid {} {
        my variable logUtil
        try {
            set isValid true
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "TitleBodyValidation" [self] [[my jget commonStrings] jget IS_VALID]
            }
            if {[expr {![[::StringValidationUtil::getInstance] isValidNotRequired [my jget body] [[::BodyData::getInstance] jget MIN] [::AbSqlData::staticGet_MAXBLOB]]}]} {
                set isValid false
            }
            if {[expr {![junbox [[my jget titleValidation] isValid] booleanValue]}]} {
                set isValid false
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "TitleBodyValidation: " [jstr $isValid]] [self] [[my jget commonStrings] jget IS_VALID]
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
        my variable body
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "Title Body: " $body] [self] "toXmlNode(document)"
        }
        set node [::ModDomHelper::createNameValueNodes $document [[::BodyData::getInstance] jget NAME] $body]
        $node appendChild [[my jget titleValidation] toXmlNode $document]
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation} ::TitleBodyValidation {::DomNodeInterface}

namespace eval ::TitleBodyValidation {
}


