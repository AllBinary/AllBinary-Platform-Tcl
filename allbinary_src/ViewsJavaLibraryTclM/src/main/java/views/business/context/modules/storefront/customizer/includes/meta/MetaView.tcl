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
# package views.business.context.modules.storefront.customizer.includes.meta
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::MetaView]} {
    oo::define ::MetaView superclass ::HttpStoreComponentView
} else {
oo::class create ::MetaView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::MetaView {
    method initDefaults_MetaView {} {
        my variable logUtil metasValidation
        set logUtil {}
        set metasValidation {}
    }
    method initFields_MetaView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_MetaView
        next $transformInfoInterface
        my initFields_MetaView
        my jset metasValidation [::MetasValidation new [[my getWeblisketSession] getStoreName]]
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [my jget metasValidation]
    }
    

    method toXmlNode {document} {
        try {
            return [[my jget metasValidation] toXmlNode $document]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XSLLOGGINGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "toXmlNode" $e
            }
            ::error $e
        }
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.business.context.modules.storefront.customizer.includes.meta.MetaView} ::MetaView {::DomNodeInterface}

namespace eval ::MetaView {
}


