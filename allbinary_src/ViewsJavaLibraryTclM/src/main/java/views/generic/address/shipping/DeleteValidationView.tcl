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

if {[info object isa class ::DeleteValidationView]} {
    oo::define ::DeleteValidationView superclass ::ShippingAddressView
} else {
oo::class create ::DeleteValidationView {
    superclass ::ShippingAddressView
}
}

oo::define ::DeleteValidationView {
    method initDefaults_DeleteValidationView {} {
        my variable value
        set value {}
    }
    method initFields_DeleteValidationView {} {
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_DeleteValidationView
        next $transformInfoInterface
        set httpTransformInfoInterface [my getTransformInfoInterface]
        my jset value [[[$httpTransformInfoInterface getPageContext] getRequest] getParameter [::StreetAddressData::staticGet_ID]]
    }
    

    method isValid {} {
        if {[expr {[[my getWeblisketSession] getUserName] ne {}}]} {
            return false
        }
        set billingAddressesEntity [::ShippingAddressesEntity new [[my getWeblisketSession] getUserName]]
        my jset streetAddress [$billingAddressesEntity get [my jget value]]
        if {[expr {[my jget streetAddress] eq {}}]} {
            return false
        }
        return [[my jget streetAddress] isValid]
    }
    

    method validationInfo {} {
        return [[my jget streetAddress] validationInfo]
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
jregisterclass {views.generic.address.shipping.DeleteValidationView} ::DeleteValidationView {::ValidationComponentInterface}

namespace eval ::DeleteValidationView {
}


