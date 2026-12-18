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
# package org.allbinary.business.user.commerce.inventory.order

if {[info object isa class ::OrderInterface]} {
    oo::define ::OrderInterface superclass ::JObject
} else {
oo::class create ::OrderInterface {
    superclass ::JObject
}
}

oo::define ::OrderInterface {
    method initDefaults_OrderInterface {} {
    }
    method initFields_OrderInterface {} {
        return
    }
    

    method setShippingMethod {shippingType} {
        ::error [jexception AbstractMethodError setShippingMethod]
    }
    

    method setPaymentMethod {value} {
        ::error [jexception AbstractMethodError setPaymentMethod]
    }
    

    method setSpecial {special} {
        ::error [jexception AbstractMethodError setSpecial]
    }
    

    method setStoreName {value} {
        ::error [jexception AbstractMethodError setStoreName]
    }
    

    method setUserComments {value} {
        ::error [jexception AbstractMethodError setUserComments]
    }
    

    method setUserCancelComments {value} {
        ::error [jexception AbstractMethodError setUserCancelComments]
    }
    

    method setStoreComments {value} {
        ::error [jexception AbstractMethodError setStoreComments]
    }
    

    method setStoreCancelComments {value} {
        ::error [jexception AbstractMethodError setStoreCancelComments]
    }
    

    method getBasket {} {
        ::error [jexception AbstractMethodError getBasket]
    }
    

    method getShippingMethod {} {
        ::error [jexception AbstractMethodError getShippingMethod]
    }
    

    method getPaymentMethod {} {
        ::error [jexception AbstractMethodError getPaymentMethod]
    }
    

    method getSpecial {} {
        ::error [jexception AbstractMethodError getSpecial]
    }
    

    method getId {} {
        ::error [jexception AbstractMethodError getId]
    }
    

    method getStoreName {} {
        ::error [jexception AbstractMethodError getStoreName]
    }
    

    method getUserComments {} {
        ::error [jexception AbstractMethodError getUserComments]
    }
    

    method getUserCancelComments {} {
        ::error [jexception AbstractMethodError getUserCancelComments]
    }
    

    method getStoreComments {} {
        ::error [jexception AbstractMethodError getStoreComments]
    }
    

    method getStoreCancelComments {} {
        ::error [jexception AbstractMethodError getStoreCancelComments]
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.order.OrderInterface} ::OrderInterface

namespace eval ::OrderInterface {
}


