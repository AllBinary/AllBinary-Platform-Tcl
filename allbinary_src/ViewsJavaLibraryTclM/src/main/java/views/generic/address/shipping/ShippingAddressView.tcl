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
# package views.generic.address.shipping
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::ShippingAddressView]} {
    oo::define ::ShippingAddressView superclass ::HttpStoreComponentView
} else {
oo::class create ::ShippingAddressView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::ShippingAddressView {
    method initDefaults_ShippingAddressView {} {
        my variable logUtil request streetAddress
        set logUtil {}
        set request {}
        set streetAddress {}
    }
    method initFields_ShippingAddressView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_ShippingAddressView
        next $transformInfoInterface
        my initFields_ShippingAddressView
        set httpTransformInfoInterface [my getTransformInfoInterface]
        my jset request [[$httpTransformInfoInterface getPageContext] getRequest]
    }
    

    method getRequest {} {
        return [my jget request]
    }
    

    method toXmlNode {document} {
        try {
            set formNode [$document createElement [::StreetAddressData::staticGet_FORM]]
            $formNode appendChild [[my jget streetAddress] toXmlNode $document]
            return $formNode
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XSLLOGGINGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "toXmlNode" $e
            }
            ::error $e
        }
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [self]
        my addDomNodeInterface [::StatesView new]
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.generic.address.shipping.ShippingAddressView} ::ShippingAddressView {::DomNodeInterface}

namespace eval ::ShippingAddressView {
}


