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
# package org.allbinary.data.tree.dom.document

if {[info object isa class ::DomDocumentHelper]} {
    oo::define ::DomDocumentHelper superclass ::JObject
} else {
oo::class create ::DomDocumentHelper {
    superclass ::JObject
}
}

oo::define ::DomDocumentHelper {
    method initDefaults_DomDocumentHelper {} {
    }
    method initFields_DomDocumentHelper {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
    
}
jregisterclass {org.allbinary.data.tree.dom.document.DomDocumentHelper} ::DomDocumentHelper

namespace eval ::DomDocumentHelper {
    proc init {} {
        set commonPhoneStrings [::CommonPhoneStrings::getInstance]
        ::System::setProperty "jdk.xml.maxElementDepth" [$commonPhoneStrings jget ZERO]
        ::System::setProperty "jdk.xml.xpathExprOpLimit" [$commonPhoneStrings jget ZERO]
        ::System::setProperty "jdk.xml.xpathTotalOpLimit" [$commonPhoneStrings jget ZERO]
        set LIMIT "500000"
        ::System::setProperty "jdk.xml.maxGeneralEntitySizeLimit" $LIMIT
        ::System::setProperty "jdk.xml.totalEntitySizeLimit" $LIMIT
    }
    proc create {args} {
        if {[llength $args] == 0} {return [create_overload0 {*}$args]}
        if {[llength $args] == 1 && [joverload $args {InputStream}]} {return [create_overload1 {*}$args]}
        if {[llength $args] == 1 && [joverload $args {String}]} {return [create_overload2 {*}$args]}
        if {[llength $args] ni {0 1 1}} {::error [jexception NoSuchMethodError "create with [llength $args] arguments"]}
        ::error "No matching overload for create"
    }
    proc create_overload0 {} {
        try {
            set factory [::DocumentBuilderFactory::newInstance]
            set builder [$factory newDocumentBuilder]
            set document [$builder newDocument]
            return $document
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return {}
        }
    }
    proc create_overload1 {inputStream} {
        try {
            set factory [::DocumentBuilderFactory::newInstance]
            set builder [$factory newDocumentBuilder]
            set document [$builder parse $inputStream]
            return $document
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    proc create_overload2 {xmlString} {
        try {
            set factory [::DocumentBuilderFactory::newInstance]
            set builder [$factory newDocumentBuilder]
            set document [$builder parse [::StringBufferInputStream new $xmlString]]
            return $document
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
}


