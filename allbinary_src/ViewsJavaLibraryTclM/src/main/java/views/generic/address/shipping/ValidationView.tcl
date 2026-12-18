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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ShippingAddressesView}

if {[info object isa class ::ValidationView]} {
    oo::define ::ValidationView superclass ::ShippingAddressesView
} else {
oo::class create ::ValidationView {
    superclass ::ShippingAddressesView
}
}

oo::define ::ValidationView {
    method initDefaults_ValidationView {} {
    }
    method initFields_ValidationView {} {
        return
    }
    
    constructor {transformInfoInterface} {
        next $transformInfoInterface
    }
    

    method isValid {} {
        set billingAddressesEntity [::ShippingAddressesEntity new [[my getWeblisketSession] getUserName]]
        my jset streetAddressList [$billingAddressesEntity get]
        if {[expr {[my jget streetAddressList] eq {}}]} {
            return false
        }
        set size [[my jget streetAddressList] size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set streetAddress [[my jget streetAddressList] get $index]
            if {[expr {[$streetAddress isValid] == false}]} {
                [my jget streetAddressList] remove $streetAddress
            }
        }
        if {[expr {[[my jget streetAddressList] size] < 1}]} {
            return false
        }
        return true
    }
    

    method validationInfo {} {
        return "No Shipping Addresses to display.<br />"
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
jregisterclass {views.generic.address.shipping.ValidationView} ::ValidationView {::ValidationComponentInterface}

namespace eval ::ValidationView {
}


