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
# package views.generic.address.billing
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::BillingAddressesView]} {
    oo::define ::BillingAddressesView superclass ::HttpStoreComponentView
} else {
oo::class create ::BillingAddressesView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::BillingAddressesView {
    method initDefaults_BillingAddressesView {} {
        my variable logUtil request streetAddresses
        set logUtil {}
        set request {}
        set streetAddresses {}
    }
    method initFields_BillingAddressesView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_BillingAddressesView
        next $transformInfoInterface
        my initFields_BillingAddressesView
        set httpTransformInfoInterface [my getTransformInfoInterface]
        my jset request [[$httpTransformInfoInterface getPageContext] getRequest]
    }
    

    method getRequest {} {
        return [my jget request]
    }
    

    method toXmlNode {document} {
        my variable streetAddresses
        try {
            set billingAddressesNode [$document createElement [::BillingAddressData::staticGet_MULTIPLE]]
            set size [$streetAddresses size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set streetAddress [$streetAddresses get $index]
                $billingAddressesNode appendChild [$streetAddress toXmlNode $document]
            }
            $billingAddressesNode appendChild [::ModDomHelper::createNameValueNodes $document [::StreetAddressData::staticGet_NUMBEROFADDRESSES] [jstr [$streetAddresses size]]]
            return $billingAddressesNode
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XSLLOGGINGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "toXmlNode" $e
            }
            return {}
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
jregisterclass {views.generic.address.billing.BillingAddressesView} ::BillingAddressesView {::DomNodeInterface}

namespace eval ::BillingAddressesView {
}


