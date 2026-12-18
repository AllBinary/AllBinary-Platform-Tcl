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
# package views.business.context.modules.storefront
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpComponentView}

if {[info object isa class ::HttpStoreComponentView]} {
    oo::define ::HttpStoreComponentView superclass ::HttpComponentView
} else {
oo::class create ::HttpStoreComponentView {
    superclass ::HttpComponentView
}
}

oo::define ::HttpStoreComponentView {
    method initDefaults_HttpStoreComponentView {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_HttpStoreComponentView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_HttpStoreComponentView
        next $transformInfoInterface
        my initFields_HttpStoreComponentView
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$transformInfoInterface getName]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my setTransformDocumentInterface [::TransformStoreDocumentFactory::getInstance [my getPageContext] [my getWeblisketSession]]
    }
    

    method view {} {
        my variable logUtil commonStrings
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [$commonStrings jget START] [self] "view"
            }
            my toXmlDoc
            set success [::XmlDocumentHelper::toString1 [my getDoc]]
            set result [[::StoreTransformer new [my jget abeClientInformation] [my getTransformInfoInterface]] translate $success]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] [self] "view" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.business.context.modules.storefront.HttpStoreComponentView} ::HttpStoreComponentView

namespace eval ::HttpStoreComponentView {
}


