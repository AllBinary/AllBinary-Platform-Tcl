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

if {[info object isa class ::TransformDocument]} {
    oo::define ::TransformDocument superclass ::JObject
} else {
oo::class create ::TransformDocument {
    superclass ::JObject
}
}

oo::define ::TransformDocument {
    method initDefaults_TransformDocument {} {
        my variable logUtil commonStrings baseNode document
        set logUtil {}
        set commonStrings {}
        set baseNode {}
        set document {}
    }
    method initFields_TransformDocument {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_TransformDocument
        next
        my initFields_TransformDocument
        try {
            my jset document [::DomDocumentHelper::create]
            set allbinaryNode [[my jget document] createElement "allbinary"]
            my jset baseNode $allbinaryNode
            [my jget document] appendChild [my jget baseNode]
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
jregisterclass {org.allbinary.logic.visual.transform.data.TransformDocument} ::TransformDocument {::TransformDocumentInterface}

namespace eval ::TransformDocument {
}


