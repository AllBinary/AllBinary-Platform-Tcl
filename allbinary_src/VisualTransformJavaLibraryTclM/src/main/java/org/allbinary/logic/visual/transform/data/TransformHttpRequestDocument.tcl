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
# package org.allbinary.logic.visual.transform.data

if {[info object isa class ::TransformHttpRequestDocument]} {
    oo::define ::TransformHttpRequestDocument superclass ::JObject
} else {
oo::class create ::TransformHttpRequestDocument {
    superclass ::JObject
}
}

oo::define ::TransformHttpRequestDocument {
    method initDefaults_TransformHttpRequestDocument {} {
        my variable logUtil commonStrings baseNode document
        set logUtil {}
        set commonStrings {}
        set baseNode {}
        set document {}
    }
    method initFields_TransformHttpRequestDocument {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_TransformHttpRequestDocument
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs pageContext weblisketSession
                lappend jctorCalls [list jctor_TransformHttpRequestDocument_1 {*}$jctorArgs]
                next 
                my initFields_TransformHttpRequestDocument
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs searchRequest
                lappend jctorCalls [list jctor_TransformHttpRequestDocument_2 {*}$jctorArgs]
                next 
                my initFields_TransformHttpRequestDocument
                break
            }
            ::error "No matching TransformHttpRequestDocument constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TransformHttpRequestDocument_1 {pageContext weblisketSession} {
        try {
            set contentType [[::AcceptableResponseGenerator::getInstance] get [$pageContext getRequest]]
            my jset document [::DomDocumentHelper::create]
            set contentTypeNode [[my jget document] createElement $contentType]
            set languageTypeNode [[my jget document] createElement [::TransformHttpRequestDocument::staticGet_language]]
            set localTypeNode [[my jget document] createElement [::TransformHttpRequestDocument::staticGet_local]]
            my jset baseNode $localTypeNode
            $languageTypeNode appendChild $localTypeNode
            $contentTypeNode appendChild $languageTypeNode
            [my jget document] appendChild $contentTypeNode
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] putF [my log] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
            }
            ::error $e
        }
    }
    
    method jctor_TransformHttpRequestDocument_2 {searchRequest} {
        try {
            set contentType [$searchRequest getContentType]
            my jset document [::DomDocumentHelper::create]
            set contentTypeNode [[my jget document] createElement $contentType]
            set languageTypeNode [[my jget document] createElement [::TransformHttpRequestDocument::staticGet_language]]
            set localTypeNode [[my jget document] createElement [::TransformHttpRequestDocument::staticGet_local]]
            my jset baseNode $localTypeNode
            $languageTypeNode appendChild $localTypeNode
            $contentTypeNode appendChild $languageTypeNode
            [my jget document] appendChild $contentTypeNode
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
            }
            ::error $e
        }
    }
    

    method getBaseNode {} {
        return [my jget baseNode]
    }
    

    method getDoc {} {
        return [my jget document]
    }
    

    method log {} {
        my variable baseNode
        set stringBuffer [::StringMaker new]
        if {[expr {$baseNode ne {}}]} {
            $stringBuffer append "BaseNode: "
            $stringBuffer append [$baseNode getNodeName]
        } else {
            $stringBuffer append "Log-Error: BaseNode is Null"
        }
        $stringBuffer append "\nDocument: "
        $stringBuffer append [::XmlDocumentHelper::toString1 [my jget document]]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.data.TransformHttpRequestDocument} ::TransformHttpRequestDocument {::TransformDocumentInterface}

namespace eval ::TransformHttpRequestDocument {
    variable languageValue {}
    variable languageSet 0
    proc staticGet_language {} {
        variable languageValue
        variable languageSet
        if {!$languageSet} {
            set languageSet 1
            set languageValue "en"
        }
        return $languageValue
    }
    proc staticSet_language {value} {
        variable languageValue
        variable languageSet
        set languageSet 1
        set languageValue $value
    }
    variable localValue {}
    variable localSet 0
    proc staticGet_local {} {
        variable localValue
        variable localSet
        if {!$localSet} {
            set localSet 1
            set localValue "US"
        }
        return $localValue
    }
    proc staticSet_local {value} {
        variable localValue
        variable localSet
        set localSet 1
        set localValue $value
    }
}


