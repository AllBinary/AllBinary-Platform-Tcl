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

if {[info object isa class ::ShippingAddressesView]} {
    oo::define ::ShippingAddressesView superclass ::HttpStoreComponentView
} else {
oo::class create ::ShippingAddressesView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::ShippingAddressesView {
    method initDefaults_ShippingAddressesView {} {
        my variable logUtil request streetAddressList
        set logUtil {}
        set request {}
        set streetAddressList {}
    }
    method initFields_ShippingAddressesView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_ShippingAddressesView
        next $transformInfoInterface
        my initFields_ShippingAddressesView
        set httpTransformInfoInterface [my getTransformInfoInterface]
        my jset request [[$httpTransformInfoInterface getPageContext] getRequest]
    }
    

    method getRequest {} {
        return [my jget request]
    }
    

    method toXmlNode {document} {
        my variable streetAddressList
        try {
            set billingAddressesNode [$document createElement [::ShippingAddressData::staticGet_MULTIPLE]]
            set size [$streetAddressList size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set streetAddress [$streetAddressList get $index]
                $billingAddressesNode appendChild [$streetAddress toXmlNode $document]
            }
            $billingAddressesNode appendChild [::ModDomHelper::createNameValueNodes $document [::StreetAddressData::staticGet_NUMBEROFADDRESSES] [jstr [$streetAddressList size]]]
            return $billingAddressesNode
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
jregisterclass {views.generic.address.shipping.ShippingAddressesView} ::ShippingAddressesView {::DomNodeInterface}

namespace eval ::ShippingAddressesView {
}


