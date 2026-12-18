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

if {[info object isa class ::UpdateValidationView]} {
    oo::define ::UpdateValidationView superclass ::ShippingAddressView
} else {
oo::class create ::UpdateValidationView {
    superclass ::ShippingAddressView
}
}

oo::define ::UpdateValidationView {
    method initDefaults_UpdateValidationView {} {
    }
    method initFields_UpdateValidationView {} {
        return
    }
    
    constructor {transformInfoInterface} {
        next $transformInfoInterface
    }
    

    method isValid {} {
        my jset streetAddress [::StreetAddress new [my getRequest]]
        if {[expr {[[my jget streetAddress] isValid] == false}]} {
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
jregisterclass {views.generic.address.shipping.UpdateValidationView} ::UpdateValidationView {::ValidationComponentInterface}

namespace eval ::UpdateValidationView {
}


