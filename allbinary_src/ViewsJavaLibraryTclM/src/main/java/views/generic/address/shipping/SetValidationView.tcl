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

if {[info object isa class ::SetValidationView]} {
    oo::define ::SetValidationView superclass ::ShippingAddressView
} else {
oo::class create ::SetValidationView {
    superclass ::ShippingAddressView
}
}

oo::define ::SetValidationView {
    method initDefaults_SetValidationView {} {
    }
    method initFields_SetValidationView {} {
        return
    }
    
    constructor {transformInfoInterface} {
        next $transformInfoInterface
    }
    

    method isValid {} {
        return true
    }
    

    method validationInfo {} {
        return [::MESSAGES::staticGet_CONTACTADMIN]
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
jregisterclass {views.generic.address.shipping.SetValidationView} ::SetValidationView {::ValidationComponentInterface}

namespace eval ::SetValidationView {
}


