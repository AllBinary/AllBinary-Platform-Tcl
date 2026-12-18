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
# package views.business.context.modules.storefront.customizer.bodies.generic
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::GenericBodyCustomizerView]} {
    oo::define ::GenericBodyCustomizerView superclass ::HttpStoreComponentView
} else {
oo::class create ::GenericBodyCustomizerView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::GenericBodyCustomizerView {
    method initDefaults_GenericBodyCustomizerView {} {
        my variable logUtil body
        set logUtil {}
        set body {}
    }
    method initFields_GenericBodyCustomizerView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_GenericBodyCustomizerView
        next $transformInfoInterface
        my initFields_GenericBodyCustomizerView
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [my jget body]
        my addDomNodeInterface [self]
    }
    

    method toXmlNode {document} {
        set pageName [[::TransformTemplateCustomizerUtil::getInstance] getPageNameHack [[my getTransformInfoInterface] getName] [[my getWeblisketSession] getStoreName]]
        if {[[::StringValidationUtil::getInstance] isEmpty $pageName]} {
            set pageName [::GenericBodyCustomizerView::staticGet_NAME]
        }
        return [::ModDomHelper::createNameValueNodes $document [[::PageData::getInstance] jget NAME] $pageName]
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            set success [::XmlDocumentHelper::toString1 [my getDoc]]
            set result [[::StoreTransformer new [my jget abeClientInformation] [my getTransformInfoInterface]] translate $success]
            return [::StringEscapeUtils::unescapeHtml3 $result]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.business.context.modules.storefront.customizer.bodies.generic.GenericBodyCustomizerView} ::GenericBodyCustomizerView {::DomNodeInterface}

namespace eval ::GenericBodyCustomizerView {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "None"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
}


