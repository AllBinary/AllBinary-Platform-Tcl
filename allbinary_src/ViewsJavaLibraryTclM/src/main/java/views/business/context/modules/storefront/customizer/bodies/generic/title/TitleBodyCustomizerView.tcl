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
# package views.business.context.modules.storefront.customizer.bodies.generic.title
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::TitleBodyCustomizerView]} {
    oo::define ::TitleBodyCustomizerView superclass ::HttpStoreComponentView
} else {
oo::class create ::TitleBodyCustomizerView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::TitleBodyCustomizerView {
    method initDefaults_TitleBodyCustomizerView {} {
        my variable logUtil titleBody
        set logUtil {}
        set titleBody {}
    }
    method initFields_TitleBodyCustomizerView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_TitleBodyCustomizerView
        next $transformInfoInterface
        my initFields_TitleBodyCustomizerView
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [my jget titleBody]
        my addDomNodeInterface [self]
    }
    

    method toXmlNode {document} {
        set pageName [[::TransformTemplateCustomizerUtil::getInstance] getPageNameHack [[my getTransformInfoInterface] getName] [[my getWeblisketSession] getStoreName]]
        if {[[::StringValidationUtil::getInstance] isEmpty $pageName]} {
            set pageName [::TitleBodyCustomizerView::staticGet_NAME]
        }
        return [::ModDomHelper::createNameValueNodes $document [[::PageData::getInstance] jget NAME] $pageName]
    }
    

    method view {} {
        try {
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
jregisterclass {views.business.context.modules.storefront.customizer.bodies.generic.title.TitleBodyCustomizerView} ::TitleBodyCustomizerView {::DomNodeInterface}

namespace eval ::TitleBodyCustomizerView {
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


