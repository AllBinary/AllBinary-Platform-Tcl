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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BillingAddressesView}

if {[info object isa class ::ValidationView]} {
    oo::define ::ValidationView superclass ::BillingAddressesView
} else {
oo::class create ::ValidationView {
    superclass ::BillingAddressesView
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
        set billingAddressesEntity [::BillingAddressesEntity new [[my getWeblisketSession] getUserName]]
        my jset streetAddresses [$billingAddressesEntity get]
        if {[expr {[my jget streetAddresses] eq {}}]} {
            return false
        }
        if {[expr {[[my jget streetAddresses] size] < 1}]} {
            return false
        }
        return true
    }
    

    method validationInfo {} {
        return "No Billing Addresses to display.<br />"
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
jregisterclass {views.generic.address.billing.ValidationView} ::ValidationView {::ValidationComponentInterface}

namespace eval ::ValidationView {
}


