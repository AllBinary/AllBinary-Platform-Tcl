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
# package views

if {[info object isa class ::CustomUriTransformView]} {
    oo::define ::CustomUriTransformView superclass ::JObject
} else {
oo::class create ::CustomUriTransformView {
    superclass ::JObject
}
}

oo::define ::CustomUriTransformView {
    method initDefaults_CustomUriTransformView {} {
        my variable logUtil commonStrings abeClientInformation transformInfoInterface transformDocumentInterface NO_TYPE
        set logUtil {}
        set commonStrings {}
        set abeClientInformation {}
        set transformInfoInterface {}
        set transformDocumentInterface {}
        set NO_TYPE 0
    }
    method initFields_CustomUriTransformView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        
        
        my jset NO_TYPE 0
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_CustomUriTransformView
        next
        my initFields_CustomUriTransformView
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$transformInfoInterface getName]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my setTransformInfoInterface $transformInfoInterface
        my setTransformDocumentInterface [::TransformDocumentFactory::getInstance]
    }
    

    method getTypeId {} {
        return [my jget NO_TYPE]
    }
    

    method getTransformInfoInterface {} {
        return [my jget transformInfoInterface]
    }
    

    method setTransformInfoInterface {transformInfoInterface} {
        my jset transformInfoInterface $transformInfoInterface
    }
    

    method getTransformDocumentInterface {} {
        return [my jget transformDocumentInterface]
    }
    

    method setTransformDocumentInterface {transformDocumentInterface} {
        my jset transformDocumentInterface $transformDocumentInterface
    }
    

    method toXmlDoc {} {
        return [[my jget transformDocumentInterface] getDoc]
    }
    

    method getDoc {} {
        set document [[my getTransformInfoInterface] getDataDocument]
        set dataNode [[[my getTransformDocumentInterface] getDoc] importNode [$document getFirstChild] true]
        if {[expr {$dataNode ne {}}]} {
            [[my getTransformDocumentInterface] getBaseNode] appendChild $dataNode
        }
        return [[my getTransformDocumentInterface] getDoc]
    }
    

    method view {} {
        try {
            set success [::XmlDocumentHelper::toString1 [my getDoc]]
            set result [[::TransformInfoCustomUriTransformer new [my jget abeClientInformation] [my getTransformInfoInterface]] translate $success]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.CustomUriTransformView} ::CustomUriTransformView {::TransformInterface}

namespace eval ::CustomUriTransformView {
}


