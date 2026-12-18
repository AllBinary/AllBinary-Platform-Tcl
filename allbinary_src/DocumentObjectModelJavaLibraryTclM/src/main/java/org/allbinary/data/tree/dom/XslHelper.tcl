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

#import org.allbinary.data.tree.dom.document.DomDocumentHelper;
if {[info object isa class ::XslHelper]} {
    oo::define ::XslHelper superclass ::JObject
} else {
oo::class create ::XslHelper {
    superclass ::JObject
}
}

oo::define ::XslHelper {
    method initDefaults_XslHelper {} {
        my variable processor
        set processor {}
    }
    method initFields_XslHelper {} {
        my jset processor [::XslHelper_Processor::staticGet_JAXP]
        return
    }
    

    method getProcessor {} {
        return [my jget processor]
    }
    

    method setProcessor {processor} {
        my jset processor [::Objects::requireNonNull $processor]
    }
    

    method newTransformerFactory {} {
        return [[my jget processor] newTransformerFactory]
    }
    
    
    constructor {} {
        my initDefaults_XslHelper
        next
        my initFields_XslHelper
    }
    
    method translate {args} {
        if {[llength $args] == 3 && [joverload $args {StreamSource StreamSource StreamResult}]} {
            lassign $args xsltStreamSource xmlStreamSource streamResult
        try {
            set transformerFactory [my newTransformerFactory]
            set transformer [$transformerFactory newTransformer $xsltStreamSource]
            $transformer transform $xmlStreamSource $streamResult
            return [$streamResult getOutputStream]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
            return
        }
        if {[llength $args] == 4} {
            lassign $args resolver xsltStreamSource xmlStreamSource streamResult
        try {
            set tFactory [my newTransformerFactory]
            $tFactory setURIResolver $resolver
            set transformer [$tFactory newTransformer $xsltStreamSource]
            $transformer transform $xmlStreamSource $streamResult
            return [$streamResult getOutputStream]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
            return
        }
        if {[llength $args] == 2 && [joverload $args {StreamSource Document}]} {
            lassign $args xsltStreamSource xmlDocument
        try {
            set outputStream [::ByteArrayOutputStream new]
            return [jstr [my translate $xsltStreamSource [::StreamSource new [::StringBufferInputStream new [::XmlDocumentHelper::toString1 $xmlDocument]]] [::StreamResult new $outputStream]]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
            return
        }
        if {[llength $args] == 2 && [joverload $args {StreamSource StreamSource}]} {
            lassign $args xsltStreamSource xmlStreamSource
        try {
            set outputStream [::ByteArrayOutputStream new]
            return [jstr [my translate $xsltStreamSource $xmlStreamSource [::StreamResult new $outputStream]]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
            return
        }
        if {[llength $args] == 3 && [joverload $args {URIResolver StreamSource StreamSource}]} {
            lassign $args resolver xsltStreamSource xmlStreamSource
        try {
            set outputStream [::ByteArrayOutputStream new]
            return [jstr [my translate $resolver $xsltStreamSource $xmlStreamSource [::StreamResult new $outputStream]]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method translateTemplate {templates xmlStreamSource} {
        try {
            set outputStream [::ByteArrayOutputStream new]
            set streamResult [::StreamResult new $outputStream]
            [$templates newTransformer] transform $xmlStreamSource $streamResult
            return [jstr [$streamResult getOutputStream]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    
    
    
    

    method export {outputFile xsltFilePath xmlDocument} {
        try {
            $outputFile createNewFile
            my translate [::StreamSource new $xsltFilePath] [::StreamSource new [::StringBufferInputStream new [::XmlDocumentHelper::toString1 $xmlDocument]]] [::StreamResult new $outputFile]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.data.tree.dom.XslHelper} ::XslHelper

namespace eval ::XslHelper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::XslHelper new]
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
        return [::XslHelper::staticGet_instance]
    }
}

if {[info object isa class ::XslHelper_Processor]} {
    oo::define ::XslHelper_Processor superclass ::JObject
} else {
oo::class create ::XslHelper_Processor {
    superclass ::JObject
}
}

oo::define ::XslHelper_Processor {
    method initDefaults_XslHelper_Processor {} {
        my variable name factory
        set name {}
        set factory {}
    }
    method initFields_XslHelper_Processor {} {
            
            
        return
    }
        
    constructor {name factory} {
        my initDefaults_XslHelper_Processor
        next
            my jset name $name
            my jset factory $factory
        }
        
        
        
        

        method newTransformerFactory {} {
            return [[my jget factory] get]
        }
        

        method toString {} {
            return [my jget name]
        }
}
jregisterclass {org.allbinary.data.tree.dom.XslHelper_Processor} ::XslHelper_Processor

namespace eval ::XslHelper_Processor {
        variable QUIXSLT_FACTORY_PROPERTYValue {}
    variable QUIXSLT_FACTORY_PROPERTYSet 0
    proc staticGet_QUIXSLT_FACTORY_PROPERTY {} {
        variable QUIXSLT_FACTORY_PROPERTYValue
        variable QUIXSLT_FACTORY_PROPERTYSet
        if {!$QUIXSLT_FACTORY_PROPERTYSet} {
            set QUIXSLT_FACTORY_PROPERTYSet 1
            set QUIXSLT_FACTORY_PROPERTYValue "allbinary.xslt.quixslt.factory"
        }
        return $QUIXSLT_FACTORY_PROPERTYValue
    }
    proc staticSet_QUIXSLT_FACTORY_PROPERTY {value} {
        variable QUIXSLT_FACTORY_PROPERTYValue
        variable QUIXSLT_FACTORY_PROPERTYSet
        set QUIXSLT_FACTORY_PROPERTYSet 1
        set QUIXSLT_FACTORY_PROPERTYValue $value
    }
        variable GAEValue {}
    variable GAESet 0
    proc staticGet_GAE {} {
        variable GAEValue
        variable GAESet
        if {!$GAESet} {
            set GAESet 1
            set GAEValue [my named "GAE" "org.apache.xalan.processor.TransformerFactoryImpl"]
        }
        return $GAEValue
    }
    proc staticSet_GAE {value} {
        variable GAEValue
        variable GAESet
        set GAESet 1
        set GAEValue $value
    }
        variable JAXPValue {}
    variable JAXPSet 0
    proc staticGet_JAXP {} {
        variable JAXPValue
        variable JAXPSet
        if {!$JAXPSet} {
            set JAXPSet 1
            set JAXPValue [::XslHelper_Processor new "JAXP" {# Otherwise - expression - MethodReferenceExpr}]
        }
        return $JAXPValue
    }
    proc staticSet_JAXP {value} {
        variable JAXPValue
        variable JAXPSet
        set JAXPSet 1
        set JAXPValue $value
    }
        variable JDK_XSLTCValue {}
    variable JDK_XSLTCSet 0
    proc staticGet_JDK_XSLTC {} {
        variable JDK_XSLTCValue
        variable JDK_XSLTCSet
        if {!$JDK_XSLTCSet} {
            set JDK_XSLTCSet 1
            set JDK_XSLTCValue [my named "JDK_XSLTC" "com.sun.org.apache.xalan.internal.xsltc.trax.TransformerFactoryImpl"]
        }
        return $JDK_XSLTCValue
    }
    proc staticSet_JDK_XSLTC {value} {
        variable JDK_XSLTCValue
        variable JDK_XSLTCSet
        set JDK_XSLTCSet 1
        set JDK_XSLTCValue $value
    }
        variable SAXONValue {}
    variable SAXONSet 0
    proc staticGet_SAXON {} {
        variable SAXONValue
        variable SAXONSet
        if {!$SAXONSet} {
            set SAXONSet 1
            set SAXONValue [my named "SAXON" "net.sf.saxon.TransformerFactoryImpl"]
        }
        return $SAXONValue
    }
    proc staticSet_SAXON {value} {
        variable SAXONValue
        variable SAXONSet
        set SAXONSet 1
        set SAXONValue $value
    }
        variable XALANValue {}
    variable XALANSet 0
    proc staticGet_XALAN {} {
        variable XALANValue
        variable XALANSet
        if {!$XALANSet} {
            set XALANSet 1
            set XALANValue [my named "XALAN" "org.apache.xalan.xsltc.trax.TransformerFactoryImpl"]
        }
        return $XALANValue
    }
    proc staticSet_XALAN {value} {
        variable XALANValue
        variable XALANSet
        set XALANSet 1
        set XALANValue $value
    }
        variable QUIXSLTValue {}
    variable QUIXSLTSet 0
    proc staticGet_QUIXSLT {} {
        variable QUIXSLTValue
        variable QUIXSLTSet
        if {!$QUIXSLTSet} {
            set QUIXSLTSet 1
            set QUIXSLTValue [::XslHelper_Processor new "QUIXSLT" {# Otherwise - expression - MethodReferenceExpr}]
        }
        return $QUIXSLTValue
    }
    proc staticSet_QUIXSLT {value} {
        variable QUIXSLTValue
        variable QUIXSLTSet
        set QUIXSLTSet 1
        set QUIXSLTValue $value
    }
        proc named {name factoryClass} {
            return [::XslHelper_Processor new $name {# Otherwise - expression - LambdaExpr}]
        }
        proc loadFactory {factoryClass} {
            return [::TransformerFactory::newInstance $factoryClass [[::Thread::currentThread] getContextClassLoader]]
        }
        proc newQuiXsltFactory {} {
            set factoryClass [string trim [::System::getProperty [::XslHelper_Processor::staticGet_QUIXSLT_FACTORY_PROPERTY] ""]]
            if {[expr {[string length $factoryClass] == 0}]} {
                ::error [::TransformerFactoryConfigurationError new [string cat [string cat "QuiXSLT requires a JAXP adapter on the classpath. Set " [::XslHelper_Processor::staticGet_QUIXSLT_FACTORY_PROPERTY]] " to its TransformerFactory class name."]]
            }
            return [my loadFactory $factoryClass]
        }
}

# Caches a single stylesheet and recompiles it when the selected processor changes. 
if {[info object isa class ::XslHelper_TemplatesCache]} {
    oo::define ::XslHelper_TemplatesCache superclass ::JObject
} else {
oo::class create ::XslHelper_TemplatesCache {
    superclass ::JObject
}
}

oo::define ::XslHelper_TemplatesCache {
    method initDefaults_XslHelper_TemplatesCache {} {
        my variable resolver processor templates
        set resolver {}
        set processor {}
        set templates {}
    }
    method initFields_XslHelper_TemplatesCache {} {
            
            
            
        return
    }
        
    constructor {resolver} {
        my initDefaults_XslHelper_TemplatesCache
        next
            my jset resolver $resolver
        }
        

        method get {stylesheet} {
        my variable processor templates
            set selected [[::XslHelper::getInstance] getProcessor]
            if {[expr {[expr {$templates eq {}}] || [expr {$processor ne $selected}]}]} {
                set factory [$selected newTransformerFactory]
                $factory setURIResolver [my jget resolver]
                my jset templates [$factory newTemplates [$stylesheet call]]
                my jset processor $selected
            }
            return $templates
        }
}
jregisterclass {org.allbinary.data.tree.dom.XslHelper_TemplatesCache} ::XslHelper_TemplatesCache

namespace eval ::XslHelper_TemplatesCache {
}


