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
# package org.allbinary.business.context.configuration

if {[info object isa class ::ContextConfigurationDomDocumentMapping]} {
    oo::define ::ContextConfigurationDomDocumentMapping superclass ::JObject
} else {
oo::class create ::ContextConfigurationDomDocumentMapping {
    superclass ::JObject
}
}

oo::define ::ContextConfigurationDomDocumentMapping {
    method initDefaults_ContextConfigurationDomDocumentMapping {} {
        my variable contextConfigurationInterface
        set contextConfigurationInterface {}
    }
    method initFields_ContextConfigurationDomDocumentMapping {} {
        
        return
    }
    
    constructor {contextConfigurationInterface} {
        my initDefaults_ContextConfigurationDomDocumentMapping
        next
        my jset contextConfigurationInterface $contextConfigurationInterface
    }
    

    method toXmlDoc {} {
        set document [::DomDocumentHelper::create]
        set node [[::ContextConfigurationView new [my jget contextConfigurationInterface]] toXmlNode $document]
        $document appendChild $node
        return $document
    }
    

    method toDomDocumentString {} {
        return [::XmlDocumentHelper::toString1 [my toXmlDoc]]
    }
}
jregisterclass {org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping} ::ContextConfigurationDomDocumentMapping {::DomDocumentMappingInterface}

namespace eval ::ContextConfigurationDomDocumentMapping {
}


