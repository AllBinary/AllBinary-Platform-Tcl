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
# package org.allbinary.data.tree.dom

if {[info object isa class ::SimpleTransform]} {
    oo::define ::SimpleTransform superclass ::JObject
} else {
oo::class create ::SimpleTransform {
    superclass ::JObject
}
}

oo::define ::SimpleTransform {
    method initDefaults_SimpleTransform {} {
        my variable xsltFilePath dataFilePath
        set xsltFilePath {}
        set dataFilePath {}
    }
    method initFields_SimpleTransform {} {
        
        
        return
    }
    
    constructor {xsltFilePath dataFilePath} {
        my initDefaults_SimpleTransform
        next
        my jset xsltFilePath $xsltFilePath
        my jset dataFilePath $dataFilePath
    }
    

    method transform {} {
        set inputStream [::AbFileLocalInputStream new [::AbFile::createAbFileFromAbPath [my jget xsltFilePath]]]
        set document [::DomDocumentHelper::create [::AbFileLocalInputStream new [::AbFile::createAbFileFromAbPath [my jget dataFilePath]]]]
        set result [[::XslHelper::getInstance] translate [::StreamSource new $inputStream] [::StreamSource new [::StringBufferInputStream new [::XmlDocumentHelper::toString1 $document]]]]
        return $result
    }
}
jregisterclass {org.allbinary.data.tree.dom.SimpleTransform} ::SimpleTransform

namespace eval ::SimpleTransform {
}


