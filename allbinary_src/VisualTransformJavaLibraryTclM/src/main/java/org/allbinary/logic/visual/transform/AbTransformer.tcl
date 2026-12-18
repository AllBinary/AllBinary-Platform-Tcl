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
# package org.allbinary.logic.visual.transform

if {[info object isa class ::AbTransformer]} {
    oo::define ::AbTransformer superclass ::JObject
} else {
oo::class create ::AbTransformer {
    superclass ::JObject
}
}

oo::define ::AbTransformer {
    method initDefaults_AbTransformer {} {
        my variable logUtil commonStrings transformInfoInterface inputStream uriResolver
        set logUtil {}
        set commonStrings {}
        set transformInfoInterface {}
        set inputStream {}
        set uriResolver {}
    }
    method initFields_AbTransformer {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_AbTransformer
        next
        my initFields_AbTransformer
        my jset transformInfoInterface $transformInfoInterface
    }
    

    method getTransformInfoInterface {} {
        return [my jget transformInfoInterface]
    }
    

    method setInputStream {inputStream} {
        my jset inputStream $inputStream
    }
    

    method setURIResolver {uriResolver} {
        my jset uriResolver $uriResolver
    }
    

    method getInputStream {} {
        return [my jget inputStream]
    }
    

    method getURIResolver {} {
        return [my jget uriResolver]
    }
    

    method getStreamSource {} {
        return [::StreamSource new [my getInputStream]]
    }
    

    method translate {xmlDocumentStr} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XMLLOGGING]]} {
                $logUtil putF [string cat "xml: \n" $xmlDocumentStr] [self] "translate(String xmlDocumentStr)"
            }
            if {[expr {[my getURIResolver] eq {}}]} {
                ::error [jexception Exception "No URIResolver"]
            }
            set result [[::XslHelper::getInstance] translate [my getURIResolver] [::StreamSource new [my getInputStream]] [::StreamSource new [::StringBufferInputStream new $xmlDocumentStr]]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XSLLOGGING]]} {
                $logUtil putF [string cat "translated xml: " $result] [self] "translate(String xmlDocumentStr)"
            }
            set transformInfoObjectConfigGeneratorInterface [[::TransformInfoObjectConfigGeneratorFactory::getInstance] getInstance [my getTransformInfoInterface]]
            return [$transformInfoObjectConfigGeneratorInterface process $result]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put [[my jget transformInfoInterface] log] [self] "translate(document)" $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.visual.transform.AbTransformer} ::AbTransformer {::BasicTransformerInterface}

namespace eval ::AbTransformer {
}


