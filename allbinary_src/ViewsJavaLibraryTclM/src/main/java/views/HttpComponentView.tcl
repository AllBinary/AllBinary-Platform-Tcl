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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformInfoHttpComposite}

if {[info object isa class ::HttpComponentView]} {
    oo::define ::HttpComponentView superclass ::TransformInfoHttpComposite
} else {
oo::class create ::HttpComponentView {
    superclass ::TransformInfoHttpComposite
}
}

oo::define ::HttpComponentView {
    method initDefaults_HttpComponentView {} {
        my variable logUtil abeClientInformation domNodeInterfaceVector transformDocumentInterface NO_TYPE
        set logUtil {}
        set abeClientInformation {}
        set domNodeInterfaceVector {}
        set transformDocumentInterface {}
        set NO_TYPE 0
    }
    method initFields_HttpComponentView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        
        
        my jset NO_TYPE 0
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_HttpComponentView
        next $transformInfoInterface
        my initFields_HttpComponentView
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$transformInfoInterface getName]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my jset domNodeInterfaceVector [::BasicArrayListD new]
        my setTransformDocumentInterface [::TransformHttpRequestDocumentFactory::getInstance [my getPageContext] [my getWeblisketSession]]
    }
    

    method getTypeId {} {
        return [my jget NO_TYPE]
    }
    

    method getTransformDocumentInterface {} {
        return [my jget transformDocumentInterface]
    }
    

    method setTransformDocumentInterface {transformDocumentInterface} {
        my jset transformDocumentInterface $transformDocumentInterface
    }
    

    method addDomNodeInterface {domNodeInterface} {
        [my jget domNodeInterfaceVector] add $domNodeInterface
    }
    

    method toXmlDoc {} {
        my variable domNodeInterfaceVector transformDocumentInterface
        try {
            set size [$domNodeInterfaceVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set domNodeInterface [$domNodeInterfaceVector get $index]
                [$transformDocumentInterface getBaseNode] appendChild [$domNodeInterface toXmlNode [$transformDocumentInterface getDoc]]
            }
            return [[my getTransformDocumentInterface] getDoc]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "toXmlDoc()" $e
            }
            ::error $e
        }
    }
    

    method getDoc {} {
        set document [[my getTransformInfoInterface] getDataDocument]
        set node [::DomNodeHelper::getFirstChildElement $document]
        if {[expr {$node ne {}}]} {
            set dataNode [[[my getTransformDocumentInterface] getDoc] importNode $node true]
            if {[expr {$dataNode ne {}}]} {
                [[my getTransformDocumentInterface] getBaseNode] appendChild $dataNode
            }
        }
        return [[my getTransformDocumentInterface] getDoc]
    }
    

    method view {} {
        try {
            my toXmlDoc
            set success [::XmlDocumentHelper::toString1 [my getDoc]]
            set result [[::BasicTransformer new [my jget abeClientInformation] [my getTransformInfoInterface]] translate $success]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.HttpComponentView} ::HttpComponentView {::TransformInterface}

namespace eval ::HttpComponentView {
}


