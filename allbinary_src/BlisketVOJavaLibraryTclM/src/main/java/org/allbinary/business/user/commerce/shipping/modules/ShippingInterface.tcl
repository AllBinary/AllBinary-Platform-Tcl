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
# package org.allbinary.business.user.commerce.shipping.modules

if {[info object isa class ::ShippingInterface]} {
    oo::define ::ShippingInterface superclass ::JObject
} else {
oo::class create ::ShippingInterface {
    superclass ::JObject
}
}

oo::define ::ShippingInterface {
    method initDefaults_ShippingInterface {} {
    }
    method initFields_ShippingInterface {} {
        return
    }
    

    method getCost {order} {
        ::error [jexception AbstractMethodError getCost]
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method getDescription {} {
        ::error [jexception AbstractMethodError getDescription]
    }
}
jregisterclass {org.allbinary.business.user.commerce.shipping.modules.ShippingInterface} ::ShippingInterface

namespace eval ::ShippingInterface {
}


