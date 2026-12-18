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
# package org.allbinary.logic.control.workflow.request

if {[info object isa class ::BasicWorkFlow]} {
    oo::define ::BasicWorkFlow superclass ::JObject
} else {
oo::class create ::BasicWorkFlow {
    superclass ::JObject
}
}

oo::define ::BasicWorkFlow {
    method initDefaults_BasicWorkFlow {} {
        my variable logUtil commonStrings workFlowDoc workFlowName storeName
        set logUtil {}
        set commonStrings {}
        set workFlowDoc {}
        set workFlowName {}
        set storeName {}
    }
    method initFields_BasicWorkFlow {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_BasicWorkFlow
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_BasicWorkFlow_1 {*}$jctorArgs]
                next 
                my initFields_BasicWorkFlow
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs hashMap pageContext
                lappend jctorCalls [list jctor_BasicWorkFlow_2 {*}$jctorArgs]
                next 
                my initFields_BasicWorkFlow
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_BasicWorkFlow_3 {*}$jctorArgs]
                next 
                my initFields_BasicWorkFlow
                break
            }
            ::error "No matching BasicWorkFlow constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_BasicWorkFlow_1 {} {
        my jset workFlowName [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset workFlowDoc [::DomDocumentHelper::create]
        set workFlowNode [[my jget workFlowDoc] createElement [[::WorkFlowData::getInstance] jget WORKFLOW]]
        [my jget workFlowDoc] appendChild $workFlowNode
    }
    
    method jctor_BasicWorkFlow_2 {hashMap pageContext} {
        set weblisketSession [::WeblisketSession new $hashMap $pageContext]
        my jset storeName [$weblisketSession getStoreName]
        set requestHashMap [[::RequestParams new $pageContext] toHashMap]
        my jset workFlowName [$requestHashMap get [[::WorkFlowData::getInstance] jget NAME]]
        my jset workFlowDoc [::DomDocumentHelper::create [$requestHashMap get [[::WorkFlowData::getInstance] jget DATA]]]
    }
    
    method jctor_BasicWorkFlow_3 {hashMap} {
        my jset workFlowName [$hashMap get [[::WorkFlowData::getInstance] jget NAME]]
        my jset storeName [$hashMap get [[::StoreFrontData::getInstance] jget NAME]]
        my jset workFlowDoc [::DomDocumentHelper::create [$hashMap get [[::WorkFlowData::getInstance] jget DATA]]]
    }
    

    method getName {} {
        return [my jget workFlowName]
    }
    

    method getStoreName {} {
        return [my jget storeName]
    }
    

    method getKey {} {
        return [my getName]
    }
    

    method toVector {} {
        set values [::BasicArrayListD new]
        $values add [my jget workFlowName]
        $values add [my jget storeName]
        $values add [::XmlDocumentHelper::toString1 [my jget workFlowDoc]]
        set calendar [::Calendar::getInstance]
        set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
        $values add $time
        $values add $time
        return $values
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [[::WorkFlowData::getInstance] jget NAME] [my jget workFlowName]
        $hashMap put [[::StoreFrontData::getInstance] jget NAME] [my jget storeName]
        $hashMap put [[::WorkFlowData::getInstance] jget DATA] [::XmlDocumentHelper::toString1 [my jget workFlowDoc]]
        set calendar [::Calendar::getInstance]
        set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
        $hashMap put [[::EntryData::getInstance] jget LASTMODIFIED] $time
        return $hashMap
    }
    

    method toXmlNode {document} {
        try {
            set hashMap [my toHashMap]
            set keySet [$hashMap keySet]
            set node [$document createElement [[::WorkFlowData::getInstance] jget WORKFLOW]]
            set nameArray [$keySet toArray]
            set size [$nameArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set name [$nameArray get $index]
                set value [$hashMap get $name]
                $node appendChild [::ModDomHelper::createNameValueNodes $document $name $value]
            }
            return $node
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "toXmlNode()" $e
            }
            return {}
        }
    }
    

    method toXmlDoc {} {
        try {
            return [my jget workFlowDoc]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "toXmlDoc()" $e
            }
            return {}
        }
    }
    

    method isValid {} {
        try {
            set returnBoolean true
            if {[expr {[my jget workFlowName] eq {}}]} {
                set returnBoolean false
            }
            return $returnBoolean
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put "Failed to validate" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {[my jget workFlowName] eq {}}]} {
                $stringBuffer append "No WorkFlow name specified."
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to generate validation error info" [self] "validationInfo()" $e
            }
            return "Error Getting Validation Info"
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
}
jregisterclass {org.allbinary.logic.control.workflow.request.BasicWorkFlow} ::BasicWorkFlow

namespace eval ::BasicWorkFlow {
}


