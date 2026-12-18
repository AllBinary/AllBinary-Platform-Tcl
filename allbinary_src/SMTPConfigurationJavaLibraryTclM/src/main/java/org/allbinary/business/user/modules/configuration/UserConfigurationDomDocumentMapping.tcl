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
# package org.allbinary.business.user.modules.configuration

if {[info object isa class ::UserConfigurationDomDocumentMapping]} {
    oo::define ::UserConfigurationDomDocumentMapping superclass ::JObject
} else {
oo::class create ::UserConfigurationDomDocumentMapping {
    superclass ::JObject
}
}

oo::define ::UserConfigurationDomDocumentMapping {
    method initDefaults_UserConfigurationDomDocumentMapping {} {
        my variable userConfigurationInterface
        set userConfigurationInterface {}
    }
    method initFields_UserConfigurationDomDocumentMapping {} {
        
        return
    }
    
    constructor {userConfigurationInterface} {
        my initDefaults_UserConfigurationDomDocumentMapping
        next
        my jset userConfigurationInterface $userConfigurationInterface
    }
    

    method toXmlDoc {} {
        set document [::DomDocumentHelper::create]
        set node [[::UserConfigurationView new [my jget userConfigurationInterface]] toXmlNode $document]
        $document appendChild $node
        return $document
    }
    

    method toDomDocumentString {} {
        return [::XmlDocumentHelper::toString1 [my toXmlDoc]]
    }
}
jregisterclass {org.allbinary.business.user.modules.configuration.UserConfigurationDomDocumentMapping} ::UserConfigurationDomDocumentMapping {::DomDocumentMappingInterface}

namespace eval ::UserConfigurationDomDocumentMapping {
}


