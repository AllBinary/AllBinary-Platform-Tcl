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

if {[info object isa class ::TaxValidationView]} {
    oo::define ::TaxValidationView superclass ::ShippingAddressView
} else {
oo::class create ::TaxValidationView {
    superclass ::ShippingAddressView
}
}

oo::define ::TaxValidationView {
    method initDefaults_TaxValidationView {} {
    }
    method initFields_TaxValidationView {} {
        return
    }
    
    constructor {transformInfoInterface} {
        next $transformInfoInterface
    }
    

    method isValid {} {
        set billingAddressesEntity [::ShippingAddressesEntity new [[my getWeblisketSession] getUserName]]
        set streetAddressList [$billingAddressesEntity get]
        if {[expr {$streetAddressList eq {}}]} {
            return false
        }
        set size [$streetAddressList size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set aStreetAddress [$streetAddressList get $index]
            if {[expr {[[$aStreetAddress getName] compareTo [::ShippingAddressData::staticGet_TAX]] == 0}]} {
                my jset streetAddress $aStreetAddress
                return true
            }
        }
        return false
    }
    

    method validationInfo {} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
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
jregisterclass {views.generic.address.shipping.TaxValidationView} ::TaxValidationView {::ValidationComponentInterface}

namespace eval ::TaxValidationView {
}


