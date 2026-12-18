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
# package org.allbinary.business.user.commerce.shipping

if {[info object isa class ::ShippingMethodsInterface]} {
    oo::define ::ShippingMethodsInterface superclass ::JObject
} else {
oo::class create ::ShippingMethodsInterface {
    superclass ::JObject
}
}

oo::define ::ShippingMethodsInterface {
    method initDefaults_ShippingMethodsInterface {} {
    }
    method initFields_ShippingMethodsInterface {} {
        return
    }
    

    method get {} {
        ::error [jexception AbstractMethodError get]
    }
    

    method getShippingInterface {name} {
        ::error [jexception AbstractMethodError getShippingInterface]
    }
    

    method getDefault {} {
        ::error [jexception AbstractMethodError getDefault]
    }
}
jregisterclass {org.allbinary.business.user.commerce.shipping.ShippingMethodsInterface} ::ShippingMethodsInterface

namespace eval ::ShippingMethodsInterface {
}


