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
# package views.generic.shipping
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::ShippingMethodsView]} {
    oo::define ::ShippingMethodsView superclass ::HttpStoreComponentView
} else {
oo::class create ::ShippingMethodsView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::ShippingMethodsView {
    method initDefaults_ShippingMethodsView {} {
        my variable logUtil shippingMethods storeFrontInterface
        set logUtil {}
        set shippingMethods {}
        set storeFrontInterface {}
    }
    method initFields_ShippingMethodsView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_ShippingMethodsView
        next $transformInfoInterface
        my initFields_ShippingMethodsView
        my jset storeFrontInterface [::StoreFrontFactory::getInstance [[my getTransformInfoInterface] getStoreName]]
        my jset shippingMethods [::ShippingMethods new [my jget abeClientInformation] [my jget storeFrontInterface]]
    }
    

    method toXmlNode {document} {
        my variable shippingMethods storeFrontInterface
        try {
            set shippingMethodsNode [$document createElement [::ShippingMethodsData::staticGet_SHIPPINGMETHODSORDERSUMMARIES]]
            set order [[my getWeblisketSession] getOrder]
            set basket [[[my getWeblisketSession] getOrder] getBasket]
            set shippingAddressesEntityInterface [[::ShippingAddressesEntityFactory::getInstance] getInstance [[my getWeblisketSession] getUserName]]
            set streetAddress [$shippingAddressesEntityInterface getDefault]
            set shippingVector [$shippingMethods get]
            set size [$shippingVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set shippingMethodNode [$document createElement [::ShippingMethodsData::staticGet_SHIPPINGMETHODORDERSUMMARY]]
                set shipping [$shippingVector get $index]
                set shippingView $shipping
                $shippingMethodNode appendChild [$shippingView toXmlNode $document]
                set shippingCost [$shipping getCost $order]
                set subTotal [$basket getSubTotal]
                set taxRate [[[::TaxFactory::getInstance] getInstance [my jget abeClientInformation] $storeFrontInterface] getTaxRate $streetAddress $storeFrontInterface]
                set tax [::Money new]
                set total [::Money new]
                $total add [jstr $shippingCost]
                $total add [jstr $subTotal]
                $tax add [jstr $total]
                $tax multiply $taxRate
                $total add [jstr $tax]
                $shippingMethodNode appendChild [::ModDomHelper::createNameValueNodes $document [::ShippingMethodsData::staticGet_SHIPPINGCOST] [jstr $shippingCost]]
                $shippingMethodNode appendChild [::ModDomHelper::createNameValueNodes $document [::ShippingMethodsData::staticGet_TAXRATE] [jstr $taxRate]]
                $shippingMethodNode appendChild [::ModDomHelper::createNameValueNodes $document [::ShippingMethodsData::staticGet_SUBTOTAL] [jstr $subTotal]]
                $shippingMethodNode appendChild [::ModDomHelper::createNameValueNodes $document [::ShippingMethodsData::staticGet_TAX] [jstr $tax]]
                $shippingMethodNode appendChild [::ModDomHelper::createNameValueNodes $document [::ShippingMethodsData::staticGet_TOTAL] [jstr $total]]
                $shippingMethodNode appendChild [::ModDomHelper::createNameValueNodes $document [[::EntryData::getInstance] jget DEFAULT] [[$shippingMethods getDefault] getName]]
                $shippingMethodsNode appendChild $shippingMethodNode
            }
            return $shippingMethodsNode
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
            set error "Failed to view ShippingMethods"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            return $error
        }
    }
}
jregisterclass {views.generic.shipping.ShippingMethodsView} ::ShippingMethodsView {::DomNodeInterface}

namespace eval ::ShippingMethodsView {
}


