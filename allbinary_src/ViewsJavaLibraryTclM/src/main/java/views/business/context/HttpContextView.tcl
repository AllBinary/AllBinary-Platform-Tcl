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
# package views.business.context
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpComponentView}

if {[info object isa class ::HttpContextView]} {
    oo::define ::HttpContextView superclass ::HttpComponentView
} else {
oo::class create ::HttpContextView {
    superclass ::HttpComponentView
}
}

oo::define ::HttpContextView {
    method initDefaults_HttpContextView {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_HttpContextView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_HttpContextView
        next $transformInfoInterface
        my initFields_HttpContextView
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$transformInfoInterface getName]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my setTransformDocumentInterface [::TransformHttpRequestDocumentFactory::getInstance [my getPageContext] [my getWeblisketSession]]
    }
    

    method view {} {
        try {
            my toXmlDoc
            set success [::XmlDocumentHelper::toString1 [my getDoc]]
            set result [[::ContextTransformer new [my jget abeClientInformation] [my getTransformInfoInterface]] translate $success]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.business.context.HttpContextView} ::HttpContextView

namespace eval ::HttpContextView {
}


