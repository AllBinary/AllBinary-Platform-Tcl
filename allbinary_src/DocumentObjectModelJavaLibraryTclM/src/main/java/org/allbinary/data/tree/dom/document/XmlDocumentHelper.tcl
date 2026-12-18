# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.data.tree.dom.document

if {[info object isa class ::XmlDocumentHelper]} {
    oo::define ::XmlDocumentHelper superclass ::JObject
} else {
oo::class create ::XmlDocumentHelper {
    superclass ::JObject
}
}

oo::define ::XmlDocumentHelper {
    method initDefaults_XmlDocumentHelper {} {
        my variable logUtil INDENT_NUMBER indent ignoreDeclaration
        set logUtil {}
        set INDENT_NUMBER {}
        set indent 0
        set ignoreDeclaration false
    }
    method initFields_XmlDocumentHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset INDENT_NUMBER "indent-number"
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_XmlDocumentHelper
        next
        my initFields_XmlDocumentHelper
        my init 4 true
    }
    

    method init {indent ignoreDeclaration} {
        my jset indent $indent
        my jset ignoreDeclaration $ignoreDeclaration
    }
    
    method createTransformer {args} {
        if {[llength $args] == 2} {
            lassign $args indent ignoreDeclaration
        set booleanFactory [::BooleanFactory::getInstance]
        set transformerFactory [[::XslHelper::getInstance] newTransformerFactory]
        try {
            $transformerFactory setAttribute [my jget INDENT_NUMBER] $indent
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
        }
        set transformer [$transformerFactory newTransformer]
        $transformer setOutputProperty [::OutputKeys::staticGet_ENCODING] [[::CharacterSetData::getInstance] jget UTF_8]
        $transformer setOutputProperty [::OutputKeys::staticGet_OMIT_XML_DECLARATION] [expr {$ignoreDeclaration ? [$booleanFactory jget YES] : [$booleanFactory jget NO]}]
        $transformer setOutputProperty [::OutputKeys::staticGet_INDENT] [$booleanFactory jget YES]
        return $transformer
            return
        }
        if {[llength $args] == 0} {
        set currentIndent 0
        set currentIgnoreDeclaration false
        set jmonitorN71096 [self]
        ::JThreads::enter $jmonitorN71096
        try {
            set currentIndent [my jget indent]
            set currentIgnoreDeclaration [my jget ignoreDeclaration]
        } finally {::JThreads::leave $jmonitorN71096}
        return [my createTransformer $currentIndent $currentIgnoreDeclaration]
            return
        }
        return [next {*}$args]
    }
    
    

    method format {xmlString} {
        return [my formatWithTransformer $xmlString [my createTransformer]]
    }
    

    method formatWithTransformer {xmlString transformer} {
        set src [::InputSource new [::StringReader new $xmlString]]
        set document [[[::DocumentBuilderFactory::newInstance] newDocumentBuilder] parse $src]
        set out [::StringWriter new]
        $transformer transform [::DOMSource new $document] [::StreamResult new $out]
        return [jstr $out]
    }
    
}
jregisterclass {org.allbinary.data.tree.dom.document.XmlDocumentHelper} ::XmlDocumentHelper

namespace eval ::XmlDocumentHelper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::XmlDocumentHelper new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::XmlDocumentHelper::staticGet_instance]
    }
    proc toString1 {document} {
        try {
            set domSource [::DOMSource new $document]
            set byteArrayOutputStream [::ByteArrayOutputStream new]
            set streamResult [::StreamResult new $byteArrayOutputStream]
            set copyTransformerFactory [[::XslHelper::getInstance] newTransformerFactory]
            set copyTransformer [$copyTransformerFactory newTransformer]
            $copyTransformer transform $domSource $streamResult
            return [jstr $byteArrayOutputStream]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
}


