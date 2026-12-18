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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ShippingAddressView}

if {[info object isa class ::UpdateTaxValidationView]} {
    oo::define ::UpdateTaxValidationView superclass ::ShippingAddressView
} else {
oo::class create ::UpdateTaxValidationView {
    superclass ::ShippingAddressView
}
}

oo::define ::UpdateTaxValidationView {
    method initDefaults_UpdateTaxValidationView {} {
    }
    method initFields_UpdateTaxValidationView {} {
        return
    }
    
    constructor {transformInfoInterface} {
        next $transformInfoInterface
    }
    

    method isValid {} {
        my jset streetAddress [::StreetAddress new [my getRequest]]
        set storeFrontInterface [::StoreFrontFactory::getInstance [[my getTransformInfoInterface] getStoreName]]
        if {[expr {[[[::TaxFactory::getInstance] getInstance [my jget abeClientInformation] $storeFrontInterface] isValid [my jget streetAddress] $storeFrontInterface] == false}]} {
            return false
        }
        set billingAddressesEntity [::ShippingAddressesEntity new [[my getWeblisketSession] getUserName]]
        set streetAddressList [$billingAddressesEntity get]
        if {[expr {$streetAddressList eq {}}]} {
            return false
        }
        set count 0
        set size [$streetAddressList size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set aStreetAddress [$streetAddressList get $index]
            if {[expr {[[$aStreetAddress getName] compareTo [::ShippingAddressData::staticGet_TAX]] == 0}]} {
                jpostincr count 1
            }
        }
        if {[expr {$count != 1}]} {
            return false
        }
        return true
    }
    

    method validationInfo {} {
        return "Unable to update tax location."
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.generic.address.shipping.UpdateTaxValidationView} ::UpdateTaxValidationView {::ValidationComponentInterface}

namespace eval ::UpdateTaxValidationView {
}


